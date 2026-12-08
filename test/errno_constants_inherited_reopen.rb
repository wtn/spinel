# `module App::Inner` inside a class with a superclass, or inside a module
# that includes another, may reopen the ancestor's App::Inner, so it is
# taken as written, the same path as the header that defines its Errno.
module App
  module Inner; end
end

class Base
  module App
    module Inner; end
  end
end
class B < Base; end
module B::App::Inner
  module Errno
    EWOULDBLOCK = 7
  end
end
class B
  module App::Inner
    p Errno::EWOULDBLOCK
  end
end

module Mix
  module App
    module Inner; end
  end
end
module C
  include Mix
end
module C::App::Inner; end
C::App::Inner::Errno = B::App::Inner::Errno
module C
  module App::Inner
    p Errno::EWOULDBLOCK
  end
end
