# The value of a `yield` handed to a Proc's call keeps its class where the
# blocks of two calls answer values of different classes.
def by_paren(&b) = b.(yield(1))
p by_paren { |x| x * 3 }
p by_paren { |x| [x] }

def by_call(&b) = b.call(yield(1))
p by_call { |x| x + 0.5 }
p by_call { |x| x.to_s }

def by_lambda
  wrap = ->(z) { [z] }
  wrap.(yield(1))
end
p by_lambda { |x| x * 3 }
p by_lambda { |x| { x => 1 } }
p by_lambda { |x| nil }

def by_proc
  pair = proc { |a, b| [a, b] }
  pair.call(yield(1), yield(2))
end
p by_proc { |x| x }
p by_proc { |x| "s#{x}" }

def show(z) = z.inspect
def by_method = method(:show).call(yield(1))
p by_method { |x| x * 3 }
p by_method { |x| [x] }

# one class: the value stays an Integer
def same(&b) = b.(yield(1)) + 1
p same { |x| x * 3 }
p same { |x| x + 1 }
