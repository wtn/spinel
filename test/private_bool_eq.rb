# A private == of TrueClass is refused on a true, whether the receiver's class is known or not.
class TrueClass
  private def ==(other) = other == 5
end
def typed(flag) = flag == 5
def boxed(value) = value == 5
p((typed(true) rescue $!.class), typed(false), (boxed(true) rescue $!.class), boxed(5), boxed(nil))
