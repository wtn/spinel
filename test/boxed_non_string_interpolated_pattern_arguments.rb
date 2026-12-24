# A boxed receiver that is no String raises after its interpolated pattern and the other arguments ran
$k = 0
def rep = (puts "rep"; "b")
def pn = ($k += 1; puts "pn"; "a")
def run(v)
  p((v.sub(/#{pn}/, rep) rescue $!.class))
  p((v.gsub(/#{pn}/, rep) rescue $!.class))
  p((v.rpartition(/#{pn}/) rescue $!.class))
  p((v.partition(/#{pn}/) rescue $!.class))
  p((v.scan(/#{pn}/) rescue $!.class))
  p((v.split(/#{pn}/) rescue $!.class))
  p((v.index(/#{pn}/) rescue $!.class))
  p((v.start_with?(/#{pn}/) rescue $!.class))
  p((v&.sub(/#{pn}/, rep) rescue $!.class))
  p((v&.rpartition(/#{pn}/) rescue $!.class))
  p $k
end
run([5, "x"].first)
run(["banana", 1].first)
a = [5, "x"].first
p((a.sub(/#{pn}/, rep) rescue $!.class), $k)

class Replacement
  def to_str
    puts :converted
    "b"
  end
end

def replacement
  puts :argument
  Replacement.new
end

def substitute(v)
  p v.gsub(/#{pn}/, replacement)
rescue NoMethodError
  p $!.class
end

[1, "a"].each { |v| substitute(v) }

def rebind(v)
  p v.sub(/#{v = "a"}/, "b")
rescue NoMethodError
  p $!.class
end

[1, "a"].each { |v| rebind(v) }

# a part's to_s runs once, and ahead of the receiver check
class Part
  def to_s
    puts :to_s
    "a"
  end
end

def with_part(v)
  part = Part.new
  p v.sub(/#{part}/, "o")
  p v.gsub(/#{part}/, "o")
rescue NoMethodError
  p $!.class
end

[1, "banana"].each { |v| with_part(v) }
