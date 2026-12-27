-- Testbenc za cnt4_updown_str
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 08_flipflop/tff.vhd \
--     10_brojaci/cnt4_updown_str.vhd \
--     10_brojaci/tb_cnt4_updown_str.vhd \
--     -top tb_cnt4_updown_str

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_cnt4_updown_str is
end tb_cnt4_updown_str;

architecture sim of tb_cnt4_updown_str is

  component cnt4_updown_str
    port (
      clk, rst, en, up : in  std_logic;
      q                : out std_logic_vector(3 downto 0)
    );
  end component;

  signal clk, rst, en, up : std_logic := '0';
  signal q                : std_logic_vector(3 downto 0);
  signal kraj             : std_logic := '0';   -- 1 zaustavlja takt

begin

  dut: cnt4_updown_str port map (
    clk => clk,
    rst => rst,
    en  => en,
    up  => up,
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
    rst <= '0'; en <= '1'; up <= '1';
    for i in 1 to 20 loop
      wait for 10 ns;
      assert q = std_logic_vector(to_unsigned(i mod 16, 4))
        report "GRESKA: brojanje navise" severity error;
    end loop;
    up <= '0';
    for i in 1 to 25 loop
      wait for 10 ns;
      assert q = std_logic_vector(to_unsigned((20 - i) mod 16, 4))
        report "GRESKA: brojanje nanize" severity error;
    end loop;
    en <= '0'; wait for 10 ns;
    assert q = std_logic_vector(to_unsigned((-5) mod 16, 4))
      report "GRESKA: en=0, mora da stoji" severity error;

    -- pre rastuce ivice izlaz ne sme da se promeni
    en <= '1'; wait for 3 ns;
    assert q = std_logic_vector(to_unsigned((-5) mod 16, 4))
      report "GRESKA: promena pre rastuce ivice" severity error;

    assert false report "KRAJ TESTA: cnt4_updown_str" severity note;
    kraj <= '1';
    wait;
  end process;

end sim;
