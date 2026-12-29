if ARGV.size > 0
  class Integer
    def stamp = :b
  end
  class Float
    def ftag = :fb
  end
  class Foo
    def stamp = :ub
  end
end
if ARGV.size >= 0
  class Integer
    def stamp_t = :tb
  end
end
