def lbs_to_kg(weight)
  cal_weight = weight / 2.205
  cal_weight.round(2)
end

def kg_to_lbs(weight)
  cal_weight = weight * 2.205
  cal_weight.round(2)
end

def print_lbs_to_kg(weight)
  puts "converted weight is #{lbs_to_kg(weight)} kg."
end

def print_kg_to_lbs(weight)
  puts "converted weight is #{kg_to_lbs(weight)} lbs."
end

def get_user_input
  puts "enter weight: "
  weight = gets.chomp.to_f
  puts "convert to (L)bs or (K)g?"
  unit = gets.chomp.downcase
  return weight, unit
end

def print_output(weight, unit)
  if unit == "l"
    print_kg_to_lbs(weight)
  elsif unit == "k"
    print_lbs_to_kg(weight)
  else
    puts "invalid input.."
  end
end