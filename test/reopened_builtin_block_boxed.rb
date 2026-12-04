# A reopened Hash, Array or Range method that takes a block answers a boxed
# receiver of that class, as it answers a typed one: the builtin walk took
# it, block literal or &proc. A method of Object stays behind the builtin's
# own, as in CRuby's lookup
class Hash
  def keep_if(&b) = [:hk]
  def map(&b) = [:hm]
  def select!(&b) = [:hs]
end
class Array
  def select(&b) = [:as]
  def each(&b) = [:ae]
  def reject(&b) = [:ar]
end
class Range
  def select(&b) = [:rs]
end
class Object
  def find_index(&b) = [:obj]
end

k = ARGV.size
o = [[1, 2], {a: 1}][k + 1]
p o.keep_if { true }
p o.map { |x| x }
p o.select! { true }
a = [[1, 2], {a: 1}][k]
p a.select { true }
p a.each { |x| x }
p a.reject { false }
p a.map { |x| x }
p({b: 2}.keep_if { true })
r = [1..3, [1, 2]][k]
p r.select { true }
p a.find_index { true }
p Object.new.find_index { 1 }
pr = proc { true }
p o.keep_if(&pr)
p a.select(&pr)
p o.length
