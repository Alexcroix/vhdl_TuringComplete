library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.NUMERIC_STD.all;

entity INCREMENTER is
port(
    VALUE : in STD_LOGIC_VECTOR(7 downto 0);

    VALUE_OUT : out STD_LOGIC_VECTOR(7 downto 0)
);
end entity;

Architecture BEHAVIOUR of INCREMENTER is
begin
    process(VALUE)
    begin
        VALUE_OUT <= std_logic_vector(unsigned(VALUE) + 1);
    end process;
end architecture;                
