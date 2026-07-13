library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.NUMERIC_STD.all;

entity REGISTER_GENERIC_TB is
end entity REGISTER_GENERIC_TB;

architecture BENCH of REGISTER_GENERIC_TB is
    constant N : integer := 4;

    signal CLK : STD_LOGIC := '0';
    signal RST : STD_LOGIC := '0';

    signal LOAD : STD_LOGIC;
    signal STORE : STD_LOGIC;
    signal VALUE : STD_LOGIC_VECTOR(N-1 downto 0);

    signal VALUE_OUT : STD_LOGIC_VECTOR(N-1 downto 0);
    signal DEBUG_MEMORY : STD_LOGIC_VECTOR(N-1 downto 0);
begin

    process
    begin
        while now < 50 ns loop
            CLK <= '0';
            wait for 5 ns;
            CLK <= '1';
            wait for 5 ns;
        end loop;
        wait;
    end process;

    process

        procedure CHECK (
            iLOAD, iSTORE : in STD_LOGIC;
            iVALUE : in STD_LOGIC_VECTOR(N-1 downto 0);

            eVALUE_OUT : in STD_LOGIC_VECTOR(N-1 downto 0)
        ) is
        begin
            LOAD  <= iLOAD;
            STORE <= iSTORE;
            VALUE <= iVALUE;

            wait until rising_edge(CLK);

            assert VALUE_OUT = eVALUE_OUT
                report "VALUE_OUT incorrect. Expected " & integer'image(to_integer(unsigned(eVALUE_OUT)))
                        & ", But got " & integer'image(to_integer(unsigned(VALUE_OUT)))
                severity error;
        end procedure;

    begin

        RST <= '1';
        wait until rising_edge(CLK);
        RST <= '0';

        report "T1: 0,0,0000 -> 0000";
        CHECK('0', '0', "0000", "0000");

        report "T2: 0,1,0001 -> 0000";
        CHECK('0', '1', "0001", "0000");

        report "T3: 1,1,0100 -> 0001";
        CHECK('1', '1', "0100", "0001");

        report "T4: 1,0,0011 -> 0100";
        CHECK('1', '0', "0011", "0100");

        report "End of register_generic test. Verify that no error was reported.";
        wait;
    end process;

    register_generic : entity work.register_generic
    generic map (
        N => N
    )
    port map (
        CLK => CLK,
        RST => RST,

        LOAD => LOAD,
        STORE => STORE,
        VALUE => VALUE,
        VALUE_OUT => VALUE_OUT,
        DEBUG_MEMORY => DEBUG_MEMORY
    );

end architecture BENCH;