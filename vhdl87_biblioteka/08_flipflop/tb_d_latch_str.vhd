-- Testbenc za d_latch_str
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 08_flipflop/sr_latch.vhd \
--     08_flipflop/d_latch_str.vhd \
--     08_flipflop/tb_d_latch_str.vhd \
--     -top tb_d_latch_str

library ieee;
use ieee.std_logic_1164.all;

entity tb_d_latch_str is
end tb_d_latch_str;

architecture sim of tb_d_latch_str is

  component d_latch_str
    port (
      d, en : in  std_logic;
      q     : out std_logic
    );
  end component;

  signal d, en : std_logic := '0';
  signal q     : std_logic;

begin

  dut: d_latch_str port map (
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

    assert false report "KRAJ TESTA: d_latch_str" severity note;
    wait;
  end process;

end sim;
