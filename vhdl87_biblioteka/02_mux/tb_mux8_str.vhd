-- Testbenc za mux8_str
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 02_mux/mux4.vhd \
--     02_mux/mux2.vhd \
--     02_mux/mux8_str.vhd \
--     02_mux/tb_mux8_str.vhd \
--     -top tb_mux8_str

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_mux8_str is
end tb_mux8_str;

architecture sim of tb_mux8_str is

  component mux8_str
    port (
      d : in  std_logic_vector(7 downto 0);
      s : in  std_logic_vector(2 downto 0);
      y : out std_logic
    );
  end component;

  signal d : std_logic_vector(7 downto 0) := (others => '0');
  signal s : std_logic_vector(2 downto 0) := (others => '0');
  signal y : std_logic;

begin

  dut: mux8_str port map (
    d => d,
    s => s,
    y => y
  );

  test: process
  begin
    for i in 0 to 7 loop
      s <= std_logic_vector(to_unsigned(i, 3));
      d <= "00000000"; d(i) <= '1'; wait for 10 ns;
      assert y = '1'
        report "GRESKA: izabrani ulaz je 1" severity error;
      d <= "11111111"; d(i) <= '0'; wait for 10 ns;
      assert y = '0'
        report "GRESKA: izabrani ulaz je 0" severity error;
    end loop;

    assert false report "KRAJ TESTA: mux8_str" severity note;
    wait;
  end process;

end sim;
