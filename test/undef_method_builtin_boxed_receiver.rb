# A call of an Object method on a receiver of several classes, where Integer undefs the name: the Integer raises, the others run Object's.
class Object
  def with = :with
end
class Integer; undef_method :with; end
class NilClass; undef_method :with; end
def try(x)
  x.with
rescue NoMethodError => e
  e.message
end
p try(1), try("s"), try(nil), try(:a), try([1]), try(2.5)
p [1, "a", nil].map { |v| v.with rescue :raised }
x = [1, nil][1]
p x&.with
y = [nil, "s"][0]
p y&.with
p nil&.with
