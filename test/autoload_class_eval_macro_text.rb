# An autoload registered in a program with a macro that class_evals a text:
# a method of a class (config_accessor's and mattr_reader's shape) called in
# class bodies with a literal name. The macro's text is computed where it is
# called, so its names are the walk's, and the autoload is registered as it
# is without it. A macro of a superclass, a text of a heredoc, and a text of
# one line are here.
$LOAD_PATH.unshift File.join(__dir__, "autoload_class_eval_macro_text")
require_relative "autoload_class_eval_macro_text/acm"

class Base
  def self.accessor(name)
    class_eval <<~RUBY
      def #{name} = @#{name}
      def #{name}=(v)
        @#{name} = v
      end
    RUBY
  end

  def self.flag(name)
    class_eval("def #{name}?; true; end")
  end
end

class Config < Base
  accessor :host
  accessor :port
  flag :debug
end

class Other < Base
  flag :quiet
end

c = Config.new
c.host = "localhost"
c.port = 80
p c.host, c.port, c.debug?, Other.new.quiet?
p Acm.cache
