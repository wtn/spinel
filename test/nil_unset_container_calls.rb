# An Array or a Hash in a variable that nothing has written yet is nil: a method nil lacks raises NoMethodError
def try
  p yield
rescue NoMethodError => e
  puts e.message
end

class Store
  def fill
    @mixed = { 1 => 2, 2 => "s" }
    @names = { "a" => "b" }
    @marks = [:a]
  end

  def reads
    try { @mixed.merge({ 1 => 2 }) }
    try { @mixed.default }
    try { @mixed.any? }
    try { @names.uniq }
    try { @names.each_slice(1) { |a| a } }
    try { @names.chunk_while { |a, b| true }.to_a }
    try { @marks.sum { |e| 2 } }
    try { @marks.sum { |e| (puts :walked; 2) } }
    try { @names.reject! { |k, v| false } }
    try { @names.first }
    try { @mixed.detect { |k, v| k } }
    try { @mixed.find { |k, v| k } }
    try { @marks.collect_concat { |e| [e] } }
    try { @marks.flat_map { |e| [e] } }
    try { @names.to_h }
    try { @names.to_h { |k, v| [v, k] } }
    try { @mixed&.merge({ 1 => 2 }) }
  end
end

store = Store.new
store.reads
store.fill
store.reads

def fill
  $list = [1, "x"]
  $table = { a: 1 }
  @top = [1, 2]
  @pairs = { 1 => 0.5 }
end

def reads
  try { $list.map { |e| e.to_s } }
  try { $list.first }
  try { $list.any? }
  try { $list.to_h { |e| [e, 1] } }
  try { $table.merge({ b: 2 }) }
  try { $table.zip([1]) }
  try { $table.to_h { |k, v| [v, k] } }
  try { $table.each_slice(2) { |a| p a } }
  try { $list.sum { |e| 1 } }
  try { @top[0] }
  try { @top.sort_by { |e| -e } }
  try { @top.to_a }
  try { @top.to_h { |e| [e, 1] } }
  try { @pairs.default = 2 }
  try { @pairs.any? }
end

reads
fill
reads
