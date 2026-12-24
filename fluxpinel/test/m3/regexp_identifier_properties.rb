# \p{ID_Start}, \p{ID_Continue} and their XID forms: the sums of the characters, and the names
NAMES = %w[ID_Start XID_Start ID_Continue XID_Continue]
NAMES.each do |n|
  re = Regexp.new("\\p{#{n}}")
  no = Regexp.new("\\P{#{n}}")
  count = sum = both = 0
  [0..0x33FF, 0xA000..0xABFF, 0xF900..0xFFFF, 0x10000..0x107FF, 0x1D400..0x1D7FF].each do |r|
    r.each do |c|
      s = [c].pack("U")
      hit = re.match?(s)
      both += 1 if hit == no.match?(s)
      next unless hit
      count += 1
      sum += c
    end
  end
  p [n, count, sum, both]
end
%w[XIDS XIDC IDS IDC xid_start XID-Start ^XID_Start].each { |n| p [n, Regexp.new("\\p{#{n}}+").match("9ab_1")&.to_a] }
RUST = /[\p{XID_Start}_]\p{XID_Continue}*/
p "let naïve_1 = \u03bbx + _y2;".scan(RUST)
p "a-1".scan(/[^\p{XID_Continue}]/), "aB1".scan(/[\p{XID_Start}&&[^a]]/), "λ1"[/[\P{ID_Start}]/], "Aa"[/\p{ids}/i]
p (Regexp.new("\\p{XID_Startx}") rescue $!.class)
