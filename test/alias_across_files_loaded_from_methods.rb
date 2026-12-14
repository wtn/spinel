# A file loaded from a method that requires another file ahead of its own
# definitions runs after that file: the alias in the required file keeps the
# method it read, and the definition of the second file wins.
def load_core = require_relative("fixtures/alias_file_done/core")
def load_ext = require_relative("fixtures/alias_file_done/ext")
load_ext
load_core
p Dt.new.xmlschema, Dt.new.iso8601
