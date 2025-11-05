require_relative "linked_list"

class HashMap
  attr_accessor :buckets

  def initialize
    @buckets = Array.new(16) { LinkedList.new }
  end

  def hash(string)
    hash_code = 0
    prime_number = 31

    string.each_char { |char| hash_code = prime_number * hash_code + char.ord }

    hash_code
  end

  def set(key, value)
    index = hash(key) % 16
    @buckets[index].append(key, value)
  end

  def capacity
    @buckets.length
  end

  def length
    count = 0
    @buckets.each do |list|
      current_node = list.head
      while current_node
        count += 1
        current_node = current_node.next_node
      end
    end
    count
  end

  def get(key)
    index = hash(key) % 16

    if @buckets[index].head.nil?
      return nil
    else
      node = @buckets[index].head
      while true
        if node.key == key
          return node.data
        elsif node.next_node
          node = node.next_node
          next
        else
          break
        end
      end
    end
    nil
  end

  def clear
    @buckets = Array.new(16) { LinkedList.new }
  end

  def remove(key)
    index = hash(key) % 16
    if @buckets[index].head.nil?
      puts "This key does not exist"
    else
      @buckets[index].remove(key)
    end
  end

  def entries
    all_entries = []
    @buckets.each do |list|
      if !list.head.nil?
        current_node = list.head
        while current_node
          all_entries << [current_node.key, current_node.data]
          current_node = current_node.next_node
        end
      end
    end
    all_entries
  end
end
