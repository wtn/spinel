# warn passes category: to a Warning.warn from define_singleton_method, whose
# block has the arity of a method
seen = []
Warning.define_singleton_method(:warn) { |message, category: nil| seen << [message, category] }
warn "a"
warn "b", category: :experimental
p seen, Warning.method(:warn).arity
Warning.define_singleton_method(:warn) { |message| seen << message }
warn "c", category: :experimental
p seen.last, Warning.method(:warn).arity
class C
  define_method(:optional) { |a, b = 1| }
  define_method(:keyword) { |a, k: 1| }
  define_method(:required) { |a, k:| }
  define_method(:rest) { |**o| }
end
p %i[optional keyword required rest].map { |m| [C.instance_method(m).arity, C.new.method(m).arity] }
