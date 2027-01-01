# A method named as one of Hash's, in a class that is no Hash, leaves spawn's check of unknown option keys on.
require "set"
require "json"

class Walker
  attr_reader :update
  def each; end
  def [](i) = i
  def self.merge; end
  class << self
    def delete; end
  end
end
Pair = Struct.new(:pop, :store)
Point = Data.define(:dup)
module Steps
  def each_pair; end
end
class Stair
  include Steps
  define_method(:reject) { 1 }
  alias clone reject
end

def try
  yield
  "ran"
rescue ArgumentError => e
  e.message
end

p try { system("true", bogus: 1) }
p try { Process.wait(spawn("true", bogus: 1)) }
p try { Process.wait(Process.spawn("true", "bogus": 1)) }
p try { exec("true", bogus: 1) }
p try { Process.wait(spawn("true", exception: true)) }
p try { Process.wait(spawn("true", nil => 1)) }
p system("true", exception: true)
p try { Process.wait(spawn("echo ran; echo no >&2", err: File::NULL)) }
p [Walker.new.update, Pair.new(1, 2).pop, Point.new(dup: 3).dup, Stair.new.clone]
