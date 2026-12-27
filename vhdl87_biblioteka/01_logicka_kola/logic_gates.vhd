-- logic_gates: Osnovna logicka kola: AND, OR, NOT, NAND, NOR, XOR, XNOR

library ieee;
use ieee.std_logic_1164.all;

entity logic_gates is
  port (
    a, b                                             : in  std_logic;
    y_and, y_or, y_not, y_nand, y_nor, y_xor, y_xnor : out std_logic
  );
end logic_gates;

architecture ponasanje of logic_gates is
begin

  y_and  <= a and b;
  y_or   <= a or b;
  y_not  <= not a;
  y_nand <= a nand b;
  y_nor  <= a nor b;
  y_xor  <= a xor b;
  y_xnor <= not (a xor b);   -- operator xnor ne postoji u VHDL-87

end ponasanje;
