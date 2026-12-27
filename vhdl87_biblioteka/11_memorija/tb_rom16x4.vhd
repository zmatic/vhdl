-- Testbenc za rom16x4
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 11_memorija/rom16x4.vhd \
--     11_memorija/tb_rom16x4.vhd \
--     -top tb_rom16x4

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_rom16x4 is
end tb_rom16x4;

architecture sim of tb_rom16x4 is

  component rom16x4
    port (
      addr : in  std_logic_vector(3 downto 0);
      dout : out std_logic_vector(3 downto 0)
    );
  end component;

  signal addr : std_logic_vector(3 downto 0) := (others => '0');
  signal dout : std_logic_vector(3 downto 0);

begin

  dut: rom16x4 port map (
    addr => addr,
    dout => dout
  );

  test: process
  begin
    for i in 0 to 15 loop
      addr <= std_logic_vector(to_unsigned(i, 4));
      wait for 10 ns;
      assert dout = std_logic_vector(to_unsigned((i * i) mod 16, 4))
        report "GRESKA: pogresan sadrzaj" severity error;
    end loop;

    assert false report "KRAJ TESTA: rom16x4" severity note;
    wait;
  end process;

end sim;
