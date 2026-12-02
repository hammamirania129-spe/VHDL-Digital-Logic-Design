library ieee;
use ieee.std_logic_1164.all;
entity tb_fonctions is end tb_fonctions;
architecture sim of tb_fonctions is
  signal a, b, c : std_logic := '0';
  signal y1, y2, y3 : std_logic;
begin
  uut: entity work.fonctions
    port map (a, b, c, y1, y2, y3);
  process
  begin
    a <= '0'; b <= '0'; c <= '0'; wait for 10 ns;
    a <= '0'; b <= '0'; c <= '1'; wait for 10 ns;
    a <= '0'; b <= '1'; c <= '0'; wait for 10 ns;
    a <= '0'; b <= '1'; c <= '1'; wait for 10 ns;
    a <= '1'; b <= '0'; c <= '0'; wait for 10 ns;
    a <= '1'; b <= '0'; c <= '1'; wait for 10 ns;
    a <= '1'; b <= '1'; c <= '0'; wait for 10 ns;
    a <= '1'; b <= '1'; c <= '1'; wait for 10 ns;
    wait;
  end process;
end sim;
