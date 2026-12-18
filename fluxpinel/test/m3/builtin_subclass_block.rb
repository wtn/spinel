def t(l); r = yield; puts "#{l}: #{r.inspect}"; rescue Exception => e; puts "#{l}: #{e.class}: #{e.message[0,90]}"; end
class MyA < Array; end
class MyH < Hash; end
class PA < Array
  def each(&b); super; end
  def map(&b); super; end
  def select(&b); super; end
  def each_with_index(&b); super; end
  def sort_by(&b); super; end
  def group_by(&b); super; end
end
class PH < Hash
  def each(&b); super; end
  def each_pair(&b); super; end
  def map(&b); super; end
  def select(&b); super; end
  def transform_values(&b); super; end
  def sort_by(&b); super; end
  def group_by(&b); super; end
  def each_with_index(&b); super; end
end
a = MyA.new([3, 1, 2]); h = MyH.new; h[:a] = 1; h[:b] = 2
pa = PA.new([3, 1, 2]); ph = PH.new; ph[:a] = 1; ph[:b] = 2
t("A each_index") { r=[]; a.each_index { |i| r << i }; r }
t("A collect!") { MyA.new([1,2]).collect! { |x| x + 1 } }
t("A reject!") { MyA.new([1,2]).reject! { |x| x > 1 } }
t("A keep_if") { MyA.new([1,2]).keep_if { |x| x > 1 } }
t("A sort blk") { a.sort { |x, y| y <=> x } }
t("A sort!") { MyA.new([1,3,2]).sort! { |x, y| y <=> x } }
t("A max blk") { a.max { |x, y| x <=> y } }
t("A max_by") { a.max_by { |x| x } }
t("A minmax_by") { a.minmax_by { |x| x } }
t("A uniq blk") { a.uniq { |x| x.odd? } }
t("A uniq!") { MyA.new([1,2,3]).uniq! { |x| x.odd? } }
t("A take_while") { a.take_while { |x| x > 2 } }
t("A drop_while") { a.drop_while { |x| x > 2 } }
t("A find_index") { a.find_index { |x| x == 1 } }
t("A index blk") { a.index { |x| x == 1 } }
t("A rindex") { a.rindex { |x| x == 1 } }
t("A bsearch") { MyA.new([1,2,3]).bsearch { |x| x >= 2 } }
t("A delete blk") { MyA.new([1,2]).delete(9) { :nf } }
t("A fill blk") { MyA.new([1,2]).fill { |i| i * 3 } }
t("A each_cons") { r=[]; a.each_cons(2) { |x| r << x }; r }
t("A chunk_while") { a.chunk_while { |x, y| y == x + 1 }.to_a }
t("A slice_when") { a.slice_when { |x, y| y < x }.to_a }
t("A sum") { a.sum { |x| x } }
t("A none?") { a.none? { |x| x > 5 } }
t("A all?") { a.all? { |x| x > 0 } }
t("A one?") { a.one? { |x| x > 2 } }
t("A filter_map") { a.filter_map { |x| x if x > 1 } }
t("A collect") { a.collect { |x| x } }
t("A detect") { a.detect { |x| x > 1 } }
t("A find_all") { a.find_all { |x| x > 1 } }
t("A take") { a.take(2) }
t("A reduce") { a.reduce(0) { |s, x| s + x } }
t("A zip blk") { r=[]; a.zip([1,2,3]) { |x| r << x }; r }
t("A product blk") { r=[]; a.product([1]) { |x| r << x }; r }
t("A combination") { r=[]; a.combination(2) { |x| r << x }; r }
t("A permutation") { r=[]; a.permutation(2) { |x| r << x }; r }
t("A each_slice") { r=[]; a.each_slice(2) { |x| r << x }; r }
t("A step") { a.sum { |x| x } }
t("A flat_map") { a.flat_map { |x| [x] } }
t("A sort_by!") { MyA.new([2,1]).sort_by! { |x| x } }
t("A map!") { MyA.new([1]).map! { |x| x } }
t("A select!") { MyA.new([1,2]).select! { |x| x > 1 } }
t("A filter!") { MyA.new([1,2]).filter! { |x| x > 1 } }
t("A delete_if") { MyA.new([1,2]).delete_if { |x| x > 1 } }
t("A cycle") { r=[]; a.cycle(1) { |x| r << x }; r }
t("A reverse_each") { r=[]; a.reverse_each { |x| r << x }; r }
t("A each_with_object") { a.each_with_object([]) { |x, m| m << x } }
t("A partition") { a.partition { |x| x > 1 } }
t("A min_by") { a.min_by { |x| x } }
t("A count") { a.count { |x| x > 1 } }
t("A inject sym") { a.inject(:+) }
t("A lazy") { a.lazy.map { |x| x }.to_a }
t("A each_with_index") { r=[]; a.each_with_index { |x, i| r << i }; r }
t("A pack") { a.pack('C*') }
t("A dig") { a.dig(0) }
t("A sample blk") { a.shuffle.size }
t("H any?") { h.any? { |k, v| v > 1 } }
t("H all?") { h.all? { |k, v| v > 0 } }
t("H none?") { h.none? { |k, v| v > 5 } }
t("H map!") { 1 }
t("H min_by") { h.min_by { |k, v| v } }
t("H max_by") { h.max_by { |k, v| v } }
t("H sum") { h.sum { |k, v| v } }
t("H find_all") { h.find_all { |k, v| v > 1 } }
t("H detect") { h.detect { |k, v| v > 1 } }
t("H collect") { h.collect { |k, v| k } }
t("H flat_map") { h.flat_map { |k, v| [k] } }
t("H filter_map") { h.filter_map { |k, v| k } }
t("H reduce") { h.reduce(0) { |s, (k, v)| s + v } }
t("H zip") { h.zip(h) { |x| } }
t("H each_cons") { r=[]; h.each_cons(2) { |x| r << x }; r }
t("H sort blk") { h.sort { |x, y| y <=> x } }
t("H uniq") { h.uniq { |k, v| v.odd? } }
t("H take_while") { h.take_while { |k, v| v < 2 } }
t("H drop_while") { h.drop_while { |k, v| v < 2 } }
t("H reject!") { x = MyH.new; x[:a]=1; x.reject! { |k, v| v > 5 } }
t("H select!") { x = MyH.new; x[:a]=1; x.select! { |k, v| v > 5 } }
t("H filter!") { x = MyH.new; x[:a]=1; x.filter! { |k, v| v > 5 } }
t("H compact") { h.compact }
t("H transform_values!") { x = MyH.new; x[:a]=1; x.transform_values! { |v| v + 1 } }
t("H transform_keys!") { x = MyH.new; x[:a]=1; x.transform_keys! { |k| k.to_s } }
t("H transform_keys blk") { h.transform_keys { |k| k.to_s } }
t("H group_by") { h.group_by { |k, v| v } }
t("H partition") { h.partition { |k, v| v > 1 } }
t("H find") { h.find { |k, v| v > 1 } }
t("H count") { h.count { |k, v| v > 1 } }
t("H sum2") { h.sum { |k, v| v } }
t("H each_with_object") { h.each_with_object([]) { |(k, v), m| m << k } }
t("H dig") { h.dig(:a) }
t("H delete blk") { x = MyH.new; x.delete(:z) { :nf } }
t("H to_a") { h.to_a }
t("H min") { h.min { |x, y| x <=> y } }
t("H minmax") { h.minmax_by { |k, v| v } }
t("H cycle") { r=[]; h.cycle(1) { |x| r << x }; r }
t("H lazy") { h.lazy.map { |k, v| v }.to_a }
t("H each_slice") { r=[]; h.each_slice(1) { |x| r << x }; r }
t("H default_proc") { MyH.new { |hh, k| k }.default_proc.class }
t("H sort_by") { h.sort_by { |k, v| v } }
t("H filter") { h.filter { |k, v| v > 1 } }
t("H reverse_each") { r=[]; h.reverse_each { |x| r << x }; r }
t("a.each") { r = []; a.each { |x| r << x }; r }
t("a.map") { a.map { |x| x * 2 } }
t("a.select") { a.select(&:odd?) }
t("a.each_with_index") { r = []; a.each_with_index { |x, i| r << [x, i] }; r }
t("a.sort_by") { a.sort_by { |x| -x } }
t("a.group_by") { a.group_by(&:odd?) }
t("a.each_slice") { r = []; a.each_slice(2) { |x| r << x }; r }
t("a.reject") { a.reject(&:odd?) }
t("a.inject") { a.inject { |s, x| s + x } }
t("a.sum blk") { a.sum { |x| x * 2 } }
t("a.partition") { a.partition(&:odd?) }
t("a.min_by") { a.min_by { |x| -x } }
t("a.flat_map") { a.flat_map { |x| [x, x] } }
t("a.each_with_object") { a.each_with_object([]) { |x, m| m << x } }
t("a.find") { a.find { |x| x < 3 } }
t("a.count blk") { a.count(&:odd?) }
t("a.each ret") { a.each { }.class }
t("a.select class") { a.select { true }.class }
t("a.map! ") { MyA.new([1]).map! { |x| x + 1 } }
t("a.select!") { MyA.new([1, 2]).select! { |x| x > 1 } }
t("a.sort_by!") { MyA.new([2, 1]).sort_by! { |x| x } }
t("a.delete_if") { MyA.new([2, 1]).delete_if { |x| x > 1 } }
t("a.reverse_each") { r = []; a.reverse_each { |x| r << x }; r }
t("a.zip blk") { r = []; a.zip(a) { |x| r << x }; r }
t("a.cycle") { r = []; a.cycle(1) { |x| r << x }; r }
t("h.each") { r = []; h.each { |k, v| r << [k, v] }; r }
t("h.each_pair") { r = []; h.each_pair { |k, v| r << [k, v] }; r }
t("h.map") { h.map { |k, v| [k, v * 2] } }
t("h.select") { h.select { |k, v| v > 1 } }
t("h.select class") { h.select { true }.class }
t("h.each_with_index") { r = []; h.each_with_index { |(k, v), i| r << [k, v, i] }; r }
t("h.sort_by") { h.sort_by { |k, v| -v } }
t("h.group_by") { h.group_by { |k, v| v.odd? } }
t("h.transform_values") { h.transform_values { |v| v * 2 } }
t("h.transform_values class") { h.transform_values { |v| v }.class }
t("h.transform_keys") { h.transform_keys(&:to_s) }
t("h.filter_map") { h.filter_map { |k, v| k if v > 1 } }
t("h.reject") { h.reject { |k, v| v > 1 } }
t("h.min_by") { h.min_by { |k, v| -v } }
t("h.sum") { h.sum { |k, v| v } }
t("h.count") { h.count { |k, v| v > 1 } }
t("h.find") { h.find { |k, v| v > 1 } }
t("h.any?") { h.any? { |k, v| v > 1 } }
t("h.each_with_object") { h.each_with_object([]) { |(k, v), m| m << k } }
t("h.to_h blk") { h.to_h { |k, v| [v, k] } }
t("h.each_key") { r = []; h.each_key { |k| r << k }; r }
t("h.each_value") { r = []; h.each_value { |k| r << k }; r }
t("h.delete_if") { x = MyH.new; x[:a] = 1; x.delete_if { |k, v| v == 1 } }
t("h.keep_if") { x = MyH.new; x[:a] = 1; x.keep_if { |k, v| v == 1 } }
t("h.merge blk") { h.merge({ a: 5 }) { |k, o, n| o + n } }
t("h.update blk") { x = MyH.new; x[:a] = 1; x.update({ a: 5 }) { |k, o, n| o + n } }
t("h.fetch blk") { h.fetch(:z) { |k| k } }
t("h.default blk") { MyH.new { |hh, k| k.to_s }[:q] }
t("h.partition") { h.partition { |k, v| v > 1 } }
t("h.flat_map") { h.flat_map { |k, v| [k] } }
t("h.sort_by class") { h.sort_by { |k, v| v }.class }
t("h.filter_map") { h.filter_map { |k, v| v } }
t("h.each_slice") { r = []; h.each_slice(1) { |x| r << x }; r }
t("pa.each") { r = []; pa.each { |x| r << x }; r }
t("pa.map") { pa.map { |x| x * 2 } }
t("pa.select") { pa.select(&:odd?) }
t("pa.each_with_index") { r = []; pa.each_with_index { |x, i| r << [x, i] }; r }
t("pa.sort_by") { pa.sort_by { |x| -x } }
t("pa.group_by") { pa.group_by(&:odd?) }
t("ph.each") { r = []; ph.each { |k, v| r << [k, v] }; r }
t("ph.each_pair") { r = []; ph.each_pair { |k, v| r << [k, v] }; r }
t("ph.map") { ph.map { |k, v| [k, v * 2] } }
t("ph.select") { ph.select { |k, v| v > 1 } }
t("ph.transform_values") { ph.transform_values { |v| v * 2 } }
t("ph.sort_by") { ph.sort_by { |k, v| -v } }
t("ph.group_by") { ph.group_by { |k, v| v.odd? } }
t("ph.each_with_index") { r = []; ph.each_with_index { |(k, v), i| r << [k, v, i] }; r }
class AX < Array; def extra = 5; end
t("AX uniq") { AX.new([1, 1, 2]).uniq { |x| x } }
