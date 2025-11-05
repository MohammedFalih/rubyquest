puts 'Hello, this is temperature calculator'
puts 'Is this temperature in farenheit or celcius?'
unit_of_measure = gets.chomp.downcase

if unit_of_measure != 'f' && unit_of_measure != 'c' 
    puts 'only farenheit and celsius unit of measurement is accepted'
    exit
end

puts 'enter the temperature: '
temperature = gets.chomp.to_f

if unit_of_measure == 'f'
    converted_temperature = (temperature -32) * 5/9
    converted_temperature = converted_temperature.round(2)
    puts "the temperature in celsius is #{converted_temperature}."
else
    converted_temperature = (temperature * 9.0/5.0) + 32
    converted_temperature = converted_temperature.round(2)
    puts "the temperature in farenheit is #{converted_temperature}"
end