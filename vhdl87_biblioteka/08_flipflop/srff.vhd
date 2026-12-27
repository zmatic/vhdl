-- srff: SR flip-flop sa asinhronim resetom: 00 pamti, 01 reset, 10 set (11 nije dozvoljeno, ovde daje 0)

library ieee;
use ieee.std_logic_1164.all;

entity srff is
  port (
    clk, rst, s, r : in  std_logic;
    q              : out std_logic
  );
end srff;

architecture ponasanje of srff is
begin

  process (clk, rst)
  begin
    if rst = '1' then
      q <= '0';
    elsif clk'event and clk = '1' then
      if r = '1' then
        q <= '0';
      elsif s = '1' then
        q <= '1';
      end if;
    end if;
  end process;

end ponasanje;
