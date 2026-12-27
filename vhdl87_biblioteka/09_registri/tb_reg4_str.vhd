-- Testbenc za reg4_str
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 08_flipflop/dff_en.vhd \
--     09_registri/reg4_str.vhd \
--     09_registri/tb_reg4_str.vhd \
--     -top tb_reg4_str

library ieee;
use ieee.std_logic_1164.all;

entity tb_reg4_str is
end tb_reg4_str;

architecture sim of tb_reg4_str is

  component reg4_str
    port (
      clk, rst, en : in  std_logic;
      d            : in  std_logic_vector(3 downto 0);
      q            : out std_logic_vector(3 downto 0)
    );
  end component;

  signal clk, rst, en : std_logic := '0';
  signal d            : std_logic_vector(3 downto 0) := (others => '0');
  signal q            : std_logic_vector(3 downto 0);
  signal kraj         : std_logic := '0';   -- 1 zaustavlja takt

begin

  dut: reg4_str port map (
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
    assert q = "0000"
      report "GRESKA: reset" severity error;
    rst <= '0'; en <= '1'; d <= "1010"; wait for 10 ns;
    assert q = "1010"
      report "GRESKA: upis" severity error;
    en <= '0'; d <= "0101"; wait for 10 ns;
    assert q = "1010"
      report "GRESKA: pamti" severity error;
    en <= '1'; wait for 10 ns;
    assert q = "0101"
      report "GRESKA: drugi upis" severity error;

    -- pre rastuce ivice izlaz ne sme da se promeni
    d <= "1111"; wait for 3 ns;
    assert q = "0101"
      report "GRESKA: promena pre rastuce ivice" severity error;

    assert false report "KRAJ TESTA: reg4_str" severity note;
    kraj <= '1';
    wait;
  end process;

end sim;
