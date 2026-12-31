# a backtick in a class runs a subclass's ` on the subclass's instances
# only: the class's own instance runs Kernel#`
class Plain
  def go = `echo hi`
  def twice = [1, 2].map { `echo #{_1}` }
end
class Text < Plain
  def `(cmd) = "ran " + cmd
end
class Number < Plain
  def `(cmd) = cmd.size
end
class Nothing < Plain
  def `(cmd) = nil
end

p Plain.new.go
p Text.new.go, Number.new.go, Nothing.new.go
[Plain.new, Text.new, Number.new, Nothing.new].each { |o| p o.go }
p Plain.new.twice, Text.new.twice

module Shell
  def run = `echo mod`
end
class Host
  include Shell
end
class Fake < Host
  def `(cmd) = :fake
end
p Host.new.run, Fake.new.run
