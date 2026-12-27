-- Testbenc za mux2_4bit_str
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 02_mux/mux2.vhd \
--     02_mux/mux2_4bit_str.vhd \
--     02_mux/tb_mux2_4bit_str.vhd \
--     -top tb_mux2_4bit_str

library ieee;
use ieee.std_logic_1164.all;

entity tb_mux2_4bit_str is
end tb_mux2_4bit_str;

architecture sim of tb_mux2_4bit_str is

  component mux2_4bit_str
    port (
      a, b : in  std_logic_vector(3 downto 0);
      s    : in  std_logic;
      y    : out std_logic_vector(3 downto 0)
    );
  end component;

  signal a, b : std_logic_vector(3 downto 0) := (others => '0');
  signal s    : std_logic := '0';
  signal y    : std_logic_vector(3 downto 0);

begin

  dut: mux2_4bit_str port map (
    a => a,
    b => b,
    s => s,
    y => y
  );

  test: process
  begin
    a <= "0101"; b <= "0011"; s <= '0'; wait for 10 ns;
    assert y = "0101"
      report "GRESKA: s=0" severity error;
    s <= '1'; wait for 10 ns;
    assert y = "0011"
      report "GRESKA: s=1" severity error;
    a <= "1010"; b <= "1100"; s <= '0'; wait for 10 ns;
    assert y = "1010"
      report "GRESKA: s=0, komplement" severity error;
    s <= '1'; wait for 10 ns;
    assert y = "1100"
      report "GRESKA: s=1, komplement" severity error;
    a <= "0110"; b <= "0101"; s <= '0'; wait for 10 ns;
    assert y = "0110"
      report "GRESKA: s=0, treci par" severity error;
    s <= '1'; wait for 10 ns;
    assert y = "0101"
      report "GRESKA: s=1, treci par" severity error;

    assert false report "KRAJ TESTA: mux2_4bit_str" severity note;
    wait;
  end process;

end sim;
