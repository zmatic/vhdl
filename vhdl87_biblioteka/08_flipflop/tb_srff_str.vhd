-- Testbenc za srff_str
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 08_flipflop/dff_ar.vhd \
--     08_flipflop/srff_str.vhd \
--     08_flipflop/tb_srff_str.vhd \
--     -top tb_srff_str

library ieee;
use ieee.std_logic_1164.all;

entity tb_srff_str is
end tb_srff_str;

architecture sim of tb_srff_str is

  component srff_str
    port (
      clk, rst, s, r : in  std_logic;
      q              : out std_logic
    );
  end component;

  signal clk, rst, s, r : std_logic := '0';
  signal q              : std_logic;
  signal kraj           : std_logic := '0';   -- 1 zaustavlja takt

begin

  dut: srff_str port map (
    clk => clk,
    rst => rst,
    s   => s,
    r   => r,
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
    rst <= '0'; s <= '1'; r <= '0'; wait for 10 ns;
    assert q = '1'
      report "GRESKA: set" severity error;
    s <= '0'; r <= '0'; wait for 10 ns;
    assert q = '1'
      report "GRESKA: pamti 1" severity error;
    s <= '0'; r <= '1'; wait for 10 ns;
    assert q = '0'
      report "GRESKA: reset preko r" severity error;
    s <= '0'; r <= '0'; wait for 10 ns;
    assert q = '0'
      report "GRESKA: pamti 0" severity error;

    -- pre rastuce ivice izlaz ne sme da se promeni
    s <= '1'; wait for 3 ns;
    assert q = '0'
      report "GRESKA: promena pre rastuce ivice" severity error;

    assert false report "KRAJ TESTA: srff_str" severity note;
    kraj <= '1';
    wait;
  end process;

end sim;
