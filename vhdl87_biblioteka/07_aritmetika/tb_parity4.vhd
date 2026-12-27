-- Testbenc za parity4
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 07_aritmetika/parity4.vhd \
--     07_aritmetika/tb_parity4.vhd \
--     -top tb_parity4

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_parity4 is
end tb_parity4;

architecture sim of tb_parity4 is

  component parity4
    port (
      d : in  std_logic_vector(3 downto 0);
      p : out std_logic
    );
  end component;

  signal d : std_logic_vector(3 downto 0) := (others => '0');
  signal p : std_logic;

begin

  dut: parity4 port map (
    d => d,
    p => p
  );

  test: process
    variable broj : integer;
  begin
    for i in 0 to 15 loop
      d <= std_logic_vector(to_unsigned(i, 4)); wait for 10 ns;
      -- brojanje jedinica
      broj := 0;
      for j in 0 to 3 loop
        if d(j) = '1' then
          broj := broj + 1;
        end if;
      end loop;
      assert (p = '1') = (broj mod 2 = 1)
        report "GRESKA: parnost" severity error;
    end loop;

    assert false report "KRAJ TESTA: parity4" severity note;
    wait;
  end process;

end sim;
