# curry(n) of a lambda or a Method: n is between the required parameters and
# the parameters it can take, where keywords count as one
def d0(a = 1) = a
def d1(a, b = 2, *c, d) = [a, b, c, d]
def d2(a, b = 2, c) = [a, b, c]
def d3(a, k: 1) = [a, k]
def d4(a, k:, j: 1) = [a, k, j]
def d5(a, **o) = [a, o]
def d6(...) = d1(...)
def d7(a, **nil) = a
def d8(a, b = 1, &c) = [a, b]
define_singleton_method(:p0) { |a = 1| a }
define_singleton_method(:p1) { |a, k: 1| [a, k] }
define_singleton_method(:p2) { |*a| a }
define_singleton_method(:p3, ->(a, b = 1) { [a, b] })
define_singleton_method(:p4, method(:d2))

list = {
  l0: ->(a = 1) { a }, l1: ->(a, b = 1) { [a, b] }, l2: ->(*a) { a }, l3: ->(a, k: 1) { a }, l4: ->(a, k:) { a },
  l5: ->(**o) { o }, l6: ->(a, b = 1, *c) { [a, b, c] }, l7: -> {}, l8: -> { it }, l9: -> { [_1, _2] },
  q0: proc { |a = 1| a }, q1: proc { |a, b = 1| [a, b] }, q2: proc { |a| a }, sym: :to_s.to_proc,
  lm: lambda(&method(:d2)), up: "a".method(:sub), eq: 1.method(:==), cc: ->(a, b) { [a, b] }.curry,
}
%i[d0 d1 d2 d3 d4 d5 d6 d7 d8 p0 p1 p2 p3 p4].each { |n| list[n] = method(n) }
list.each do |name, f|
  (0..5).each do |n|
    r = f.curry(n)
    puts "#{name} #{n} #{r.is_a?(Proc)}"
  rescue ArgumentError, TypeError, NoMethodError => e
    puts "#{name} #{n} #{e.class} #{e.message.lines.first}"
  end
end
def d9(a, ...) = d1(a, ...)
(0..3).each { |n| puts n; method(:d9).curry(n) rescue puts($!.message) }
p list[:l1].curry(2)[1][2], list[:d2].curry(3)[1][2][3], list[:d2].curry(2)[1][3], list[:p3].curry(2)[4][5]
