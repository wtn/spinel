# find and detect with an argument ahead of a splat: the count is checked when the call runs
NONE = []
TWO = [1, 2]
class Repo
  def find(a, *r) = [:repo, a, r]
end
def show
  p yield
rescue ArgumentError, NoMethodError => e
  puts e.message
end
def note(n) = (print n, " "; n)
def rest(*a, &b) = [3, 4].find(nil, *a, &b)
boxed = [[1, 2], "s"][ARGV.size]

show { [1, 2].find(nil, *TWO) { |x| x == 1 } }
show { [1, 2].detect(nil, *TWO) { |x| x == 1 } }
show { [].find(nil, *TWO) { |x| x == 1 } }
show { boxed.find(nil, *TWO) { |x| x == 1 } }
show { boxed.detect(nil, *TWO) { |x| x == 1 } }
show { (1..3).find(nil, *TWO) { |x| x == 1 } }
show { {a: 1}.find(nil, *TWO) { |k, v| v == 1 } }
show { [1, 2].each.find(nil, *TWO) { |x| x == 1 } }
show { [note(3), 4].find(note(nil), *[note(5)], note(6)) { |x| x == 5 } }

show { [3, 4].find(nil, *NONE) { |x| x == 4 } }
show { [3, 4].detect(-> { :none }, *NONE) { |x| x == 5 } }
show { boxed.find(nil, *NONE) { |x| x == 2 } }
show { {a: 1}.find(nil, *NONE) { |k, v| v == 1 } }
show { rest { |x| x == 4 } }
show { rest(1) { |x| x == 4 } }

show { Repo.new.find(1, *TWO) }
show { [Repo.new, boxed].map { |v| v.find(1, *TWO) { |x| x == 1 } } }

# a value that has no such method is told by the name as written
text = ["s", [1, 2], nil][ARGV.size]
show { text.detect(nil, *NONE) { |x| x == 1 } }
show { text.detect { |x| x == 1 } }
show { text.find { |x| x == 1 } }
show { text.collect_concat { |x| [x] } }

# an Enumerator's find takes keywords as a Hash
show { [3, 4].each.find(a: 1) { |x| x == 4 } }
show { [3, 4].each.detect(a: 1) { |x| x == 5 } }
