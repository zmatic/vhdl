-- Testbenc za dff_en_str
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 02_mux/mux2.vhd \
--     08_flipflop/dff_ar.vhd \
--     08_flipflop/dff_en_str.vhd \
--     08_flipflop/tb_dff_en_str.vhd \
--     -top tb_dff_en_str

library ieee;
use ieee.std_logic_1164.all;

entity tb_dff_en_str is
end tb_dff_en_str;

architecture sim of tb_dff_en_str is

  component dff_en_str
    port (
      clk, rst, en, d : in  std_logic;
      q               : out std_logic
    );
  end component;

  signal clk, rst, en, d : std_logic := '0';
  signal q               : std_logic;
  signal kraj            : std_logic := '0';   -- 1 zaustavlja takt

begin

  dut: dff_en_str port map (
    clk => clk,
    rst => rst,
    en  => en,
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
    rst <= '1'; wait for 10 ns;
    assert q = '0'
      report "GRESKA: reset" severity error;
    rst <= '0'; en <= '0'; d <= '1'; wait for 10 ns;
    assert q = '0'
      report "GRESKA: en=0, nema upisa" severity error;
    en <= '1'; wait for 10 ns;
    assert q = '1'
      report "GRESKA: en=1, upis 1" severity error;
    en <= '0'; d <= '0'; wait for 10 ns;
    assert q = '1'
      report "GRESKA: en=0, pamti 1" severity error;
    en <= '1'; wait for 10 ns;
    assert q = '0'
      report "GRESKA: en=1, upis 0" severity error;

    -- pre rastuce ivice izlaz ne sme da se promeni
    d <= '1'; wait for 3 ns;
    assert q = '0'
      report "GRESKA: promena pre rastuce ivice" severity error;

    assert false report "KRAJ TESTA: dff_en_str" severity note;
    kraj <= '1';
    wait;
  end process;

end sim;
