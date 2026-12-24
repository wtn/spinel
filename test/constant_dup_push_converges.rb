# a push of another kind onto a copy of a constant Array settles, and leaves the constant
XI = [1, 2]
XF = [1.5]
p XI.dup.push("s")
p XI.dup << :t
x = XF.clone
x << "u"
p x, XF, XI
