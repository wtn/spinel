# An object's own methods (def obj.m, define_singleton_method, class << obj)
# stand in front of the modules extended into it, whichever came first, as
# CRuby's singleton class stands in front of them: the own method is called
# first and its super reaches the newest module. An extend after the def put
# the module in front, and a def after an extend was lost.
class K; def who = :k; end
module Base1; def who = [:base1, super]; end
module L; def who = [:l, super]; end
module M2; def who = [:m2, super]; def m2 = :m2; end

d = K.new
def d.who = [:sing, super]
d.extend(L)
p d.who

e = K.new
e.extend(Base1)
def e.who = [:sing, super]
e.extend(L)
p e.who

f = K.new
def f.who = [:sing, super]
f.extend(Base1)
f.extend(L)
p f.who, f.is_a?(L), f.is_a?(Base1)

g = K.new
g.define_singleton_method(:who) { [:dsm, super()] }
g.extend(L, M2)
p g.who, g.m2

h = K.new
class << h
  def who = [:scls, super]
end
h.extend(Base1)
p h.who

i = K.new
def i.who = [:first, super]
i.extend(L)
def i.tag = [:tag, who]
i.extend(Base1)
p i.who, i.tag
