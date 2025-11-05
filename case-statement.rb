grade = 'A'

check_pass = case grade
when 'A' then puts 'excellent'
when 'B' then puts 'good'
else puts 'Fail'
end

# unless

age = 19
unless age < 18
    puts 'get a job'
end

puts 'welcome to the life of debt' unless age < 18

my_age = 21

unless my_age < 20
    puts 'find a job'
else
    puts 'be relaxed and chill'
end

# ternary operator

dob = 2000
your_age = dob == 2000 ? 'you are 24 years old' : 'less than 24'
puts your_age