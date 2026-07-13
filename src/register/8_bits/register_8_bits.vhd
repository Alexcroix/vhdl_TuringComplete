library IEEE;
use IEEE.std_logic_1164.all;

entity REGISTER_8_BITS is
port(
    CLK : in STD_LOGIC;
    RST : in STD_LOGIC;

    LOAD, STORE : in STD_LOGIC;
    VALUE : in STD_LOGIC_VECTOR(7 downto 0);

    VALUE_OUT : out STD_LOGIC_VECTOR(7 downto 0);
    DEBUG_MEMORY : out STD_LOGIC_VECTOR(7 downto 0)
);
end entity;

Architecture BEHAVIOUR of REGISTER_8_BITS is
    signal MEMORY : STD_LOGIC_VECTOR(7 downto 0) := "00000000";
begin
    process(CLK, RST)
    begin
        if RST = '1' then
            MEMORY <= (others => '0');
        elsif rising_edge(CLK) then
            if STORE = '1' then
                MEMORY <= VALUE;
            end if;
        end if;
    end process;

    VALUE_OUT <= MEMORY when LOAD = '1' else (others => '0');
        
    DEBUG_MEMORY <= MEMORY;
end architecture;                
