-- Testbenc za enc8to3_str
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 05_koder/enc4to2.vhd \
--     05_koder/enc8to3_str.vhd \
--     05_koder/tb_enc8to3_str.vhd \
--     -top tb_enc8to3_str

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_enc8to3_str is
end tb_enc8to3_str;

architecture sim of tb_enc8to3_str is

  component enc8to3_str
    port (
      d : in  std_logic_vector(7 downto 0);
      y : out std_logic_vector(2 downto 0)
    );
  end component;

  signal d : std_logic_vector(7 downto 0) := (others => '0');
  signal y : std_logic_vector(2 downto 0);

begin

  dut: enc8to3_str port map (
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

    assert false report "KRAJ TESTA: enc8to3_str" severity note;
    wait;
  end process;

end sim;
