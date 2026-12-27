-- rol4_str: 4-bitni kruzni pomerac ulevo preko osam mux2

library ieee;
use ieee.std_logic_1164.all;

entity rol4_str is
  port (
    d : in  std_logic_vector(3 downto 0);
    s : in  std_logic_vector(1 downto 0);
    y : out std_logic_vector(3 downto 0)
  );
end rol4_str;

architecture struktura of rol4_str is
  component mux2
    port (
      a, b, s : in  std_logic;
      y       : out std_logic
    );
  end component;

  signal t : std_logic_vector(3 downto 0);
begin

  -- prvi nivo: pomeraj za 1 mesto
  u0: mux2 port map (a => d(0), b => d(3), s => s(0), y => t(0));
  u1: mux2 port map (a => d(1), b => d(0), s => s(0), y => t(1));
  u2: mux2 port map (a => d(2), b => d(1), s => s(0), y => t(2));
  u3: mux2 port map (a => d(3), b => d(2), s => s(0), y => t(3));
  -- drugi nivo: pomeraj za 2 mesta
  u4: mux2 port map (a => t(0), b => t(2), s => s(1), y => y(0));
  u5: mux2 port map (a => t(1), b => t(3), s => s(1), y => y(1));
  u6: mux2 port map (a => t(2), b => t(0), s => s(1), y => y(2));
  u7: mux2 port map (a => t(3), b => t(1), s => s(1), y => y(3));

end struktura;
