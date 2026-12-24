# A method called on an instance variable that initialize never writes, or
# writes only with instance_variable_set, raises NoMethodError on the nil.
class Pt
  attr_accessor :x
  def initialize(x) = @x = x
  def num = 3
  def add(a, b = 1) = a + b
  def +(o) = 100 + o
  def [](i) = i * 2
  def each_twice = (yield 1; yield 2; self)
end

$calls = 0
def count = $calls += 1

module Uses
  def in_module = @pt.num
end

class Late
  include Uses
  def initialize(i) = @q = i
  def go = (@pt = Pt.new(4) if @q > 0; self)
  def reset = (@pt = nil; self)
  def num = @pt.num
  def field = @pt.x
  def set = (@pt.x = 9; @pt.x)
  def arg = @pt.add(count)
  def op = @pt + 1
  def idx = @pt[4]
  def blk = (s = 0; @pt.each_twice { |v| s += v }; s)
  def stmt = (@pt.num; :done)
  def safe = @pt&.num
  def guard = @pt ? @pt.num : :none
  def early
    return :unset unless @pt
    @pt.num
  end
  def loc = (q = @pt; q.num)
  def memo = (@memo ||= Pt.new(8)).num
  def twice = @pt.num + @pt.num
end

class Sub < Late
  def sub = @pt.num
end

class BySet
  def initialize(i)
    @pt = nil
    instance_variable_set(:@pt, Pt.new(5)) if i > 0
  end
  def num = @pt.num
  def field = @pt.x
end

def try
  p yield
rescue NoMethodError => e
  puts "#{e.class}: #{e.message}"
end

[0, 1].each do |i|
  h = Sub.new(i).go
  try { h.num }
  try { h.field }
  try { h.set }
  try { h.arg }
  try { h.op }
  try { h.idx }
  try { h.blk }
  try { h.stmt }
  try { h.safe }
  try { h.guard }
  try { h.early }
  try { h.loc }
  try { h.memo }
  try { h.twice }
  try { h.in_module }
  try { h.sub }
  g = BySet.new(i)
  try { g.num }
  try { g.field }
  try { h.reset.num }
end
p $calls
