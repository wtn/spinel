# spinel: not-cruby -- CRuby runs Plugin.included by the send and extends its argument; Spinel raises NotImplementedError
# A send of a name the run gives that resolves to a module's included hook,
# whose body extends its base, on the module. The include splices the hook,
# and the send's arm raises.

module Plugin
  def self.included(base)
    base.extend ClassMethods
  end

  module ClassMethods
    def hello = :hello
  end
end

class Host
  include Plugin
end

p Host.hello
name = [:included, :equal?].first
target = [Plugin, Host].first
begin
  target.send(name, Object.new)
rescue NotImplementedError => e
  puts e.message
end
p target.send([:equal?, :included].first, 3)

# Inside a namespace with its own NotImplementedError, the raise is still the builtin's.
module Outer
  class NotImplementedError < StandardError; end
  def self.go(name, target)
    target.send(name, Object.new)
  rescue ::NotImplementedError
    puts "builtin NotImplementedError"
  rescue StandardError => e
    puts "other #{e.class}"
  end
end
Outer.go(name, target)
