-- Testbenc za mux16_str
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 02_mux/mux4.vhd \
--     02_mux/mux16_str.vhd \
--     02_mux/tb_mux16_str.vhd \
--     -top tb_mux16_str

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_mux16_str is
end tb_mux16_str;

architecture sim of tb_mux16_str is

  component mux16_str
    port (
      d : in  std_logic_vector(15 downto 0);
      s : in  std_logic_vector(3 downto 0);
      y : out std_logic
    );
  end component;

  signal d : std_logic_vector(15 downto 0) := (others => '0');
  signal s : std_logic_vector(3 downto 0) := (others => '0');
  signal y : std_logic;

begin

  dut: mux16_str port map (
    d => d,
    s => s,
    y => y
  );

  test: process
  begin
    for i in 0 to 15 loop
      s <= std_logic_vector(to_unsigned(i, 4));
      d <= "0000000000000000"; d(i) <= '1'; wait for 10 ns;
      assert y = '1'
        report "GRESKA: izabrani ulaz je 1" severity error;
      d <= "1111111111111111"; d(i) <= '0'; wait for 10 ns;
      assert y = '0'
        report "GRESKA: izabrani ulaz je 0" severity error;
    end loop;

    assert false report "KRAJ TESTA: mux16_str" severity note;
    wait;
  end process;

end sim;
