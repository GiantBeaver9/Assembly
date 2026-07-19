#Bubble sort in x86 assembly

- Implemented bubble sort using nested loops
Used Array Memory addressing
Used Conditional loops 
Compared values and swapped inside of a predefined array inside  of a register, slicing pieces of binary and forming a real array

- Runs an outer loop that compares the index
if index is the same as array length - 1, we cut it there, otherwise we overflow
into garbage that would be potential other values, avoiding errors

Inner loop rewrites values if needed, otherwise no change and we increment

Upon hitting the value of arraylength -1, we decrement, since the highest value is at the end. 


This continues until sorting is complete and we are done

Run with GDB to verify