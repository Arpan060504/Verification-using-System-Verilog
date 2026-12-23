# Complete Guide to Arrays in SystemVerilog

SystemVerilog dramatically expands Verilog's basic array capabilities. Understanding when to use each array type is essential for both **RTL design (synthesis)** and **verification (testbenches)**.

---

## 1. Overview of Array Types

| Array Type | Size Known At | Synthesizable? | Primary Use Case |
| :--- | :--- | :--- | :--- |
| **Packed Array** | Compile time | Yes | Vectors, buses, bit-slicing, bitwise ops |
| **Unpacked Array** | Compile time | Yes (1D/2D) | Memories (RAM/ROM), register files |
| **Dynamic Array** | Run time | No | Testbench packets, variable-size buffers |
| **Associative Array** | Run time (sparse) | No | Large sparse memories, scoreboards, lookups |
| **Queue** | Run time (grows/shrinks) | No | FIFOs, scoreboards, transaction lists |

---

## 2. Packed Arrays

A **packed array** represents a contiguous set of bits. The dimensions are declared **before** the variable name.

* **Allowed types:** Only single-bit data types (`bit`, `logic`, `reg`).
* **Behavior:** Can be treated as a single vector for arithmetic, bitwise, and comparison operations.

### Syntax & Example

```systemverilog
module packed_example;
  logic [7:0]        byte_data;       // 1D packed array (8 bits)
  logic [3:0][7:0]   word_data;       // 2D packed array (32 bits total)

  initial begin
    word_data = 32'hAABB_CCDD;

    $display("Full word : %h", word_data);       // aabbccdd
    $display("Byte 2    : %h", word_data[2]);    // bb
    $display("Bit [2][4]: %b", word_data[2][4]); // 1
  end
endmodule
```

---

## 3. Unpacked Arrays

An **unpacked array** declares its dimensions **after** the variable name. Each element is stored independently (not guaranteed to be contiguous in memory).

* **Allowed types:** Any data type (`int`, `logic`, `string`, `struct`, `enum`, etc.).
* **Use case:** Modeling memories, LUTs, and fixed-size collections.

### Syntax & Example

```systemverilog
module unpacked_example;
  int mem [4];               // 1D unpacked array of 4 ints (indices 0 to 3)
  int matrix [2][3];         // 2D unpacked array (2 rows, 3 cols)

  initial begin
    // Assignment pattern initialization
    mem = '{10, 20, 30, 40};
    matrix = '{'{1, 2, 3}, '{4, 5, 6}};

    $display("mem[2]       = %0d", mem[2]);          // 30
    $display("matrix[1][2] = %0d", matrix[1][2]);    // 6
  end
endmodule
```

### Combined Packed + Unpacked Arrays

Very common for modeling hardware memories:

```systemverilog
logic [7:0] ram [0:255]; // 256 locations, each 8 bits wide
```

---

## 4. Dynamic Arrays

A **dynamic array** is an unpacked array whose size is not known at compile time. Memory is allocated at runtime using `new[]`.

### Key Methods

* `arr = new[N];` — Allocates `N` elements (clears existing values).
* `arr = new[N](arr);` — Resizes to `N` elements **while preserving** existing values.
* `arr.size();` — Returns the current number of elements.
* `arr.delete();` — Empties the array (size becomes `0`).

### Example

```systemverilog
module dynamic_example;
  int dyn[]; // Empty dynamic array

  initial begin
    dyn = new[3];
    dyn = '{10, 20, 30};
    $display("Size: %0d, dyn = %p", dyn.size(), dyn);

    // Resize to 5 while keeping old values
    dyn = new[5](dyn);
    dyn[3] = 40;
    dyn[4] = 50;
    $display("Resized: %0d, dyn = %p", dyn.size(), dyn);

    dyn.delete();
    $display("After delete size: %0d", dyn.size());
  end
endmodule
```

---

## 5. Associative Arrays

An **associative array** allocates storage **only when an element is written**. It is indexed by a specific data type (like `int`, `string`, or even a wildcard `*`), making it ideal for huge, sparse address spaces (e.g., modeling a 64-bit address space in a testbench).

### Key Methods

