# A rescued require of no file, in a module body, is caught under
# --strict-require when another module (Gem, as RubyGems has it) defines its
# own LoadError: the rescue's lookup does not find Gem::LoadError. Neither
# `extend self`, Array#prepend nor a prepend of a new module (in a method
# the program never calls) puts Gem in it.
p Gem.win_platform?

module Lib
  class LoadError < ::LoadError; end
end

module Probe
  extend self

  def self.available?
    require "spinel_missing_library_for_rescue"
    true
  rescue LoadError
    false
  end
end

class Probe2
  def hi = 1

  def available?
    require "spinel_missing_library_for_rescue"
    true
  rescue LoadError => e
    e.class.name
  end
end

def wrap
  mod = nil
  mod ||= Module.new
  Probe2.prepend(mod)
end

p [1].prepend(0)
p Probe.available?
p Probe2.new.available?
p Probe2.new.hi
