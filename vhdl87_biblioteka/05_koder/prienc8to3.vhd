-- prienc8to3: Prioritetni koder 8 na 3, najveci prioritet ima d(7), valid=1 kada postoji bar jedna jedinica

library ieee;
use ieee.std_logic_1164.all;

entity prienc8to3 is
  port (
    d     : in  std_logic_vector(7 downto 0);
    y     : out std_logic_vector(2 downto 0);
    valid : out std_logic
  );
end prienc8to3;

architecture ponasanje of prienc8to3 is
begin

  y <= "111" when d(7) = '1' else
       "110" when d(6) = '1' else
       "101" when d(5) = '1' else
       "100" when d(4) = '1' else
       "011" when d(3) = '1' else
       "010" when d(2) = '1' else
       "001" when d(1) = '1' else
       "000";

  valid <= '0' when d = "00000000" else '1';

end ponasanje;
