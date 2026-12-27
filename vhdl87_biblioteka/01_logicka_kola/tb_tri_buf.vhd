-- Testbenc za tri_buf
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 01_logicka_kola/tri_buf.vhd \
--     01_logicka_kola/tb_tri_buf.vhd \
--     -top tb_tri_buf

library ieee;
use ieee.std_logic_1164.all;

entity tb_tri_buf is
end tb_tri_buf;

architecture sim of tb_tri_buf is

  component tri_buf
    port (
      a, en : in  std_logic;
      y     : out std_logic
    );
  end component;

  signal a, en : std_logic := '0';
  signal y     : std_logic;

begin

  dut: tri_buf port map (
    a  => a,
    en => en,
    y  => y
  );

  test: process
  begin
    en <= '0'; a <= '1'; wait for 10 ns;
    assert y = 'Z'
      report "GRESKA: en=0, ocekuje se Z" severity error;
    en <= '1'; a <= '0'; wait for 10 ns;
    assert y = '0'
      report "GRESKA: en=1 a=0" severity error;
    en <= '1'; a <= '1'; wait for 10 ns;
    assert y = '1'
      report "GRESKA: en=1 a=1" severity error;

    assert false report "KRAJ TESTA: tri_buf" severity note;
    wait;
  end process;

end sim;
