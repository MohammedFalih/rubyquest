def invalid_command(command)
    command_not_numbers = command != "1" && command != "2" && command != "3" && command != "4"
    command_not_valid = command_not_numbers && command != "q"
    if command_not_valid
        puts "invalid input. enter correct input"
        return true
    end
end