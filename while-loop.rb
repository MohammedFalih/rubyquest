# i = 0
# while i < 10
#   puts "i is #{i}"
#   i += 1
# end

# puts "type no if you want to stop.."
# print "shall i stop? "
# while gets.chomp != "yes"
#   print "shall i stop? "
# end

# puts "Press q to quit"
# print "what is you fav color? "
# user_input = gets.chomp

# while user_input.downcase != "q"
#   puts "you typed #{user_input}"
#   puts "press q to quit"
#   print "what is you fav color? "
#   user_input = gets.chomp
# end

# counter = 0
# while true
#   counter = counter + 1
#   puts counter
#   break
# end


# upto and downto loops

5.upto(10) {|counter| print "#{counter} "}
10.downto(2) {|counter| puts "#{counter}"}