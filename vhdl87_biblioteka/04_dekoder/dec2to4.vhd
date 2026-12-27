-- dec2to4: Dekoder 2 na 4 sa dozvolom rada (en)

library ieee;
use ieee.std_logic_1164.all;

entity dec2to4 is
  port (
    a  : in  std_logic_vector(1 downto 0);
    en : in  std_logic;
    y  : out std_logic_vector(3 downto 0)
  );
end dec2to4;

architecture ponasanje of dec2to4 is
begin

  process (a, en)
  begin
    y <= "0000";
    if en = '1' then
      case a is
        when "00"   => y <= "0001";
        when "01"   => y <= "0010";
        when "10"   => y <= "0100";
        when others => y <= "1000";
      end case;
    end if;
  end process;

end ponasanje;
