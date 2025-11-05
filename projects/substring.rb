dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]

def substring(string, dictionary)
    hash = Hash.new(0)
    dictionary.each do |word|
        string.split(" ").each do |text|
            hash[word] += 1 if text.downcase.include?(word)
        end
    end
    hash
end

puts substring("go down down", dictionary)