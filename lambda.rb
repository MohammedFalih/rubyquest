puts "lambda and its comparison with proc\n"
my_lambda = ->(x) { x * 5 }
puts my_lambda.call(5)
lambdaa = lambda { |x| puts x }
puts lambdaa.(5)

puts "\n passing addition arguments to lambda and proc"

lambda2 = ->(n) { n * 2 }
# puts lambda2.(5,4) ---> throws error
puts lambda2.(4)
my_proc = Proc.new { |n| n * 5 }
puts my_proc.(2, 3)

puts "\n return behaviour of lambda and proc: \n"

def method_lambda
  puts "this is lambda method"
  this_lambda = -> { return "Returned from lambda" }
  text = this_lambda.call
  puts text
  return "method continues after lambda"
end

def method_proc
  puts "\nthis is proc method and returns none after proc returns"
  this_proc = Proc.new { return "Returned from proc" }
  text = this_proc.()
  puts text
  return "method doest not continues after proc"
end

puts method_lambda
puts method_proc


puts "\nLambda----"

my_name = -> (name) {puts "Hello #{name}"}
my_name.call('falih')

my_age = lambda {|age| puts "I am #{age}yo."}
my_age.call(21)

puts "\nThe other ways to call the lambda----"
name = -> (name) {puts "My name is #{name}"}

name.call('Mohammed Falih')
name.("Mohammed Falih")
name['Mohammed Falih']
name.=== 'Mohammed Falih'

puts "\n\nProc in ruby"

a_proc = Proc.new {puts "this is a proc"}
a_proc.call

# or you can just use 'proc'

b_proc = proc {puts 'this is b proc'}
b_proc.call

# Arguments are declared inside pipes ||

new_proc = Proc.new { |name, age| puts "My name is #{name} and age is #{age}..."}
new_proc.('Mohammed', 21)