# A class-body macro loop that writes a local of its block before
# define_method, as ActiveSupport's `delegate ..., prefix:` does: each run
# computes the method's name, and the block reads a Symbol or an Integer local.
class Module
  def delegate(*methods, to:, prefix: nil, allow_nil: nil)
    method_prefix = prefix ? "#{prefix == true ? to : prefix}_" : ""
    methods.each do |method|
      method_name = "#{method_prefix}#{method}"
      define_method(method_name) do |*args, &block|
        target = send(to)
        return nil if allow_nil && target.nil?
        target.public_send(method, *args, &block)
      end
    end
  end
end
User = Struct.new(:name, :tags) do
  def each_tag(&b) = tags.each(&b)
end
class Account
  delegate :name, to: :user
  delegate :name, :tags, to: :user, prefix: true
  delegate :name, to: :owner, prefix: :boss
  delegate :name, to: :missing, prefix: :m, allow_nil: true
  delegate :each_tag, to: :user
  attr_reader :user
  def owner = User.new("cy", [])
  def missing = nil
  def initialize(user) = @user = user
end
a = Account.new(User.new("ann", %w[x y]))
p [a.name, a.user_name, a.user_tags, a.boss_name, a.m_name]
a.each_tag { |t| print t }
puts
p Account.public_method_defined?(:user_tags), Account.instance_methods(false).sort.first(3)

class Module
  def suffixed(*ns) = ns.each { |n| m = :"#{n}_z"; define_method(m) { m } }
  def doubled(*ns) = ns.each_with_index { |n, i| j = i * 2; define_method(n) { j } }
end
class K
  suffixed :a, :b
  doubled :c, :d
end
k = K.new
p [k.a_z, k.b_z, k.c, k.d]
