# A bare require or require_relative in a method a subclass's object runs calls the subclass's own method.
class Loader
  def json = require("json")
  def missing = require("no_such_library_here")
  def twice = [1, 2].map { require "json" }
end
class Listed < Loader
  def require(name) = "listed #{name}"
end
class Quiet < Loader
  private

  def require(name) = nil
end
class Unmade < Loader
  def require(name) = :unmade
end

p Listed.new.json
p Loader.new.json
p Loader.new.json
p Quiet.new.json
p Listed.new.missing
p Listed.new.twice
p Loader.new.twice
[Loader.new, Listed.new, Quiet.new].each { |l| p l.json }

class Near
  def go = require_relative("no_such_file_here")
end
class Far < Near
  def require_relative(name) = [:far, name]
end
p Far.new.go
