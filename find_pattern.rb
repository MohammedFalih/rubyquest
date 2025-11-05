case [1, 2, 3]
in [*pre, 1, 2, 3, *post]
  p pre
  p post
end

case [1, 2, "a", 4, "b", "c", 7, 8, 9]
in [*pre, String => x, String => y, *post]
  p pre
  p x
  p y
  p post
end

#  we’ll consider a common use case which will hopefully show where the find pattern could be a better fit than a conventional Ruby solution.

data = [
  { name: "James", age: 50, first_language: "english", job_title: "general manager" },
  { name: "Jill", age: 32, first_language: "italian", job_title: "leet coder" },
  { name: "Helen", age: 24, first_language: "dutch", job_title: "biscuit quality control" },
  { name: "Bob", age: 64, first_language: "english", job_title: "table tennis king" },
  { name: "Betty", age: 55, first_language: "spanish", job_title: "pie maker" },
]

puts "---FIND PATTERN---"

name = "James"
age = 50
job_title = "general manager"

match = data.find do |person|
  person[:name] == name && person[:age] == age && person[:job_title] == job_title
end

p match&.fetch(:first_language)

# Now let’s see how we could have handled it using a pattern match.

name = 'Jill'
age = 32
job_title = 'leet coder'

case data
in [*, {name: ^name, age: ^age, first_language: first_language, job_title: ^job_title}, *]
else 
    first_language = nil
end
p first_language