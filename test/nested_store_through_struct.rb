# A store two levels down through a Struct member's reader reaches the
# Arrays the member is given: by `new`, by keyword, by its writer, and
# through a block's parameters over the member.
S = Struct.new(:rows)
s = S.new([[[1], [2]]])
s.rows[0][0][0] = :sym
p s.rows
s.rows.each { |row| row[1][0] = :two }
p s.rows
s.rows.each { |a, c| a[0] = :first }
p s.rows
s.rows.each_with_index { |(a, c), i| c[0] = :second }
p s.rows

class Pt < Struct.new(:grid, :tag)
end
pt = Pt.new([[1], [2]], "t")
pt.grid[1][0] = :g
p pt.grid

K = Struct.new(:rows, keyword_init: true)
k = K.new(rows: [[1, 2], [3]])
k.rows[0][1] = :kw
p k.rows

w = S.new(nil)
w.rows = [[7], [8]]
w.rows[0][0] = :w
p w.rows

D = Data.define(:cells)
d = D.new(cells: [[1], [2]])
d.cells[0][0] = :d
p d.cells

h = S.new({ "k" => [1, 2] })
h.rows["k"][0] = :h
p h.rows
