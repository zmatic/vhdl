-- Testbenc za dec2to4
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 04_dekoder/dec2to4.vhd \
--     04_dekoder/tb_dec2to4.vhd \
--     -top tb_dec2to4

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_dec2to4 is
end tb_dec2to4;

architecture sim of tb_dec2to4 is

  component dec2to4
    port (
      a  : in  std_logic_vector(1 downto 0);
      en : in  std_logic;
      y  : out std_logic_vector(3 downto 0)
    );
  end component;

  signal a  : std_logic_vector(1 downto 0) := (others => '0');
  signal en : std_logic := '0';
  signal y  : std_logic_vector(3 downto 0);

begin

  dut: dec2to4 port map (
    a  => a,
    en => en,
    y  => y
  );

  test: process
  begin
    for i in 0 to 3 loop
      a <= std_logic_vector(to_unsigned(i, 2));
      en <= '1'; wait for 10 ns;
      for j in 0 to 3 loop
        assert (y(j) = '1') = (i = j)
          report "GRESKA: samo izlaz i sme biti 1" severity error;
      end loop;
      en <= '0'; wait for 10 ns;
      assert y = "0000"
        report "GRESKA: en=0, svi izlazi moraju biti 0" severity error;
    end loop;

    assert false report "KRAJ TESTA: dec2to4" severity note;
    wait;
  end process;

end sim;
