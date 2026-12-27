-- cnt_mod10_str: Dekadni brojac preko cnt4_load (posle 9 upisuje 0)

library ieee;
use ieee.std_logic_1164.all;

entity cnt_mod10_str is
  port (
    clk, rst, en : in  std_logic;
    q            : out std_logic_vector(3 downto 0);
    cout         : out std_logic
  );
end cnt_mod10_str;

architecture struktura of cnt_mod10_str is
  component cnt4_load
    port (
      clk, rst, load, en : in  std_logic;
      d                  : in  std_logic_vector(3 downto 0);
      q                  : out std_logic_vector(3 downto 0)
    );
  end component;

  signal qi, nule : std_logic_vector(3 downto 0);
  signal kraj9 : std_logic;
begin

  nule  <= "0000";
  kraj9 <= en and qi(3) and qi(0);   -- 9 = 1001

  u0: cnt4_load port map (clk => clk, rst => rst, load => kraj9, en => en, d => nule, q => qi);

  q    <= qi;
  cout <= kraj9;

end struktura;
