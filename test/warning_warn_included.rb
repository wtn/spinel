# in a class that includes or extends Warning, warn is Warning's own method; the flags are no globals of the program
$stderr = $stdout
class Includes
  include Warning
  def go = warn("included\n")
end
class Extends
  extend Warning
  def self.go = warn("extended\n")
end
def Warning.warn(message, category: nil) = puts("own #{message}")
Includes.new.go
Extends.go
warn "a"
p global_variables.grep(/warn/)
