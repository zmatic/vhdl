-- Testbenc za siso4_str
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 08_flipflop/dff_ar.vhd \
--     09_registri/siso4_str.vhd \
--     09_registri/tb_siso4_str.vhd \
--     -top tb_siso4_str

library ieee;
use ieee.std_logic_1164.all;

entity tb_siso4_str is
end tb_siso4_str;

architecture sim of tb_siso4_str is

  component siso4_str
    port (
      clk, rst, si : in  std_logic;
      so           : out std_logic
    );
  end component;

  signal clk, rst, si : std_logic := '0';
  signal so           : std_logic;
  signal kraj         : std_logic := '0';   -- 1 zaustavlja takt

begin

  dut: siso4_str port map (
    clk => clk,
    rst => rst,
    si  => si,
    so  => so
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
    assert so = '0'
      report "GRESKA: reset" severity error;
    -- salje se niz 1, 0, 1, 1 koji izlazi posle 4 takta
    rst <= '0';
    si <= '1'; wait for 10 ns;
    si <= '0'; wait for 10 ns;
    si <= '1'; wait for 10 ns;
    assert so = '0'
      report "GRESKA: posle 3 takta jos nema podatka" severity error;
    si <= '1'; wait for 10 ns;
    assert so = '1'
      report "GRESKA: prvi bit" severity error;
    si <= '0'; wait for 3 ns;
    assert so = '1'
      report "GRESKA: promena pre rastuce ivice" severity error;
    wait for 7 ns;
    assert so = '0'
      report "GRESKA: drugi bit" severity error;
    wait for 10 ns;
    assert so = '1'
      report "GRESKA: treci bit" severity error;
    wait for 10 ns;
    assert so = '1'
      report "GRESKA: cetvrti bit" severity error;
    wait for 10 ns;
    assert so = '0'
      report "GRESKA: registar je prazan" severity error;

    assert false report "KRAJ TESTA: siso4_str" severity note;
    kraj <= '1';
    wait;
  end process;

end sim;
