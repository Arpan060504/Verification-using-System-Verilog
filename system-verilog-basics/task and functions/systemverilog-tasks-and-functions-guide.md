# SystemVerilog Tasks and Functions: Complete Revision & Interview Guide

In SystemVerilog, **tasks** and **functions** are subroutines used to organize code, avoid repetition, and make both RTL designs and verification testbenches modular and readable.

---

## 1. Core Differences: Task vs. Function

| Feature | Function | Task |
| :--- | :--- | :--- |
| **Simulation Time** | **Zero time** (executes instantaneously). | **Can consume time** (can contain delays `#`, `@`, `wait`). |
| **Timing Controls** | **Not allowed** (`#`, `@`, `wait` cause compile errors). | **Allowed** (`#10`, `@(posedge clk)`, `wait(done)`). |
| **Return Value** | Returns a **single value** (or `void` if nothing is returned). | **Does not return a value** (use `output` / `inout` / `ref` arguments instead). |
| **Calling a Task** | **Cannot** call a task directly (unless inside `fork ... join_none`). | **Can** call both tasks and functions. |
| **Calling a Function** | Can call other functions. | Can call both tasks and functions. |
| **Typical Use Case** | Math calculations, checksums, helper logic, synthesizable combinational logic. | Driving bus protocols (AXI/APB), wait loops, testbench sequences, reset generation. |

---

## 2. Syntax & Basic Examples

### Function Example

Functions can return a value directly using `return` (or by assigning to the function's own name). If no value needs to be returned, use `void`.

```systemverilog
// Function returning an 8-bit value
function automatic bit [7:0] calc_checksum(input bit [7:0] hdr, input bit [7:0] data);
  return hdr ^ data;
endfunction

// Void function (no return value)
function void print_pkt(input bit [7:0] hdr, input bit [7:0] data);
  $display("Header = %h | Data = %h", hdr, data);
endfunction
```

### Task Example

Tasks are used when you need to wait for clock edges or delays—for example, driving a simple bus write transaction in a testbench.

```systemverilog
task automatic write_reg(input logic [7:0] addr, input logic [7:0] data);
  @(posedge clk);
  wr_en <= 1'b1;
  waddr <= addr;
  wdata <= data;
  @(posedge clk);
  wr_en <= 1'b0;
endtask
```

---

## 3. Argument Passing & Directions

SystemVerilog supports four argument directions:

* **`input`** (default): Copied *into* the subroutine when called. Changes inside do **not** affect the caller.
* **`output`**: Copied *out* to the caller when the subroutine finishes.
* **`inout`**: Copied *in* at the start, and copied *out* at the end.
* **`ref`** *(Pass-by-Reference)*: Passes a **pointer/reference** to the original variable instead of copying it.
  * **Why use `ref`?** Very fast for large dynamic arrays, queues, or structs because no copy is made.
  * **Rule:** `ref` arguments **require** the subroutine to be declared **`automatic`**.
  * **`const ref`:** Lets you pass a large array without copying, while preventing the subroutine from accidentally modifying it.

```systemverilog
// Pass-by-reference (requires 'automatic')
function automatic void double_array(ref int arr[]);
  foreach (arr[i])
    arr[i] = arr[i] * 2;
endfunction

// Read-only pass-by-reference (fast + safe)
function automatic int sum_array(const ref int arr[]);
  int total = 0;
  foreach (arr[i])
    total += arr[i];
  return total;
endfunction
```

### Default Argument Values & Named Passing

You can give arguments default values and pass them by name (order doesn't matter):

```systemverilog
task send_pkt(input int id = 0, input int len = 4);
  $display("Sending pkt id=%0d, len=%0d", id, len);
endtask

// Calling:
send_pkt();                 // id=0, len=4
send_pkt(5);                // id=5, len=4
send_pkt(.len(16), .id(2)); // Named passing
```

---

## 4. `static` vs. `automatic` Lifetime

By default, tasks and functions declared inside a `module` or `program` are **`static`**:

* **`static` (default in modules):** All calls share the **same memory** for local variables. If two threads call the same `static` task at the same time (e.g., inside `fork ... join`), they will **overwrite each other's variables**!
* **`automatic`:** Every call gets its **own fresh copy** of local variables on the stack.
  * **Always required for:**
    1. **Recursive** functions (e.g., factorial).
    2. **Reentrant** tasks called concurrently from multiple `fork ... join` threads.
    3. Subroutines using **`ref`** arguments.

*(Note: Methods inside a SystemVerilog `class` are **`automatic` by default**.)*

```systemverilog
// Recursive function MUST be automatic
function automatic int factorial(input int n);
  if (n <= 1) return 1;
  else        return n * factorial(n - 1);
endfunction
```

---

## 5. Returning Early & Disabling Tasks

* **`return;` inside a task or `void` function:** Exits the subroutine immediately without executing the remaining lines.
* **`return expr;` inside a non-void function:** Exits immediately and returns `expr`.
* **`disable task_name;`:** Aborts an active task (legacy Verilog feature, often replaced by `disable fork` or `return` in modern SystemVerilog).

---

## 6. Important Interview Questions

1. **Can a function call a task?**

   * **No**, a function cannot call a task directly because a task may consume simulation time while a function must execute in zero time.
   * **Exception / Trick Answer:** A function *can* spawn a task inside a **`fork ... join_none`** block (since `fork ... join_none` executes in zero time and does not block the function).

2. **What happens if you pass a large dynamic array to a function without `ref`?**

   * SystemVerilog uses **pass-by-value** by default, so it makes a full copy of the entire array—slowing down simulation and wasting memory. Using `ref` (or `const ref`) avoids the copy.

3. **Why must a function or task be `automatic` when using `ref` arguments or recursion?**

   * Static storage allocates only one shared memory slot for all calls. Recursion and `ref` require separate per-call stack frames so calls don't clobber each other's state.

4. **What is the difference between `output` and `ref` arguments?**

   * An `output` argument is only updated in the caller **when the task/function returns**. A `ref` argument updates the caller's variable **immediately** as soon as it is modified inside the subroutine (very important in time-consuming tasks!).

5. **Are tasks and functions synthesizable?**

   * **Functions** are synthesizable as combinational logic if they don't use dynamic constructs, delays, or system tasks (`$display`).
   * **Tasks** are generally **non-synthesizable** if they contain timing controls (`#`, `@`, `wait`), though purely combinational tasks without timing controls can sometimes be synthesized.

6. **What is the default lifetime of a task/function inside a `module` vs. inside a `class`?**

   * Inside a **`module` / `interface` / `program`**: `static` by default.
   * Inside a **`class`**: `automatic` by default.

7. **Can a function have `output` or `inout` arguments?**

   * **Yes!** In SystemVerilog, functions are allowed to have `output`, `inout`, and `ref` arguments in addition to their return value. (In older Verilog-2001, functions could only have `input` arguments.)

---

## 7. Quick Practice Problem

Write a SystemVerilog module named `task_func_ex` that:

1. Defines an **`automatic` function** `calc_crc` that takes a dynamic array of bytes using **`const ref`** (`const ref bit [7:0] data[]`) and returns the XOR of all bytes (`bit [7:0]`).
2. Defines a **`task`** `send_packet` that takes:
   * `input bit [7:0] id`
   * `const ref bit [7:0] payload[]`
   * Calls `calc_crc(payload)` inside the task, waits `#5` time units, and prints the packet ID, payload size, and calculated CRC.
3. In `initial begin`, create a dynamic array `pkt = '{8'h12, 8'h34, 8'h56};` and call `send_packet(8'h01, pkt);`.