def caesar_cipher(text, shift)
  result = ""
  text.each_char do |char|
    if char =~ /[A-Za-z]/
      p base = char.ord < 91 ? 65 : 97
      p new_char = ((char.ord - base + shift) % 26 + base).chr
      result << new_char
    else
      result << char
    end
  end
  result
end
puts caesar_cipher('falih',1)
