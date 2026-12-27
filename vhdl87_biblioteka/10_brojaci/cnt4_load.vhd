-- cnt4_load: 4-bitni brojac navise sa paralelnim upisom (load ima prednost nad en)

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity cnt4_load is
  port (
    clk, rst, load, en : in  std_logic;
    d                  : in  std_logic_vector(3 downto 0);
    q                  : out std_logic_vector(3 downto 0)
  );
end cnt4_load;

architecture ponasanje of cnt4_load is
  signal cnt : unsigned(3 downto 0);
begin

  process (clk, rst)
  begin
    if rst = '1' then
      cnt <= "0000";
    elsif clk'event and clk = '1' then
      if load = '1' then
        cnt <= unsigned(d);
      elsif en = '1' then
        cnt <= cnt + 1;
      end if;
    end if;
  end process;

  q <= std_logic_vector(cnt);

end ponasanje;
