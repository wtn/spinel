# A true or false asks the === the program gives its class from where the def
# has run, in a method written ahead of the def.
def matches(x) = [[x].grep(true), [x].grep_v(false), true === x, false === x, [x, 1].count { |e| true === e }]
def label(x, flag) = (case x when flag then 1 else 2 end)
def show = p(matches(:yes), matches(true), matches(:no), label(:yes, ARGV.empty?), label(:no, !ARGV.empty?))

show
class TrueClass
  def ===(other) = other == :yes
end
show
class FalseClass
  def ===(other) = other == :no
end
show
