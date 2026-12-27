-- Testbenc za half_subtractor
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 07_aritmetika/half_subtractor.vhd \
--     07_aritmetika/tb_half_subtractor.vhd \
--     -top tb_half_subtractor

library ieee;
use ieee.std_logic_1164.all;

entity tb_half_subtractor is
end tb_half_subtractor;

architecture sim of tb_half_subtractor is

  component half_subtractor
    port (
      a, b    : in  std_logic;
      d, bout : out std_logic
    );
  end component;

  signal a, b    : std_logic := '0';
  signal d, bout : std_logic;

begin

  dut: half_subtractor port map (
    a    => a,
    b    => b,
    d    => d,
    bout => bout
  );

  test: process
  begin
    a <= '0'; b <= '0'; wait for 10 ns;
    assert d = '0' and bout = '0'
      report "GRESKA: 0-0" severity error;
    a <= '0'; b <= '1'; wait for 10 ns;
    assert d = '1' and bout = '1'
      report "GRESKA: 0-1" severity error;
    a <= '1'; b <= '0'; wait for 10 ns;
    assert d = '1' and bout = '0'
      report "GRESKA: 1-0" severity error;
    a <= '1'; b <= '1'; wait for 10 ns;
    assert d = '0' and bout = '0'
      report "GRESKA: 1-1" severity error;

    assert false report "KRAJ TESTA: half_subtractor" severity note;
    wait;
  end process;

end sim;
