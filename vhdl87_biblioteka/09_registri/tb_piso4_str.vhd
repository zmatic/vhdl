-- Testbenc za piso4_str
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 02_mux/mux2.vhd \
--     08_flipflop/dff_ar.vhd \
--     09_registri/piso4_str.vhd \
--     09_registri/tb_piso4_str.vhd \
--     -top tb_piso4_str

library ieee;
use ieee.std_logic_1164.all;

entity tb_piso4_str is
end tb_piso4_str;

architecture sim of tb_piso4_str is

  component piso4_str
    port (
      clk, rst, load : in  std_logic;
      d              : in  std_logic_vector(3 downto 0);
      so             : out std_logic
    );
  end component;

  signal clk, rst, load : std_logic := '0';
  signal d              : std_logic_vector(3 downto 0) := (others => '0');
  signal so             : std_logic;
  signal kraj           : std_logic := '0';   -- 1 zaustavlja takt

begin

  dut: piso4_str port map (
    clk  => clk,
    rst  => rst,
    load => load,
    d    => d,
    so   => so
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
    rst <= '0'; load <= '1'; d <= "1011"; wait for 10 ns;
    assert so = '1'
      report "GRESKA: bit 3" severity error;
    load <= '0'; wait for 3 ns;
    assert so = '1'
      report "GRESKA: promena pre rastuce ivice" severity error;
    wait for 7 ns;
    assert so = '0'
      report "GRESKA: bit 2" severity error;
    wait for 10 ns;
    assert so = '1'
      report "GRESKA: bit 1" severity error;
    wait for 10 ns;
    assert so = '1'
      report "GRESKA: bit 0" severity error;
    wait for 10 ns;
    assert so = '0'
      report "GRESKA: registar je prazan" severity error;

    -- drugi podatak
    load <= '1'; d <= "0100"; wait for 10 ns;
    assert so = '0'
      report "GRESKA: drugi podatak, bit 3" severity error;
    load <= '0'; wait for 10 ns;
    assert so = '1'
      report "GRESKA: drugi podatak, bit 2" severity error;
    wait for 10 ns;
    assert so = '0'
      report "GRESKA: drugi podatak, bit 1" severity error;

    assert false report "KRAJ TESTA: piso4_str" severity note;
    kraj <= '1';
    wait;
  end process;

end sim;
