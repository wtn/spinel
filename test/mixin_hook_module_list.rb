# include A, B and send(:include, A, B) run each module's append_features, last
# module first, bare, on self and on a constant.

module A; def self.append_features(base); puts "A.af"; super; end; end
module B; def self.append_features(base); puts "B.af"; super; end; end
class C; include A, B; end
class D; self.include A, B; end
class E; send(:include, A, B); end
class F; self.send(:include, A, B); end
class G; end
G.include A, B
p C.ancestors.first(3), D.ancestors.first(3), E.ancestors.first(3), F.ancestors.first(3), G.ancestors.first(3)
