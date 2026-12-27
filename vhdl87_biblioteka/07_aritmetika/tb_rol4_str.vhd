-- Testbenc za rol4_str
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 02_mux/mux2.vhd \
--     07_aritmetika/rol4_str.vhd \
--     07_aritmetika/tb_rol4_str.vhd \
--     -top tb_rol4_str

library ieee;
use ieee.std_logic_1164.all;

entity tb_rol4_str is
end tb_rol4_str;

architecture sim of tb_rol4_str is

  component rol4_str
    port (
      d : in  std_logic_vector(3 downto 0);
      s : in  std_logic_vector(1 downto 0);
      y : out std_logic_vector(3 downto 0)
    );
  end component;

  signal d : std_logic_vector(3 downto 0) := (others => '0');
  signal s : std_logic_vector(1 downto 0) := (others => '0');
  signal y : std_logic_vector(3 downto 0);

begin

  dut: rol4_str port map (
    d => d,
    s => s,
    y => y
  );

  test: process
  begin
    d <= "0001";
    s <= "00"; wait for 10 ns;
    assert y = "0001"
      report "GRESKA: pomeraj 0" severity error;
    s <= "01"; wait for 10 ns;
    assert y = "0010"
      report "GRESKA: pomeraj 1" severity error;
    s <= "10"; wait for 10 ns;
    assert y = "0100"
      report "GRESKA: pomeraj 2" severity error;
    s <= "11"; wait for 10 ns;
    assert y = "1000"
      report "GRESKA: pomeraj 3" severity error;

    d <= "1011";
    s <= "00"; wait for 10 ns;
    assert y = "1011"
      report "GRESKA: pomeraj 0" severity error;
    s <= "01"; wait for 10 ns;
    assert y = "0111"
      report "GRESKA: pomeraj 1" severity error;
    s <= "10"; wait for 10 ns;
    assert y = "1110"
      report "GRESKA: pomeraj 2" severity error;
    s <= "11"; wait for 10 ns;
    assert y = "1101"
      report "GRESKA: pomeraj 3" severity error;

    assert false report "KRAJ TESTA: rol4_str" severity note;
    wait;
  end process;

end sim;
