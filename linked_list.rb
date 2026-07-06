class Node
  attr_accessor :value, :next_node

  def initialize(value=nil, next_node=nil)
    @value = value
    @next_node = next_node
  end
end

class LinkedList
  attr_reader :head, :tail

  def initialize
    @head = nil
    @tail = nil
  end

  def append(value)
    if head == nil
      prepend(value)
    else
      tmp_node = @head
      while(tmp_node.next_node != nil)
        tmp_node = tmp_node.next_node
      end
      tmp_node.next_node = Node.new(value)
      @tail = tmp_node.next_node
    end
  end

  def prepend(value)
    @head = Node.new(value, @head)
  end

  def size
    count = 0
    tmp_node = @head
    while(tmp_node.next_node != nil)
      count += 1
      tmp_node = tmp_node.next_node
    end
    count += 1
    count
  end
end
