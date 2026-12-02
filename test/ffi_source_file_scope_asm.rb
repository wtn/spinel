# spinel: not-cruby -- the spinel-native FFI DSL; the .expected is authored
# A file-scope asm statement in C the program includes, such as the
# `__asm__(".symver ...")` FreeBSD's <stdlib.h> declares, is a header item
# of the --incremental split.
module L
  ffi_source <<~C
    __asm__("");
    long twice(long n) { return 2 * n; }
  C
  ffi_func :twice, [:long], :long
end
p L.twice(21)
