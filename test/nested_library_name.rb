require "json"
module T
  module StringIO; end
  class Addrinfo; end
  module JSON; end
  A = 2
  p StringIO, defined?(StringIO), defined?(Addrinfo)
end
A = 1
p defined?(StringIO), defined?(Addrinfo), defined?(T::StringIO)

class Holder
  include T
  def got = [Object.const_get(:JSON), Object.const_get("JSON"), Object.const_get(:A), JSON]
end
p Holder.new.got

module U
  module Zed; end
  B = 3
end
include U
p Zed, ::Zed
p defined?(::Zed), defined?(::B), Object.const_get(:Zed), Object.const_get(:B)
