-- mux4_4bit: Multiplekser 4 na 1 za 4-bitne podatke

library ieee;
use ieee.std_logic_1164.all;

entity mux4_4bit is
  port (
    a, b, c, d : in  std_logic_vector(3 downto 0);
    s          : in  std_logic_vector(1 downto 0);
    y          : out std_logic_vector(3 downto 0)
  );
end mux4_4bit;

architecture ponasanje of mux4_4bit is
begin

  with s select
    y <= a when "00",
         b when "01",
         c when "10",
         d when others;

end ponasanje;
