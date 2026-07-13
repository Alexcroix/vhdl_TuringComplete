library IEEE;
use IEEE.std_logic_1164.all;

entity LG_NAND is
port(
    A, B : in STD_LOGIC;
    S : out STD_LOGIC
);
end entity;

Architecture BEHAVIOUR of LG_NAND is
begin
    process(A, B)
    begin
        S <= A NAND B;
    end process;
end architecture;
