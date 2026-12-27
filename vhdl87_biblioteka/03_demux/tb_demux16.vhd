-- Testbenc za demux16
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 03_demux/demux16.vhd \
--     03_demux/tb_demux16.vhd \
--     -top tb_demux16

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_demux16 is
end tb_demux16;

architecture sim of tb_demux16 is

  component demux16
    port (
      d : in  std_logic;
      s : in  std_logic_vector(3 downto 0);
      y : out std_logic_vector(15 downto 0)
    );
  end component;

  signal d : std_logic := '0';
  signal s : std_logic_vector(3 downto 0) := (others => '0');
  signal y : std_logic_vector(15 downto 0);

begin

  dut: demux16 port map (
    d => d,
    s => s,
    y => y
  );

  test: process
  begin
    for i in 0 to 15 loop
      s <= std_logic_vector(to_unsigned(i, 4));
      d <= '1'; wait for 10 ns;
      for j in 0 to 15 loop
        assert (y(j) = '1') = (i = j)
          report "GRESKA: samo izlaz i sme biti 1" severity error;
      end loop;
      d <= '0'; wait for 10 ns;
      assert y = "0000000000000000"
        report "GRESKA: d=0, svi izlazi moraju biti 0" severity error;
    end loop;

    assert false report "KRAJ TESTA: demux16" severity note;
    wait;
  end process;

end sim;
