# frozen_string_literal: true

# The purpose of access modifiers is to allow or restrict access to a particular thing. In Ruby, the things that we are concerned with restricting access to are the methods defined in a class.
require 'date'

class Person
  attr_accessor :name, :year, :age

  CURRENT_YEAR = Date.today.year

  def initialize(name, year)
    self.name = name
    self.year = year
    @age = calculate_age
  end

  def person_info
    puts "He is #{name} and #{age} years old."
  end

  private

  def calculate_age
    CURRENT_YEAR - year
  end
end

person1 = Person.new('falih', 2003)

# person1.calculate_age        this throws error - cannot access a private method with instance
person1.person_info
