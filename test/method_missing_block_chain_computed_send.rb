# A method_missing that passes its block on, through a method it calls,
# to a send of a computed name runs as a function of its own: spliced into
# its calls, the send could reach method_missing again, and the copies
# nested until the compiler gave up on a call to a function it never made.

module AttrMethods
  Match = Struct.new(:target, :attr)

  def method_missing(name, *args, **kw, &blk)
    match = matched(name.name)
    match ? attribute_missing(match, *args, **kw, &blk) : super
  end

  def attribute_missing(match, *args, **kw, &blk) = __send__(match.target, match.attr, *args, **kw, &blk)

  def respond_to_missing?(name, priv = false) = !matched(name.name).nil? || super

  private

  def matched(name)
    if name.end_with?("_changed?") then Match.new(:attribute_changed?, name.delete_suffix("_changed?"))
    elsif name.end_with?("_with") then Match.new(:attribute_with, name.delete_suffix("_with"))
    elsif %w[title body].include?(name) then Match.new(:attribute, name)
    end
  end
end

class Post
  include AttrMethods
  def initialize = @attrs = { "title" => "hi", "body" => "b" }
  def attribute(n) = @attrs[n]
  def attribute_changed?(n, from: nil) = from ? @attrs[n] != from : false
  def attribute_with(n, x, &blk) = blk ? blk.call(@attrs[n], x) : [n, x]
end

po = Post.new
p po.title
p po.title_changed?(from: "x")
p po.body_with(3)
p(po.body_with(4) { |v, x| v * x })
p po.respond_to?(:title)
begin
  po.nope
rescue NoMethodError => e
  p e.name
end

class Relay
  def method_missing(name, *args, &blk) = relay(name, *args, &blk)
  def relay(name, *args, &blk) = public_send(:"real_#{name}", *args, &blk)
  def respond_to_missing?(name, priv = false) = respond_to?(:"real_#{name}")
  def real_twice(x) = block_given? ? [yield(x), yield(x)] : [x, x]
end

r = Relay.new
p r.twice(2)
p(r.twice(2) { |x| x + 1 })
total = 0
3.times { |i| total += r.twice(i) { |x| x * 10 }.sum }
p total
k = 4
p(r.twice(1) { |x| x * k })
[1, 2].each { |v| p(r.twice(v) { |x| x * v }) }
r.twice(5) { |x| print x, " " }
puts

# a literal block with a `retry` in its own rescue, or a `return` inside a
# lambda of its own, runs by the method's clone and keeps its meaning
class Relay
  def retry_twice
    @tries = 0
    twice(1) do |x|
      begin
        @tries += 1
        raise "again" if @tries < 3
        x + @tries
      rescue
        retry
      end
    end
  end

  def lambda_return_twice = twice(2) { |x| -> { return 0 }.call + x }
end

p r.retry_twice
p r.lambda_return_twice
