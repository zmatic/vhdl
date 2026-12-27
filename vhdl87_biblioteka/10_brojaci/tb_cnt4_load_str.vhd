-- Testbenc za cnt4_load_str
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 07_aritmetika/adder4.vhd \
--     02_mux/mux2_4bit.vhd \
--     09_registri/reg4.vhd \
--     10_brojaci/cnt4_load_str.vhd \
--     10_brojaci/tb_cnt4_load_str.vhd \
--     -top tb_cnt4_load_str

library ieee;
use ieee.std_logic_1164.all;

entity tb_cnt4_load_str is
end tb_cnt4_load_str;

architecture sim of tb_cnt4_load_str is

  component cnt4_load_str
    port (
      clk, rst, load, en : in  std_logic;
      d                  : in  std_logic_vector(3 downto 0);
      q                  : out std_logic_vector(3 downto 0)
    );
  end component;

  signal clk, rst, load, en : std_logic := '0';
  signal d                  : std_logic_vector(3 downto 0) := (others => '0');
  signal q                  : std_logic_vector(3 downto 0);
  signal kraj               : std_logic := '0';   -- 1 zaustavlja takt

begin

  dut: cnt4_load_str port map (
    clk  => clk,
    rst  => rst,
    load => load,
    en   => en,
    d    => d,
    q    => q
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
    rst <= '0'; en <= '1'; load <= '1'; d <= "1101"; wait for 10 ns;
    assert q = "1101"
      report "GRESKA: upis" severity error;
    load <= '0'; wait for 10 ns;
    assert q = "1110"
      report "GRESKA: brojanje 14" severity error;
    wait for 10 ns;
    assert q = "1111"
      report "GRESKA: brojanje 15" severity error;
    wait for 10 ns;
    assert q = "0000"
      report "GRESKA: prelaz na 0" severity error;
    en <= '0'; wait for 10 ns;
    assert q = "0000"
      report "GRESKA: en=0, mora da stoji" severity error;

    -- pre rastuce ivice izlaz ne sme da se promeni
    en <= '1'; wait for 3 ns;
    assert q = "0000"
      report "GRESKA: promena pre rastuce ivice" severity error;

    assert false report "KRAJ TESTA: cnt4_load_str" severity note;
    kraj <= '1';
    wait;
  end process;

end sim;
