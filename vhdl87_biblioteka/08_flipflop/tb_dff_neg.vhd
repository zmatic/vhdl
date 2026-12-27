-- Testbenc za dff_neg
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 08_flipflop/dff_neg.vhd \
--     08_flipflop/tb_dff_neg.vhd \
--     -top tb_dff_neg

library ieee;
use ieee.std_logic_1164.all;

entity tb_dff_neg is
end tb_dff_neg;

architecture sim of tb_dff_neg is

  component dff_neg
    port (
      clk, d : in  std_logic;
      q      : out std_logic
    );
  end component;

  signal clk, d : std_logic := '0';
  signal q      : std_logic;
  signal kraj   : std_logic := '0';   -- 1 zaustavlja takt

begin

  dut: dff_neg port map (
    clk => clk,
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
    -- takt raste na 5 ns, a opada na 10 ns; ulazi se menjaju 2 ns posle opadajuce ivice
    wait for 12 ns;
    d <= '1'; wait for 5 ns;
    assert q = '0'
      report "GRESKA: rastuca ivica ne sme da upise" severity error;
    wait for 5 ns;
    assert q = '1'
      report "GRESKA: upis 1 na opadajucu ivicu" severity error;
    d <= '0'; wait for 5 ns;
    assert q = '1'
      report "GRESKA: rastuca ivica ne sme da upise" severity error;
    wait for 5 ns;
    assert q = '0'
      report "GRESKA: upis 0 na opadajucu ivicu" severity error;

    assert false report "KRAJ TESTA: dff_neg" severity note;
    kraj <= '1';
    wait;
  end process;

end sim;
