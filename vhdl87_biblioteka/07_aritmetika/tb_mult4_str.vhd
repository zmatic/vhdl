-- Testbenc za mult4_str
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 07_aritmetika/adder4.vhd \
--     07_aritmetika/mult4_str.vhd \
--     07_aritmetika/tb_mult4_str.vhd \
--     -top tb_mult4_str

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_mult4_str is
end tb_mult4_str;

architecture sim of tb_mult4_str is

  component mult4_str
    port (
      a, b : in  std_logic_vector(3 downto 0);
      p    : out std_logic_vector(7 downto 0)
    );
  end component;

  signal a, b : std_logic_vector(3 downto 0) := (others => '0');
  signal p    : std_logic_vector(7 downto 0);

begin

  dut: mult4_str port map (
    a => a,
    b => b,
    p => p
  );

  test: process
  begin
    for i in 0 to 15 loop
      for j in 0 to 15 loop
        a <= std_logic_vector(to_unsigned(i, 4));
        b <= std_logic_vector(to_unsigned(j, 4));
        wait for 10 ns;
        assert p = std_logic_vector(to_unsigned(i * j, 8))
          report "GRESKA: proizvod" severity error;
      end loop;
    end loop;

    assert false report "KRAJ TESTA: mult4_str" severity note;
    wait;
  end process;

end sim;
