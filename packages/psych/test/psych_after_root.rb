require "psych"

# The text after the document's root is read up to the next token, and raises
# where that token cannot be read.
def try(s)
  p Psych.load(s)
rescue Psych::SyntaxError => e
  puts "#{s.inspect} #{e.message}"
end

try("[1] *\n")
try("[1] &a\n*\n")
try("{a: 1} '\n")
try("\"q\" @\n")
try("'q' -\n")
try("[1]\n&a\n@\n")
try("--- [1] &\n")
try("[1] &a : 1\n")
try("|\n x\n`\n")

# These can be read, and load takes the first document.
try("[1] &a\n")
try("[1] x\n")
try("[1]\n- 2\n")
try("[1]\n&a : @\n")
try("--- [1] &a *\n")
try("[1]\n%YAML 1.1\n@\n")
try("|\n x\n- 1\n")
try("x\n\t\n")
try("!!str 1\n\t\n")
try("--- &a !!int 1\n\t# c\n")
try("x\n--- @\n")
try("[1] # c\n...\n@\n")

begin
  Psych.load_stream("[1] *\n") { |d| p d }
rescue Psych::SyntaxError => e
  puts e.message
end
p Psych.load_stream("[1]\n--- \"b\"\n...\n")
