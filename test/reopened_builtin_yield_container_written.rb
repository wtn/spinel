# a block given to a method of a reopened builtin class writes to the Array or Hash that the method yields
def t; p yield; rescue => e; puts e.class; end

class TrueClass
  def ints(a) = yield([1, 2])
  def rows(a) = yield([[1, 2], [3, 4]])
  def floats(a) = yield([1.5, 2.5], 7)
  def with(a) = yield([a, 2])
  def none = yield([])
  def table(a) = yield({ k: [a, 2] })
  def called(a, &b) = b.call(["a", "b"])
  def passed(a, &b) = floats(a, &b)
end
t { true.ints(1) { |x| x[0] = 9; x } }
t { true.ints(1) { |x| x << "s"; x } }
t { true.rows(1) { |x| x << 7; x } }
t { true.rows(1) { |x| x[0] = nil; x } }
t { true.floats(1) { |x| x << 9; x } }
t { true.with(4) { |x| y = x; y << 7; x } }
t { true.with("q") { |x| [1].each { |z| x.unshift(z) }; x } }
t { true.none { |x| x << :q; x } }
t { true.table(3) { |x| x[:k] << 5; x } }
t { true.called(1) { |x| x.map! { |e| 1.5 }; x } }
t { true.passed(1) { |x| x.push(:q); x } }

class FalseClass
  def ints(a) = yield([1, 2])
  def rows(a) = yield([[1, 2], [3, 4]])
  def floats(a) = yield([1.5, 2.5], 7)
  def with(a) = yield([a, 2])
  def none = yield([])
  def table(a) = yield({ k: [a, 2] })
  def called(a, &b) = b.call(["a", "b"])
  def passed(a, &b) = floats(a, &b)
end
t { false.ints(1) { |x| x[0] = 9; x } }
t { false.ints(1) { |x| x << "s"; x } }
t { false.rows(1) { |x| x << 7; x } }
t { false.rows(1) { |x| x[0] = nil; x } }
t { false.floats(1) { |x| x << 9; x } }
t { false.with(4) { |x| y = x; y << 7; x } }
t { false.with("q") { |x| [1].each { |z| x.unshift(z) }; x } }
t { false.none { |x| x << :q; x } }
t { false.table(3) { |x| x[:k] << 5; x } }
t { false.called(1) { |x| x.map! { |e| 1.5 }; x } }
t { false.passed(1) { |x| x.push(:q); x } }

class NilClass
  def ints(a) = yield([1, 2])
  def rows(a) = yield([[1, 2], [3, 4]])
  def floats(a) = yield([1.5, 2.5], 7)
  def with(a) = yield([a, 2])
  def none = yield([])
  def table(a) = yield({ k: [a, 2] })
  def called(a, &b) = b.call(["a", "b"])
  def passed(a, &b) = floats(a, &b)
end
t { nil.ints(1) { |x| x[0] = 9; x } }
t { nil.ints(1) { |x| x << "s"; x } }
t { nil.rows(1) { |x| x << 7; x } }
t { nil.rows(1) { |x| x[0] = nil; x } }
t { nil.floats(1) { |x| x << 9; x } }
t { nil.with(4) { |x| y = x; y << 7; x } }
t { nil.with("q") { |x| [1].each { |z| x.unshift(z) }; x } }
t { nil.none { |x| x << :q; x } }
t { nil.table(3) { |x| x[:k] << 5; x } }
t { nil.called(1) { |x| x.map! { |e| 1.5 }; x } }
t { nil.passed(1) { |x| x.push(:q); x } }

class Float
  def ints(a) = yield([1, 2])
  def rows(a) = yield([[1, 2], [3, 4]])
  def floats(a) = yield([1.5, 2.5], 7)
  def with(a) = yield([a, 2])
  def none = yield([])
  def table(a) = yield({ k: [a, 2] })
  def called(a, &b) = b.call(["a", "b"])
  def passed(a, &b) = floats(a, &b)
end
t { 2.5.ints(1) { |x| x[0] = 9; x } }
t { 2.5.ints(1) { |x| x << "s"; x } }
t { 2.5.rows(1) { |x| x << 7; x } }
t { 2.5.rows(1) { |x| x[0] = nil; x } }
t { 2.5.floats(1) { |x| x << 9; x } }
t { 2.5.with(4) { |x| y = x; y << 7; x } }
t { 2.5.with("q") { |x| [1].each { |z| x.unshift(z) }; x } }
t { 2.5.none { |x| x << :q; x } }
t { 2.5.table(3) { |x| x[:k] << 5; x } }
t { 2.5.called(1) { |x| x.map! { |e| 1.5 }; x } }
t { 2.5.passed(1) { |x| x.push(:q); x } }

