# A class variable in a Class.new block is not the class's own: CRuby raises at the top level.
a = Class.new { @@n = 0; def self.bump = @@n += 1 }
b = Class.new(a)
b.bump
p a.bump
