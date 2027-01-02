# `Hash.new(default)` as the value of a `when` or an `in` arm
v = case ARGV.size when 0 then Hash.new(0) else 5 end
p v
v[:a] += 1 if v.is_a?(Hash)
p v

lists = { 8 => [1] }
w = case ARGV.size when 1 then lists.fetch(8) else Hash.new("none") end
p w, w[:b]

counts = case ARGV.size when 0 then Hash.new(0) else { a: 1 } end
counts[:b] += 1
p counts

def pick(x)
  case x
  when 0 then (Hash.new(3))
  when 1 then "s"
  end
end
h = pick(0)
p h, pick(1), pick(2)

args = [7]
p(case ARGV.size when 0 then Hash.new(*args) else 5 end)

# the default runs for the arm that is taken alone
def noted(x)
  puts "default #{x}"
  x
end
t = case ARGV.size
    when 1 then Hash.new(noted(1))
    when 0 then Hash.new(noted(2))
    else 5
    end
p t

u = case [1, 2]
    in [a, _] then Hash.new(a)
    else 5
    end
p u, u[:z]
