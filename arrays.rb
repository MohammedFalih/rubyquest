# puts array_one.methods
# #  creating arrays
# nums_array = [1,2,3,4,5]
# str_array = ['this', 'is', 'a', 'small', 'array']
# print nums_array + str_array

# new_array = Array.new(3,2)
# print new_array

# print Array.new(2,true)

# accessing element
# array_one = ['hey', 'guys', 'how', 'are', 'you']
# # puts array_one[0]
# # puts array_one[-1]
# # puts array_one[1]
# puts "first last methods"
# puts array_one.first
# puts array_one.last
# puts array_one.first(2)
# puts array_one.last(2)

my_colors = ["red", "green", "yellow", "blue"]
print my_colors.to_s + "\n"
# puts my_colors

# # push
my_colors.push('purple')
my_colors << "maroon"
my_colors.each do |color|
    puts color
end

# #pop
# puts "pop method"
# puts my_colors.pop + " ,popped value"
# puts

# puts 'each_with_index'
# my_colors.each_with_index do |color, index|
#     puts "the index is #{index}"
#     puts "the color is #{color}"
# end

# puts
# puts 'removing from array'
# my_colors.delete_at(1)
# print my_colors

# puts "\n array with do loop"

# 4.times do |i|
#     puts "the color is #{my_colors[i]}"
# end

# puts 'unshift and shift method'
# number_array = [1,2,3,4,5]
# print number_array.unshift(0)
# print number_array.shift(4)
# print number_array.pop(2)
# print number_array

# concat method and adding arrays
# a = [1, 2, 3]
# b = [4, 5, 6]
# print a + b
# print a.concat(b).join(' - ').reverse