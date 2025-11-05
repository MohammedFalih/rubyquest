require_relative "node"

class LinkedList
  attr_accessor :head

  def initialize
    @head = nil
  end

  def append(key, value)
    node = Node.new(key, value)
    if @head.nil?
      @head = node
    else
      current_node = @head
      while current_node.next_node
        current_node = current_node.next_node
      end
      current_node.next_node = node
    end
  end

  def remove(key)
    return if @head.nil?

    if @head.key == key
      @head = @head.next_node
      return
    end

    current_node = @head
    prev_node = nil

    while current_node && current_node.key != key
      prev_node = current_node
      current_node = current_node.next_node
    end

    return if current_node.nil?

    prev_node.next_node = current_node.next_node
  end
end
