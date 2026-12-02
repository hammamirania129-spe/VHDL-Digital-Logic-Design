library ieee;
use ieee.std_logic_1164.all;
entity fonctions is
  port (a, b, c : in std_logic; y1, y2, y3 : out std_logic);
end fonctions;
architecture arch of fonctions is
begin
  y1 <= (a and not b) or ((not a) and c);
  y2 <= ((not a) and (not b)) or (a and b);
  y3 <= (a and not b) or (a and b);
end arch;
