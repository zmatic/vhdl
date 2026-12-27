-- enc4to2: Koder 4 na 2 (tacno jedan ulaz sme biti 1)

library ieee;
use ieee.std_logic_1164.all;

entity enc4to2 is
  port (
    d : in  std_logic_vector(3 downto 0);
    y : out std_logic_vector(1 downto 0)
  );
end enc4to2;

architecture ponasanje of enc4to2 is
begin

  y(0) <= d(1) or d(3);
  y(1) <= d(2) or d(3);

end ponasanje;
