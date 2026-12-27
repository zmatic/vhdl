-- mux2_4bit: Multiplekser 2 na 1 za 4-bitne podatke

library ieee;
use ieee.std_logic_1164.all;

entity mux2_4bit is
  port (
    a, b : in  std_logic_vector(3 downto 0);
    s    : in  std_logic;
    y    : out std_logic_vector(3 downto 0)
  );
end mux2_4bit;

architecture ponasanje of mux2_4bit is
begin

  y <= a when s = '0' else b;

end ponasanje;
