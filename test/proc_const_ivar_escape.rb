class MyError < StandardError
  attr_reader :rule

  def initialize(rule, msg)
    super(msg)
    @rule = rule
  end
end

class Config
  DEFAULT = lambda { |error, context| puts "#{context}: #{error.class}: #{error.message}" }

  attr_accessor :handler

  def initialize
    @handler = DEFAULT
  end
end

class Server
  def initialize(config)
    @config = config
  end

  def report(error, context)
    h = @config.handler
    h.call(error, context) if h
  end
end

s = Server.new(Config.new)
s.report(MyError.new("R1", "boom"), "listener")
begin
  raise RuntimeError, "oops"
rescue StandardError => e
  s.report(e, "app")
end
