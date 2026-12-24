#!/bin/sh
# N pairs of a class whose method takes a block and a subclass that calls it by
# super, each called on a new object, by itself and through a local. The value
# a yield gives is read from the calls that reach the method, and each method
# read each call of the name (yvt_file_sites files them by the receiver's
# topmost class).
n=${1:-50}
i=0
while [ "$i" -lt "$n" ]; do
  echo "class B$i"
  echo "  def me = block_given? ? [1, yield] : 2"
  echo "end"
  echo "class I$i < B$i"
  echo "  def me = super"
  echo "end"
  echo "p I$i.new.me { 1 }"
  echo "v$i = I$i.new"
  echo "p v$i.me { 2 }"
  i=$((i + 1))
done
