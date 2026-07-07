require_relative "linked_list"

list = LinkedList.new

list.append(2)
list.prepend(1)
list.append(3)
list.append(4)
list.append(5)

puts list
puts "Size of linked list: #{list.size}"
puts "Head of linked list: #{list.head}"
puts "Tail of linked list: #{list.tail}"
puts "Value of node at index 3: #{list.at(3)}"
puts "Value of node when popped: #{list.pop}"
puts "Does the list contain 6: #{list.contains?(6)}"
puts "Index of node with value 5: #{list.index(5)}"

puts "Inserting 10 and 11 at index 1"
list.insert_at(1, 10, 11)
puts list

puts "Removing node at index 3"
list.remove_at(3)
puts list
