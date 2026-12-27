-- Testbenc za dff_sr_str
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 08_flipflop/dff.vhd \
--     08_flipflop/dff_sr_str.vhd \
--     08_flipflop/tb_dff_sr_str.vhd \
--     -top tb_dff_sr_str

library ieee;
use ieee.std_logic_1164.all;

entity tb_dff_sr_str is
end tb_dff_sr_str;

architecture sim of tb_dff_sr_str is

  component dff_sr_str
    port (
      clk, rst, d : in  std_logic;
      q           : out std_logic
    );
  end component;

  signal clk, rst, d : std_logic := '0';
  signal q           : std_logic;
  signal kraj        : std_logic := '0';   -- 1 zaustavlja takt

begin

  dut: dff_sr_str port map (
    clk => clk,
    rst => rst,
    d   => d,
    q   => q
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
    rst <= '1'; d <= '1'; wait for 10 ns;
    assert q = '0'
      report "GRESKA: reset na ivicu" severity error;
    rst <= '0'; wait for 10 ns;
    assert q = '1'
      report "GRESKA: upis 1" severity error;
    rst <= '1'; wait for 2 ns;
    assert q = '1'
      report "GRESKA: reset ne sme da deluje pre ivice" severity error;
    wait for 8 ns;
    assert q = '0'
      report "GRESKA: reset na ivicu" severity error;

    assert false report "KRAJ TESTA: dff_sr_str" severity note;
    kraj <= '1';
    wait;
  end process;

end sim;
