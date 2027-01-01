# A source that yields several values gives them to the block of a lazy map as
# several arguments, and to that of a lazy select as one Array.
def try(label)
  puts "#{label}: #{yield.inspect}"
rescue ArgumentError => e
  puts "#{label}: #{e.message}"
end

two = ->(a, b) { [a, b] }
one = ->(a) { a }
pairs = [5, 6].each_with_index
sources = {
  "pairs" => pairs,
  "hash" => { a: 1, b: 2 },
  "arrays" => [[1, 2], [3, 4]],
  "generator" => Enumerator.new { |y| y.yield(1, 2); y << [3, 4] },
}
sources.each do |name, source|
  %i[map flat_map filter_map take_while drop_while select find_all reject uniq].each do |m|
    try("#{name}.#{m} two") { source.lazy.public_send(m, &two).to_a }
    try("#{name}.#{m} one") { source.lazy.public_send(m, &one).to_a }
    try("#{name}.#{m} splat") { seen = []; [source.lazy.public_send(m) { |*x| seen << x; true }.to_a, seen] }
  end
  %i[count all? find min_by group_by partition to_h sort_by].each do |m|
    try("#{name}.#{m} two") { source.lazy.public_send(m, &two) }
    try("#{name}.#{m} one") { source.lazy.public_send(m, &one) }
  end
end

# with_index gives several values to the next stage, and zip one Array where its source gives one value
try("with_index") { [5, 6].lazy.with_index.map(&two).to_a }
try("with_index one") { [5, 6].lazy.with_index.map(&one).to_a }
try("zip") { [5, 6].lazy.zip([7, 8]).map(&two).to_a }
try("with_index select") { [5, 6].lazy.with_index(1).select { |*x| x.size == 1 }.map { |*x| x }.to_a }
try("with_index each") { seen = []; [5, 6].lazy.with_index.each { |*x| seen << x }; seen }

# Lazy.new: an Array is one value, several values are several
try("new") { Enumerator::Lazy.new(pairs) { |y, *v| y << v; y.yield(*v) }.map { |*x| x }.to_a }
try("new array") { Enumerator::Lazy.new([[1, 2]]) { |y, *v| y << v }.to_a }

# each_with_index with a block runs at once
seen = []
try("each_with_index") { [5, 6].lazy.each_with_index { |*x| seen << x } }
p seen
p [5, 6].lazy.find_all(&:even?).class

# the splat of a block over an Enumerator of pairs
try("each") { seen = []; pairs.each { |*x| seen << x }; seen }
try("map") { pairs.map { |*x| x } }
try("map keywords") { pairs.map { |*x, **k| [x, k] } }
try("select") { seen = []; pairs.select { |*x| seen << x }; seen }
try("hash map") { { a: 1 }.map { |*x| x } }
try("to_h") { pairs.to_h { |*x| x } }
