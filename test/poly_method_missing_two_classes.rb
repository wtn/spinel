# method(name) on a mixed receiver, each class with its own respond_to_missing?
class Absent
  def respond_to_missing?(name, all = false) = false
  def method_missing(name, *args) = name == :to_str ? "absent" : super
end
class NoneMissing
  def respond_to_missing?(name, all = false) = false
  def method_missing(name, *args) = name == :to_str ? "none" : super
end
class Present
  def respond_to_missing?(name, all = false) = name == :to_str
  def method_missing(name, *args) = name == :to_str ? "present" : super
end
class Child < Present
  def respond_to_missing?(name, all = false) = false
end
class Plain
  def to_str = "plain"
end
[Absent, NoneMissing, Present, Child, Plain].each do |k|
  v = [k.new, 1].first
  begin
    m = v.method(:to_str)
    puts "#{k}: #{m.call} #{m.name} #{m.arity}"
  rescue NameError => e
    puts "#{k}: #{e.class} #{e.message[/\A.*? for /]}"
  end
end
