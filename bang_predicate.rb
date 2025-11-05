city = 'Amsterdam'
name = 'Marnus Labuschagne'
age = 26

puts "\nPredicate methods: "
puts city.include?('e')
puts name.start_with?('L')
puts age.even?

puts "\n\nBang methods: "
city.upcase
puts city
city.upcase!  #modifies the original value
puts city

puts "\n\nCreating own predicate and bang methods"

def young?(age)
    age <=18
end
puts young?(21)

def modify!(num)
    num[0] *= 5
end

arr = [3]
puts arr
modify!(arr)
puts arr