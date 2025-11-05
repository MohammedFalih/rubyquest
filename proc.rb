multiply_by_5 = Proc.new do |n|
  n *= 5
end
puts "multiply by 5: "
print (1..30).to_a.collect(&multiply_by_5)

mulitples_of_12 = Proc.new { |x| x % 12 == 0 }
puts "\nmultiples of 12: "
print (1..300).to_a.select(&mulitples_of_12)

is_odd = Proc.new {|num| num.odd?}
is_even = Proc.new { |num| num.even? }
nums1 = [72, 24, 45, 16, 33, 35]
nums2 = [55, 32, 66, 74, 12, 98]

even_numbers_1 = nums1.sort.select(&is_even)
even_numbers_2 = nums2.sort.select(&is_even)
odd_numbers_1 = nums1.sort.select(&is_odd)
odd_numbers_2 = nums2.sort.select(&is_odd)

puts "\n\nEven numbers in first list: #{even_numbers_1}"
puts "\nEven numbers in second list: #{even_numbers_2}"

puts "\n\nodd numbers in first list: #{odd_numbers_1}"
puts "\nodd numbers in second list: #{odd_numbers_2}"

hello = Proc.new { puts "hello dear.." }
hello.call

nums_array = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
string = nums_array.collect(&:to_s)
puts "converted to string"
print string

string_array = ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10"]
numbers_array = string_array.map(&:to_i)
puts "\nconverted to numbers: "
print numbers_array

