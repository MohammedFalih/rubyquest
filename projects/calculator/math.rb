def add(first, second)
  result = first + second
  puts result
end

def subtract(first, second)
  result = first - second
  puts result
end

def multiply(first, second)
  result = first * second
  puts result
end

def divide(first, second)
  if second == 0
    puts "You cant divide by 0"
  else
    result = first / second
  end
end