-- Testbenc za cnt8_up_str
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 10_brojaci/cnt4_up.vhd \
--     10_brojaci/cnt8_up_str.vhd \
--     10_brojaci/tb_cnt8_up_str.vhd \
--     -top tb_cnt8_up_str

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_cnt8_up_str is
end tb_cnt8_up_str;

architecture sim of tb_cnt8_up_str is

  component cnt8_up_str
    port (
      clk, rst, en : in  std_logic;
      q            : out std_logic_vector(7 downto 0);
      cout         : out std_logic
    );
  end component;

  signal clk, rst, en : std_logic := '0';
  signal q            : std_logic_vector(7 downto 0);
  signal cout         : std_logic;
  signal kraj         : std_logic := '0';   -- 1 zaustavlja takt

begin

  dut: cnt8_up_str port map (
    clk  => clk,
    rst  => rst,
    en   => en,
    q    => q,
    cout => cout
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
    assert q = std_logic_vector(to_unsigned(0, 8))
      report "GRESKA: reset" severity error;
    rst <= '0'; en <= '1';
    for i in 1 to 520 loop
      wait for 10 ns;
      assert q = std_logic_vector(to_unsigned(i mod 256, 8))
        report "GRESKA: pogresno brojanje" severity error;
      assert (cout = '1') = (i mod 256 = 255)
        report "GRESKA: cout" severity error;
    end loop;
    en <= '0'; wait for 10 ns;
    assert q = std_logic_vector(to_unsigned(520 mod 256, 8))
      report "GRESKA: en=0, mora da stoji" severity error;

    -- pre rastuce ivice izlaz ne sme da se promeni
    en <= '1'; wait for 3 ns;
    assert q = std_logic_vector(to_unsigned(520 mod 256, 8))
      report "GRESKA: promena pre rastuce ivice" severity error;

    assert false report "KRAJ TESTA: cnt8_up_str" severity note;
    kraj <= '1';
    wait;
  end process;

end sim;
