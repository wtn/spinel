# Blockless filter_map, flat_map, each_with_index and each_entry over an
# endless Range: the Enumerator, with size Infinity.
p (1..).filter_map.size, (1..).filter_map.inspect
p (1..).flat_map.size, (1..).flat_map.inspect
p (1..).collect_concat.size
p (1..).each_with_index.size, (1..).each_with_index.inspect
p (1..).each_with_index.first(2)
p (1..).each_entry.size, (1..).each_entry.inspect
p (1..).each_entry.first(2)
p (1..3).each_with_index.inspect, (1..3).each_entry.inspect, (1..3).filter_map.size
