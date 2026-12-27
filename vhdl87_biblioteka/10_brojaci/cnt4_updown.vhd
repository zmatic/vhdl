-- cnt4_updown: 4-bitni obostrani brojac: up=1 broji navise, up=0 nanize

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity cnt4_updown is
  port (
    clk, rst, en, up : in  std_logic;
    q                : out std_logic_vector(3 downto 0)
  );
end cnt4_updown;

architecture ponasanje of cnt4_updown is
  signal cnt : unsigned(3 downto 0);
begin

  process (clk, rst)
  begin
    if rst = '1' then
      cnt <= "0000";
    elsif clk'event and clk = '1' then
      if en = '1' then
        if up = '1' then
          cnt <= cnt + 1;
        else
          cnt <= cnt - 1;
        end if;
      end if;
    end if;
  end process;

  q <= std_logic_vector(cnt);

end ponasanje;
