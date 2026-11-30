# Modules that share the modules they prepend: the include of an
# unrelated module is checked against each module once.
module L0a; end
module L0b; end
module A1; prepend L0a; prepend L0b; end
module B1; prepend L0a; prepend L0b; end
module A2; prepend A1; prepend B1; end
module B2; prepend A1; prepend B1; end
module A3; prepend A2; prepend B2; end
module B3; prepend A2; prepend B2; end
module A4; prepend A3; prepend B3; end
module B4; prepend A3; prepend B3; end
module A5; prepend A4; prepend B4; end
module B5; prepend A4; prepend B4; end
module A6; prepend A5; prepend B5; end
module B6; prepend A5; prepend B5; end
module A7; prepend A6; prepend B6; end
module B7; prepend A6; prepend B6; end
module A8; prepend A7; prepend B7; end
module B8; prepend A7; prepend B7; end
module A9; prepend A8; prepend B8; end
module B9; prepend A8; prepend B8; end
module A10; prepend A9; prepend B9; end
module B10; prepend A9; prepend B9; end
module A11; prepend A10; prepend B10; end
module B11; prepend A10; prepend B10; end
module A12; prepend A11; prepend B11; end
module B12; prepend A11; prepend B11; end
module A13; prepend A12; prepend B12; end
module B13; prepend A12; prepend B12; end
module A14; prepend A13; prepend B13; end
module B14; prepend A13; prepend B13; end
module A15; prepend A14; prepend B14; end
module B15; prepend A14; prepend B14; end
module A16; prepend A15; prepend B15; end
module B16; prepend A15; prepend B15; end
module A17; prepend A16; prepend B16; end
module B17; prepend A16; prepend B16; end
module A18; prepend A17; prepend B17; end
module B18; prepend A17; prepend B17; end
module A19; prepend A18; prepend B18; end
module B19; prepend A18; prepend B18; end
module A20; prepend A19; prepend B19; end
module B20; prepend A19; prepend B19; end
module Z; end
class S; prepend A20; prepend B20; end
class T < S; include Z; include L0a; end
p T.ancestors.count(L0a)
p T.ancestors.count(Z)
