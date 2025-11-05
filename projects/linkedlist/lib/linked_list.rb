require_relative "node"

class LinkedList
  attr_accessor :number_of_nodes, :head, :tail

  def initialize
    @head = nil
    @tail = nil
    @number_of_nodes = 0
  end

  def append(value)
    node = Node.new(value)
    if @head.nil?
      @head = node
      @tail = node
    else
      @tail.next_node = node
      @tail = node
    end
    @number_of_nodes += 1
  end

  def prepend(value)
    node = Node.new(value)
    if @head.nil?
      @head = node
      @tail = node
    else
      node.next_node = @head
      @head = node
    end
    @number_of_nodes += 1
  end

  def size
    @number_of_nodes
  end

  def at(index)
    return nil if index >= @number_of_nodes || index < 0
    current_node = @head
    index.times { current_node = current_node.next_node }
    current_node.value
  end

  def pop
    return nil if @number_of_nodes == 0

    if @number_of_nodes == 1
      value = @head.value
      @head = nil
      @tail = nil
      @number_of_nodes -= 1
      return value
    end

    current_node = @head
    (number_of_nodes - 2).times { current_node = current_node.next_node }
    value = @tail.value
    @tail = current_node
    @tail.next_node = nil
    @number_of_nodes -= 1
    value
  end

  def contains?(value)
    current_node = @head
    while current_node
      return true if current_node.value == value
      current_node = current_node.next_node
    end
    false
  end

  def find(value)
    index = 0
    current_node = @head
    while current_node
      return index if current_node.value == value
      current_node = current_node.next_node
      index += 1
    end
    nil
  end

  def to_s
    current_node = @head
    while current_node
      print "#{current_node.value} -> "
      current_node = current_node.next_node
    end
    puts "nil"
  end
end
