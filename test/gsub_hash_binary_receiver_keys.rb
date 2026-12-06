# gsub and sub with a Hash look the match up as a String of the receiver's encoding.
table = { " ".b => "X".b, ">".b => "Y".b }
re = Regexp.union(*table.keys)
s = "a b>c".b
p s.gsub(re, table)
p s.sub(re, table)
p s.gsub(re) { |m| table[m] }
p s.gsub(/\xE2\x80\xA8|>/n, table)

# A UTF-8 receiver looks up UTF-8 keys.
utf = { " " => "X", ">" => "Y" }
t = "a b>c"
p t.gsub(/ |>/, utf)
p t.sub(/ /, utf)

# A binary receiver does not find a UTF-8 key of the same non-ASCII bytes.
p s.gsub(/\xE2\x80\xA8/n, utf)

# The JSON escape shape: a binary copy of the text, a table of binary keys.
json = +"a <>&"
json.force_encoding(Encoding::BINARY)
esc = { " ".b => ' '.b, "<".b => '<'.b, ">".b => '>'.b, "&".b => '&'.b }
json.gsub!(Regexp.union(*esc.keys), esc)
json.force_encoding(Encoding::UTF_8)
puts json
