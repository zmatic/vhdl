-- Testbenc za edge_det
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 12_automati/edge_det.vhd \
--     12_automati/tb_edge_det.vhd \
--     -top tb_edge_det

library ieee;
use ieee.std_logic_1164.all;

entity tb_edge_det is
end tb_edge_det;

architecture sim of tb_edge_det is

  component edge_det
    port (
      clk, rst, x : in  std_logic;
      y           : out std_logic
    );
  end component;

  signal clk, rst, x : std_logic := '0';
  signal y           : std_logic;
  signal kraj        : std_logic := '0';   -- 1 zaustavlja takt

begin

  dut: edge_det port map (
    clk => clk,
    rst => rst,
    x   => x,
    y   => y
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
    assert y = '0'
      report "GRESKA: reset" severity error;
    rst <= '0'; x <= '1'; wait for 10 ns;
    assert y = '1'
      report "GRESKA: ivica" severity error;
    wait for 10 ns;
    assert y = '0'
      report "GRESKA: impuls traje samo jedan takt" severity error;
    x <= '0'; wait for 10 ns;
    assert y = '0'
      report "GRESKA: opadajuca ivica se ignorise" severity error;
    x <= '1'; wait for 10 ns;
    assert y = '1'
      report "GRESKA: druga ivica" severity error;

    -- pre rastuce ivice izlaz ne sme da se promeni
    wait for 3 ns;
    assert y = '1'
      report "GRESKA: promena pre rastuce ivice" severity error;

    assert false report "KRAJ TESTA: edge_det" severity note;
    kraj <= '1';
    wait;
  end process;

end sim;
