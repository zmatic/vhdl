-- Testbenc za cnt_00_59_str
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 10_brojaci/cnt_mod10.vhd \
--     10_brojaci/cnt_mod6.vhd \
--     10_brojaci/cnt_00_59_str.vhd \
--     10_brojaci/tb_cnt_00_59_str.vhd \
--     -top tb_cnt_00_59_str

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_cnt_00_59_str is
end tb_cnt_00_59_str;

architecture sim of tb_cnt_00_59_str is

  component cnt_00_59_str
    port (
      clk, rst, en : in  std_logic;
      jed, des     : out std_logic_vector(3 downto 0);
      cout         : out std_logic
    );
  end component;

  signal clk, rst, en : std_logic := '0';
  signal jed, des     : std_logic_vector(3 downto 0);
  signal cout         : std_logic;
  signal kraj         : std_logic := '0';   -- 1 zaustavlja takt

begin

  dut: cnt_00_59_str port map (
    clk  => clk,
    rst  => rst,
    en   => en,
    jed  => jed,
    des  => des,
    cout => cout
  );

  -- takt periode 10 ns, rastuca ivica na 5, 15, 25 ... ns
  takt: process
  begin
    while kraj = '0' loop
      clk <= '0'; wait for 5 ns;
      clk <= '1'; wait for 5 ns;
    end loop;
    wait;
  end process;

  test: process
  begin
    rst <= '1'; wait for 10 ns;
    assert jed = "0000" and des = "0000"
      report "GRESKA: reset" severity error;
    rst <= '0'; en <= '1';
    for i in 1 to 130 loop
      wait for 10 ns;
      assert jed = std_logic_vector(to_unsigned((i mod 60) mod 10, 4))
        report "GRESKA: jedinice" severity error;
      assert des = std_logic_vector(to_unsigned((i mod 60) / 10, 4))
        report "GRESKA: desetice" severity error;
      assert (cout = '1') = (i mod 60 = 59)
        report "GRESKA: cout" severity error;
    end loop;
    en <= '0'; wait for 20 ns;
    assert jed = std_logic_vector(to_unsigned((130 mod 60) mod 10, 4))
      report "GRESKA: en=0, mora da stoji" severity error;

    assert false report "KRAJ TESTA: cnt_00_59_str" severity note;
    kraj <= '1';
    wait;
  end process;

end sim;
