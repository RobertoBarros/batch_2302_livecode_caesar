require_relative '../caesar'

describe "encrypt" do

  it "return empty string if text is empty" do
    response = encrypt("")
    expected = ""
    expect(response).to eq(expected)
  end


  it "return text shifted 3 letters" do
    response = encrypt("THE QUICK BROWN FOX JUMPS OVER THE LAZY DOG")
    expected = "QEB NRFZH YOLTK CLU GRJMP LSBO QEB IXWV ALD"

    expect(response).to eq(expected)
  end
end

describe "decrypt" do
  it "return the correct string" do
    response = decrypt("QEB NRFZH YOLTK CLU GRJMP LSBO QEB IXWV ALD")
    expect(response).to eq("THE QUICK BROWN FOX JUMPS OVER THE LAZY DOG")

  end
end
