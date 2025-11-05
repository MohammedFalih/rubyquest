puts "do end block and braces block"
5.times do
  puts "this is do end block"
end

3.times { puts "this is {} block." }

puts "\nwith arguments: "
2.times do |index|
  puts "count = #{index}"
end

3.times { |index| puts "{} count = #{index}" }

#     MORE ABOUT BLOCKS------

#  YIELD--

def logger
  yield
end

logger { puts "This is from the block" }

logger do
  p [1, 2, 3]
end

def double_vision
  yield
  yield
end

double_vision { puts "How many fingers am I holding up?" }

#     YIELD WITH ARGUMENTS------
puts "\n"
puts "--yield with arguments--"

def language
  yield("Ruby")
  yield("Rails")
end

language { |lang| puts "I love #{lang}" }

puts "\nTransaction statement\n"
@transcation = [121, -14, 15, 60, -43, 58, 33]

def transcation_statement
  @transcation.each do |transcation|
    yield transcation
  end
end

transcation_statement do |transcation|
  p "%0.2f" % transcation
end

transcation_statement do |transaction|
  p "Amount: #{transaction}"
end

puts "\nStore in Array\n"

@statement = [10, -15, 25, 30, -24, -70, 999]

def mini_statement
  formatted_transactions = []
  @statement.each do |statement|
    formatted_transactions << yield(statement)
  end

  p formatted_transactions
end

mini_statement do |statement|
  formatted = "%0.2f" % statement
  "Balance: #{formatted}"
end

puts "\nNo arguments is assigned as nil\n"

def say_something
  yield
  yield("falih")
end

say_something do |word|
  puts "And then i said #{word}"
end

# If you have two parameters but pass 3 arguments, then the last one is not assigned to a parameter and you can’t reference it in the block.
puts "\nThird parameter is no assigned"

def mad_libs
  yield("cool", "beans", "burrito")
end

mad_libs do |first, second|
  puts "I said #{first} and #{second}"
end

puts "\nWorking with hashed\n"

def awesome_method
  hash = { a: "apple", b: "banana", c: "citrus" }

  hash.each do |key, value|
    yield key, value
  end
end

awesome_method { |key, value| puts "key is #{key} and value is #{value}.."}

#  What happens if you call yield, but the calling method doesn’t include a block? We’ll cover that in the next section.

def simple_method
  yield 
end

# simple_method   --throws an error

def maybe_block
  if block_given?
    puts 'block area'
  end
  puts 'executed regardless'
end

maybe_block
maybe_block {}
