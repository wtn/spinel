# spinel: linux
# spinel: not-cruby -- needs the ffi gem; the .rb.expected is CRuby 4.0.10 with ffi 1.17.4 on Linux aarch64
# ffi_lib opens the library a linker script names by its absolute path in a
# GROUP line: the script and the library it names are written here
require "ffi"
require "tmpdir"
require "fileutils"

DIR = Dir.mktmpdir
File.write(File.join(DIR, "stub.c"), "int xfn(void) { return 42; }\n")
system("#{ENV.fetch("CC", "cc")} -shared -fPIC -o #{DIR}/libstub.so #{DIR}/stub.c") or abort "cc failed"
File.write(File.join(DIR, "libsmall.so"), "GROUP ( #{DIR}/libstub.so )\n")

module Stub
  extend FFI::Library
  ffi_lib File.join(DIR, "libsmall.so")
  attach_function :xfn, [], :int
end

p Stub.xfn

# a relative request: glibc's message names the relative path
module Rel
  extend FFI::Library
end
Dir.chdir(DIR) { Rel.ffi_lib "./libsmall.so" }
Rel.attach_function :xfn, [], :int
p Rel.xfn
FileUtils.rm_rf(DIR)
