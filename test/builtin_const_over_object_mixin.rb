# A builtin class's own constant comes before one of a module in Object; File and IO take File::Constants' after what
# the program mixes into them.
module Q
  DIG = 8
  MAX = 8
  RDONLY = 8
  SEPARATOR = 8
  SEEK_SET = 8
  IGNORECASE = 8
  TOP = 8
end
include Q
p Float::DIG, ::Float::DIG, File::RDONLY, File::SEPARATOR, IO::SEEK_SET, Regexp::IGNORECASE
p Float.const_get(:DIG), Float.const_get(:DIG, false), File.const_get(:RDONLY), Object.const_get("Float::DIG")
p Object.const_get("Regexp::IGNORECASE"), Object.const_get("IO::SEEK_SET")
p DIG, RDONLY, Float::MAX > 9, Integer::MAX, String::TOP
p defined?(Float::DIG), Float.const_defined?(:DIG), File.const_get(:TOP)

class Float
  def digits_after = [DIG, MAX > 9, TOP]
  def self.own = DIG
end
p 1.5.digits_after, Float.own

class File
  p const_get(:RDONLY), RDONLY, SEPARATOR
end
