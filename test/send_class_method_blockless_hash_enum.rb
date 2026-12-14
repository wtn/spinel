# A send of a name that a class method of the program also has reaches a
# Hash or Array receiver's blockless Enumerator through a boxed face.
class Node
  def self.sort_by = 7
  def value = 1
end

def go(o, m) = o.send(m)

p go({ b: 1 }, "sort_by").class
p go([2, 1], "sort_by").class
p go(Node, "sort_by"), go(Node.new, "value")
p go({ b: 1, a: 2 }, "sort_by").to_a
