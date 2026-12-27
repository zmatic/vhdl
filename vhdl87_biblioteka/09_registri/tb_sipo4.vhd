-- Testbenc za sipo4
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 09_registri/sipo4.vhd \
--     09_registri/tb_sipo4.vhd \
--     -top tb_sipo4

library ieee;
use ieee.std_logic_1164.all;

entity tb_sipo4 is
end tb_sipo4;

architecture sim of tb_sipo4 is

  component sipo4
    port (
      clk, rst, si : in  std_logic;
      q            : out std_logic_vector(3 downto 0)
    );
  end component;

  signal clk, rst, si : std_logic := '0';
  signal q            : std_logic_vector(3 downto 0);
  signal kraj         : std_logic := '0';   -- 1 zaustavlja takt

begin

  dut: sipo4 port map (
    clk => clk,
    rst => rst,
    si  => si,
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
    assert q = "0000"
      report "GRESKA: reset" severity error;
    rst <= '0';
    si <= '1'; wait for 10 ns;
    assert q = "0001"
      report "GRESKA: takt 1" severity error;
    si <= '0'; wait for 10 ns;
    assert q = "0010"
      report "GRESKA: takt 2" severity error;
    si <= '1'; wait for 10 ns;
    assert q = "0101"
      report "GRESKA: takt 3" severity error;
    si <= '1'; wait for 10 ns;
    assert q = "1011"
      report "GRESKA: takt 4" severity error;
    si <= '0'; wait for 10 ns;
    assert q = "0110"
      report "GRESKA: takt 5" severity error;

    -- pre rastuce ivice izlaz ne sme da se promeni
    wait for 3 ns;
    assert q = "0110"
      report "GRESKA: promena pre rastuce ivice" severity error;

    assert false report "KRAJ TESTA: sipo4" severity note;
    kraj <= '1';
    wait;
  end process;

end sim;
