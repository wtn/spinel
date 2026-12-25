# A method hook that returns ahead of a define_method by a computed name,
# made by define_singleton_method, by define_method in `class << self`, by an
# extended module, and by an alias in a reopening, in `class << K` or in
# `class << ::K` of another class
class Dsm
  define_singleton_method(:method_added) do |n|
    next if n.start_with?("w_")
    define_method("w_#{n}") { 1 }
  end
  def w_x = 1
end
p Dsm.new.w_x

class Dm
  class << self
    define_method(:method_added) do |n|
      next if n.start_with?("w_")
      define_method("w_#{n}") { 1 }
    end
  end
  def w_x = 2
end
p Dm.new.w_x

module Hook
  def method_added(n)
    return if n.start_with?("w_")
    define_method("w_#{n}") { 1 }
  end
end
class Ext
  extend Hook
  def w_x = 3
end
class Ext2
  extend Hook
  def w_x = 4
end
p Ext.new.w_x, Ext2.new.w_x

class Single
  define_singleton_method(:singleton_method_added) do |n|
    next if n == :singleton_method_added || n.start_with?("w_")
    define_method("w_#{n}") { 1 }
  end
  def self.w_x = 5
end
p Single.w_x

class Later
  def self.hook(n)
    return if n.start_with?("w_")
    x = define_method("w_#{n}") { 1 }
    p x
  end
end
class Later
  class << self
    alias method_added hook
  end
  def w_x = 6
end
p Later.new.w_x

module Space
  class Later
    def self.hook(n)
      return if n.start_with?("w_")
      [1].each { |i| define_method("w_#{n}#{i}") { i } }
    end
    class << Later
      alias method_added hook
    end
    def w_x = 7
  end
end
p Space::Later.new.w_x

class Far
  def self.hook(n)
    return if n.start_with?("w_")
    define_method("w_#{n}") { 1 }
  end
end
class Host
  class << ::Far
    alias method_added hook
  end
end
class Far
  def w_x = 8
end
p Far.new.w_x

# the hook's own class opened by a `::` path, and one under a module
class Host
  class ::Near
    def self.hook(n)
      return if n.start_with?("w_")
      define_method("w_#{n}") { 1 }
    end
  end
  class Far
    class << ::Near
      alias method_added hook
    end
  end
end
class Near
  def w_x = 9
end
p Near.new.w_x

module Space
  class Deep
    def self.hook(n)
      return if n.start_with?("w_")
      define_method("w_#{n}") { 1 }
    end
  end
end
class Space::Wide
  def self.hook(n)
    return if n.start_with?("w_")
    define_method("w_#{n}") { 1 }
  end
end
class Host
  class << ::Space::Deep
    alias method_added hook
  end
  class << ::Space::Wide
    alias method_added hook
  end
end
module Space
  class Deep
    def w_x = 10
  end
  class Wide
    def w_x = 11
  end
end
p Space::Deep.new.w_x, Space::Wide.new.w_x

# a second argument beside `&` of nil, a Symbol or a Proc literal
class Beside
  def self.method_added(n)
    return if n.start_with?("w_")
    define_method("w_#{n}", proc { 1 }, &nil)
    define_method("v_#{n}", proc { 1 }, &:to_s)
    define_method("u_#{n}", proc { 1 }, &proc { 2 })
    define_method("t_#{n}", proc { 1 }, &-> { 2 })
  end
  def w_x = 12
end
p Beside.new.w_x
