# The value of NilClass#== is kept where it is not true or false, on an
# instance of an Array or Hash subclass too, and true's and false's === run the
# program's == as well.
class NilClass
  def ==(other) = other.to_s == "none" ? 5 : nil
end
class TrueClass
  def ==(other) = other.to_s == "yes"
end
class FalseClass
  def ===(other) = other.to_s == "no"
end
class List < Array; end

def list(flag) = flag ? List.new : nil
[false, true].each do |flag|
  l = list(flag)
  p((l == "none"), (l == "some"), (l != "none"))
end
p nil === "none", nil === "some", nil === nil
p true === "yes", true === "no", true === true, false === "no", false === false
p [:yes, true].all?(true), [:no].any?(false), [:yes, :b].grep(true)

def kind(x)
  case x
  when nil then :nil
  when true then :true
  when false then :false
  else :other
  end
end
def kind_in(x)
  case x
  in nil then :nil
  in true then :true
  in false then :false
  else :other
  end
end
[:none, "yes", :no, true, false, nil, 1].each { |x| p [kind(x), kind_in(x)] }
