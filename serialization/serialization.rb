
# Deserialization is converting from YAML to a Ruby hash.
# Serialization is converting from a Ruby hash to YAML.

require "yaml"
require 'json'

file_path = "test.yaml"
# deserialized = YAML.load File.read('test.yaml')
yaml_content = File.read(file_path)
deserialized_yaml = YAML.load(yaml_content)

serialized_yaml = YAML.dump(deserialized_yaml)

File.open('output.yaml', 'a') do |file|
    file.puts("\nFrom Test.yaml: ")
    file.write(deserialized_yaml)
end


# # Serialization
# data = { name: 'Alice', age: 30 }
# puts data
# json_data = data.to_json
# puts json_data
# # Deserialization
# original_data = JSON.parse(json_data)
# puts original_data

# datas = { :name => 'Mohammed', :age => 21}
# puts datas
# serialized = Marshal.dump(datas)
# puts serialized
