# a method starts with $~ nil, and the caller's $~ is back when it returns
def reads_tilde = $~
def reads_last_match = Regexp.last_match
def reads_group = $1
def reads_amp = $&
def after_match(s) = (s =~ /(z)/; [$~ && $~[0], $1])
def conditional(name)
  name.dup.sub!(/\[\]$/, "") if name.include?("[]")
  Regexp.last_match
end
"xx" =~ /(x)/
p reads_tilde, reads_last_match, reads_group, reads_amp
p after_match("zzz"), $~[0], $1
p conditional("catalog"), conditional("a[]"), $~[0]
p [1].map { Regexp.last_match[0] }, proc { $~[0] }.call
class Probe
  def initialize(n)
    @m = Regexp.last_match
    @n = n
  end
  attr_reader :m
end
"yy" =~ /y/
p Probe.new(1).m
