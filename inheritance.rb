class Animal 
    def speak
        'Animal makes sound'
    end
end

class Cat < Animal
    def speak
        'dog barks'
    end
end

class Cat < Animal
    def speak
        'cat meow'
    end
end

cat = Cat.new
puts cat.speak
puts cat.class
puts Cat.ancestors