# with_object on the blockless map of an Enumerator: refused (CRuby prints :z).
p [1, 2].each_slice(1).map.with_object(:z) { |a, o| [a, o] }
