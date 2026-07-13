library IEEE;
use IEEE.std_logic_1164.all;

entity LG_OR is
port(
    A, B : in STD_LOGIC;
    S : out STD_LOGIC
);
end entity;

Architecture BEHAVIOUR of LG_OR is
    Signal NOT_A_out : STD_LOGIC;
    Signal NOT_B_out : STD_LOGIC;
begin
    NOT_A: entity work.LG_NOT
    port map (
        E => A,
        S => NOT_A_out
    );

    NOT_B: entity work.LG_NOT
    port map (
        E => B,
        S => NOT_B_out
    );

    LG_NAND: entity work.LG_NAND
    port map (
        A => NOT_A_out,
        B => NOT_B_out,
        S => S
    );
end architecture;
