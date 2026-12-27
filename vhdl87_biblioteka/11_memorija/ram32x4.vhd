-- ram32x4: RAM 32x4, sinhroni upis i sinhrono citanje

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ram32x4 is
  port (
    clk, we : in  std_logic;
    addr    : in  std_logic_vector(4 downto 0);
    din     : in  std_logic_vector(3 downto 0);
    dout    : out std_logic_vector(3 downto 0)
  );
end ram32x4;

architecture ponasanje of ram32x4 is
  type ram_tip is array (0 to 31) of std_logic_vector(3 downto 0);
  signal ram : ram_tip;
begin

  process (clk)
  begin
    if clk'event and clk = '1' then
      if we = '1' then
        ram(to_integer(unsigned(addr))) <= din;
      end if;
      dout <= ram(to_integer(unsigned(addr)));   -- pri upisu izlazi stara vrednost
    end if;
  end process;

end ponasanje;
