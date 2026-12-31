class Base
  def fmt = format("%03d", 7)
  def short = sprintf("%x", 255)
  def nap = sleep(0)
  def lines = readlines
  def num = Integer("42")
  def os = system("exit 0")
  def self.label = format("<%s>", "base")
end

class Never < Base
  def format(*) = 5
  def sprintf(*) = 5
  def readlines = 5
  def system(*) = 5
  def self.format(*) = 5
end

class NeverEither < Never
  def sleep(*) = "s"
  def Integer(*) = [1]
end

b = Base.new
p b.fmt, b.short, b.nap, b.lines, b.num, b.os
p Base.label
