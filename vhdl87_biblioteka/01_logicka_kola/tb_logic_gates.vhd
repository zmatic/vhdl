-- Testbenc za logic_gates
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 01_logicka_kola/logic_gates.vhd \
--     01_logicka_kola/tb_logic_gates.vhd \
--     -top tb_logic_gates

library ieee;
use ieee.std_logic_1164.all;

entity tb_logic_gates is
end tb_logic_gates;

architecture sim of tb_logic_gates is

  component logic_gates
    port (
      a, b                                             : in  std_logic;
      y_and, y_or, y_not, y_nand, y_nor, y_xor, y_xnor : out std_logic
    );
  end component;

  signal a, b                                             : std_logic := '0';
  signal y_and, y_or, y_not, y_nand, y_nor, y_xor, y_xnor : std_logic;

begin

  dut: logic_gates port map (
    a      => a,
    b      => b,
    y_and  => y_and,
    y_or   => y_or,
    y_not  => y_not,
    y_nand => y_nand,
    y_nor  => y_nor,
    y_xor  => y_xor,
    y_xnor => y_xnor
  );

  test: process
  begin
    a <= '0'; b <= '0'; wait for 10 ns;
    assert y_and = '0' and y_or = '0' and y_not = '1' and y_nand = '1'
      report "GRESKA: a=0 b=0" severity error;
    assert y_nor = '1' and y_xor = '0' and y_xnor = '1'
      report "GRESKA: a=0 b=0" severity error;

    a <= '0'; b <= '1'; wait for 10 ns;
    assert y_and = '0' and y_or = '1' and y_not = '1' and y_nand = '1'
      report "GRESKA: a=0 b=1" severity error;
    assert y_nor = '0' and y_xor = '1' and y_xnor = '0'
      report "GRESKA: a=0 b=1" severity error;

    a <= '1'; b <= '0'; wait for 10 ns;
    assert y_and = '0' and y_or = '1' and y_not = '0' and y_nand = '1'
      report "GRESKA: a=1 b=0" severity error;
    assert y_nor = '0' and y_xor = '1' and y_xnor = '0'
      report "GRESKA: a=1 b=0" severity error;

    a <= '1'; b <= '1'; wait for 10 ns;
    assert y_and = '1' and y_or = '1' and y_not = '0' and y_nand = '0'
      report "GRESKA: a=1 b=1" severity error;
    assert y_nor = '0' and y_xor = '0' and y_xnor = '1'
      report "GRESKA: a=1 b=1" severity error;

    assert false report "KRAJ TESTA: logic_gates" severity note;
    wait;
  end process;

end sim;
