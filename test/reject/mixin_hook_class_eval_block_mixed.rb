# spinel: reject-unsupported: a mixin in a class_eval block beside other statements
# ... the block holds a mixin of a module with a hook and a def: the hook does not run there.
module M
  def self.append_features(b); puts "af #{b}"; super; end
end
class B; end
B.class_eval do
  include M
  def x = 1
end
p :ok
