# The program's own erb.rb runs the guard's file ahead of its class: ERB is
# not there when the guard runs, though the guard's file requires it first

def load_own = require_relative("lazy_require_own_erb_guard/own_erb")
def load_guard = require_relative("lazy_require_own_erb_guard/aeg/guard")

load_own
load_guard
p Aeg::Guard.has
p ERB::Escape.name
