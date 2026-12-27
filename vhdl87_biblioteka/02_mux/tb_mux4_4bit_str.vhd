-- Testbenc za mux4_4bit_str
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 02_mux/mux2_4bit.vhd \
--     02_mux/mux4_4bit_str.vhd \
--     02_mux/tb_mux4_4bit_str.vhd \
--     -top tb_mux4_4bit_str

library ieee;
use ieee.std_logic_1164.all;

entity tb_mux4_4bit_str is
end tb_mux4_4bit_str;

architecture sim of tb_mux4_4bit_str is

  component mux4_4bit_str
    port (
      a, b, c, d : in  std_logic_vector(3 downto 0);
      s          : in  std_logic_vector(1 downto 0);
      y          : out std_logic_vector(3 downto 0)
    );
  end component;

  signal a, b, c, d : std_logic_vector(3 downto 0) := (others => '0');
  signal s          : std_logic_vector(1 downto 0) := (others => '0');
  signal y          : std_logic_vector(3 downto 0);

begin

  dut: mux4_4bit_str port map (
    a => a,
    b => b,
    c => c,
    d => d,
    s => s,
    y => y
  );

  test: process
  begin
    a <= "0001"; b <= "0110"; c <= "1011"; d <= "1100";
    s <= "00"; wait for 10 ns;
    assert y = "0001"
      report "GRESKA: s=00" severity error;
    s <= "01"; wait for 10 ns;
    assert y = "0110"
      report "GRESKA: s=01" severity error;
    s <= "10"; wait for 10 ns;
    assert y = "1011"
      report "GRESKA: s=10" severity error;
    s <= "11"; wait for 10 ns;
    assert y = "1100"
      report "GRESKA: s=11" severity error;

    assert false report "KRAJ TESTA: mux4_4bit_str" severity note;
    wait;
  end process;

end sim;
