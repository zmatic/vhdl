-- Testbenc za parity8
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 07_aritmetika/parity8.vhd \
--     07_aritmetika/tb_parity8.vhd \
--     -top tb_parity8

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_parity8 is
end tb_parity8;

architecture sim of tb_parity8 is

  component parity8
    port (
      d : in  std_logic_vector(7 downto 0);
      p : out std_logic
    );
  end component;

  signal d : std_logic_vector(7 downto 0) := (others => '0');
  signal p : std_logic;

begin

  dut: parity8 port map (
    d => d,
    p => p
  );

  test: process
    variable broj : integer;
  begin
    for i in 0 to 255 loop
      d <= std_logic_vector(to_unsigned(i, 8)); wait for 10 ns;
      -- brojanje jedinica
      broj := 0;
      for j in 0 to 7 loop
        if d(j) = '1' then
          broj := broj + 1;
        end if;
      end loop;
      assert (p = '1') = (broj mod 2 = 1)
        report "GRESKA: parnost" severity error;
    end loop;

    assert false report "KRAJ TESTA: parity8" severity note;
    wait;
  end process;

end sim;
