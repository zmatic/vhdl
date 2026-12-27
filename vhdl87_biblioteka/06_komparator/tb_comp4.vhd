-- Testbenc za comp4
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 06_komparator/comp4.vhd \
--     06_komparator/tb_comp4.vhd \
--     -top tb_comp4

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_comp4 is
end tb_comp4;

architecture sim of tb_comp4 is

  component comp4
    port (
      a, b       : in  std_logic_vector(3 downto 0);
      gt, eq, lt : out std_logic
    );
  end component;

  signal a, b       : std_logic_vector(3 downto 0) := (others => '0');
  signal gt, eq, lt : std_logic;

begin

  dut: comp4 port map (
    a  => a,
    b  => b,
    gt => gt,
    eq => eq,
    lt => lt
  );

  test: process
  begin
    for i in 0 to 15 loop
      for j in 0 to 15 loop
        a <= std_logic_vector(to_unsigned(i, 4));
        b <= std_logic_vector(to_unsigned(j, 4));
        wait for 10 ns;
        assert (gt = '1') = (i > j)
          report "GRESKA: gt" severity error;
        assert (eq = '1') = (i = j)
          report "GRESKA: eq" severity error;
        assert (lt = '1') = (i < j)
          report "GRESKA: lt" severity error;
      end loop;
    end loop;

    assert false report "KRAJ TESTA: comp4" severity note;
    wait;
  end process;

end sim;
