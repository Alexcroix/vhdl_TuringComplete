library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.NUMERIC_STD.all;

entity LG_NAND_TB is
end entity LG_NAND_TB;

architecture BENCH of LG_NAND_TB is
    Signal A, B, S : STD_LOGIC;
begin
    process
    procedure CHECK (
        iA, iB, eS : in STD_LOGIC
    ) is
    begin
        A <= iA;
        B <= iB;

        wait for 1 ns;

        assert S = eS
            report "Result S failed: Expected=" & std_logic'image(eS) &
                " Got=" & std_logic'image(S)
            severity error;
    end procedure;

    begin
        report "T1: 0, 0 = 1";
        CHECK('0', '0', '1');

        report "T2: 0, 1 = 1";
        CHECK('0', '1', '1');

        report "T3: 1, 0 = 1";
        CHECK('1', '0', '1');

        report "T4: 1, 1 = 0";
        CHECK('1', '1', '0');

        report "End of LG_NAND test. Verify that no error was reported.";
        wait;
    end process;

    LG_NAND: entity work.LG_NAND 
    port map ( 
        A => A,
        B => B,
        S => S
    );
end architecture BENCH;
