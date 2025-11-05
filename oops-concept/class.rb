# frozen_string_literal: true

require 'date'

# class Car
#     attr_accessor :brand, :model, :year
# end

# car1 = Car.new()
# puts car1.brand = 'toyota'
# puts car1.model = 'fortuner'
# puts car1.year = 2023

class Bike
  def initialize(brand, model, year)
    @brand = brand
    @model = model
    @year = year.to_i
    @current_year = Date.today.year
    puts @current_year
  end

  def print
    puts "Introducing brand new #{@brand} #{@model}."
  end

  def is_allowed_to_drive
    cal_year = @year + 15
    current_year = @current_year
    if cal_year < current_year
      puts 'Need to update the Fc'
    else
      puts 'You are allowed to drive'
    end
  end
end

bike1 = Bike.new('KTM', 'Duke 250', 2000)
bike1.print
bike1.is_allowed_to_drive
