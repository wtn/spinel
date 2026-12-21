# spinel: needs-rbs-parser
# spinel: not-cruby -- the annotations are false; Spinel checks a boxed Array
# or String parameter when a yielding method is spliced into its caller as
# it does at the method's own entry, and a value of another class raises
# TypeError.
class Rows < Array; end
class Name < String; end

class Sheet
  #: (Array[Integer]) { (Integer) -> void } -> void
  def each_row(a)
    a.each { |x| yield x }
  end

  #: (String) { (String) -> void } -> void
  def each_name(s)
    yield s.upcase
  end
end

sheet = Sheet.new
sheet.each_row(Rows.new([1, 2])) { |x| p x }
sheet.each_row([3]) { |x| p x }
sheet.each_name(Name.new("a")) { |x| p x }
sheet.each_name("b") { |x| p x }
[5, "x"].each do |v|
  sheet.each_row(v) { |x| p x }
rescue TypeError => e
  p e.message
end
begin
  sheet.each_name(7) { |x| p x }
rescue TypeError => e
  p e.message
end
