-- fsm_moore_101: Murov automat, detektor niza 101 sa preklapanjem

library ieee;
use ieee.std_logic_1164.all;

entity fsm_moore_101 is
  port (
    clk, rst, x : in  std_logic;
    y           : out std_logic
  );
end fsm_moore_101;

architecture ponasanje of fsm_moore_101 is
  type stanje_tip is (S0, S1, S10, S101);
  signal stanje, sledece : stanje_tip;
begin

  -- registar stanja
  process (clk, rst)
  begin
    if rst = '1' then
      stanje <= S0;
    elsif clk'event and clk = '1' then
      stanje <= sledece;
    end if;
  end process;

  -- sledece stanje
  process (stanje, x)
  begin
    case stanje is
      when S0 =>
        if x = '1' then sledece <= S1; else sledece <= S0; end if;
      when S1 =>
        if x = '1' then sledece <= S1; else sledece <= S10; end if;
      when S10 =>
        if x = '1' then sledece <= S101; else sledece <= S0; end if;
      when S101 =>
        if x = '1' then sledece <= S1; else sledece <= S10; end if;
    end case;
  end process;

  -- izlaz zavisi samo od stanja
  y <= '1' when stanje = S101 else '0';

end ponasanje;
