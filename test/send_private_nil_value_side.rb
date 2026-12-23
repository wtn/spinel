# A send of a name that a builtin has and that NilClass has as a private
# method: a value that is not nil runs the builtin, which checks its
# arguments, and nil runs the private method.
class NilClass
  private

  def digits(a = 1) = [:nil, a]
  def floor(a) = [:nil, a]
  def round(*a) = [:nil, a]
  def abs(a = 1) = [:nil, a]
  def size(a) = [:nil, a]
  def join(a = ",") = [:nil, a]
  def concat(a) = [:nil, a]
  def %(a) = [:nil, a]
end

def int(f) = f ? 13 : nil
def flo(f) = f ? 1.5 : nil
def str(f) = f ? "xy" : nil
def arr(f) = f ? [7] : nil

def try
  p yield
rescue NoMethodError, TypeError, ArgumentError => e
  puts e.class
end

[true, false].each do |f|
  try { int(f).send(:digits, 2) }
  try { flo(f).send(:floor, :z) }
  try { flo(f).send(:round, "w") }
  try { int(f).send(:round, 1) }
  try { str(f).send(:size, 1) }
  try { arr(f).send(:join, "-") }
  try { arr(f).send(:concat, [1]) }
  try { int(f).send(:%, 5) }
  try { int(f).size.class }
end

# a name computed at run time
class NilClass
  private

  def ==(a) = a
end

digits, round, abs, eq = ARGV.empty? ? %i[digits round abs ==] : %i[to_s to_s to_s to_s]
[true, false].each do |f|
  try { str(f).send(digits, :z) }
  try { flo(f).send(round, "w") }
  try { flo(f).send(abs, 2) }
  try { str(f).send(eq, "xy") }
end
