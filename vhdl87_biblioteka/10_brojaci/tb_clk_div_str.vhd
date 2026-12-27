-- Testbenc za clk_div_str
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 10_brojaci/cnt4_up.vhd \
--     10_brojaci/clk_div_str.vhd \
--     10_brojaci/tb_clk_div_str.vhd \
--     -top tb_clk_div_str

library ieee;
use ieee.std_logic_1164.all;

entity tb_clk_div_str is
end tb_clk_div_str;

architecture sim of tb_clk_div_str is

  component clk_div_str
    port (
      clk, rst                : in  std_logic;
      div2, div4, div8, div16 : out std_logic
    );
  end component;

  signal clk, rst                : std_logic := '0';
  signal div2, div4, div8, div16 : std_logic;
  signal kraj                    : std_logic := '0';   -- 1 zaustavlja takt

begin

  dut: clk_div_str port map (
    clk   => clk,
    rst   => rst,
    div2  => div2,
    div4  => div4,
    div8  => div8,
    div16 => div16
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
    assert div2 = '0' and div4 = '0' and div8 = '0' and div16 = '0'
      report "GRESKA: reset" severity error;
    rst <= '0';
    for i in 1 to 32 loop
      wait for 10 ns;
      assert (div2 = '1') = (i mod 2 >= 1)
        report "GRESKA: div2" severity error;
      assert (div4 = '1') = (i mod 4 >= 2)
        report "GRESKA: div4" severity error;
      assert (div8 = '1') = (i mod 8 >= 4)
        report "GRESKA: div8" severity error;
      assert (div16 = '1') = (i mod 16 >= 8)
        report "GRESKA: div16" severity error;
    end loop;

    -- pre rastuce ivice izlaz ne sme da se promeni
    wait for 3 ns;
    assert div2 = '0'
      report "GRESKA: promena pre rastuce ivice" severity error;

    assert false report "KRAJ TESTA: clk_div_str" severity note;
    kraj <= '1';
    wait;
  end process;

end sim;
