# gsub and sub with a block or a Hash on a receiver that is nil raise
# NoMethodError once the pattern has run.
class Page
  attr_accessor :title
  def slug = @title.gsub(" ") { "-" }
end

def try
  p yield
rescue NoMethodError, TypeError => e
  puts "#{e.class}: #{e.message}"
end

def show(x)
  print x, " "
  x
end

def answer = p(yield)

page = Page.new
blank = "b"
map = {"b" => "q"}
2.times do
  try { page.slug }
  try { page.title.gsub("b") { "z" } }
  try { page.title.sub("b") { "z" } }
  try { page.title.gsub(/b/) { |m| m * 2 } }
  try { page.title.sub(/b/) { $~[0].upcase } }
  try { page.title.gsub(/#{blank}/) { "z" } }
  try { page.title.gsub(show("b")) { "z" } }
  try { page.title&.gsub("b") { "z" } }
  try { page.title.gsub(blank, map) }
  try { page.title.sub(blank, map) }
  try { page.title.gsub(/b/, map) }
  try { page.title.sub(/b/, map) }
  page.title = "a b"
end

words = {"a" => "abc"}
try { words["a"].gsub("b") { "z" } }
try { words["x"].gsub("b") { "z" } }
try { [nil, "abc"][0].gsub(/b/) { "z" } }

# A bang on a global as the value of an inlined block
$text = +"abc"
answer { $text.sub!("b", "z") }
answer { $text.sub!("b", "z") }
answer { $text.gsub!(/[az]/, "y") }
answer { $text.tr!("y", "x") }
answer { $text.upcase! }
p $text
$text = nil
try { answer { $text.sub!("b", "z") } }

# ...or on a constant, an instance or a class variable
NAME = +"abc"
module Deep
  NAME = +"abc"
end
class Keeper
  @@kept = +"abc"
  def initialize = @own = +"abc"
  def go
    answer { @own.sub!("b", "z") }
    answer { @@kept.tr!("b", "z") }
    answer { @own.upcase! }
  end
end
answer { NAME.gsub!(/b/, "z") }
answer { NAME.sub!(/b/, map) }
answer { Deep::NAME.delete!("b") }
answer { Deep::NAME.capitalize! }
Keeper.new.go

# The pattern and the replacement run ahead of the NoMethodError of a boxed receiver
boxed = [nil, 1, "abc"]
def text(x) = (print x, " "; x)
def table = (print "table "; {"b" => "q"})
3.times do |i|
  try { boxed[i].gsub(/#{show("b")}/, table) }
  try { boxed[i].sub(/#{show("b")}/, text("z")) }
  try { boxed[i].gsub(/#{show("b")}/) { "z" } }
end
