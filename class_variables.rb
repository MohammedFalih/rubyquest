# class - global variable
# $variable_name - global variable will start with '$'

class Global
  $string = "this is global variable"
end

puts $string

puts "\nclass variables: "

class Person
  @@instance_count = 0

  def initialize(name)
    @name = name
    @@instance_count += 1
  end

  def self.total_instances
    @@instance_count
  end
end

person1 = Person.new('falih')
person2 = Person.new('mohammed')
person3 = Person.new('arman')

# puts person1.total_instances ---- as the total instance method is only accessed with class and not with the instace so it throws error

puts "Total instance: " + Person.total_instances.to_s