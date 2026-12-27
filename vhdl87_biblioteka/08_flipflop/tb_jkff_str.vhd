-- Testbenc za jkff_str
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 08_flipflop/dff_ar.vhd \
--     08_flipflop/jkff_str.vhd \
--     08_flipflop/tb_jkff_str.vhd \
--     -top tb_jkff_str

library ieee;
use ieee.std_logic_1164.all;

entity tb_jkff_str is
end tb_jkff_str;

architecture sim of tb_jkff_str is

  component jkff_str
    port (
      clk, rst, j, k : in  std_logic;
      q              : out std_logic
    );
  end component;

  signal clk, rst, j, k : std_logic := '0';
  signal q              : std_logic;
  signal kraj           : std_logic := '0';   -- 1 zaustavlja takt

begin

  dut: jkff_str port map (
    clk => clk,
    rst => rst,
    j   => j,
    k   => k,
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
    rst <= '1'; wait for 10 ns;
    assert q = '0'
      report "GRESKA: reset" severity error;
    rst <= '0'; j <= '1'; k <= '0'; wait for 10 ns;
    assert q = '1'
      report "GRESKA: set" severity error;
    j <= '0'; k <= '0'; wait for 10 ns;
    assert q = '1'
      report "GRESKA: pamti 1" severity error;
    j <= '0'; k <= '1'; wait for 10 ns;
    assert q = '0'
      report "GRESKA: reset preko k" severity error;
    j <= '0'; k <= '0'; wait for 10 ns;
    assert q = '0'
      report "GRESKA: pamti 0" severity error;
    j <= '1'; k <= '1'; wait for 10 ns;
    assert q = '1'
      report "GRESKA: promena na 1" severity error;
    wait for 10 ns;
    assert q = '0'
      report "GRESKA: promena na 0" severity error;

    -- pre rastuce ivice izlaz ne sme da se promeni
    wait for 3 ns;
    assert q = '0'
      report "GRESKA: promena pre rastuce ivice" severity error;

    assert false report "KRAJ TESTA: jkff_str" severity note;
    kraj <= '1';
    wait;
  end process;

end sim;
