# A top-level def reached by a name the run decides, through method or send, runs on the object that reaches it.
def label = self.to_s
def pair(x, y = 2) = [self.class, x, y]
def state = @state
def five = 5
def six = 6
def tail(a, *b) = self.to_s
def taken(x) = x.method(:label)

class Shop
  def self.call_it(n) = method(n).call
  def self.send_it(n, *a) = send(n, *a)
  def self.each_of(*ns) = ns.map { |n| method(n).call }
  def self.tail_of = self.method(:tail)
  def self.label_of = self.method(:label)
  def self.open_five = public_method(:six)
  def initialize = @state = 4
  def to_s = "a shop"
  def call_it(n) = method(n).call
  def open_five = public_method(:six)
end
class Stall < Shop; end
module Tools
  def self.call_it(n) = method(n).call
end

p Shop.call_it(:label), Stall.call_it(:label), Tools.call_it(:label), Shop.call_it("label")
p Shop.send_it(:pair, 1), Shop.each_of(:label, :name, :five)
p Shop.new.call_it(:label), Shop.new.call_it(:state), Shop.new.call_it(:five)

n = [:label, :state][ARGV.size]
p 7.send(n), Shop.method(n).call, label

p Shop.tail_of.arity, Shop.label_of.arity, self.method(:tail).arity
[-> { Shop.open_five }, -> { Shop.new.open_five }].each do |l|
  l.call
rescue NameError => e
  p e.message, e.name
end

u = taken(7).unbind
p u.bind_call("text"), taken(8).unbind.bind_call(:sym)

# A def that asks for its block and answers a new String, called at the top level, where nothing else has the name.
def joined = self.class.to_s + (block_given? ? "b" : "")
def through = joined
class Shop
  def joined_by(n) = send(n)
end
p joined, joined { 1 }, joined.size, through, Shop.new.joined_by(:joined)
