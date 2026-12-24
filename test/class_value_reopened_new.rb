# `new` on a builtin class held as a value runs the program's `new`, a def or a
# wrapper around the saved builtin's.
class Time
  class << self
    alias_method :orig_new, :new
    def new(*a)
      puts "wrap #{a.size}"
      orig_new(*a)
    end
  end
end

class Random
  def self.new(seed = 0) = [:mine, seed]
end

p [Time].map { |k| k.new(2001, 2, 3).year }
x = [Time, 1][0]
p x.new(2002, 2, 3).month
k = Time
p k.new(2004, 2, 3).day
p Time.new(2005, 2, 3).year
p [Random].map { |k| k.new(4) }
y = [Random, 1][0]
p y.new

class Z; end
p [Random, Z].map { |k| k.new.class }
