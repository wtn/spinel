# A qualified reopen inside another body (`module App::Inner` inside
# `module B`) is the body of App::Inner, as the enclosing bodies resolve
# App, so a relative Errno there reads App::Inner's own Errno.
module App
  module Inner
    module Errno
      EWOULDBLOCK = 7
      ECHRNG = 123
    end
  end
end

module B
  module App::Inner
    p Errno::EWOULDBLOCK
    p Errno::ECHRNG
  end
end

# rooted, the header starts over at the top level
module D
  module ::App::Inner
    p Errno::EWOULDBLOCK
  end
end

# where C defines its own App, the reopen is C::App::Inner, which has no
# Errno of its own, so the top-level Errno folds
module C
  module App
    module Inner
    end
  end
  module App::Inner
    p Errno::EWOULDBLOCK
    p Errno::EWOULDBLOCK == Errno::EAGAIN
  end
end

# a path inside a qualified reopen resolves against the same paths as the
# owner it defines, also where a top-level Local is there too
module Host
  module Inner; end
end
module Local; end
module B
  module Host::Inner
    module Local; end
    module Local::Thing; end
    Local::Thing::Errno = App::Inner::Errno
    module Local::Thing
      p Errno::EWOULDBLOCK
    end
  end
end

# the same where the reopens nest 8 deep
module Deep; module Inner; end; end
module A1; end
module A2; end
module A3; end
module A4; end
module A5; end
module A6; end
module A7; end
module A8; end
module B
  module Deep::Inner
    module A1; end
    module A1::Thing
      module A2; end
      module A2::Thing
        module A3; end
        module A3::Thing
          module A4; end
          module A4::Thing
            module A5; end
            module A5::Thing
              module A6; end
              module A6::Thing
                module A7; end
                module A7::Thing
                  module A8; end
                  module A8::Thing; end
                  A8::Thing::Errno = App::Inner::Errno
                  module A8::Thing
                    p Errno::EWOULDBLOCK
                  end
                end
              end
            end
          end
        end
      end
    end
  end
end
