# The block of a lazy zip with no argument takes each value itself.
p((1..3).lazy.zip { |x| p x })
p([4, 5].lazy.zip { |x| puts x.class })
p((1..3).lazy.map { |v| v * 2 }.zip { |x| p x })
p((1..4).lazy.select(&:even?).zip { |x| p x })
p({ a: 1 }.lazy.zip { |k, v| p [k, v] })
p((1..2).lazy.zip { |a, b| p [a, b] })

held = (1..2).lazy
held.zip { |x| p x }
mapped = (1..2).lazy.map { |v| v + 10 }
mapped.zip { |x| p x }

show = proc { |x| p x }
p((1..2).lazy.zip(&show))

p((1..nil).lazy.map { |v| v }.zip { |x| break x * 3 if x > 4 })

def first_even = (p((1..3).lazy.zip { |v| return v * 7 if v.even? }); 0)
p first_even

# a list is still paired with each value
(1..2).lazy.zip(3..4) { |x| p x }
p((1..2).lazy.zip([5, 6]).to_a)

# several values that one step yields are one Array
class Two
  include Enumerable
  def each
    yield 1
    yield 2, 3
  end
end
several = Enumerator.new { |y| y << 1; y.yield(2, 3) }
several.lazy.zip { |x| p x }
several.lazy.zip(&show)
several.lazy.zip(&->(x) { p x })
several.lazy.select { true }.zip { |x| p x }
[7, 8].each_with_index.lazy.zip(&show)
[7, 8].each_with_index.lazy.select { |x| x }.zip { |x| p x }
[7, 8].each_with_index.lazy.drop(1).zip { |x| p x }
Two.new.lazy.zip(&show)
