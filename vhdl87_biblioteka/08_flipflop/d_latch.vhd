-- d_latch: D lec: transparentan dok je en=1, pamti dok je en=0

library ieee;
use ieee.std_logic_1164.all;

entity d_latch is
  port (
    d, en : in  std_logic;
    q     : out std_logic
  );
end d_latch;

architecture ponasanje of d_latch is
begin

  process (d, en)
  begin
    if en = '1' then
      q <= d;
    end if;
  end process;

end ponasanje;
