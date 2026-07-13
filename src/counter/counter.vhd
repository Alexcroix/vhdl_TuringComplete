library IEEE;
use IEEE.std_logic_1164.all;

entity COUNTER is
port(
    CLK : in STD_LOGIC;
    RST : in STD_LOGIC;
    ACTION : in STD_LOGIC;
    VALUE : in STD_LOGIC_VECTOR(7 downto 0);

    VALUE_OUT : out STD_LOGIC_VECTOR(7 downto 0);

    DEBUG_INCR : out STD_LOGIC_VECTOR(7 downto 0);
    DEBUG_SELECTED : out STD_LOGIC_VECTOR(7 downto 0)
);
end entity;

architecture BEHAVIOUR of COUNTER is

    signal INCR_VALUE     : std_logic_vector(7 downto 0);
    signal SELECTED_VALUE : std_logic_vector(7 downto 0);
    signal FINAL_VALUE    : std_logic_vector(7 downto 0);

begin

    SELECTED_VALUE <= INCR_VALUE when ACTION = '0' else VALUE;

    register_8_bits : entity work.register_8_bits
    port map(
        CLK => CLK,
        RST => RST,

        LOAD  => '1',
        STORE => '1',

        VALUE => SELECTED_VALUE,

        VALUE_OUT => FINAL_VALUE
    );

    incrementer : entity work.incrementer
    port map(
        VALUE     => FINAL_VALUE,
        VALUE_OUT => INCR_VALUE
    );

    VALUE_OUT <= FINAL_VALUE;

    DEBUG_INCR     <= INCR_VALUE;
    DEBUG_SELECTED <= SELECTED_VALUE;

end architecture;
