# any?, all?, none? and one? of a Range with no block and no pattern, one?
# of an endless Range, and minmax of a Range that reads its ends

class Step
  attr_reader :n
  def initialize(n) = @n = n
  def succ = Step.new(@n + 2)
  def <=>(other) = @n <=> other.n
  def inspect = "s#{@n}"
end

def try
  p yield
rescue StandardError => e
  puts "#{e.class}: #{e.message}"
end

[1..5, 1...5, 3..3, 5..1, 3...3, 1..3.5, (2**64)..(2**64 + 1), 1.., ..5, nil..nil, 1.0..2.5, 1.0.., "a".."e", "a".."a", "e".."a",
 "a".., :a..:c, Rational(1, 2)..3, Step.new(1)..Step.new(6), Step.new(1)...Step.new(1)].each do |range|
  puts range.inspect
  try { range.any? }
  try { range.none? }
  try { range.one? }
  try { range.all? } if range.end || !range.begin
end

p (1..).one? { true }, (1..).one? { |v| v > 3 }
calls = 0
p (1..10).one? { calls += 1 }, calls
p [1, 2, 3].one? { |v| v > 2 }, { a: 1, b: 2 }.one? { |_, v| v > 0 }

[Step.new(1)..Step.new(6), Step.new(1)...Step.new(6), Step.new(1)..Step.new(7), Step.new(9)..Step.new(1), 1..Rational(7, 2),
 1..2**64, ..5, nil..nil, 1.., 1...3.0].each do |range|
  try { range.minmax }
  try { range.minmax { |a, b| b <=> a } } if range.begin && range.end && range.end != 2**64
end

class Range
  def each
    yield nil
    yield 7
    yield false
  end
end

[1..2, "a".."b", 1.0..2.0].each do |range|
  p range.any?, range.all?, range.none?, range.one?
  p range.any?(7), range.all? { |v| v != 7 }, range.none?(8), range.one? { |v| v == 7 }
end
