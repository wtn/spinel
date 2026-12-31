# IO.open which a required file defines
require_relative "io_open_required_def/reopen"

p IO.open(1)
p(IO.open(2) { |x| x })
