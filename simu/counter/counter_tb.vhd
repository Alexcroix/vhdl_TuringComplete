library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.NUMERIC_STD.all;

entity counter_TB is
end entity counter_TB;

architecture BENCH of counter_TB is
    signal CLK : STD_LOGIC;
    signal RST : STD_LOGIC;

    signal ACTION : STD_LOGIC;
    signal VALUE : STD_LOGIC_VECTOR(7 downto 0);
    signal VALUE_OUT : STD_LOGIC_VECTOR(7 downto 0);

    signal DEBUG_INCR : STD_LOGIC_VECTOR(7 downto 0);
    signal DEBUG_SELECTED : STD_LOGIC_VECTOR(7 downto 0);

begin
    process
    begin
      while Now < 100 NS loop
        clk <= '0';
        wait for 5 NS;
        clk <= '1';
        wait for 5 NS;
      end loop;
      wait;
    end process;


    process
    procedure CHECK (
        iACTION : in STD_LOGIC;
        iVALUE : in STD_LOGIC_VECTOR(7 downto 0);
        eVALUE_OUT : in STD_LOGIC_VECTOR(7 downto 0)
    ) is
    begin
        ACTION <= iACTION;
        VALUE <= iVALUE;

        wait until rising_edge(CLK);
        wait for 1 NS;

        assert VALUE_OUT = eVALUE_OUT
                report "VALUE_OUT incorrect. Expected " & integer'image(to_integer(unsigned(eVALUE_OUT)))
                        & ", But got " & integer'image(to_integer(unsigned(VALUE_OUT)))
                severity error;
    end procedure;

    begin
        RST <= '1';
        wait until rising_edge(CLK);
        RST <= '0';


        report "T1: '0', '00000000' => '00000001'";
        CHECK('0' ,"00000000", "00000001");

        report "T2: '0', '00000000' => '00000010'";
        CHECK('0' ,"00000000", "00000010");

        report "T3: '0', '00000000' => '00000011'";
        CHECK('0' ,"00000000", "00000011");

        report "T4: '1', '00001000' => '00001000'";
        CHECK('1' ,"00001000", "00001000");

        report "T5: '0', '00001000' => '00001001'";
        CHECK('0' ,"00001000", "00001001");

        report "T6: '0', '00001000' => '00001010'";
        CHECK('0' ,"00001000", "00001010");

        report "End of counter test. Verify that no error was reported.";
        wait;
    end process;

    counter: entity work.counter
    port map (
        CLK => CLK,
        RST => RST,
        ACTION => ACTION,
        VALUE => VALUE,
        VALUE_OUT => VALUE_OUT,

        DEBUG_INCR => DEBUG_INCR,
        DEBUG_SELECTED => DEBUG_SELECTED
    );
end architecture BENCH;
