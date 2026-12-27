-- Testbenc za bcd7seg
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 04_dekoder/bcd7seg.vhd \
--     04_dekoder/tb_bcd7seg.vhd \
--     -top tb_bcd7seg

library ieee;
use ieee.std_logic_1164.all;

entity tb_bcd7seg is
end tb_bcd7seg;

architecture sim of tb_bcd7seg is

  component bcd7seg
    port (
      bcd : in  std_logic_vector(3 downto 0);
      seg : out std_logic_vector(6 downto 0)
    );
  end component;

  signal bcd : std_logic_vector(3 downto 0) := (others => '0');
  signal seg : std_logic_vector(6 downto 0);

begin

  dut: bcd7seg port map (
    bcd => bcd,
    seg => seg
  );

  test: process
  begin
    bcd <= "0000"; wait for 10 ns;
    assert seg = "0111111"
      report "GRESKA: cifra 0" severity error;
    bcd <= "0001"; wait for 10 ns;
    assert seg = "0000110"
      report "GRESKA: cifra 1" severity error;
    bcd <= "0010"; wait for 10 ns;
    assert seg = "1011011"
      report "GRESKA: cifra 2" severity error;
    bcd <= "0011"; wait for 10 ns;
    assert seg = "1001111"
      report "GRESKA: cifra 3" severity error;
    bcd <= "0100"; wait for 10 ns;
    assert seg = "1100110"
      report "GRESKA: cifra 4" severity error;
    bcd <= "0101"; wait for 10 ns;
    assert seg = "1101101"
      report "GRESKA: cifra 5" severity error;
    bcd <= "0110"; wait for 10 ns;
    assert seg = "1111101"
      report "GRESKA: cifra 6" severity error;
    bcd <= "0111"; wait for 10 ns;
    assert seg = "0000111"
      report "GRESKA: cifra 7" severity error;
    bcd <= "1000"; wait for 10 ns;
    assert seg = "1111111"
      report "GRESKA: cifra 8" severity error;
    bcd <= "1001"; wait for 10 ns;
    assert seg = "1101111"
      report "GRESKA: cifra 9" severity error;
    bcd <= "1010"; wait for 10 ns;
    assert seg = "0000000"
      report "GRESKA: nije BCD cifra" severity error;

    assert false report "KRAJ TESTA: bcd7seg" severity note;
    wait;
  end process;

end sim;
