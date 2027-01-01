# A class's own load takes the call in its body.
class Config
  def self.load(name) = puts("config #{name}")
  load "zz"
  self.load "yy"
end
class Child < Config
  load "xx"
end
module Loads
  class << self
    def load(name) = puts("loads #{name}")
  end
  load "ww"
end
Config.load "vv"
