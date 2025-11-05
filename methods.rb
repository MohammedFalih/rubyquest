# methods in ruby

def method
  puts "first method"
end

method

def add(num1, num2)
  num1 + num2 # if there is no puts than its a returning function
end

value = add(2, 33)
puts "addition: #{value}"

def greet(name)
  "Hello, " + name + "!"
end

puts greet("Falih")

def even_odd(number)
  unless number.is_a? Numeric
    return "a number was not entered."
  end

  if number % 2 == 0
    "that is an even number"
  else
    "that is an odd number"
  end
end

puts even_odd(5)

# difference between puts and return
# puts - prints whatever the argument you pass it to the console
# return - final output of the method that you can use in other places

def puts_square(number)
  puts number * number
end

def return_square(number)
  number * number
end

puts_square(5)
puts return_square(67)

x = return_square(5)
y = 7
sum = x + y
puts "the sum of #{x} and #{y} is #{sum}."

# chaining methods

phrase = ["engineer", "software", "a", "be", "to", "want", "i"]
print "chaining methods: "
puts phrase.reverse.join(" ").capitalize

# predicate methods
# will return value in boolean - true or false

puts "predicate methods---"
puts 3.even?
puts 7.odd?
puts 6.even?
puts 8.odd?
puts 12.between?(15, 19)
puts 23.between?(20, 25)

#  bang methods

whisper = "HELLO EVERYBODY. WELCOME TO THE SHOW"
puts whisper.downcase # this does not change the original value
puts whisper
# but this will change the original value
# whisper.downcase! is equivalent to whisper = whisper.downcase
puts whisper.downcase! 
puts whisper