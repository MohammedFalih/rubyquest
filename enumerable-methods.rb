# enumerable methods
# without include method to find an element in an array
numbers = [2,5,7,8,0]
element = 2
result = false

numbers.each do |number|
    if number == element
        result = true
        break
    end
end
print "\nusing each: #{result}\n"

# using  include method
print "\nusing include: #{numbers.include?(2)}"
puts    ""
# one more example
friends = ['Sharon', 'Leo', 'Leila', 'Brian', 'Arun']
print friends.select {|friend| friend != 'Leo'}
print "\nselect method: #{friends.include?('Leo')}.\n"

# any method 
numbers = [21, 42, 303, 499, 550, 811]
result = false
numbers.each do |number|
    if number > 500
        result = true
        break
    end
end
puts "before use method: #{result}."

# using any method
print "using any method: "
print numbers.any? {|number| number<20}

# all method
fruits = ["apple", "banana", "strawberry", "pineapple"]
matches = []
result = false
# iteration 
fruits.each do |fruit|
    if fruit.length > 3
        matches.push(fruit)
    end
end
print "\nall method alternate: #{matches}.----- "
puts result = fruits.length == matches.length

# simplified with all method
print "with all method: "
print fruits.all? {|fruit| fruit.length>3}
print " and "
puts fruits.all? {|fruit| fruit.length == 0}

# none method
print "none method: "
print fruits.none? {|fruit| fruit.length>6}
print " and "
print fruits.none? {|fruit| fruit.length<10}