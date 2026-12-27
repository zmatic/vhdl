-- Testbenc za enc4to2
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 05_koder/enc4to2.vhd \
--     05_koder/tb_enc4to2.vhd \
--     -top tb_enc4to2

library ieee;
use ieee.std_logic_1164.all;

entity tb_enc4to2 is
end tb_enc4to2;

architecture sim of tb_enc4to2 is

  component enc4to2
    port (
      d : in  std_logic_vector(3 downto 0);
      y : out std_logic_vector(1 downto 0)
    );
  end component;

  signal d : std_logic_vector(3 downto 0) := (others => '0');
  signal y : std_logic_vector(1 downto 0);

begin

  dut: enc4to2 port map (
    d => d,
    y => y
  );

  test: process
  begin
    d <= "0001"; wait for 10 ns;
    assert y = "00"
      report "GRESKA: ulaz 0" severity error;
    d <= "0010"; wait for 10 ns;
    assert y = "01"
      report "GRESKA: ulaz 1" severity error;
    d <= "0100"; wait for 10 ns;
    assert y = "10"
      report "GRESKA: ulaz 2" severity error;
    d <= "1000"; wait for 10 ns;
    assert y = "11"
      report "GRESKA: ulaz 3" severity error;

    assert false report "KRAJ TESTA: enc4to2" severity note;
    wait;
  end process;

end sim;
