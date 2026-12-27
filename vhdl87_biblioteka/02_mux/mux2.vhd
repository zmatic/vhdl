-- mux2: Multiplekser 2 na 1: s=0 bira a, s=1 bira b

library ieee;
use ieee.std_logic_1164.all;

entity mux2 is
  port (
    a, b, s : in  std_logic;
    y       : out std_logic
  );
end mux2;

architecture ponasanje of mux2 is
begin

  y <= a when s = '0' else b;

end ponasanje;
