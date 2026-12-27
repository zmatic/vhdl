-- adder8: 8-bitni sabirac sa ulaznim i izlaznim prenosom

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity adder8 is
  port (
    a, b : in  std_logic_vector(7 downto 0);
    cin  : in  std_logic;
    s    : out std_logic_vector(7 downto 0);
    cout : out std_logic
  );
end adder8;

architecture ponasanje of adder8 is
  signal sum : unsigned(8 downto 0);   -- bit vise zbog prenosa
begin

  process (a, b, cin)
  begin
    if cin = '1' then
      sum <= ('0' & unsigned(a)) + ('0' & unsigned(b)) + 1;
    else
      sum <= ('0' & unsigned(a)) + ('0' & unsigned(b));
    end if;
  end process;

  s    <= std_logic_vector(sum(7 downto 0));
  cout <= sum(8);

end ponasanje;
