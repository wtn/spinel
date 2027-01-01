# A File that a class is given by a qualified name makes the path of the load in
# its body: the file that the builtin File.join names is not loaded.
module LocalPaths
  def self.join(*parts) = "#{__dir__}/load_in_class_body_file/other.rb"
end
class Demo
  Demo::File = LocalPaths
  load File.join(__dir__, "load_in_class_body_file", "wrong.rb")
end
p Demo::File
