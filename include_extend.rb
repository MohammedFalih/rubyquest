module Action
    def jump
        distance = rand(4) + 2
        puts "I jumped forward #{distance} feet.."
    end
end

class Animal 
    include Action
    def initialize(name)
        @name = name
    end
end

rabbit = Animal.new('Rabbit')
rabbit.jump

