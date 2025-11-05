# i = 0
# loop do 
#     puts "i is #{i}"
#     i += 1
#     break if i == 5
# end

# 3.times do 
#     puts 'i am fine'
# end

# 5.times do |counter|
#     puts "this is #{counter} times."
# end

# difference between (..) and (...)

# this loop includes the end point
# (8..10).each do |counter|
#     puts "counter is #{counter}."
# end
# # this loop does not include the end point
# (5...14).each do |counter|
#     puts "counter is #{counter}."
# end



# puts "until loop-----"

# puts 'do you like burger? '
# answer = gets.chomp

# until answer == 'yes' do
#     puts 'do you like burger? '
#     answer = gets.chomp
# end

# for loop

for i in 'a'..'d'
    puts "#{i}"
end

for i in 1...2
    puts "the number is #{i}"
end
puts "range loop"
for i in 1..2
    puts "the number is #{i}"
end

5.times do 
    puts 'hello world'
end