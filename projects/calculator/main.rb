require_relative "get_input"
require_relative "validate"
require_relative "math"

def print_message
  puts "Welcome to Calculator....."
  puts "Select what would you like to do"
  puts "1. Addition"
  puts "2. Subtraction"
  puts "3. Multiplication"
  puts "4. Division"
  puts "Q. Quit"
end

def quit(command)
  if command == "q"
    puts "Goodbye.."
    return true
  end
end

def calucalte(first, second, command)
  if command == "1"
    add(first, second)
  elsif command == "2"
    subtract(first, second)
  elsif command == "3"
    multiply(first, second)
  elsif command == "4"
    divide(first, second)
  end
end

def calculator_loop
  while true
    print_message
    command = get_user_input

    if invalid_command(command)
      next
    end

    if quit(command)
      break
    end

    first_number, second_number = get_user_numbers
    calucalte(first_number, second_number, command)
  end
end

def main
  calculator_loop
end

main