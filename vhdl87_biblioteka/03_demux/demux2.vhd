-- demux2: Demultiplekser 1 na 2

library ieee;
use ieee.std_logic_1164.all;

entity demux2 is
  port (
    d, s : in  std_logic;
    y    : out std_logic_vector(1 downto 0)
  );
end demux2;

architecture ponasanje of demux2 is
begin

  y(0) <= d when s = '0' else '0';
  y(1) <= d when s = '1' else '0';

end ponasanje;
