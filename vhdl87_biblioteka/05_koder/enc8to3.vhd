-- enc8to3: Koder 8 na 3 (tacno jedan ulaz sme biti 1)

library ieee;
use ieee.std_logic_1164.all;

entity enc8to3 is
  port (
    d : in  std_logic_vector(7 downto 0);
    y : out std_logic_vector(2 downto 0)
  );
end enc8to3;

architecture ponasanje of enc8to3 is
begin

  y(0) <= d(1) or d(3) or d(5) or d(7);
  y(1) <= d(2) or d(3) or d(6) or d(7);
  y(2) <= d(4) or d(5) or d(6) or d(7);

end ponasanje;
