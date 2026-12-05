class StringInq < String
  def method_missing(name, *args)
    name.end_with?("?") ? self == name[0..-2] : super
  end

  def respond_to_missing?(name, include_private = false) = name.end_with?("?") || super
end

class ArrayInq < Array
  def method_missing(name, *args)
    name.end_with?("?") ? include?(name[0..-2].to_sym) : super
  end

  def respond_to_missing?(name, include_private = false) = name.end_with?("?") || super
end

class HashInq < Hash
  def method_missing(name, *args) = name.end_with?("?") ? key?(name[0..-2].to_sym) : super
  def respond_to_missing?(name, include_private = false) = name.end_with?("?") || super
end

class Quiet < String
  def method_missing(name, *args) = "mm #{name}"
end

env = StringInq.new("production")
m = env.method(:production?)
p m.call
p m.name
p m.owner
p env.method(:staging?).call
p env.method(:upcase).call

arr = ArrayInq.new([:mobile])
p arr.method(:mobile?).call
p arr.method(:tablet?).call
p arr.method(:size).call

h = HashInq.new
h[:a] = 1
p h.method(:a?).call
p h.method(:b?).call

begin
  env.method(:bogus)
rescue NameError => e
  p e.class
end

begin
  Quiet.new("x").method(:anything)
rescue NameError => e
  p e.class
end
p Quiet.new("x").anything
