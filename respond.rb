number = 2003
puts number.next
puts number.respond_to?(:next)

class Calculator
    def sum(a,b)
        a + b
    end
end

calculator = Calculator.new
puts calculator.sum(3,5)
puts calculator.respond_to?(:sum)
puts calculator.respond_to?(:subtract)