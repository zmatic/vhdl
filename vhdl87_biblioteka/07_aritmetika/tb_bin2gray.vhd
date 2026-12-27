-- Testbenc za bin2gray
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 07_aritmetika/bin2gray.vhd \
--     07_aritmetika/tb_bin2gray.vhd \
--     -top tb_bin2gray

library ieee;
use ieee.std_logic_1164.all;

entity tb_bin2gray is
end tb_bin2gray;

architecture sim of tb_bin2gray is

  component bin2gray
    port (
      b : in  std_logic_vector(3 downto 0);
      g : out std_logic_vector(3 downto 0)
    );
  end component;

  signal b : std_logic_vector(3 downto 0) := (others => '0');
  signal g : std_logic_vector(3 downto 0);

begin

  dut: bin2gray port map (
    b => b,
    g => g
  );

  test: process
  begin
    b <= "0000"; wait for 10 ns;
    assert g = "0000"
      report "GRESKA: 0" severity error;
    b <= "0001"; wait for 10 ns;
    assert g = "0001"
      report "GRESKA: 1" severity error;
    b <= "0010"; wait for 10 ns;
    assert g = "0011"
      report "GRESKA: 2" severity error;
    b <= "0011"; wait for 10 ns;
    assert g = "0010"
      report "GRESKA: 3" severity error;
    b <= "0100"; wait for 10 ns;
    assert g = "0110"
      report "GRESKA: 4" severity error;
    b <= "0111"; wait for 10 ns;
    assert g = "0100"
      report "GRESKA: 7" severity error;
    b <= "1000"; wait for 10 ns;
    assert g = "1100"
      report "GRESKA: 8" severity error;
    b <= "1010"; wait for 10 ns;
    assert g = "1111"
      report "GRESKA: 10" severity error;
    b <= "1111"; wait for 10 ns;
    assert g = "1000"
      report "GRESKA: 15" severity error;

    assert false report "KRAJ TESTA: bin2gray" severity note;
    wait;
  end process;

end sim;
