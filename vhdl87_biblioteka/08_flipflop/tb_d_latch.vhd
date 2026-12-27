-- Testbenc za d_latch
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 08_flipflop/d_latch.vhd \
--     08_flipflop/tb_d_latch.vhd \
--     -top tb_d_latch

library ieee;
use ieee.std_logic_1164.all;

entity tb_d_latch is
end tb_d_latch;

architecture sim of tb_d_latch is

  component d_latch
    port (
      d, en : in  std_logic;
      q     : out std_logic
    );
  end component;

  signal d, en : std_logic := '0';
  signal q     : std_logic;

begin

  dut: d_latch port map (
    d  => d,
    en => en,
    q  => q
  );

  test: process
  begin
    en <= '1'; d <= '0'; wait for 10 ns;
    assert q = '0'
      report "GRESKA: propusta 0" severity error;
    d <= '1'; wait for 10 ns;
    assert q = '1'
      report "GRESKA: propusta 1" severity error;
    en <= '0'; wait for 10 ns;
    d <= '0'; wait for 10 ns;
    assert q = '1'
      report "GRESKA: pamti 1" severity error;
    en <= '1'; wait for 10 ns;
    assert q = '0'
      report "GRESKA: ponovo propusta" severity error;
    en <= '0'; wait for 10 ns;
    d <= '1'; wait for 10 ns;
    assert q = '0'
      report "GRESKA: pamti 0" severity error;

    assert false report "KRAJ TESTA: d_latch" severity note;
    wait;
  end process;

end sim;
