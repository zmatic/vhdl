-- addsub4: 4-bitni sabirac/oduzimac: sub=0 sabira, sub=1 oduzima (cout=1 znaci da nema pozajmice)

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity addsub4 is
  port (
    a, b : in  std_logic_vector(3 downto 0);
    sub  : in  std_logic;
    s    : out std_logic_vector(3 downto 0);
    cout : out std_logic
  );
end addsub4;

architecture ponasanje of addsub4 is
  signal rez : unsigned(4 downto 0);
begin

  process (a, b, sub)
  begin
    if sub = '1' then
      -- a - b = a + (not b) + 1
      rez <= ('0' & unsigned(a)) + ('0' & unsigned(not b)) + 1;
    else
      rez <= ('0' & unsigned(a)) + ('0' & unsigned(b));
    end if;
  end process;

  s    <= std_logic_vector(rez(3 downto 0));
  cout <= rez(4);

end ponasanje;
