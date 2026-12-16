# A bare super from `(*, **, &block)` into a builtin that takes no keywords
class Buf < String
  def gsub!(*, **, &block)
    if block
      super(*, **) { |*params| block.call(*params) }
    else
      super
    end
  end

  def sub!(*, **, &block)
    block ? super(*, **) { |*params| block.call(*params) } : super
  end

  def gsub(*, **) = super
end

s = Buf.new("héllo")
p s.gsub!(/l/, "1"), s
s = Buf.new("héllo")
p s.gsub!(/l/, "l" => "1"), s
s = Buf.new("héllo")
p s.gsub!(/l/) { |m| m.upcase }, s
s = Buf.new("héllo")
p s.sub!(/l/, "l" => "L"), s
s = Buf.new("héllo")
p s.sub!(/x/, "y"), s
p Buf.new("héllo").gsub(/l/, "l" => "1")
p Buf.new("héllo").gsub("l", "1")

# A named `**` after a required, beside a block, and an arity error
class Buf2 < String
  def gsub(pat, **kw) = super
  def sub(*a, **kw, &b) = super
  def tr(*, **) = super
end

p Buf2.new("hello").gsub(/l/, "l" => "1")
p Buf2.new("hello").gsub(/l/).class
p Buf2.new("hello").sub(/l/) { |m| m * 2 }
p Buf2.new("hello").sub(/l/, "l" => "L")
p Buf2.new("hello").tr("l", "x")
begin
  Buf2.new("hello").tr("l", "x", k: 1)
rescue ArgumentError => e
  p e.message
end
