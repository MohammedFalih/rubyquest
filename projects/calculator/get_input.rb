def get_user_input
  command = gets.chomp.downcase
  return command
end

def get_user_numbers
  puts "Enter first number: "
  first_number = gets.chomp.to_f

  puts "Enter second number: "
  second_number = gets.chomp.to_f

  return first_number, second_number
end
