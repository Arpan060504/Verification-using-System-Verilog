# SystemVerilog OOP Study Guide: Classes, Handles, Shallow Copy & Deep Copy

This guide summarizes the core Object-Oriented Programming (OOP) concepts in SystemVerilog, focusing on class structure, object access, handle assignment, shallow copy, and deep copy—along with essential coding rules and interview questions.

---

## 1. Classes, Objects & Handles

A **class** is a blueprint (user-defined data type) that bundles data (properties) and functions/tasks (methods) together.

* **Handle (`c1 h;`):** A variable that stores the *memory address* of an object. Before `new()` is called, a handle holds **`null`**.
* **Object (`h = new();`):** The actual memory allocated for the class instance.
* **Constructor (`function new();`):** A special built-in method that runs **automatically** when `new()` is called to allocate memory.
  * **Coding rule:** `function new()` must **never** have a return type (not even `void`).
* **`this` keyword:** Refers to the current object instance. Used to resolve naming conflicts when a method/constructor argument has the same name as a class property.

### Quick Example

```systemverilog
class Packet;
  int data;

  // Constructor: no return type!
  function new(int data = 0);
    this.data = data; // this.data = class property, data = argument
  endfunction

  // Regular method: has a return type (void)
  function void display();
    $display("data = %0d", this.data);
  endfunction
endclass

module tb;
  initial begin
    Packet p;       // Handle declaration (currently null)
    p = new(42);    // Allocates object & runs new() automatically
    p.display();    // Accesses method using dot (.) operator
  end
endmodule
```

> **Common Error (Null Object Access):** Calling `p.data = 10;` or `p.display();` before `p = new();` causes a fatal runtime error because `p` is `null`.

---

## 2. Handle Assignment vs. Shallow Copy vs. Deep Copy

| Feature | Handle Assignment | Shallow Copy | Deep Copy |
| :--- | :--- | :--- | :--- |
| **Syntax** | `h2 = h1;` | `h2 = new h1;` | `h2 = h1.copy();` (custom) |
| **Creates new outer object?** | No (copies address only) | Yes | Yes |
| **Creates new nested objects?** | No | **No** (handle is shared!) | Yes |
| **Calls `function new()`?** | No | **No** | Yes (inside custom `copy()`) |
| **Modifying `h2.int_var` affects `h1`?** | **Yes** | No | No |
| **Modifying `h2.sub_obj.x` affects `h1`?** | **Yes** | **Yes** | No |

---

## 3. Handle Assignment (`h2 = h1;`)

Copies only the **memory address (handle)**. Both `h1` and `h2` point to the **exact same object**.

```systemverilog
Packet p1, p2;
p1 = new(10);
p2 = p1;       // Both point to the same object
p2.data = 20;  // Changes BOTH p1.data and p2.data to 20
```

---

## 4. Shallow Copy (`h2 = new h1;`)

Uses SystemVerilog's built-in `new h1` syntax to allocate a **new outer object** and copy all properties.

* **Primitives (`int`, `bit`, `logic`, `string`):** Copied **by value** (independent).
* **Nested class handles (`Header hdr;`):** Copied **by handle** (shared between original and copy!).
* **Constructor rule:** `new h1` does **not** execute `function new()`.

### The Shallow Copy "Gotcha"

If `Packet` contains a nested `Header hdr;` object:

```systemverilog
p2 = new p1;      // Shallow copy
p2.data = 999;    // Safe: p1.data is unchanged
p2.hdr.id = 99;   // BUG! Both p1.hdr.id AND p2.hdr.id become 99
```

---

## 5. Deep Copy (Custom `copy()` Method)

SystemVerilog has **no built-in deep copy operator**. You must write a custom `copy()` method that explicitly allocates new instances of all nested class objects.

### Complete Reference Example (Real-World Verification Pattern)

```systemverilog
module tb_pkt;

  class Header;
    int id;

    function Header copy();
      Header h = new();
      h.id = this.id;
      return h;
    endfunction
  endclass

  class Packet;
    int    data;
    Header hdr; // Nested class handle

    // Always allocate nested objects in the constructor
    function new();
      hdr = new();
    endfunction

    // Deep copy method
    function Packet copy();
      Packet p = new();
      p.data = this.data;
      p.hdr  = this.hdr.copy(); // Reuse Header's copy() method
      return p;
    endfunction
  endclass

  initial begin
    Packet drv_pkt, sb_pkt;

    drv_pkt        = new();
    drv_pkt.data   = 100;
    drv_pkt.hdr.id = 1;

    sb_pkt = drv_pkt.copy(); // Deep copy

    // Simulate Driver error injection
    drv_pkt.data   = 999;
    drv_pkt.hdr.id = 99;

    // Scoreboard expected packet remains completely untouched!
    $display("drv_pkt -> data = %0d, hdr.id = %0d", drv_pkt.data, drv_pkt.hdr.id);
    $display("sb_pkt  -> data = %0d, hdr.id = %0d", sb_pkt.data,  sb_pkt.hdr.id);
  end

endmodule
```

**Expected Output:**

```text
drv_pkt -> data = 999, hdr.id = 99
sb_pkt  -> data = 100, hdr.id = 1
```

---

## 6. Important Coding Points to Remember

1. **No return type on `new()`:** Writing `function void new();` is a syntax error.
2. **Initialize nested handles in `new()`:** Forgetting `hdr = new();` inside `Packet::new()` causes a null pointer crash when accessing `p.hdr.id`.
3. **Declare variables at the top of blocks:** Inside `initial begin ... end`, declare all handles before executable statements.
4. **Use `%0d` instead of `%d`:** `%0d` prints integers without extra leading whitespace.
5. **Reuse nested `.copy()` methods:** Inside `Packet::copy()`, write `p.hdr = this.hdr.copy();` rather than manually copying each field inside `Header`. That keeps your code maintainable if `Header` grows later.
6. **`this` restriction:** You can only use `this` inside non-static class methods.

---

## 7. Top Interview Questions & Answers

### Q1: What is the difference between a class, a handle, and an object?

* **Class:** The blueprint defining properties and methods.
* **Handle:** A pointer-like variable that holds the address of an object (defaults to `null`).
* **Object:** The actual memory instance created by calling `new()`.

### Q2: Does `h2 = new h1;` call the class constructor `function new()`?

**No.** Shallow copy allocates memory and copies properties directly, bypassing any custom `function new()` logic.

### Q3: What happens if you use shallow copy on a class that contains another class handle?

The outer object is duplicated and its primitive fields (`int`, `logic`, etc.) are independent, **but the nested class handle is copied by reference**. Both the original and the copy point to the same nested object, so modifying it through one handle mutates the other.

### Q4: How do you implement a deep copy in SystemVerilog?

Since there is no built-in deep copy keyword, you write a custom `copy()` method inside each class. The outer class's `copy()` creates a new outer object, copies primitive values, and calls `.copy()` (or `new()`) on every nested class handle.

### Q5: Why do we need deep copy in verification testbenches?

When a single transaction/packet is sent to multiple components (e.g., a **Driver** and a **Scoreboard**), a deep copy ensures that if the Driver modifies or injects errors into the packet (including nested header/payload objects), the Scoreboard's expected reference copy is not silently corrupted.

### Q6: What is the difference between `this.a = a;` and `a = a;` inside a constructor?

If a constructor has an argument named `a` and the class has a property named `a`, writing `a = a;` only assigns the local argument to itself, leaving the class property unchanged (`0`). Writing `this.a = a;` explicitly assigns the argument to the class property.