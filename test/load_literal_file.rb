# A load that runs once, of a file nothing else loads, runs where it stands.
$LOAD_PATH.unshift File.join(__dir__, "load_literal_file", "lib")

here = "main"
p load("zz_load_a.rb")
p ZZ_LOAD_A, zz_load_a, ZzLoadA.new.name, here

# by __dir__, a file that only defines
x = load("#{__dir__}/load_literal_file/lib/zz_load_b.rb")
p x, zz_load_b

# under a condition, from a loaded file too
if x
  load File.expand_path("load_literal_file/lib/zz_load_c.rb", __dir__)
end

# a file that raises
begin
  load "zz_load_e.rb"
rescue ArgumentError => e
  p e.message
end

# no file of that name: CRuby adds no ".rb"
begin
  load "zz_load_nope.rb"
rescue LoadError => e
  puts e.message
end
begin
  load "#{__dir__}/load_literal_file/lib/zz_load_absent.rb"
rescue LoadError => e
  puts e.message.end_with?("zz_load_absent.rb")
end
p here
