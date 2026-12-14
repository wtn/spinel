# The require ahead of the definition runs only when ARGV is empty, so the
# other file may load after it: the order of the alias and the definition is
# not known.
def load_ext = require_relative("../fixtures/alias_file_done/ext_maybe")
def load_core = require_relative("../fixtures/alias_file_done/core")
load_ext
load_core
p Dt.new.xmlschema
