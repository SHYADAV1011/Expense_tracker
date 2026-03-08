# Sales Record Management System

A console-based Sales Record Management System written in C, using hashing for fast storage and retrieval of sales records.

Built to practice systems-level programming — the goal was to implement real data structure logic from scratch without relying on libraries. Hashing made sense here because sales lookup by record ID needs to be O(1) on average.

---

## What it does

- **Add** new sales records (product name, quantity, price, date)
- **Search** records by unique sale ID using a hash function
- **Delete** entries from the hash table with proper collision handling
- **Display** all current records in a formatted table
- **Collision resolution** via chaining (linked lists at each bucket)

---

## How the hashing works

Each sale is assigned a unique integer ID. The hash function maps this ID to a bucket index:

```
index = saleID % TABLE_SIZE
```

Collisions are handled by chaining — each bucket holds a linked list of records that map to the same index. This keeps operations fast even as the table fills up.

---

## Project Structure

```
SalesRecordSystem/
├── src/
│   ├── main.c          # Entry point, menu loop
│   ├── hash_table.c    # Core hash table operations
│   └── sales.c         # Sales record logic
├── include/
│   ├── hash_table.h
│   └── sales.h
├── Makefile
└── README.md
```

---

## Build & Run

**Requirements:** GCC (any version), terminal

```bash
# Clone
git clone https://github.com/yourusername/SalesRecordSystem.git
cd SalesRecordSystem

# Build
make

# Run
./sales_system
```

Or compile manually:
```bash
gcc src/main.c src/hash_table.c src/sales.c -o sales_system
./sales_system
```

---

## Sample Output

```
============================
 SALES RECORD MANAGEMENT
============================
1. Add Record
2. Search Record
3. Delete Record
4. Display All Records
5. Exit
Enter choice: 1

Enter Sale ID   : 1021
Enter Product   : Laptop
Enter Quantity  : 3
Enter Price (Rs): 45000
Enter Date      : 12/04/2025

Record added successfully!

Enter choice: 2

Enter Sale ID to search: 1021

Sale ID  : 1021
Product  : Laptop
Quantity : 3
Price    : Rs. 45000.00
Date     : 12/04/2025
```

---

## What I learned

- Implementing hash tables from scratch in C with manual memory management
- Handling collisions cleanly using linked list chaining
- Writing modular C code with proper header files and separation of concerns
- Input validation and error handling in systems programming

---

## License

MIT
