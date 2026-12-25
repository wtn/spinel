# A def under `defined?(ERB::Escape) && ...` in a file a method body
# requires, which itself requires erb ahead of the guard, where another
# such file may load erb first: ERB::Escape is there when the guard runs
$LOAD_PATH.unshift File.join(__dir__, "lazy_require_erb_escape_guard")

def load_show = require("aeg/show")
def load_utils = require("aeg/utils")

load_show
load_utils
p Aeg::Utils.escape_html("a<b&c")
p Aeg::Utils.escape("x")
p Aeg::Show.new.call(["<", 1])
