library IEEE;
use IEEE.std_logic_1164.all;

entity LG_OR is                     -- <-- Définis le nom du composant à créer.
port(                               -- <-- Définis les points d'entrée et de sortie du composant.
    A, B : in STD_LOGIC;            -- <-- Définis les entrées via le mot-clé "in".
    S : out STD_LOGIC               -- <-- Définis les sorties via le mot-clé "out".
);
end entity;

Architecture BEHAVIOUR of LG_OR is  -- <-- Définis le "comportement" du composant représenté au dessus
begin
    process(A, B)                   -- <-- Séquence d'instructions séquentielles s'exécutant à chaque
    begin                           --     modification des signaux d'entrées, ici A et B.
        S <= (NOT A) NAND (NOT B);  -- <-- Application des "portes logiques" via leurs opérateurs 
--              1      3     2             associés "NOT" et "NAND" afin de reproduire le comportement     
    end process;                    --     attendu.
end architecture;                
