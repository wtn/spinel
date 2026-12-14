# A module's mixin hooks (append_features, included, prepend_features, prepended,
# extend_object, extended) run for a mixin made through send, a class_eval
# block or a list of modules, last module first, as for a plain include.

module M
  def self.append_features(b); puts "af #{b}"; super; end
  def self.included(b); puts "inc #{b}"; end
  def self.prepend_features(b); puts "pf #{b}"; super; end
  def self.prepended(b); puts "pre #{b}"; end
  def self.extend_object(o); puts "eo #{o}"; super; end
  def self.extended(o); puts "ext #{o}"; end
  def mm = :mm
end
module N
  def self.append_features(b); puts "afN #{b}"; super; end
  def self.included(b); puts "incN #{b}"; end
  def self.prepend_features(b); puts "pfN #{b}"; super; end
  def self.prepended(b); puts "preN #{b}"; end
  def self.extend_object(o); puts "eoN #{o}"; super; end
  def self.extended(o); puts "extN #{o}"; end
  def nn = :nn
end

class Send1; send(:include, M); end
class Send2; send(:include, M, N); end
class Plain2; include M, N; end
class Usend; __send__(:include, M); end
class Cesend; end
Cesend.send(:include, M)
class Ceblk; end
Ceblk.class_eval { include M }
class Ceblk2; end
Ceblk2.class_eval do
  include M
  include N
end
class CeIn; class_eval { include M }; end
class Meblk; end
Meblk.module_eval { include M }
module Xmod; end
Xmod.class_eval { include M }
class Pre; send(:prepend, M); end
class PreBlk; end
PreBlk.class_eval { prepend M }
class Ext1; send(:extend, M); end
class Ext2; send(:extend, M, N); end
class ExtBlk; end
ExtBlk.class_eval { extend M }
[Send1, Send2, Plain2, Usend, Cesend, Ceblk, Ceblk2, CeIn, Meblk, Xmod, Pre, PreBlk, Ext1, Ext2, ExtBlk].each do |k|
  puts "#{k} #{k.ancestors.first(4).inspect} #{k.is_a?(M)}"
end
