-- Testbenc za cnt4_gray_str
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 10_brojaci/cnt4_up.vhd \
--     07_aritmetika/bin2gray.vhd \
--     10_brojaci/cnt4_gray_str.vhd \
--     10_brojaci/tb_cnt4_gray_str.vhd \
--     -top tb_cnt4_gray_str

library ieee;
use ieee.std_logic_1164.all;

entity tb_cnt4_gray_str is
end tb_cnt4_gray_str;

architecture sim of tb_cnt4_gray_str is

  component cnt4_gray_str
    port (
      clk, rst, en : in  std_logic;
      q            : out std_logic_vector(3 downto 0)
    );
  end component;

  signal clk, rst, en : std_logic := '0';
  signal q            : std_logic_vector(3 downto 0);
  signal kraj         : std_logic := '0';   -- 1 zaustavlja takt

begin

  dut: cnt4_gray_str port map (
    clk => clk,
    rst => rst,
    en  => en,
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
    rst <= '0'; en <= '1'; wait for 10 ns;
    assert q = "0001"
      report "GRESKA: takt 1" severity error;
    wait for 10 ns;
    assert q = "0011"
      report "GRESKA: takt 2" severity error;
    wait for 10 ns;
    assert q = "0010"
      report "GRESKA: takt 3" severity error;
    wait for 10 ns;
    assert q = "0110"
      report "GRESKA: takt 4" severity error;
    wait for 10 ns;
    assert q = "0111"
      report "GRESKA: takt 5" severity error;
    en <= '0'; wait for 10 ns;
    assert q = "0111"
      report "GRESKA: en=0, mora da stoji" severity error;
    en <= '1'; wait for 100 ns;
    assert q = "1000"
      report "GRESKA: takt 15" severity error;
    wait for 10 ns;
    assert q = "0000"
      report "GRESKA: takt 16" severity error;

    -- pre rastuce ivice izlaz ne sme da se promeni
    wait for 3 ns;
    assert q = "0000"
      report "GRESKA: promena pre rastuce ivice" severity error;

    assert false report "KRAJ TESTA: cnt4_gray_str" severity note;
    kraj <= '1';
    wait;
  end process;

end sim;
