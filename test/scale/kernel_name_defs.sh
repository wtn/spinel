#!/bin/sh
# N pairs of a class whose methods call two functions of Kernel's and a
# subclass that defines both names, which no call runs. Each call asks which
# definitions of its name are on its class, above it or below it: only those
# of its own pair, and not each definition against each class of the program.
n=${1:-100}
i=0
while [ "$i" -lt "$n" ]; do
  echo "class A$i; def go = puts(\"x\"); def g2 = Integer(\"4\"); end"
  echo "class B$i < A$i; def puts(x) = 1; def Integer(x) = 2; end"
  i=$((i + 1))
done
echo "A0.new.go"
echo "p A0.new.g2"