* `exists(key)` — Returns `1` if the key exists, else `0`.
* `first(var)` / `last(var)` — Assigns the first/last key to `var` (returns `1` if array is non-empty).
* `next(var)` / `prev(var)` — Moves `var` to the next/previous existing key.
* `num()` / `size()` — Returns total number of stored entries.
* `delete(key)` / `delete()` — Deletes one entry or the entire array.

### Example

```systemverilog
module assoc_example;
  int score[string]; // Key: string, Value: int
  string k;

  initial begin
    score["Arpan"] = 95;
    score["Rahul"] = 88;
    score["Shan"]  = 91;

    $display("Entries: %0d", score.num());

    if (score.exists("Rahul"))
      $display("Rahul's score: %0d", score["Rahul"]);

    // Iterate over all keys
    if (score.first(k)) begin
      do begin
        $display("score[%s] = %0d", k, score[k]);
      end while (score.next(k));
    end
  end
endmodule
```

---

## 6. Queues

A **queue** is a variable-size, ordered collection that can automatically grow and shrink from either end—essentially a built-in FIFO/LIFO/linked list. Declared using `[$]`.

### Key Methods

* `push_front(val)` / `push_back(val)` — Inserts at the front/back.
* `pop_front()` / `pop_back()` — Removes and returns from the front/back.
* `insert(index, val)` — Inserts at a specific index.
* `delete(index)` / `delete()` — Removes one element or clears the queue.
* `size()` — Returns the number of elements.

*(Note: `$` inside brackets refers to the last index, e.g., `q[$]`.)*

### Example

```systemverilog
module queue_example;
  int q[$] = '{10, 20, 30};

  initial begin
    q.push_front(5);       // '{5, 10, 20, 30}
    q.push_back(40);       // '{5, 10, 20, 30, 40}
    q.insert(2, 15);       // '{5, 10, 15, 20, 30, 40}

    $display("Queue: %p (size = %0d)", q, q.size());
    $display("Pop front: %0d", q.pop_front()); // 5
    $display("Pop back : %0d", q.pop_back());  // 40
    $display("Updated  : %p", q);
  end
endmodule
```

### Bounded Queues

You can cap the maximum size of a queue:

```systemverilog
int bounded_q[$:7]; // Maximum 8 elements (indices 0 to 7)
```

---

## 7. Built-in Array Manipulation Methods

These methods work on **unpacked arrays**, **dynamic arrays**, and **queues** (using `with (item ...)` expressions):

### Locator Methods

* `find()` — Returns all elements matching a condition.
* `find_index()` — Returns indices of matching elements.
* `find_first()` / `find_last()` — Returns first/last matching element.
* `min()` / `max()` — Returns minimum/maximum element.
* `unique()` — Returns unique elements (no duplicates).

### Ordering Methods

* `reverse()` — Reverses element order in place.
* `sort()` — Sorts in ascending order.
* `rsort()` — Sorts in descending order.
* `shuffle()` — Randomizes element order.

### Reduction Methods

* `sum()`, `product()`, `and()`, `or()`, `xor()`

### Example

```systemverilog
module array_methods_example;
  int arr[] = '{5, 2, 8, 2, 10, 1};
  int res[$];

  initial begin
    res = arr.find(x) with (x > 4);
    $display("Elements > 4 : %p", res);           // '{5, 8, 10}

    res = arr.unique();
    $display("Unique       : %p", res);           // '{5, 2, 8, 10, 1}

    arr.sort();
    $display("Sorted       : %p", arr);           // '{1, 2, 2, 5, 8, 10}

    $display("Sum          : %0d", arr.sum());    // 28
    $display("Max          : %p", arr.max());     // '{10}
  end
endmodule
```

---

## 8. Quick Decision Cheat Sheet

* Need hardware bits, buses, or slicing? → **Packed Array** (`logic [7:0] a;`)
* Need a fixed-size memory or table? → **Unpacked Array** (`logic [7:0] mem [0:255];`)
* Need a variable-size array allocated once at runtime? → **Dynamic Array** (`int d[];`)
* Need a sparse lookup table or dictionary? → **Associative Array** (`int aa[string];`)
* Need a FIFO, stack, or list that grows/shrinks frequently? → **Queue** (`int q[$];`)