-- Testbenc za demux2
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 03_demux/demux2.vhd \
--     03_demux/tb_demux2.vhd \
--     -top tb_demux2

library ieee;
use ieee.std_logic_1164.all;

entity tb_demux2 is
end tb_demux2;

architecture sim of tb_demux2 is

  component demux2
    port (
      d, s : in  std_logic;
      y    : out std_logic_vector(1 downto 0)
    );
  end component;

  signal d, s : std_logic := '0';
  signal y    : std_logic_vector(1 downto 0);

begin

  dut: demux2 port map (
    d => d,
    s => s,
    y => y
  );

  test: process
  begin
    d <= '1'; s <= '0'; wait for 10 ns;
    assert y = "01"
      report "GRESKA: d=1 s=0" severity error;
    s <= '1'; wait for 10 ns;
    assert y = "10"
      report "GRESKA: d=1 s=1" severity error;
    d <= '0'; s <= '0'; wait for 10 ns;
    assert y = "00"
      report "GRESKA: d=0 s=0" severity error;
    s <= '1'; wait for 10 ns;
    assert y = "00"
      report "GRESKA: d=0 s=1" severity error;

    assert false report "KRAJ TESTA: demux2" severity note;
    wait;
  end process;

end sim;
