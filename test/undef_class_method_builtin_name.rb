# A class method that has the name of a builtin of every class (name, to_s, hash), called on a class held in a
# value after undef_method or remove_method took it away: NoMethodError past an undef, the builtin past a removal.
class Gone
  def self.name = "own name"
  def self.to_s = "own to_s"
  def self.inspect = "own inspect"
  def self.hash = 5
end
class Below < Gone; end
class Other; end

def show
  v = yield
  puts v.is_a?(Integer) ? (v == 5 ? "own hash" : "a hash") : v.inspect
rescue NoMethodError => e
  puts "no #{e.name}"
end

def name_of(k) = k.name
def text_of(k) = k.to_s
def hash_of(k) = k.hash

all = [Gone, Below, Other]
all.each { |k| show { k.name } }
all.each { |k| show { k.to_s } }

class << Gone
  undef_method :name
  undef_method :to_s
  undef_method :inspect
  undef_method :hash
end

all.each do |k|
  show { k.name }
  show { k.to_s }
  show { k.inspect }
end
[Gone, Below].each { |k| show { k.hash } }
show { Gone.then { |k| k.name } }
show { Other.then { |k| k.name } }
[Gone, nil, Other].each { |k| show { k&.name } }
one = all[ARGV.size]
show { one.name }
show { name_of(Below) }
show { text_of(Gone) }
show { hash_of(Gone) }

# the receiver runs once
def pick(k)
  puts "pick"
  k
end
all.each { |k| show { pick(k).name } }

# past a remove_method, the builtin's
class Back
  def self.name = "own name"
  def self.hash = 5
end
class Back2 < Back; end
class << Back
  remove_method :name
  remove_method :hash
end
[Back, Back2].each { |k| show { k.name } }
[Back, Back2].each { |k| show { k.hash } }
show { Back.then { |k| k.name } }
show { hash_of(Back) }

# the message describes the class without its removed to_s
class Text
  def self.to_s = "own to_s"
  class << self
    undef_method :to_s
  end
end
class Text2 < Text; end
begin
  text_of(Text)
rescue NoMethodError => e
  puts e.message
end

# an undef in a class below leaves the method of the class above
class Top
  def self.name = "top"
end
class Sub < Top
  class << self
    undef_method :name
  end
end
[Top, Sub].each { |k| show { k.name } }
