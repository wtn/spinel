# a program's own String#unpack1 answers ahead of the hex format's function
class String
  def unpack1(format) = "own #{format}"
end
p "ab".unpack1("H*")
