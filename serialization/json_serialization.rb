require "json"

file_path = "test.json"
json_content = File.read(file_path)
deserialized_json = JSON.load(json_content)

File.open("output.yaml", "a") do |file|
    file.puts('From JSON: ')
  file.write(deserialized_json)
end
