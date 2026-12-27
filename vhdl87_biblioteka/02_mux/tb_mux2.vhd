-- Testbenc za mux2
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 02_mux/mux2.vhd \
--     02_mux/tb_mux2.vhd \
--     -top tb_mux2

library ieee;
use ieee.std_logic_1164.all;

entity tb_mux2 is
end tb_mux2;

architecture sim of tb_mux2 is

  component mux2
    port (
      a, b, s : in  std_logic;
      y       : out std_logic
    );
  end component;

  signal a, b, s : std_logic := '0';
  signal y       : std_logic;

begin

  dut: mux2 port map (
    a => a,
    b => b,
    s => s,
    y => y
  );

  test: process
  begin
    a <= '1'; b <= '0'; s <= '0'; wait for 10 ns;
    assert y = '1'
      report "GRESKA: s=0, a=1" severity error;
    s <= '1'; wait for 10 ns;
    assert y = '0'
      report "GRESKA: s=1, b=0" severity error;
    a <= '0'; b <= '1'; s <= '0'; wait for 10 ns;
    assert y = '0'
      report "GRESKA: s=0, a=0" severity error;
    s <= '1'; wait for 10 ns;
    assert y = '1'
      report "GRESKA: s=1, b=1" severity error;

    assert false report "KRAJ TESTA: mux2" severity note;
    wait;
  end process;

end sim;
