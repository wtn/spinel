class Object; def with = :with; end
class NilClass; undef_method :with; end
p nil&.with
x = [1, nil][1]
p x&.with
y = [1, nil][0]
p y&.with
z = ["s", nil][1]
p z&.with
