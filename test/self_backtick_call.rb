# self.`("cmd") runs Kernel#` where self's class has no ` of its own
class Quoted
  def `(s) = "quoted:" + s
end

class Runner
  def run = self.`("echo run")
  def safe = self&.`("echo safe")
  def given(c) = self.`(c)
  def splat = self.`(*["echo splat"])
  def self.cls = self.`("echo cls")
end

class Below < Runner
  def `(s) = "below:" + s
end

class Cmd
  def to_str = "echo to_str"
end

p Quoted.new.`("z"), Runner.new.run, Below.new.run
r = Runner.new
p r.safe, r.splat, Runner.cls
p r.given("echo given"), r.given([1, "echo boxed"][1]), r.given(Cmd.new)
begin
  r.given([1, "s"][0])
rescue TypeError => e
  puts e.message
end

p self.`("echo main")
def top = self.`("echo top")
p top
p [1].map { |i| self.`("echo block #{i}") }
