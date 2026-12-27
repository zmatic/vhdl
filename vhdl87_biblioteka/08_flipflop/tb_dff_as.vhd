-- Testbenc za dff_as
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 08_flipflop/dff_as.vhd \
--     08_flipflop/tb_dff_as.vhd \
--     -top tb_dff_as

library ieee;
use ieee.std_logic_1164.all;

entity tb_dff_as is
end tb_dff_as;

architecture sim of tb_dff_as is

  component dff_as
    port (
      clk, set, d : in  std_logic;
      q           : out std_logic
    );
  end component;

  signal clk, set, d : std_logic := '0';
  signal q           : std_logic;
  signal kraj        : std_logic := '0';   -- 1 zaustavlja takt

begin

  dut: dff_as port map (
    clk => clk,
    set => set,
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
    set <= '1'; d <= '0'; wait for 10 ns;
    assert q = '1'
      report "GRESKA: set ima prednost" severity error;
    set <= '0'; wait for 10 ns;
    assert q = '0'
      report "GRESKA: upis 0" severity error;
    set <= '1'; wait for 2 ns;
    assert q = '1'
      report "GRESKA: asinhroni set" severity error;
    wait for 8 ns;
    set <= '0'; d <= '1'; wait for 10 ns;
    assert q = '1'
      report "GRESKA: upis 1" severity error;

    -- pre rastuce ivice izlaz ne sme da se promeni
    d <= '0'; wait for 3 ns;
    assert q = '1'
      report "GRESKA: promena pre rastuce ivice" severity error;

    assert false report "KRAJ TESTA: dff_as" severity note;
    kraj <= '1';
    wait;
  end process;

end sim;
