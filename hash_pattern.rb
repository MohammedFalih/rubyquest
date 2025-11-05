case { a: "apple", b: "banana" }
in { a: "aardvark", b: "bat" }
  puts :no_match
in { a: "apple", b: "banana" }
  puts :match
end

case { a: "ktm", b: "yamaha" }
in { a: "bajaj", b: "tvs" }
  puts :indian_brands
in { a: "ktm", b: "yamaha" }
  puts :matched_imported_brands
end

case { a: "ktm", b: "yamaha" }
# in { a:, b:}
in a:, b:      #As with arrays, with hashes you can omit the brackets {}.
 puts a
  puts b end

# You can use the double splat ** to scoop up multiple key-value pairs.

case { a: "ant", b: "ball", c: "cat" }
in { a: "ant", **rest }
  p rest
end


# If you want to ensure you only match exactly you can use **nil.

case { a: 'ant', b: 'ball' }
in { a: 'ant', **nil }
  puts :no_match
in { a: 'ant', b: 'ball' }
  puts :match
end

case { z: 'z900', x: 'zx10-r', s: 's1000r'}
in { z: 'z900'} => hash
p hash
end