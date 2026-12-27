-- Testbenc za fsm_moore_101
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 12_automati/fsm_moore_101.vhd \
--     12_automati/tb_fsm_moore_101.vhd \
--     -top tb_fsm_moore_101

library ieee;
use ieee.std_logic_1164.all;

entity tb_fsm_moore_101 is
end tb_fsm_moore_101;

architecture sim of tb_fsm_moore_101 is

  component fsm_moore_101
    port (
      clk, rst, x : in  std_logic;
      y           : out std_logic
    );
  end component;

  signal clk, rst, x : std_logic := '0';
  signal y           : std_logic;
  signal kraj        : std_logic := '0';   -- 1 zaustavlja takt

begin

  dut: fsm_moore_101 port map (
    clk => clk,
    rst => rst,
    x   => x,
    y   => y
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
    assert y = '0'
      report "GRESKA: reset" severity error;
    -- niz 1 1 0 1 0 1 0 0 1
    rst <= '0';
    x <= '1'; wait for 10 ns;
    assert y = '0'
      report "GRESKA: bit 1" severity error;
    x <= '1'; wait for 10 ns;
    assert y = '0'
      report "GRESKA: bit 2" severity error;
    x <= '0'; wait for 10 ns;
    assert y = '0'
      report "GRESKA: bit 3" severity error;
    x <= '1'; wait for 10 ns;
    assert y = '1'
      report "GRESKA: bit 4, prvo 101" severity error;
    x <= '0'; wait for 10 ns;
    assert y = '0'
      report "GRESKA: bit 5" severity error;
    x <= '1'; wait for 10 ns;
    assert y = '1'
      report "GRESKA: bit 6, preklopljeno 101" severity error;
    x <= '0'; wait for 10 ns;
    assert y = '0'
      report "GRESKA: bit 7" severity error;
    x <= '0'; wait for 10 ns;
    assert y = '0'
      report "GRESKA: bit 8" severity error;
    x <= '1'; wait for 10 ns;
    assert y = '0'
      report "GRESKA: bit 9" severity error;

    assert false report "KRAJ TESTA: fsm_moore_101" severity note;
    kraj <= '1';
    wait;
  end process;

end sim;
