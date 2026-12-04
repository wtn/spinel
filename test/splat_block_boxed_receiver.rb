# A splat call with a block on a receiver that is a String or an Integer
# spreads the splat by its length, each count reaching the builtin of the
# receiver's class, and a count no class takes raises that class's own
# ArgumentError
def up(o, *a) = o.upto(*a) { |c| print c, " " }
def chars(o, *a) = o.each_char(*a) { |c| print c, " " }
def up_fwd(o, *a, &b) = o.upto(*a, &b)
def up_plain(o, *a) = o.upto(*a)

def try
  r = yield
  puts
  p r
rescue ArgumentError, NoMethodError, TypeError => e
  puts
  p [e.class, e.message]
end

str = ["a", 1][ARGV.size]
int = [3, "a"][ARGV.size]
try { up(str, "c") }
try { up(str, "c", true) }
try { up(int, 5) }
try { up(str) }
try { up(str, "c", true, 1) }
try { up(int, 5, true) }
try { up(int) }
try { up(str, 3) }
try { up(nil, "c") }
try { chars(str) }
try { chars(["ab", 1][ARGV.size]) }
try { chars(str, 1) }
try { chars(int) }
try { up_fwd(str, "b") { |c| print c.upcase, " " } }
try { up_fwd(int, 4) { |c| print c * 2, " " } }
try { up_fwd(str, "b").to_a }
try { up_plain(int, 5).to_a }

# a typed String receiver and a local Array splat
def typed(s, *a) = s.upto(*a) { |c| print c, " " }
try { typed("x", "z") }
lim = ["b"]
try { "a".upto(*lim) { |c| print c, " " } }
two = ["b", true]
try { str.upto(*two) { |c| print c, " " } }

# a limit typed other than a String is String#upto's TypeError
[3, nil].each do |lim|
  begin
    "a".upto(lim) { |c| print c }
  rescue TypeError => e
    p e.message
  end
end
begin
  "a".upto(3) { |c| print c }
rescue TypeError => e
  p e.message
end

# an empty local Array splat is a count of 0, which raises the receiver's
# class's ArgumentError; a limit typed other than a String raises in the
# value position too, after the receiver and the limit run; and an
# Integer's local Array splat spreads as well
none = []
try { str.upto(*none) { |c| print c } }
try { int.upto(*none) { |c| print c } }
try { "a".upto(3) { |c| print c } }
try { "a".upto(nil) { |c| print c } }
try { "a".upto(:c) { |c| print c } }
try { (print "r "; "a").upto((print "l "; 1.5)) { |c| print c } }
lim = [5]
try { 2.upto(*lim) { |i| print i } }
two = [5, 6]
try { 2.upto(*two) { |i| print i } }
