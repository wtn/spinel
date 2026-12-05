# A method defined in a reopened Module is called on a class or module value
# (`Bar.hi`, `Blog.parent_names`), in an expression of a class body, and from
# a class method, and calls another Module method
class Module
  def hi = "hi"
  def parent_names = name.split("::")[0..-2]
  def shout = hi.upcase
  def anonymous? = name.nil?
end

module Blog
  class Post
    p hi
    def self.loud = shout
  end
end

class Bar
end

p Bar.hi
p Blog.parent_names
p Blog::Post.parent_names
p Blog::Post.loud
p Bar.anonymous?
p Class.new.anonymous?
