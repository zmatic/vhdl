-- Testbenc za enc8to3
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 05_koder/enc8to3.vhd \
--     05_koder/tb_enc8to3.vhd \
--     -top tb_enc8to3

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_enc8to3 is
end tb_enc8to3;

architecture sim of tb_enc8to3 is

  component enc8to3
    port (
      d : in  std_logic_vector(7 downto 0);
      y : out std_logic_vector(2 downto 0)
    );
  end component;

  signal d : std_logic_vector(7 downto 0) := (others => '0');
  signal y : std_logic_vector(2 downto 0);

begin

  dut: enc8to3 port map (
    d => d,
    y => y
  );

  test: process
  begin
    for i in 0 to 7 loop
      d <= "00000000";
      d(i) <= '1';
      wait for 10 ns;
      assert y = std_logic_vector(to_unsigned(i, 3))
        report "GRESKA: pogresan kod" severity error;
    end loop;

    assert false report "KRAJ TESTA: enc8to3" severity note;
    wait;
  end process;

end sim;
