-- Testbenc za sr_latch
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 08_flipflop/sr_latch.vhd \
--     08_flipflop/tb_sr_latch.vhd \
--     -top tb_sr_latch

library ieee;
use ieee.std_logic_1164.all;

entity tb_sr_latch is
end tb_sr_latch;

architecture sim of tb_sr_latch is

  component sr_latch
    port (
      s, r : in  std_logic;
      q    : out std_logic
    );
  end component;

  signal s, r : std_logic := '0';
  signal q    : std_logic;

begin

  dut: sr_latch port map (
    s => s,
    r => r,
    q => q
  );

  test: process
  begin
    r <= '1'; s <= '0'; wait for 10 ns;
    assert q = '0'
      report "GRESKA: reset" severity error;
    r <= '0'; wait for 10 ns;
    assert q = '0'
      report "GRESKA: pamti 0" severity error;
    s <= '1'; wait for 10 ns;
    assert q = '1'
      report "GRESKA: set" severity error;
    s <= '0'; wait for 10 ns;
    assert q = '1'
      report "GRESKA: pamti 1" severity error;
    s <= '1'; r <= '1'; wait for 10 ns;
    assert q = '0'
      report "GRESKA: r ima prednost" severity error;

    assert false report "KRAJ TESTA: sr_latch" severity note;
    wait;
  end process;

end sim;
