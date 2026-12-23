# A method of a reopened NilClass on an instance variable, an attr_reader, a
# class variable, a global or an element that is nil and otherwise holds an
# object, an Array or a Hash
class NilClass
  def num = 7
  def sym = :none
  def tag(a) = [:tag, a]
  def shared = :nil_shared
  def last = 9
  def join(sep = "") = "nil" + sep
  def size = 0
  private def closed = :closed
end

class Thing
  def shared = :thing_shared
end

class Holder
  attr_accessor :thing, :list, :hash, :text, :strings
  @@list = nil
  def self.fill = @@list = [1]
  def self.count = @@list.num + 1

  def fill
    @thing = Thing.new
    @list = [1, 2]
    @hash = {a: 1}
    @text = "s"
    @strings = ["a"]
    self
  end

  def nums = [@thing.num, @list.num, @hash.num, @text.num, @strings.num]
  def sums = @thing.num + @list.num + @hash.num
  def syms = @list.sym.to_s + @thing.sym.to_s
  def tags = [@thing.tag(5), @list.tag("x"), @hash.tag(1.5)]
  def own = @thing.shared
  def builtin = [@list.last, @list.last + 1, @list.size, @hash.size, @text.size, @strings.join("-")]
  def either = @list.sym || 3
  def copied
    list = @list
    thing = @thing
    [list.num, thing.num]
  end
  def closed = @list.closed
  def sent = [@list.send(:closed), @thing.send(:num)]
  def statement
    @list.num
    @thing.num
    :done
  end
  def safe = [@list&.num, @thing&.num]
end

def try(label)
  puts "#{label}: #{yield.inspect}"
rescue NoMethodError => e
  puts "#{label}: #{e.message}"
end

empty = Holder.new
full = Holder.new.fill
[empty, full].each do |h|
  try("nums") { h.nums }
  try("sums") { h.sums }
  try("syms") { h.syms }
  try("tags") { h.tags }
  try("own") { h.own }
  try("builtin") { h.builtin }
  try("either") { h.either }
  try("copied") { h.copied }
  try("closed") { h.closed.nil? }  if h.equal?(full)
  try("sent") { h.sent }
  try("statement") { h.statement }
  try("safe") { h.safe }
end
def readers(h) = [h.thing.num, h.list.num + 1, h.hash.num, h.text.num, h.list.tag(:a)]
try("readers") { readers(empty) }
try("readers") { readers(full) }
boxed = [nil, 2][0]
p boxed.tag(:b)
try("class variable") { Holder.count }
Holder.fill
try("class variable") { Holder.count }

@list = [1] if ARGV.size > 5
$thing = Thing.new if ARGV.size > 5
things = [Thing.new]
p @list.num, $thing.num, things[3].num

class NilClass
  def first = ARGV.empty? ? nil : 8
end

class Holder
  def first = @list.first
end

p empty.first, full.first
