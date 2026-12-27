-- demux4: Demultiplekser 1 na 4

library ieee;
use ieee.std_logic_1164.all;

entity demux4 is
  port (
    d : in  std_logic;
    s : in  std_logic_vector(1 downto 0);
    y : out std_logic_vector(3 downto 0)
  );
end demux4;

architecture ponasanje of demux4 is
begin

  y(0) <= d when s = "00" else '0';
  y(1) <= d when s = "01" else '0';
  y(2) <= d when s = "10" else '0';
  y(3) <= d when s = "11" else '0';

end ponasanje;
