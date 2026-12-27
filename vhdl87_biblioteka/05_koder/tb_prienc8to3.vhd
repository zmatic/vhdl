-- Testbenc za prienc8to3
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 05_koder/prienc8to3.vhd \
--     05_koder/tb_prienc8to3.vhd \
--     -top tb_prienc8to3

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_prienc8to3 is
end tb_prienc8to3;

architecture sim of tb_prienc8to3 is

  component prienc8to3
    port (
      d     : in  std_logic_vector(7 downto 0);
      y     : out std_logic_vector(2 downto 0);
      valid : out std_logic
    );
  end component;

  signal d     : std_logic_vector(7 downto 0) := (others => '0');
  signal y     : std_logic_vector(2 downto 0);
  signal valid : std_logic;

begin

  dut: prienc8to3 port map (
    d     => d,
    y     => y,
    valid => valid
  );

  test: process
  begin
    d <= "00000000"; wait for 10 ns;
    assert valid = '0'
      report "GRESKA: nema aktivnog ulaza" severity error;

    -- najvisa jedinica je na mestu i, a svi nizi ulazi su prvo 0 pa 1
    for i in 0 to 7 loop
      d <= std_logic_vector(to_unsigned(2**i, 8)); wait for 10 ns;
      assert y = std_logic_vector(to_unsigned(i, 3)) and valid = '1'
        report "GRESKA: jedna jedinica" severity error;
      d <= std_logic_vector(to_unsigned(2**(i + 1) - 1, 8)); wait for 10 ns;
      assert y = std_logic_vector(to_unsigned(i, 3)) and valid = '1'
        report "GRESKA: prioritet" severity error;
    end loop;

    assert false report "KRAJ TESTA: prienc8to3" severity note;
    wait;
  end process;

end sim;
