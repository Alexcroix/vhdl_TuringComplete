library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.NUMERIC_STD.all;

entity incrementer_TB is
end entity incrementer_TB;

architecture BENCH of incrementer_TB is
    signal VALUE : STD_LOGIC_VECTOR(7 downto 0);
    signal VALUE_OUT : STD_LOGIC_VECTOR(7 downto 0);
begin
    process
    procedure CHECK (
        iVALUE : in STD_LOGIC_VECTOR(7 downto 0);
        eVALUE_OUT : in STD_LOGIC_VECTOR(7 downto 0)
    ) is
    begin
        VALUE <= iVALUE;

        wait for 1 ns;

        assert VALUE_OUT = eVALUE_OUT
            report "Result VALUE_OUT failed"
            severity error;
    end procedure;

    begin
        report "T1: '00000000' => '00000001'";
        CHECK("00000000", "00000001");

        report "T2: '00010001' => '00010010'";
        CHECK("00010001", "00010010");

        report "T3: '11111111' => '00000000'";
        CHECK("11111111", "00000000");

        report "End of incrementer test. Verify that no error was reported.";
        wait;
    end process;

    incrementer: entity work.incrementer
    port map (
        VALUE => VALUE,
        VALUE_OUT => VALUE_OUT
    );
end architecture BENCH;
