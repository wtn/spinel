# A program's subclass of a builtin exception class under a namespace names
# the methods it inherits in private, public, protected and alias.
def show
  p yield
rescue NoMethodError => e
  puts e.message
end

class Gone < Errno::ENOENT
  private :message
  def words = message
end
class Late < IO::TimeoutError
  protected :message
  def peer(other) = other.message
end
class Shown < Encoding::CompatibilityError
  private :message, :backtrace
  public :message
end
class Sub < Gone
  public :message
end
class Os < Errno::EPIPE
  private :errno
end
class Call < SystemCallError
  private :message
end
class Load < LoadError
  private(*%i[message full_message])
end
class Named < Errno::EACCES
  alias_method :plain, :message
  def message = "own #{plain}"
end
class Dom < ::Math::DomainError
  alias text message
  private :message
end
class Bare < IO::EAGAINWaitReadable
  undef_method :message
end

show { Gone.new("x").message }
show { Gone.new("x").words }
show { Gone.new("x").send(:message) }
show { Late.new("x").message }
show { Late.new("x").peer(Late.new("y")) }
show { Shown.new("x").message }
show { Shown.new("x").backtrace }
show { Sub.new("x").message }
show { Os.new("x").errno }
show { Os.new("x").send(:errno) }
show { Load.new("x").message }
show { Load.new("x").full_message }
show { Named.new("x").message }
show { Named.new("x").plain }
show { Dom.new("x").text }
show { Dom.new("x").message }
show { Bare.new("x").message }

begin
  raise Gone, "file"
rescue Errno::ENOENT => e
  show { e.words }
end

begin
  class Gone
    private :nothing
  end
rescue NameError => e
  puts e.message
end

# a class of the program's own with a builtin's name is the superclass
module Mine
  module Errno
    class ENOENT < StandardError
      def message = "mine"
    end
  end
  class Lost < Errno::ENOENT
    alias text message
    private :message
  end
  class Real < ::Errno::ENOENT
    alias text message
  end
end
show { Mine::Lost.new("x").text }
show { Mine::Lost.new("x").message }
show { Mine::Real.new("x").text }

# the visibility asked of a class or an object the run picks
class Hides < KeyError
  def full_message(*) = "own"
  private :full_message
end
class Plain < Errno::EPIPE
end
[Gone, Late, Shown, Sub, Load, Hides, Plain].each do |k|
  p [k, k.method_defined?(:message), k.private_method_defined?(:message), k.protected_method_defined?(:message),
     k.public_method_defined?(:full_message), k.method_defined?(:backtrace), k.method_defined?(:nothing)]
  x = k.new("x")
  p [x.respond_to?(:message), x.respond_to?(:message, true), x.respond_to?(:full_message), x.respond_to?(:nothing)]
end
