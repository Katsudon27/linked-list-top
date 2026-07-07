class Node
  attr_accessor :value, :next_node

  def initialize(value=nil, next_node=nil)
    @value = value
    @next_node = next_node
  end
end

class LinkedList
  attr_reader :head

  def initialize
    @head = nil
  end

  def append(value)
    if head == nil
      prepend(value)
    else
      self.tail.next_node = Node.new(value)
    end
  end

  def prepend(value)
    @head = Node.new(value, @head)
  end

  def size
    #Iterates through each node and return the total count
    count = 0
    tmp_node = @head
    while(tmp_node != nil)
      count += 1
      tmp_node = tmp_node.next_node
    end
    count
  end

  def tail
    if @head != nil
      tmp_node = @head
      while(tmp_node.next_node != nil)
        tmp_node = tmp_node.next_node
      end
    else
      tmp_node = nil
    end
    tmp_node
  end

  def at(index)
    if index < self.size
      count = 0
      tmp_node = @head
      while count != index
        tmp_node = tmp_node.next_node
        count += 1
      end
      tmp_node.value
    else
      nil
    end
  end

  def pop
    if @head != nil
      tmp_node = @head
      @head = @head.next_node
      tmp_node.value
    else
      @head
    end
  end

  def contains?(value)
    if @head != nil
      tmp_node = @head
      while(tmp_node != nil)
        if tmp_node.value == value
          return true
        end
        tmp_node = tmp_node.next_node
      end
      false
    else
      false
    end
  end

  def index(value)
    if @head != nil
      tmp_node = @head
      index = 0
      while(tmp_node != nil)
        if tmp_node.value == value
          return index
        end
        tmp_node = tmp_node.next_node
        index += 1
      end
      nil
    else
      nil
    end
  end

  def to_s
    if @head != nil
      tmp_node = @head
      list_string = ""
      while(tmp_node != nil)
        list_string += "( #{tmp_node.value} ) -> "
        tmp_node = tmp_node.next_node
      end
      list_string += "nil"
    else
      ""
    end
  end

  def insert_at(index, *values)
    raise IndexError if index < 0 || index >= self.size

    tmp_node = @head
    values.each do |value|
      if index == 0
        prepend(value)
        next
      else
        tmp_index = index - 1
        count = 0
        while count != tmp_index
          tmp_node = tmp_node.next_node
          count += 1
        end
        tmp_node.next_node = Node.new(value, tmp_node.next_node)
      end
    end
  end

  def remove_at(index)
    raise IndexError if index < 0 || index >= self.size

    if index == 0
      @head = @head.next_node
    else
      previous_node = @head
      current_node = @head.next_node
      count = 0
      while count != index - 1
        previous_node = current_node
        current_node = current_node.next_node
        count += 1
      end
      previous_node.next_node = current_node.next_node
    end
  end
end
