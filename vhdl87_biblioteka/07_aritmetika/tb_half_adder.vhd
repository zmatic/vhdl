-- Testbenc za half_adder
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 07_aritmetika/half_adder.vhd \
--     07_aritmetika/tb_half_adder.vhd \
--     -top tb_half_adder

library ieee;
use ieee.std_logic_1164.all;

entity tb_half_adder is
end tb_half_adder;

architecture sim of tb_half_adder is

  component half_adder
    port (
      a, b    : in  std_logic;
      s, cout : out std_logic
    );
  end component;

  signal a, b    : std_logic := '0';
  signal s, cout : std_logic;

begin

  dut: half_adder port map (
    a    => a,
    b    => b,
    s    => s,
    cout => cout
  );

  test: process
  begin
    a <= '0'; b <= '0'; wait for 10 ns;
    assert s = '0' and cout = '0'
      report "GRESKA: 0+0" severity error;
    a <= '0'; b <= '1'; wait for 10 ns;
    assert s = '1' and cout = '0'
      report "GRESKA: 0+1" severity error;
    a <= '1'; b <= '0'; wait for 10 ns;
    assert s = '1' and cout = '0'
      report "GRESKA: 1+0" severity error;
    a <= '1'; b <= '1'; wait for 10 ns;
    assert s = '0' and cout = '1'
      report "GRESKA: 1+1" severity error;

    assert false report "KRAJ TESTA: half_adder" severity note;
    wait;
  end process;

end sim;
