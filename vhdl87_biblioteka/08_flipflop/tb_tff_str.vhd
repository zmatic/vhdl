-- Testbenc za tff_str
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 08_flipflop/dff_ar.vhd \
--     08_flipflop/tff_str.vhd \
--     08_flipflop/tb_tff_str.vhd \
--     -top tb_tff_str

library ieee;
use ieee.std_logic_1164.all;

entity tb_tff_str is
end tb_tff_str;

architecture sim of tb_tff_str is

  component tff_str
    port (
      clk, rst, t : in  std_logic;
      q           : out std_logic
    );
  end component;

  signal clk, rst, t : std_logic := '0';
  signal q           : std_logic;
  signal kraj        : std_logic := '0';   -- 1 zaustavlja takt

begin

  dut: tff_str port map (
    clk => clk,
    rst => rst,
    t   => t,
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
    rst <= '0'; t <= '0'; wait for 10 ns;
    assert q = '0'
      report "GRESKA: t=0, pamti 0" severity error;
    t <= '1'; wait for 10 ns;
    assert q = '1'
      report "GRESKA: t=1, promena na 1" severity error;
    t <= '0'; wait for 10 ns;
    assert q = '1'
      report "GRESKA: t=0, pamti 1" severity error;
    t <= '1'; wait for 10 ns;
    assert q = '0'
      report "GRESKA: t=1, promena na 0" severity error;

    -- pre rastuce ivice izlaz ne sme da se promeni
    wait for 3 ns;
    assert q = '0'
      report "GRESKA: promena pre rastuce ivice" severity error;

    assert false report "KRAJ TESTA: tff_str" severity note;
    kraj <= '1';
    wait;
  end process;

end sim;
