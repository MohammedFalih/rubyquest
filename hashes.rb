# hashes

my_hash = {
    "random word" => "mistake",
    "birth date" => 15,
    "an array" => [1,2,3],
    "empty hash" => {}
}
puts "my_hash: #{my_hash}"

empty_hash = Hash.new
puts "empty hash:  #{empty_hash}"



puts "accessing hashed----"

details_hash = {
    "Mohammed Falih" => 'name',
    21 => 'age',
    'M' => 'initial'
}

puts "details hash: #{details_hash}"
puts details_hash[21]
puts details_hash['Mohammed Falih']
puts details_hash['number'] # return nill if there is no exisiting key

# puts details_hash.fetch('number') # but fetch will gives a warning that there is no key 
puts details_hash.fetch('number', 12345) 



# adding and changing data

details_hash['Mohammed Falih'] = "first_name"
details_hash['M'] = 'last_name'
puts "after changing the data: #{details_hash}"



# removing data from hash
 
my_hash.delete('birth date')
puts "delete from a hash: #{my_hash}"



# hash methods 

puts "keys method: #{details_hash.keys}"
puts "value method: #{details_hash.values}"


hash1 = { 'a' => 1, 'b' => 2, 'c' => 3 }
hash2 = { 'c' => 4, 'd' => 5, 'e' => 6 }
print 'merged hash: '
puts hash1.merge(hash2) # 2 hash will over write the first merge if there is same key

# symbols as hashkeys

american_cars = {
    :chevy => "corvette",
    :ford => "mustang",
    :dodge => "charger"
}

japanese_cars = {
    honda: "accord",
    toyota: "corolla",
    nissan: "altima"
}

puts american_cars
puts japanese_cars
print "Merged rocket syntax and symbols syntax: "
merged_hash = american_cars.merge(japanese_cars)
puts merged_hash

puts merged_hash[:chevy]
puts merged_hash[:honda]

