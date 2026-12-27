-- Testbenc za comp8
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 06_komparator/comp8.vhd \
--     06_komparator/tb_comp8.vhd \
--     -top tb_comp8

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_comp8 is
end tb_comp8;

architecture sim of tb_comp8 is

  component comp8
    port (
      a, b       : in  std_logic_vector(7 downto 0);
      gt, eq, lt : out std_logic
    );
  end component;

  signal a, b       : std_logic_vector(7 downto 0) := (others => '0');
  signal gt, eq, lt : std_logic;

begin

  dut: comp8 port map (
    a  => a,
    b  => b,
    gt => gt,
    eq => eq,
    lt => lt
  );

  test: process
  begin
    for i in 0 to 255 loop
      for j in 0 to 255 loop
        a <= std_logic_vector(to_unsigned(i, 8));
        b <= std_logic_vector(to_unsigned(j, 8));
        wait for 10 ns;
        assert (gt = '1') = (i > j)
          report "GRESKA: gt" severity error;
        assert (eq = '1') = (i = j)
          report "GRESKA: eq" severity error;
        assert (lt = '1') = (i < j)
          report "GRESKA: lt" severity error;
      end loop;
    end loop;

    assert false report "KRAJ TESTA: comp8" severity note;
    wait;
  end process;

end sim;
