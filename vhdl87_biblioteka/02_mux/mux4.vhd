-- mux4: Multiplekser 4 na 1

library ieee;
use ieee.std_logic_1164.all;

entity mux4 is
  port (
    d : in  std_logic_vector(3 downto 0);
    s : in  std_logic_vector(1 downto 0);
    y : out std_logic
  );
end mux4;

architecture ponasanje of mux4 is
begin

  with s select
    y <= d(0) when "00",
         d(1) when "01",
         d(2) when "10",
         d(3) when others;

end ponasanje;
