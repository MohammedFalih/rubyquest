# # case statement vs pattern matching syntax
# #   BASICS

# grade = "C"

# case grade
# when "A" then puts "Amazing effort"
# when "B" then puts "Good work"
# when "C" then puts "Well done"
# when "D" then puts "Room for improvement"
# else puts "See me"
# end

# # pattern matching syntax
# # there is no difference between using either in or when
# grade = "A"
# case grade
# in "A" then puts "Amazing effort"
# in "B" then puts "Good work"
# in "C" then puts "Congrats"
# in "D" then puts "Improvement"
# else puts "See me"
# end

# #       SECOND FORMAT--------The second format is a one line syntax using the trusty hash rocket that will be familiar to you from hashes.

# login = { username: "hornby", password: "iliketrains" }
#  login => { username: username }

# puts "Logged in with username #{username}"

# # object pattern match
# input = 3
# case input
# in String then puts 'input was of type string'
# in Integer then puts 'input was of type integer'
# end

# # VARIABLE PATTERN
# # basic format

# age = 21
# case age
# in b
#     puts  b
# end

# # examaple 2
# a = 5
# case 1
# in a
#     puts a
# end

# name = 'falih'
# case name
# in a
#     puts 'hello falih'
# in 'strange'
#     puts 'hello stranger'
# end

# a = 5

# case 1
# in ^a
#    puts :match
# else
#     puts :no_match
# end

# case 5
# in ^a
#     puts 'true'
# end

# #       AS MATCH

# case 3
# in 3 => a
#     puts a
# end

# case 6
# in 6 => a
#     puts a
# end

# #       ALTERNATIVE PATTERN MATCH
# # The alternative pattern allows you to check if multiple options match the input.

# case 2
# in 0 | 1 | 2
#     puts :match  #Ruby automatically converts the symbol to its string representation before printing it.
# end

# a = 9
# num = 90
# case 90
# in ^num | ^a
#     puts :true
# end

# #       GUARD CONDITIONS

# num = 5

# case 1
# in 1 if num == 1
#     puts :match_guard_conditions
# else
#     puts :no_match_guard_condition
# end

# case 2
# in 2 if num == 5
#     puts :match
# else
#     puts :no_match
# end

# value = true
# case 0
# in 0 if value
#     puts :guard_condition_matched
# end

# #       ARRAY PATTERN MATCH
# # Matching against arrays can be done in a few different ways. At its most basic, you can match against the exact elements in the array.

arr = [2, 3]
# case arr
# in [2,2]
#     puts :no_match
# in [2,3]
#     puts :array_match
# end

# case arr
# in [Integer, String]
#     puts :different_data_types
# in [String, String]
#     puts :string_nomatch
# in [Integer, Integer]
#     puts :Integer_match
# end

# # An error! Ruby appears to only match against arrays with the same number of elements.
# case arr
# in [Integer]
#     puts :no_match
# end

# #  to match against only part of an array? Use the trusty splat *.
# # You can place the splat anywhere in an array to match against multiple entries.

arr_2 = ["mohammed", "falih", "m", 4, 33]
# case arr_2
# in [String, String, *]
#   puts :splat_match
# end

# arr_3 = [:hey, :hello, :goodmorning]
# case arr_3
# in [*, Symbol]
#     puts :symbol_with_splat_match
# end

# # Here we are checking only the first and last two elements are Integers. You can also mix and match between checking actual values and types.

# case arr_2
# in ['mohammed', *, Integer]
#     puts :check_first_last_element
# end

# # If you want to scoop up the values of the array matched against the splat, you can use the variable pattern.

# arr_4 = [1,2,55,43,56,432,56]
# case arr_4
# in [1, *tail]
#     p tail
# end

# # If you don’t care about some values in the array and are happy to match against any value for that index you can use _.
# arr_5 = [1,2,55,43]
# case arr_5
# in [_,_,55,43]
#     puts :match
# end

# # Let’s say you want to match against an array of two numbers, but only if they aren’t the same number. You can use a guard clause.

# case arr
# in [a, b] unless a == b
#     puts :match_unless_ab
# end

# # You can even match against nested arrays.

# arr_n = [1, 2, [3, 4]]

# case arr_n
# in [_, _, [3, 4]]
#   puts :nested_array_match
# end

# # You can incorporate the variable pattern to bind matching values to variables to use later.

# arr_6 = [1,2,3,4,5]
# case arr_6
# in [1,2,3,a,b]
#    print "a and b are #{a} and #{b}\n"
# end

# # you have a nested array and you want to match against both the nested array and some individual parts of it. This is where the as pattern can be used.

# case [1,2,3, ['falih', 'ruby']]
# in [1,2,a, ['falih', 'ruby'] => arr]
#     puts '---'
#     puts a
#     p arr
# end

# case [1,2,4,5]
# in arr_6
#     puts :match
# end
# p arr_6

# # last point to note is that when matching an array the [] are optional on the outer array.

# array = [1,2,3,4]
# case array
# in 1,2,3,4
#     puts :match
# end
