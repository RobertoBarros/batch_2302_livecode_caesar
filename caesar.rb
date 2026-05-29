def encrypt(text, shifted = -3)
  alphabet = ("A".."Z").to_a
  code = []
  text.split("").each do |letter|
    index = alphabet.index(letter)
    if index != nil
      index = index + shifted
      index = index - 26 if index > 25
      code << alphabet[index]
    else
      code << " "
    end
  end
  return code.join("")
end

def decrypt(text)
  encrypt(text, 3)
end
