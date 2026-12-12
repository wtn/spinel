# NameError#local_variables: an Array of Symbols, and a NoMethodError for
# an exception that is not a NameError. The names themselves are not
# compared: the runtime records none, so only the class is.

class MyNameError < NameError; end

def poly(x) = x

begin
  raise NameError, "boom"
rescue NameError => e
  p e.respond_to?(:local_variables), e.local_variables.class, e.local_variables.all?(Symbol)
end

begin
  nil.nope
rescue NoMethodError => e
  p e.respond_to?(:local_variables), e.local_variables.class
end

begin
  raise MyNameError, "mine"
rescue NameError => e
  p e.local_variables.class, e.class
end

e = poly(NameError.new("x", :zz))
p e.local_variables.class, e.name

errors = [NameError.new("a"), NoMethodError.new("b"), ArgumentError.new("c"), KeyError.new("d")]
errors.each do |err|
  begin
    p [err.class, err.local_variables.class]
  rescue NoMethodError => ex
    puts "#{err.class}: #{ex.class}"
  end
end

[NameError.new, ArgumentError.new, StandardError.new, MyNameError.new].each do |err|
  p [err.class, err.respond_to?(:local_variables)]
end
