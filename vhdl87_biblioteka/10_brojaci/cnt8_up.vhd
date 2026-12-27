-- cnt8_up: 8-bitni brojac navise, cout=1 kada je q=255 i en=1

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity cnt8_up is
  port (
    clk, rst, en : in  std_logic;
    q            : out std_logic_vector(7 downto 0);
    cout         : out std_logic
  );
end cnt8_up;

architecture ponasanje of cnt8_up is
  signal cnt : unsigned(7 downto 0);
begin

  process (clk, rst)
  begin
    if rst = '1' then
      cnt <= "00000000";
    elsif clk'event and clk = '1' then
      if en = '1' then
        cnt <= cnt + 1;
      end if;
    end if;
  end process;

  q    <= std_logic_vector(cnt);
  cout <= '1' when cnt = 255 and en = '1' else '0';

end ponasanje;
