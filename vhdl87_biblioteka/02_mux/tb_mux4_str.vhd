-- Testbenc za mux4_str
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 02_mux/mux2.vhd \
--     02_mux/mux4_str.vhd \
--     02_mux/tb_mux4_str.vhd \
--     -top tb_mux4_str

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_mux4_str is
end tb_mux4_str;

architecture sim of tb_mux4_str is

  component mux4_str
    port (
      d : in  std_logic_vector(3 downto 0);
      s : in  std_logic_vector(1 downto 0);
      y : out std_logic
    );
  end component;

  signal d : std_logic_vector(3 downto 0) := (others => '0');
  signal s : std_logic_vector(1 downto 0) := (others => '0');
  signal y : std_logic;

begin

  dut: mux4_str port map (
    d => d,
    s => s,
    y => y
  );

  test: process
  begin
    -- svaki ulaz redom: samo izabrani bit je 1, pa samo izabrani bit je 0
    for i in 0 to 3 loop
      s <= std_logic_vector(to_unsigned(i, 2));
      d <= "0000"; d(i) <= '1'; wait for 10 ns;
      assert y = '1'
        report "GRESKA: izabrani ulaz je 1" severity error;
      d <= "1111"; d(i) <= '0'; wait for 10 ns;
      assert y = '0'
        report "GRESKA: izabrani ulaz je 0" severity error;
    end loop;

    assert false report "KRAJ TESTA: mux4_str" severity note;
    wait;
  end process;

end sim;
