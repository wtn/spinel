# first(n), last(n), min(n) and max(n) on a boxed Range of Times or Floats raise TypeError, as CRuby's do.
class Range
  def shout = :shouted
end
def show(label)
  puts "#{label}: #{yield.inspect}"
rescue => e
  puts "#{label}: #{e.class}: #{e.message}"
end
t0 = Time.at(0).utc
t5 = Time.at(5).utc
[[t0..t5, "time"], [t0...t5, "time excl"], [1.0..2.0, "float"], [1.0...2.0, "float excl"]].each do |r, name|
  r = [r, 1].first
  %i[first last min max].each do |m|
    show("#{name} #{m}(2)") { r.send(m, 2) }
    show("#{name} #{m}(2) direct") { m == :first ? r.first(2) : m == :last ? r.last(2) : m == :min ? r.min(2) : r.max(2) }
  end
end