class Symbol
  def ints(a) = yield([1, 2])
  def rows(a) = yield([[1, 2], [3, 4]])
  def floats(a) = yield([1.5, 2.5], 7)
  def with(a) = yield([a, 2])
  def none = yield([])
  def table(a) = yield({ k: [a, 2] })
  def called(a, &b) = b.call(["a", "b"])
  def passed(a, &b) = floats(a, &b)
end
t { :s.ints(1) { |x| x[0] = 9; x } }
t { :s.ints(1) { |x| x << "s"; x } }
t { :s.rows(1) { |x| x << 7; x } }
t { :s.rows(1) { |x| x[0] = nil; x } }
t { :s.floats(1) { |x| x << 9; x } }
t { :s.with(4) { |x| y = x; y << 7; x } }
t { :s.with("q") { |x| [1].each { |z| x.unshift(z) }; x } }
t { :s.none { |x| x << :q; x } }
t { :s.table(3) { |x| x[:k] << 5; x } }
t { :s.called(1) { |x| x.map! { |e| 1.5 }; x } }
t { :s.passed(1) { |x| x.push(:q); x } }

class Random
  def ints(a) = yield([1, 2])
  def rows(a) = yield([[1, 2], [3, 4]])
  def floats(a) = yield([1.5, 2.5], 7)
  def with(a) = yield([a, 2])
  def none = yield([])
  def table(a) = yield({ k: [a, 2] })
  def called(a, &b) = b.call(["a", "b"])
  def passed(a, &b) = floats(a, &b)
end
t { Random.new(1).ints(1) { |x| x[0] = 9; x } }
t { Random.new(1).ints(1) { |x| x << "s"; x } }
t { Random.new(1).rows(1) { |x| x << 7; x } }
t { Random.new(1).rows(1) { |x| x[0] = nil; x } }
t { Random.new(1).floats(1) { |x| x << 9; x } }
t { Random.new(1).with(4) { |x| y = x; y << 7; x } }
t { Random.new(1).with("q") { |x| [1].each { |z| x.unshift(z) }; x } }
t { Random.new(1).none { |x| x << :q; x } }
t { Random.new(1).table(3) { |x| x[:k] << 5; x } }
t { Random.new(1).called(1) { |x| x.map! { |e| 1.5 }; x } }
t { Random.new(1).passed(1) { |x| x.push(:q); x } }

class Time
  def ints(a) = yield([1, 2])
  def rows(a) = yield([[1, 2], [3, 4]])
  def floats(a) = yield([1.5, 2.5], 7)
  def with(a) = yield([a, 2])
  def none = yield([])
  def table(a) = yield({ k: [a, 2] })
  def called(a, &b) = b.call(["a", "b"])
  def passed(a, &b) = floats(a, &b)
end
t { Time.at(1).ints(1) { |x| x[0] = 9; x } }
t { Time.at(1).ints(1) { |x| x << "s"; x } }
t { Time.at(1).rows(1) { |x| x << 7; x } }
t { Time.at(1).rows(1) { |x| x[0] = nil; x } }
t { Time.at(1).floats(1) { |x| x << 9; x } }
t { Time.at(1).with(4) { |x| y = x; y << 7; x } }
t { Time.at(1).with("q") { |x| [1].each { |z| x.unshift(z) }; x } }
t { Time.at(1).none { |x| x << :q; x } }
t { Time.at(1).table(3) { |x| x[:k] << 5; x } }
t { Time.at(1).called(1) { |x| x.map! { |e| 1.5 }; x } }
t { Time.at(1).passed(1) { |x| x.push(:q); x } }

class Range
  def ints(a) = yield([1, 2])
  def rows(a) = yield([[1, 2], [3, 4]])
  def floats(a) = yield([1.5, 2.5], 7)
  def with(a) = yield([a, 2])
  def none = yield([])
  def table(a) = yield({ k: [a, 2] })
  def called(a, &b) = b.call(["a", "b"])
  def passed(a, &b) = floats(a, &b)
