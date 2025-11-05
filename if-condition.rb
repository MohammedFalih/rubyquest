my_age = 21

if my_age > 18 
    puts 'i can drive'
else 
    puts 'i cant drive'
end

if my_age < 18 
    puts 'i can go to school'
else 
    puts 'i cannot go to school'
end

if my_age == 21
    puts 'i can vote'
else 
    puts 'i cannot vote'
end

puts '1 is less than 2' if 1<2 # one line code for if else 
attack_by_land = true
attack_by_water = true

if attack_by_land == true 
    puts 'release the horse'
elsif attack_by_water ==true
    puts 'release the sharks'
else 
    puts 'release both'
end

# to check both the value and the type

puts 5.equal?(5)
puts 6.equal?(7)
puts 6.equal?('6')

a = 23
b = '23'
c = 23

puts a.equal?(b)
puts a.equal?(c)

# spaceship
puts "--------spaceship operator-------"

puts 1 <=> 2
puts 2 <=> 2
puts 2 <=> 1

# other way to write if else

print 'where are you from? '
nationality = gets.chomp

if nationality == 'india' 
    respone = 'your are indian'
elsif nationality == 'uae'
    respone = 'you are emirati'
elsif nationality == 'america'
    respone = 'you are american'
else
    respone = 'invalid input'
end
puts respone