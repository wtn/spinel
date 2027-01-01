# A String writer given a String-or-nil argument that is nil raises TypeError
# and leaves the receiver as it was; a frozen receiver raises FrozenError first.
def try(s)
  yield s
  puts "no error, #{s.inspect}"
rescue TypeError, FrozenError => e
  puts "#{e.class}: #{e.message}, #{s.inspect}"
end

NAMES = { "a" => "b" }

def append(s, x) = try(s) { |r| r << x }

append(+"s", "t")
append(+"s", proc { nil }.call)
append("s", proc { nil }.call)

%w[a z].each do |k|
  try(+"ab") { |r| r << NAMES[k] }
  try(+"ab") { |r| r << "c" << NAMES[k] << "d" }
  try(+"ab") { |r| r.concat(NAMES[k]) }
  try(+"ab") { |r| r.concat("c", NAMES[k]) }
  try(+"ab") { |r| r.prepend(NAMES[k]) }
  try(+"ab") { |r| r.prepend("c", NAMES[k]) }
  try(+"ab") { |r| r.insert(1, NAMES[k]) }
  try(+"ab") { |r| r[0] = NAMES[k] }
  try(+"ab") { |r| r["b"] = NAMES[k] }
  try(+"ab") { |r| r << "<#{NAMES[k]}>" }
  try("ab") { |r| r.concat(NAMES[k]) }
  try("ab") { |r| r.prepend("c", NAMES[k]) }
end

def held(k)
  box = [+"ab", 5][0]
  hash = { s: +"ab" }
  [-> { box.concat(NAMES[k]) }, -> { box.prepend("c", NAMES[k]) }, -> { hash[:s].concat("c", NAMES[k]) }].each do |w|
    w.call
  rescue TypeError => e
    puts e.message
  end
  p box, hash
end
held("a")
held("z")

p "aXb".gsub("X") { NAMES["z"] }
