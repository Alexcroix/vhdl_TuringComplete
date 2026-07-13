library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.NUMERIC_STD.all;

entity REGISTER_GENERIC is
generic(
    N : integer := 8
);
port(
    CLK : in STD_LOGIC;
    RST : in STD_LOGIC;

    LOAD, STORE : in STD_LOGIC;
    VALUE : in STD_LOGIC_VECTOR(N-1 downto 0);

    VALUE_OUT : out STD_LOGIC_VECTOR(N-1 downto 0);
    DEBUG_MEMORY : out STD_LOGIC_VECTOR(N-1 downto 0)
);
end entity;

Architecture BEHAVIOUR of REGISTER_GENERIC is
    signal MEMORY : STD_LOGIC_VECTOR(N-1 downto 0) := (others => '0');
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
