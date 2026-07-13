library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.NUMERIC_STD.all;

entity LG_NOT_TB is
end entity LG_NOT_TB;

architecture BENCH of LG_NOT_TB is
    Signal E, S : STD_LOGIC;
begin
    process
    procedure CHECK (
        iE, eS : in STD_LOGIC
    ) is
    begin
        E <= iE;

        wait for 1 ns;

        assert S = eS
            report "Result S failed: Expected=" & std_logic'image(eS) &
                " Got=" & std_logic'image(S)
            severity error;
    end procedure;

    begin
        report "T1: 0 => 1";
        CHECK('0', '1');

        report "T2: 1 => 0";
        CHECK('1', '0');

        report "End of LG_NOT test. Verify that no error was reported.";
        wait;
    end process;

    LG_NOT: entity work.LG_NOT
    port map ( 
        E => E,
        S => S
    );
end architecture BENCH;
