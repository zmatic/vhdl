-- Testbenc za full_subtractor_str
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 07_aritmetika/half_subtractor.vhd \
--     07_aritmetika/full_subtractor_str.vhd \
--     07_aritmetika/tb_full_subtractor_str.vhd \
--     -top tb_full_subtractor_str

library ieee;
use ieee.std_logic_1164.all;

entity tb_full_subtractor_str is
end tb_full_subtractor_str;

architecture sim of tb_full_subtractor_str is

  component full_subtractor_str
    port (
      a, b, bin : in  std_logic;
      d, bout   : out std_logic
    );
  end component;

  signal a, b, bin : std_logic := '0';
  signal d, bout   : std_logic;

begin

  dut: full_subtractor_str port map (
    a    => a,
    b    => b,
    bin  => bin,
    d    => d,
    bout => bout
  );

  test: process
  begin
    a <= '0'; b <= '0'; bin <= '0'; wait for 10 ns;
    assert bout = '0' and d = '0'
      report "GRESKA: ulaz 000" severity error;
    a <= '0'; b <= '0'; bin <= '1'; wait for 10 ns;
    assert bout = '1' and d = '1'
      report "GRESKA: ulaz 001" severity error;
    a <= '0'; b <= '1'; bin <= '0'; wait for 10 ns;
    assert bout = '1' and d = '1'
      report "GRESKA: ulaz 010" severity error;
    a <= '0'; b <= '1'; bin <= '1'; wait for 10 ns;
    assert bout = '1' and d = '0'
      report "GRESKA: ulaz 011" severity error;
    a <= '1'; b <= '0'; bin <= '0'; wait for 10 ns;
    assert bout = '0' and d = '1'
      report "GRESKA: ulaz 100" severity error;
    a <= '1'; b <= '0'; bin <= '1'; wait for 10 ns;
    assert bout = '0' and d = '0'
      report "GRESKA: ulaz 101" severity error;
    a <= '1'; b <= '1'; bin <= '0'; wait for 10 ns;
    assert bout = '0' and d = '0'
      report "GRESKA: ulaz 110" severity error;
    a <= '1'; b <= '1'; bin <= '1'; wait for 10 ns;
    assert bout = '1' and d = '1'
      report "GRESKA: ulaz 111" severity error;

    assert false report "KRAJ TESTA: full_subtractor_str" severity note;
    wait;
  end process;

end sim;
