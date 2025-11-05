a = [1, 2, 3, 4]
p a.find { |n| n == 2 }
p a.find { |n| n == 10 }

# with customer enumerables---
puts "\nCustom Enumerables\n"

module Enumerable
  def my_find
    self.each do |elem|
      return elem if yield(elem)
    end

    nil
  end
end

c = [1, 2, 4, 3, 5]
d = c.my_find do |n|
  n == 2
end

p d

module Enumerable
  def my_select
    result = []
    self.each do |elem|
      result << elem if yield(elem)
    end
    result
  end
end

arr = [1, 52, 55, 67, 32, 88, 56]
div_by_2 = arr.my_select { |n| n % 2 == 0 }
p div_by_2
