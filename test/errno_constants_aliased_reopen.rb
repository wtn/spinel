# A constant the enclosing body writes (`App = ::Actual` inside B) may be
# another module, so `module App::Inner` inside B is taken as written,
# B::App::Inner, the same path as the header that defines its Errno.
module App
  module Inner; end
end
module Actual; end
module B
  App = ::Actual
end
module B::App::Inner
  module Errno
    EWOULDBLOCK = 7
  end
end
module B
  module App::Inner
    p Errno::EWOULDBLOCK
  end
end

# a constant written in the reopened body with the header's first segment as
# its name (`Loop = ::Loop` inside `module Loop::Inner`)
module Loop
  module Inner; end
end
module D
  module Loop::Inner
    Loop = ::Loop
    p Errno::EWOULDBLOCK
  end
end
