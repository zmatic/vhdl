-- bcd_adder: Sabirac dve BCD cifre

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity bcd_adder is
  port (
    a, b : in  std_logic_vector(3 downto 0);
    cin  : in  std_logic;
    s    : out std_logic_vector(3 downto 0);
    cout : out std_logic
  );
end bcd_adder;

architecture ponasanje of bcd_adder is
  signal sum, kor : unsigned(4 downto 0);
begin

  process (a, b, cin)
  begin
    if cin = '1' then
      sum <= ('0' & unsigned(a)) + ('0' & unsigned(b)) + 1;
    else
      sum <= ('0' & unsigned(a)) + ('0' & unsigned(b));
    end if;
  end process;

  -- ako je zbir veci od 9 dodaje se korekcija 6
  kor  <= sum + 6 when sum > 9 else sum;
  cout <= '1' when sum > 9 else '0';
  s    <= std_logic_vector(kor(3 downto 0));

end ponasanje;
