# respond_to? with a run-time name, asked before the class undefines a private method classes have.
class K; end
module M; end
def q(k, n, a) = k.respond_to?(n, a)
i = [:inherited, :zork][ARGV.size]
r = [:private, :zork][ARGV.size]
p q(K, i, true), q(K, r, true), q(M, r, true), q(K, i, false), q(M, i, true)
class << K; undef_method :inherited; undef_method :private; end
class << M; undef_method :private; end
p K.instance_of?(Class)
