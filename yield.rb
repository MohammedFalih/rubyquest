def print_yield 
    puts "\nintroducing yield in ruby"
    yield if block_given?
    puts "this is what yield is...."
end

print_yield do 
    puts 'I am yield block in print_yield function'
end
print_yield do
    puts 'using block_given? to check and give the result.. avoids error'
end

puts "\n yield with arguments passed"
def example(name)
    puts "this is #{name}."
    yield("jacks")
    puts "this is camaron"
    yield(name)
    puts "i am maxwell"
end

example('falih') { |name| puts "My name is #{name}" }
puts "\n\n"
example('mohammed') do |name|
    puts "This is #{name}"
end
