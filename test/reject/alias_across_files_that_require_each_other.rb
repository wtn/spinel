# The two files require each other: the one loaded first runs its own
# definitions after the other's, so which of the alias and the definition
# comes first depends on the file the program loads first.
def load_core = require_relative("../fixtures/alias_file_done/core_cycle")
def load_ext = require_relative("../fixtures/alias_file_done/ext_cycle")
load_core
load_ext
p Dt.new.xmlschema
