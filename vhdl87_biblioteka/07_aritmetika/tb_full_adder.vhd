-- Testbenc za full_adder
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 07_aritmetika/full_adder.vhd \
--     07_aritmetika/tb_full_adder.vhd \
--     -top tb_full_adder

library ieee;
use ieee.std_logic_1164.all;

entity tb_full_adder is
end tb_full_adder;

architecture sim of tb_full_adder is

  component full_adder
    port (
      a, b, cin : in  std_logic;
      s, cout   : out std_logic
    );
  end component;

  signal a, b, cin : std_logic := '0';
  signal s, cout   : std_logic;

begin

  dut: full_adder port map (
    a    => a,
    b    => b,
    cin  => cin,
    s    => s,
    cout => cout
  );

  test: process
  begin
    a <= '0'; b <= '0'; cin <= '0'; wait for 10 ns;
    assert cout = '0' and s = '0'
      report "GRESKA: ulaz 000" severity error;
    a <= '0'; b <= '0'; cin <= '1'; wait for 10 ns;
    assert cout = '0' and s = '1'
      report "GRESKA: ulaz 001" severity error;
    a <= '0'; b <= '1'; cin <= '0'; wait for 10 ns;
    assert cout = '0' and s = '1'
      report "GRESKA: ulaz 010" severity error;
    a <= '0'; b <= '1'; cin <= '1'; wait for 10 ns;
    assert cout = '1' and s = '0'
      report "GRESKA: ulaz 011" severity error;
    a <= '1'; b <= '0'; cin <= '0'; wait for 10 ns;
    assert cout = '0' and s = '1'
      report "GRESKA: ulaz 100" severity error;
    a <= '1'; b <= '0'; cin <= '1'; wait for 10 ns;
    assert cout = '1' and s = '0'
      report "GRESKA: ulaz 101" severity error;
    a <= '1'; b <= '1'; cin <= '0'; wait for 10 ns;
    assert cout = '1' and s = '0'
      report "GRESKA: ulaz 110" severity error;
    a <= '1'; b <= '1'; cin <= '1'; wait for 10 ns;
    assert cout = '1' and s = '1'
      report "GRESKA: ulaz 111" severity error;

    assert false report "KRAJ TESTA: full_adder" severity note;
    wait;
  end process;

end sim;
