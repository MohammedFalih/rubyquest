# frozen_string_literal: true

#   MORE MODULES
#   NAMESPACING
# The first use case we'll discuss is using modules for namespacing. In this context, namespacing means organizing similar classes under a module.

# The second use case for modules we'll look at is using modules as a container for methods, called module methods. This involves using modules to house other methods. This is very useful for methods that seem out of place within your code. Let's use our Mammal module to demonstrate:

# different classes under a module

puts "\nDifferent Classes under a Module"

module Mammal
  class Cat
    def speak(sound)
      p sound.to_s
    end
  end

  class Dog
    def say_name(name)
      puts name
    end
  end

  #   method inside a module as a container for methods

  def self.some_method(num)
    num**2
  end
end

# To access the class inside the module
# We call classes in a module by appending the class name to the module name with two colons(::)


tom = Mammal::Dog.new
tom.say_name('Tom')
kitty = Mammal::Cat.new
kitty.speak('meow')

value = Mammal.some_method(8)
output = Mammal.some_method(4)
puts "Method value: value - #{value} and output - #{output}"
