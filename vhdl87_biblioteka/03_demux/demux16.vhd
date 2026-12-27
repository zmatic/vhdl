-- demux16: Demultiplekser 1 na 16

library ieee;
use ieee.std_logic_1164.all;

entity demux16 is
  port (
    d : in  std_logic;
    s : in  std_logic_vector(3 downto 0);
    y : out std_logic_vector(15 downto 0)
  );
end demux16;

architecture ponasanje of demux16 is
begin

  y(0)  <= d when s = "0000" else '0';
  y(1)  <= d when s = "0001" else '0';
  y(2)  <= d when s = "0010" else '0';
  y(3)  <= d when s = "0011" else '0';
  y(4)  <= d when s = "0100" else '0';
  y(5)  <= d when s = "0101" else '0';
  y(6)  <= d when s = "0110" else '0';
  y(7)  <= d when s = "0111" else '0';
  y(8)  <= d when s = "1000" else '0';
  y(9)  <= d when s = "1001" else '0';
  y(10) <= d when s = "1010" else '0';
  y(11) <= d when s = "1011" else '0';
  y(12) <= d when s = "1100" else '0';
  y(13) <= d when s = "1101" else '0';
  y(14) <= d when s = "1110" else '0';
  y(15) <= d when s = "1111" else '0';

end ponasanje;
