-- Testbenc za comp1
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 06_komparator/comp1.vhd \
--     06_komparator/tb_comp1.vhd \
--     -top tb_comp1

library ieee;
use ieee.std_logic_1164.all;

entity tb_comp1 is
end tb_comp1;

architecture sim of tb_comp1 is

  component comp1
    port (
      a, b       : in  std_logic;
      gt, eq, lt : out std_logic
    );
  end component;

  signal a, b       : std_logic := '0';
  signal gt, eq, lt : std_logic;

begin

  dut: comp1 port map (
    a  => a,
    b  => b,
    gt => gt,
    eq => eq,
    lt => lt
  );

  test: process
  begin
    a <= '0'; b <= '0'; wait for 10 ns;
    assert gt = '0' and eq = '1' and lt = '0'
      report "GRESKA: a=0 b=0" severity error;
    a <= '0'; b <= '1'; wait for 10 ns;
    assert gt = '0' and eq = '0' and lt = '1'
      report "GRESKA: a=0 b=1" severity error;
    a <= '1'; b <= '0'; wait for 10 ns;
    assert gt = '1' and eq = '0' and lt = '0'
      report "GRESKA: a=1 b=0" severity error;
    a <= '1'; b <= '1'; wait for 10 ns;
    assert gt = '0' and eq = '1' and lt = '0'
      report "GRESKA: a=1 b=1" severity error;

    assert false report "KRAJ TESTA: comp1" severity note;
    wait;
  end process;

end sim;
