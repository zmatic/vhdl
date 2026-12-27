-- Testbenc za dff_ms_str
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 08_flipflop/d_latch.vhd \
--     08_flipflop/dff_ms_str.vhd \
--     08_flipflop/tb_dff_ms_str.vhd \
--     -top tb_dff_ms_str

library ieee;
use ieee.std_logic_1164.all;

entity tb_dff_ms_str is
end tb_dff_ms_str;

architecture sim of tb_dff_ms_str is

  component dff_ms_str
    port (
      clk, d : in  std_logic;
      q      : out std_logic
    );
  end component;

  signal clk, d : std_logic := '0';
  signal q      : std_logic;
  signal kraj   : std_logic := '0';   -- 1 zaustavlja takt

begin

  dut: dff_ms_str port map (
    clk => clk,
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
    -- ulazi se menjaju na opadajucu ivicu, a izlaz se proverava posle rastuce
    d <= '1'; wait for 10 ns;
    assert q = '1'
      report "GRESKA: upis 1" severity error;
    d <= '0'; wait for 3 ns;
    assert q = '1'
      report "GRESKA: pre ivice ne sme da se promeni" severity error;
    wait for 7 ns;
    assert q = '0'
      report "GRESKA: upis 0" severity error;
    d <= '1'; wait for 10 ns;
    assert q = '1'
      report "GRESKA: ponovo upis 1" severity error;

    assert false report "KRAJ TESTA: dff_ms_str" severity note;
    kraj <= '1';
    wait;
  end process;

end sim;
