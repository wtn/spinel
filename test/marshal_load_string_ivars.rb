# the instance variables of a loaded String, in a program that sets none itself
text = "\x04\bI\"\x06a\a:\x06ET:\a@qi\b".b
s = Marshal.load(text)
p s, s.instance_variable_get(:@q), s.instance_variables
p s.instance_variable_defined?(:@q), s.instance_variable_defined?(:@r)
p s.dup.instance_variable_get(:@q)
p Marshal.dump(s) == text
list = Marshal.load("\x04\b[\aI\"\x06a\a:\x06ET:\a@qi\bI\"\x06b\x06;\x00T".b)
p list.map(&:instance_variables)
p list[0].instance_variable_get(:@q)
