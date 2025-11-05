# #----------------->  PROCS
# # A proc behaves much like a block with regards to arguments. A proc doesn’t care if you pass in fewer or more arguments than you specify. In fact, it doesn’t care if you don’t pass in any arguments at all. It will assign nil to any parameters you name but don’t pass through as arguments.

# puts "\nPROCS\n"

# # class Proc
# # A Proc object is an encapsulation of a block of code, which can be stored in a local variable, passed to a method or another Proc, and can be called. Proc is an essential concept in Ruby and a core of its functional programming features.

# def gen_times(factor)
#   Proc.new { |n| n * factor }
# end

# times2 = gen_times(5)
# p times2.call(2)

# a_proc = Proc.new { |a, b| puts "a: #{a} and b: #{b}" }
# a_proc.call("apple")

# nested_array = [[1, 4], [5, 4], [8, 8], [9, 8]]
# p nested_array.select { |a, b| a + b > 10 }

# # -------------->LAMBDA
# # A lambda, on the other hand, DOES care and will raise an error if you don’t honor the number of parameters expected.

# a_lambda = lambda { |a, b| puts "a: #{a} and b: {b}" }
# a_lambda.call('apple') #this will throw error -- wrong number of arguments

# puts "\nReturning in lambda and procs\n"

# # When you write an explicit return inside a lambda, it returns from the lambda block back to the caller.

# lambda_a = -> { return 1 }
# p lambda_a.call

# # A proc object, however, returns from the context in which it is called. If you are in the top level context (outside of a class or method), then you’ll get an error because you can’t return out of the very top level context, as there is no caller to return to.

# # When you use Proc.new { return } outside of any method, like at the top level of a script, it tries to return from the top-level context, which is not allowed. This causes an error and stops the script from executing further.

# procs_a = Proc.new { return }
# p procs_a.call

# # If you return from a proc inside a method, the method is the context in which it was called and therefore it returns from the method before any of the other code below it is executed.

# def new_method
#   puts "this is new_method method"
#   a_proc = Proc.new { return }
#   puts "This is a block line will be printed.."
#   a_proc.call
#   puts "This line will never reached.."
# end

# new_method

# puts "\nSIMILARITIES BETWEEN LAMBDA AND PROCS\N"
# # Now that we’ve covered some big differences between procs and lambdas, there are some similarities we need to cover.

# puts "\nDefault Arguments\n"
# # Both procs and lambdas support default arguments in the same way Ruby methods do:

# my_proc = Proc.new { |name = "ruby"| puts name }
# my_proc.call

# my_lambda = ->(name = "rails") { puts name }
# my_lambda.call


# puts "\nMETHOD PARAMETERS\n"
# # Both procs and lambdas can be used as arguments to a method.

# def my_method(arg)
#     arg.call
# end

# arg_lambda = -> {puts 'Lambda as a parameter'}
# arg_procs = Proc.new { puts 'Procs as a parameter'}

# my_method(arg_lambda)
# my_method(arg_procs)


# puts "\nCapturing blocks\n"
# # Ruby allows us to capture blocks in a method definition as a special argument using "&".

# # If your method names some other parameters, then the block-capturing & parameter should always go last.

# def cool_method (&my_block)
#     my_block.call
# end

# cool_method { puts "Cool"}

# # The & also works the other way. You can prepend it to a proc object and it converts it to a block, and passes the block to the method being called.

# def simple_method
#     yield
# end

# proc_new = Proc.new {puts 'New proc party.....'}
# simple_method(&proc_new)

arr = ['1','2','3','4']
arr.map!(&:to_i)
p arr