library IEEE;
use IEEE.std_logic_1164.all;

entity LG_NOT is
port(
    E : in STD_LOGIC;
    S : out STD_LOGIC
);
end entity;

Architecture BEHAVIOUR of LG_NOT is
begin
    process(E)
    begin
        S <= NOT E;
    end process;
end architecture;
