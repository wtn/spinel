# A method_missing that forwards `...` on to a forwarder sending a computed
# name (Active Model's attribute_missing) passes the block of the missing
# call on.

module AttrMethods
  Match = Struct.new(:target, :attr)

  def method_missing(name, ...)
    match = matched(name.name)
    match ? attribute_missing(match, ...) : super
  end

  def attribute_missing(match, ...) = __send__(match.target, match.attr, ...)

  def respond_to_missing?(name, priv = false) = !matched(name.name).nil? || super

  private

  def matched(name)
    if name.end_with?("_changed?") then Match.new(:attribute_changed?, name.delete_suffix("_changed?"))
    elsif name.end_with?("_with") then Match.new(:attribute_with, name.delete_suffix("_with"))
    elsif %w[title body].include?(name) then Match.new(:attribute, name)
    end
  end
end

class Post
  include AttrMethods
  def initialize = @attrs = { "title" => "hi", "body" => "b" }
  def attribute(n) = @attrs[n]
  def attribute_changed?(n, from: nil) = from ? @attrs[n] != from : false
  def attribute_with(n, x, &blk) = blk ? blk.call(@attrs[n], x) : [n, x]
end

po = Post.new
p po.title
p po.title_changed?
p po.body_with(3)
p(po.body_with(4) { |v, x| v * x })
