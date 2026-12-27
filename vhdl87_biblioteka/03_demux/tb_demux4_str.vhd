-- Testbenc za demux4_str
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 03_demux/demux2.vhd \
--     03_demux/demux4_str.vhd \
--     03_demux/tb_demux4_str.vhd \
--     -top tb_demux4_str

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_demux4_str is
end tb_demux4_str;

architecture sim of tb_demux4_str is

  component demux4_str
    port (
      d : in  std_logic;
      s : in  std_logic_vector(1 downto 0);
      y : out std_logic_vector(3 downto 0)
    );
  end component;

  signal d : std_logic := '0';
  signal s : std_logic_vector(1 downto 0) := (others => '0');
  signal y : std_logic_vector(3 downto 0);

begin

  dut: demux4_str port map (
    d => d,
    s => s,
    y => y
  );

  test: process
  begin
    for i in 0 to 3 loop
      s <= std_logic_vector(to_unsigned(i, 2));
      d <= '1'; wait for 10 ns;
      for j in 0 to 3 loop
        assert (y(j) = '1') = (i = j)
          report "GRESKA: samo izlaz i sme biti 1" severity error;
      end loop;
      d <= '0'; wait for 10 ns;
      assert y = "0000"
        report "GRESKA: d=0, svi izlazi moraju biti 0" severity error;
    end loop;

    assert false report "KRAJ TESTA: demux4_str" severity note;
    wait;
  end process;

end sim;
