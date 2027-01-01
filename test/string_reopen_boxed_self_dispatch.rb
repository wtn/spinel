# A String subclass's own method beside a String method that class_eval
# defines in a method body: each call passes the String method its self.
class Word < String
  def match_name(name) = name == :word || super
  def both(name) = match_name(name)
end

class Loud < Word
  def match_name(name) = name == :loud || super
end

class Plain < String
  def ask(name) = match_name(name)
end

def define_first
  String.class_eval do
    def match_name(name) = name == :string && size
  end
end

def define_second
  String.class_eval do
    undef_method :match_name
    def match_name(name) = [name, self, self.class]
  end
end

def show(list)
  list.each do |s|
    p [s.class, s.match_name(:word), s.match_name(:loud), s.match_name(:string), s.match_name(:none)]
  end
end

word = Word.new("hello")
loud = Loud.new("hey")
define_first
p word.match_name(:string), word.both(:none), loud.both(:string), Plain.new("abcd").ask(:string)
show([word, loud, Plain.new("ab"), "plain"])
define_second
p word.match_name(:string), loud.both(:string), Plain.new("abcd").ask(:string)
show([word, loud, Plain.new("ab"), "plain"])

class Inquirer < String
  private
    def respond_to_missing?(name, include_private = false)
      name.end_with?("?") || super
    end
end

def ask_missing(str)
  String.class_eval do
    def respond_to_missing?(name, include_private = false)
      name == :bar || super
    end
  end
  p str.respond_to?(:ready?), str.respond_to?(:bar), str.respond_to?(:nope)
ensure
  String.class_eval do
    undef_method :respond_to_missing?
    def respond_to_missing?(name, include_private = false)
      super
    end
  end
end
ask_missing(Inquirer.new("hello"))
p Inquirer.new("x").respond_to?(:bar), Inquirer.new("x").respond_to?(:go?)
