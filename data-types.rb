puts "Hello"

# integer
puts 1 + 1
puts 2 - 1
puts 2 * 2
puts 6 / 2
puts 10 ** 3
puts 2 ** 3
puts 8 % 2
puts 8 % 3
puts 10 % 3.5
puts 17 / 5
puts 17 / 5.0
puts 13.to_f
puts 13.0.to_i

# float to integer
num = 13.23
puts num
puts num.to_i

# integer to float
nums = 15
puts nums.to_f

puts 6.even?
puts num = 7
puts num.even?

# string
puts "Mohammed Falih"
puts "Mohammed Falih"

# different way to concatenate string

puts "Hi guys. " + "This is Mohammed " + "Falih"  # with + plus operator
puts "I am " << "20 " << "years old." # with << = shovel operator
puts "I am ".concat("from ").concat("Cumbum.") # with concat method

# Substrings

name = "Mohammed"
puts name
puts name[0]
puts name[0..4]
puts name[0, 2]
puts name[-1]
puts name[-4]

# Escape characters

escape = "escape\scharacters \t tab \n newline \b out \r example \n \'Single\' \"Double\""
puts escape

puts "Hello \n\nHello"

# interpolation

age = 21
puts "I am #{age} years old"

# common string methods

puts "falih".capitalize
puts "falih".upcase
puts "MOhamMeD".downcase

puts "Mohammed".include?("f")
puts "Mohammed".include?("oh")

puts "mohammed".empty?
puts "".empty?

puts "falih".length
puts "falih".reverse

puts "Mohammed Falih".split
puts "helloworld".split("")

puts "   Mohammed Falih      ".strip

puts "he77o".sub("7", "l")
puts "he77o".gsub("7", "l")
puts "hello".insert(-1, " falih")
puts "ruby".delete("b")
puts "rails".prepend("ruby-on-")

# to string

puts 5.to_s
puts nil.to_s #output is empty

# symbols - only once stored in the memory but the string stores so many times
puts :my_symbol

# string vs symbol
puts "string" == "string"
puts :symbol == :symbol

puts "string".object_id == "string".object_id
puts :symbol.object_id == :symbol.object_id

first_name = "Mohammed"
last_name = "Falih"
puts "My name is " + first_name + " " + last_name
puts first_name + "\s" + last_name

x = 19
y = 12
z = x + y
puts x + y
puts "x + y = " + (x + y).to_s
puts "x + y = " + z.to_s

# boolean types
above_18 = true
below_18 = true

if above_18 then puts "eligible to vote" end
if below_18 then puts "not eligible to vote" end

dob = 2003

if dob<2005 
    puts "18+"
else 
    puts "restricted"
end