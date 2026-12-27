-- demux8: Demultiplekser 1 na 8

library ieee;
use ieee.std_logic_1164.all;

entity demux8 is
  port (
    d : in  std_logic;
    s : in  std_logic_vector(2 downto 0);
    y : out std_logic_vector(7 downto 0)
  );
end demux8;

architecture ponasanje of demux8 is
begin

  y(0) <= d when s = "000" else '0';
  y(1) <= d when s = "001" else '0';
  y(2) <= d when s = "010" else '0';
  y(3) <= d when s = "011" else '0';
  y(4) <= d when s = "100" else '0';
  y(5) <= d when s = "101" else '0';
  y(6) <= d when s = "110" else '0';
  y(7) <= d when s = "111" else '0';

end ponasanje;
