-- Testbenc za dff_ar
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 08_flipflop/dff_ar.vhd \
--     08_flipflop/tb_dff_ar.vhd \
--     -top tb_dff_ar

library ieee;
use ieee.std_logic_1164.all;

entity tb_dff_ar is
end tb_dff_ar;

architecture sim of tb_dff_ar is

  component dff_ar
    port (
      clk, rst, d : in  std_logic;
      q           : out std_logic
    );
  end component;

  signal clk, rst, d : std_logic := '0';
  signal q           : std_logic;
  signal kraj        : std_logic := '0';   -- 1 zaustavlja takt

begin

  dut: dff_ar port map (
    clk => clk,
    rst => rst,
    d   => d,
    q   => q
  );

  -- takt periode 10 ns, rastuca ivica na 5, 15, 25 ... ns
  takt: process
  begin
    while kraj = '0' loop
      clk <= '0'; wait for 5 ns;
      clk <= '1'; wait for 5 ns;
    end loop;
    wait;
  end process;

  test: process
  begin
    rst <= '1'; d <= '1'; wait for 10 ns;
    assert q = '0'
      report "GRESKA: reset ima prednost" severity error;
    rst <= '0'; wait for 10 ns;
    assert q = '1'
      report "GRESKA: upis 1" severity error;
    -- reset deluje odmah, bez ivice takta
    rst <= '1'; wait for 2 ns;
    assert q = '0'
      report "GRESKA: asinhroni reset" severity error;
    wait for 8 ns;
    rst <= '0'; d <= '0'; wait for 10 ns;
    assert q = '0'
      report "GRESKA: upis 0" severity error;

    -- pre rastuce ivice izlaz ne sme da se promeni
    d <= '1'; wait for 3 ns;
    assert q = '0'
      report "GRESKA: promena pre rastuce ivice" severity error;

    assert false report "KRAJ TESTA: dff_ar" severity note;
    kraj <= '1';
    wait;
  end process;

end sim;
