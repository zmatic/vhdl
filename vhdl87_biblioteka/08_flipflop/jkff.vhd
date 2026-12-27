-- jkff: JK flip-flop sa asinhronim resetom: 00 pamti, 01 reset, 10 set, 11 promena

library ieee;
use ieee.std_logic_1164.all;

entity jkff is
  port (
    clk, rst, j, k : in  std_logic;
    q              : out std_logic
  );
end jkff;

architecture ponasanje of jkff is
  signal qi : std_logic;
begin

  process (clk, rst)
  begin
    if rst = '1' then
      qi <= '0';
    elsif clk'event and clk = '1' then
      if j = '1' and k = '1' then
        qi <= not qi;
      elsif j = '1' then
        qi <= '1';
      elsif k = '1' then
        qi <= '0';
      end if;
    end if;
  end process;

  q <= qi;

end ponasanje;
