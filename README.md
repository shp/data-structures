<div align="center">
# data structures
- Collection of data structures in different languages
- All functions accept the struct as first arg (as pointer if possible in the language)
</div>

## Languages Supported
- [Lua](https://github.com/shp/data-structures/tree/master/lua)
- [LuaU](https://github.com/shp/data-structures/tree/master/luau)

## Structures

### Min Binary Heap

#### Runtime
| Function    | Best     | Average  | Worst    |
|-------------|----------|----------|----------|
| insert      | O(1)     | O(log n) | O(log n) |
| getMin      | O(1)     | O(1)     | O(1)     |
| getMax      | O(n)     | O(n)     | O(n)     |
| extractMin  | O(log n) | O(log n) | O(log n) | 
| extractMax  | O(n)     | O(n)     | O(n)     |
| sort        | O(1)     | O(log n) | O(log n) |
| sortUp      | O(1)     | O(log n) | O(log n) |
| increaseKey | O(1)     | O(log n) | O(log n) |
| decreaseKey | O(1)     | O(log n) | O(log n) |
| changeKey   | O(1)     | O(log n) | O(log n) |
| deleteKey   | O(1)     | O(log n) | O(log n) |


---------------------------------------------

### Max Binary Heap

#### Runtime
| Function    | Best     | Average  | Worst    |
|-------------|----------|----------|----------|
| insert      | O(1)     | O(log n) | O(log n) |
| getMin      | O(n)     | O(n)     | O(n)     |
| getMax      | O(1)     | O(1)     | O(1)     |
| extractMin  | O(n)     | O(n)     | O(n)     | 
| extractMax  | O(log n) | O(log n) | O(log n) |
| sort        | O(1)     | O(log n) | O(log n) |
| sortUp      | O(1)     | O(log n) | O(log n) |
| increaseKey | O(1)     | O(log n) | O(log n) |
| decreaseKey | O(1)     | O(log n) | O(log n) |
| changeKey   | O(1)     | O(log n) | O(log n) |
| deleteKey   | O(1)     | O(log n) | O(log n) |


---------------------------------------------
