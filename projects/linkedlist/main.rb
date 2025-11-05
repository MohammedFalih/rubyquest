require_relative "lib/node"
require_relative "lib/linked_list"

li = LinkedList.new
li.append(10)
li.append(20)
li.prepend(3)
li.to_s
puts li.size
puts li.at(1)
puts li.contains?(20)