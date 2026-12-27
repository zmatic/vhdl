-- Testbenc za gray2bin
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 07_aritmetika/gray2bin.vhd \
--     07_aritmetika/tb_gray2bin.vhd \
--     -top tb_gray2bin

library ieee;
use ieee.std_logic_1164.all;

entity tb_gray2bin is
end tb_gray2bin;

architecture sim of tb_gray2bin is

  component gray2bin
    port (
      g : in  std_logic_vector(3 downto 0);
      b : out std_logic_vector(3 downto 0)
    );
  end component;

  signal g : std_logic_vector(3 downto 0) := (others => '0');
  signal b : std_logic_vector(3 downto 0);

begin

  dut: gray2bin port map (
    g => g,
    b => b
  );

  test: process
  begin
    g <= "0000"; wait for 10 ns;
    assert b = "0000"
      report "GRESKA: 0" severity error;
    g <= "0001"; wait for 10 ns;
    assert b = "0001"
      report "GRESKA: 1" severity error;
    g <= "0011"; wait for 10 ns;
    assert b = "0010"
      report "GRESKA: 2" severity error;
    g <= "0010"; wait for 10 ns;
    assert b = "0011"
      report "GRESKA: 3" severity error;
    g <= "0110"; wait for 10 ns;
    assert b = "0100"
      report "GRESKA: 4" severity error;
    g <= "0100"; wait for 10 ns;
    assert b = "0111"
      report "GRESKA: 7" severity error;
    g <= "1100"; wait for 10 ns;
    assert b = "1000"
      report "GRESKA: 8" severity error;
    g <= "1111"; wait for 10 ns;
    assert b = "1010"
      report "GRESKA: 10" severity error;
    g <= "1000"; wait for 10 ns;
    assert b = "1111"
      report "GRESKA: 15" severity error;

    assert false report "KRAJ TESTA: gray2bin" severity note;
    wait;
  end process;

end sim;