end
t { (1..2).ints(1) { |x| x[0] = 9; x } }
t { (1..2).ints(1) { |x| x << "s"; x } }
t { (1..2).rows(1) { |x| x << 7; x } }
t { (1..2).rows(1) { |x| x[0] = nil; x } }
t { (1..2).floats(1) { |x| x << 9; x } }
t { (1..2).with(4) { |x| y = x; y << 7; x } }
t { (1..2).with("q") { |x| [1].each { |z| x.unshift(z) }; x } }
t { (1..2).none { |x| x << :q; x } }
t { (1..2).table(3) { |x| x[:k] << 5; x } }
t { (1..2).called(1) { |x| x.map! { |e| 1.5 }; x } }
t { (1..2).passed(1) { |x| x.push(:q); x } }

class Rational
  def ints(a) = yield([1, 2])
  def rows(a) = yield([[1, 2], [3, 4]])
  def floats(a) = yield([1.5, 2.5], 7)
  def with(a) = yield([a, 2])
  def none = yield([])
  def table(a) = yield({ k: [a, 2] })
  def called(a, &b) = b.call(["a", "b"])
  def passed(a, &b) = floats(a, &b)
end
t { 3r.ints(1) { |x| x[0] = 9; x } }
t { 3r.ints(1) { |x| x << "s"; x } }
t { 3r.rows(1) { |x| x << 7; x } }
t { 3r.rows(1) { |x| x[0] = nil; x } }
t { 3r.floats(1) { |x| x << 9; x } }
t { 3r.with(4) { |x| y = x; y << 7; x } }
t { 3r.with("q") { |x| [1].each { |z| x.unshift(z) }; x } }
t { 3r.none { |x| x << :q; x } }
t { 3r.table(3) { |x| x[:k] << 5; x } }
t { 3r.called(1) { |x| x.map! { |e| 1.5 }; x } }
t { 3r.passed(1) { |x| x.push(:q); x } }

class Complex
  def ints(a) = yield([1, 2])
  def rows(a) = yield([[1, 2], [3, 4]])
  def floats(a) = yield([1.5, 2.5], 7)
  def with(a) = yield([a, 2])
  def none = yield([])
  def table(a) = yield({ k: [a, 2] })
  def called(a, &b) = b.call(["a", "b"])
  def passed(a, &b) = floats(a, &b)
end
t { 1i.ints(1) { |x| x[0] = 9; x } }
t { 1i.ints(1) { |x| x << "s"; x } }
t { 1i.rows(1) { |x| x << 7; x } }
t { 1i.rows(1) { |x| x[0] = nil; x } }
t { 1i.floats(1) { |x| x << 9; x } }
t { 1i.with(4) { |x| y = x; y << 7; x } }
t { 1i.with("q") { |x| [1].each { |z| x.unshift(z) }; x } }
t { 1i.none { |x| x << :q; x } }
t { 1i.table(3) { |x| x[:k] << 5; x } }
t { 1i.called(1) { |x| x.map! { |e| 1.5 }; x } }
t { 1i.passed(1) { |x| x.push(:q); x } }

class Proc
  def ints(a) = yield([1, 2])
  def rows(a) = yield([[1, 2], [3, 4]])
  def floats(a) = yield([1.5, 2.5], 7)
  def with(a) = yield([a, 2])
  def none = yield([])
  def table(a) = yield({ k: [a, 2] })
  def called(a, &b) = b.call(["a", "b"])
  def passed(a, &b) = floats(a, &b)
end
t { (proc { 1 }).ints(1) { |x| x[0] = 9; x } }
t { (proc { 1 }).ints(1) { |x| x << "s"; x } }
t { (proc { 1 }).rows(1) { |x| x << 7; x } }
t { (proc { 1 }).rows(1) { |x| x[0] = nil; x } }
t { (proc { 1 }).floats(1) { |x| x << 9; x } }
t { (proc { 1 }).with(4) { |x| y = x; y << 7; x } }
t { (proc { 1 }).with("q") { |x| [1].each { |z| x.unshift(z) }; x } }
t { (proc { 1 }).none { |x| x << :q; x } }
t { (proc { 1 }).table(3) { |x| x[:k] << 5; x } }
t { (proc { 1 }).called(1) { |x| x.map! { |e| 1.5 }; x } }
t { (proc { 1 }).passed(1) { |x| x.push(:q); x } }
