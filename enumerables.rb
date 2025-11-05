friends = ["mohammed", "umar", "siddiq", "hafsa", "falih"]
# for loop to iterate the array

invited_list = []
for friend in friends
  if friend != "falih"
    invited_list.push(friend)
  end
end
print 'using for loop: '
print invited_list.to_s + "\n" 

# enumerable methods for easy iteration
# select
print 'using select method: '
print friends.select {|friend| friend != 'mohammed'} 
puts

# reject
print 'using reject method: '
print friends.reject {|friend| friend == 'umar'}
puts

# each
print "using each method: \n"
friends.each {|friend| puts 'hello,' + friend}

puts 'each method'
my_num = [1,2,3]
my_num.each do |num|
  num *= 2
  puts "the new number is #{num}"
end

# each method with hash
# key and value

my_hash = { 'one' => 1, 'two' => 2}
my_hash.each {|key, value| puts "#{key} is #{value}"}

# in pairs
my_hash.each {|pair| puts "the pair is #{pair}"}

# upcase return a new array so need to store in a variable
print 'upcase list: '
print friends.map {|friend| friend.upcase}
puts

# upcase with each method
friend_list = []
friends.each {|friend| friend_list.push(friend)}
print "friend list: #{friend_list}"
puts

# each with index
fruits = ['apple', 'banana','citrus','dragon fruit', 'fig']
fruits.each_with_index {|fruit, index| puts fruit if index.even?}

#  map and gsub
my_order = ['medium big mac', 'medium fries', 'medium milkshake']
my_order.map! {|item| item.gsub('medium', 'extra large')}
print 'gsub: '
print my_order
puts

salaries = [15000, 21000, 24000,18000]
salaries.map! {|salary| salary - 1500}
print 'salary: '
print salaries.to_s + "\n"

responses = { 'Sharon' => 'yes', 'Leo' => 'no', 'Leila' => 'no', 'Arun' => 'yes' }
print responses.select {|person,response| response == 'yes' }

# reduce methods 

numbers = [ 5,8,22,90 ]
sum = 0;

numbers.each {|number| sum += number}
print "\n the sum: "
print sum

# with reduce method its even simple
print "\nThe sum with reduce method: "
print numbers.reduce {|sum, number| sum + number}

# reduce method with initial value 
print "\nThe total with reduce method with initial value: "
print numbers.reduce(100) {|sum, number| sum + number}
puts

# other ways to use reduce methods
votes = ["Bob's Dirty Burger Shack", "St. Mark's Bistro", "Bob's Dirty Burger Shack"]

voting = votes.reduce(Hash.new(0)) do |result, vote|
  result[vote] += 1
  result
end
print "the voting with reduce: #{voting}"
hundreds = Hash.new(100)
print "\nHash: "
print "\nfirst: #{hundreds['first']}"
print "\nsecond: #{hundreds['second']}"
print "\nsecond: #{hundreds['second']=200}"
print "\nsecond: #{hundreds}"

# bang method
puts "\n"
print friends
# map method will returns a new array doesnt change the oringinal value
friends.map! {|friend| friend.upcase}
print "\nmap wit bang methods: #{friends}"

# with function
def inviting_friends(friends)
  friends.select {|friend| friend != 'falih'}
end

puts "friend list: #{inviting_friends(friends)}"