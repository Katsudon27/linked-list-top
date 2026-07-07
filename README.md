# linked-list-top

This is a project part of the Odin Project curriculum where the main objective is to implement a Linked List as well as operations associated with the data structure.

# Objects and Classes

1. `LinkedList` - represents the full list and contains implementations for each operation.
2. `Node` - represents a node object as part of the linked list, and contains two instance variables, `#value` and `#next_node`.

# Implemented Operations

1. `#append(value)` - adds a new node containing `value` to the end of the list.
2. `#prepend(value)` - adds a new node containing `value` to the front of the list.
3. `#size` - returns the total number of nodes in the list.
4. `#head` - returns the value of the first node in the list.
5. `#tail` - returns the value of the last node in the list. 
6. `#at(index)` - returns the value of the node at the given index.
7. `#pop` - removes the head node from the list and return its value.
8. `#contains?(value)` - returns true if the passed in value is in the list.
9. `index(value)` - returns the index of the node that contains the given value.
10. `#to_s` - returns a string representation of the list.
11. `#insert_at(index, *values)` - inserts new nodes with the given values at the given index.
12. `#remove_at(index)` - removes the node at the given index.
