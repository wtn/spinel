# the NameError of a const_get whose literal name is no constant: CRuby's message for the first segment that is none, with
# a quote, a backslash or a percent sign written into it as it is
module Mq; end
module Outer; module In; end; end
def t; yield; rescue NameError => e; puts e.message; end
t { Object.const_get("Mq::Zz") }
t { Object.const_get("Mq::zz") }
t { Object.const_get("A\\B") }
t { Object.const_get("Mq::Zz\"") }
t { Object.const_get("Zz::Q") }
t { Object.const_get("Mq::Zz::Y") }
t { Object.const_get("::Zz") }
t { Outer.const_get("Nope") }
t { Outer.const_get("In::Nope") }
t { Outer.const_get("zz") }
t { Outer.const_get("Zq\"") }
t { Outer.const_get("%s%d") }
t { Outer.const_get("Zq%d") }
t { Object.const_get("Mq::Zz\"") }
