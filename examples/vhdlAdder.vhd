library ieee;
use ieee.std_logic_1164.all
use ieee.numeric_std.ALL

entity vhdlAdder is 

    generic (
        WIDTH : integer := 8
    );

    port (
        a : in  std_ulogic_vector(WIDTH-1 downto 0);
        b : in  std_ulogic_vector(WIDTH-1 downto 0);
        c : out std_ulogic_vector(WIDTH-1 downto 0)
    );

end vhdlAdder;


architecture vhdlAdderRTL of vhdlAdder is 

    signal sum : unsigned(WIDTH downto 0);

begin

    process (a, b) begin

        sum <= unsigned(a) + unsigned(b);
        c <= std_ulogic_vector(sum(WIDTH-1:0));

    end process;

end architecture vhdlAdderRTL;