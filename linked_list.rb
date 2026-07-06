class Node
  attr_accessor @value, @next_node

  def initialize(value=nil)
    @value = value
    @next_node = nil
  end
end

class LinkedList
  attr_reader :head, :tail

  def initialize
    @head = nil
    @tail = nil
  end

  def append(value)
    tmp_node = Node.new(value)
    @tail.next_node = tmp_node
    @tail = tmp_node
  end

  def prepend(value)
    tmp_node = Node.new(value)
    tmp_node.next_node = @head
    @head = tmp_node
  end
end
