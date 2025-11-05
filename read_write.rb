def read_file()
    file = File.open("sample.txt", "r")
    file.readlines.each_with_index do |line, counter|
        puts counter.to_s + " : " + line 
    end
    file.close
end

def write_file()
    file = File.open('sample.txt', 'w')
    file.write('Hello everybody, this is falih.')
    file.close
end

def append_file() 
    file = File.open('sample.txt', 'a')
    file.puts("\nhow are you guys?")
    file.close
end

write_file()
append_file()
read_file()