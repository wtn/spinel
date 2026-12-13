class Req
  attr_reader :path

  def initialize(path)
    @path = path
  end
end

class Res
  def write(s)
    puts s
  end
end

class App
  def call(req, res)
    res.write(req.path)
  end
end

class Server
  def initialize(app)
    @app = app
    @handler = nil
  end

  def dispatch(req, res)
    @app.call(req, res)
  end

  def report(err, ctx)
    h = @handler
    h.call(err, ctx) if h
  end
end

s = Server.new(App.new)
s.dispatch(Req.new("/hi"), Res.new)
s.report(StandardError.new("e"), "ctx")
