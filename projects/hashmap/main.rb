require_relative 'lib/hashmap'

my_hash_map = HashMap.new

# Set key-value pairs
my_hash_map.set("name", "John")
my_hash_map.set("age", 25)
my_hash_map.set("city", "New York")
my_hash_map.set("name", "falih")
my_hash_map.set("age", 25)
my_hash_map.set("city", "New Jersey")

# Retrieve values
puts "Name: #{my_hash_map.get("name")}"
puts "Age: #{my_hash_map.get("age")}"
puts "City: #{my_hash_map.get("city")}"

puts "All Entries: #{my_hash_map.entries}"
