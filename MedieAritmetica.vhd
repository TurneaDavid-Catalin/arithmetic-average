    library IEEE;
    use IEEE.STD_LOGIC_1164.ALL;
    use IEEE.STD_LOGIC_UNSIGNED.ALL;
    -- Uncomment the following library declaration if using
    -- arithmetic functions with Signed or Unsigned values
    --use IEEE.NUMERIC_STD.ALL;
    -- Uncomment the following library declaration if instantiating
    -- any Xilinx leaf cells in this code.
    --library UNISIM;
    --use UNISIM.VComponents.all;
    
    entity MedieAritmetica is
      Port ( 
            clk_in : in STD_LOGIC;
            a1: in STD_LOGIC_VECTOR (3 downto 0); --primul nr
            a2: in STD_LOGIC_VECTOR (3 downto 0); --al doilea nr
            a3: in STD_LOGIC_VECTOR (3 downto 0); --al treilea nr
            a4: in STD_LOGIC_VECTOR (3 downto 0); --al patrulea nr
            an: out STD_LOGIC_VECTOR (3 downto 0);
            seg: out STD_LOGIC_VECTOR (6 downto 0)
      );
    end MedieAritmetica;
    
    architecture Behavioral of MedieAritmetica is
        Signal suma : STD_LOGIC_VECTOR (5 downto 0) := "000000"; --suma trebuie sa fie pe 6 biti
        Signal medie : STD_LOGIC_VECTOR (3 downto 0) := "0000";  --media maxima poate fi 15, ca fiind 1111, 4 biti
        Signal zece : STD_LOGIC_VECTOR (3 downto 0) := "1010"; --10
        Signal ok : STD_LOGIC := '1';          -- >10    
    begin    
    

    process(clk_in)
    begin
        if rising_edge(clk_in) then
            suma <= ("00" & a1) + ("00" & a2) + ("00" & a3) + ("00" & a4);  
            medie <= suma (5 downto 2); -- shiftare cu 2 biti la stanga, ia doar primii 4 bitii
            if medie >= zece then
                medie <= medie - zece;
                ok <= '0';
            else
                ok <= '1';
            end if;
        end if;
    end process;

    
    process(clk_in)
           variable n : integer range 0 to 1000000;           
    begin
         if clk_in' event and clk_in='1' then
            if n < 1000000 then
                    n := n+1;  
            else
                    n := 0;
            end if;
            if n <= 500000 then     --in teorie nu ar trebui sa fie vizibila schimbare pt ochiul uman
                an <= "1110";       -- afisam cifra unitatilor
                case medie is
                    when "0000" => seg <= "1000000"; -- 0 "1000000"
                    when "0001" => seg <= "1111001"; -- 1 "1111001"
                    when "0010" => seg <= "0100100"; -- 2 "0100100"
                    when "0011" => seg <= "0110000"; -- 3 "0110000"
                    when "0100" => seg <= "0011001"; -- 4 "0011001"
                    when "0101" => seg <= "0010010"; -- 5 "0010010"
                    when "0110" => seg <= "0000010"; -- 6 "0000010"
                    when "0111" => seg <= "1111000"; -- 7 "1111000"
                    when "1000" => seg <= "0000000"; -- 8 "0000000"
                    when "1001" => seg <= "0010000"; -- 9 "0010000"
                    when others => seg <= "1111111"; -- Default (invalid)   
                end case;
            else
                an <= "1101";       -- afisam cifra zecilor (daca exista)
                seg <= "1111111";
                seg (1) <= ok;
                seg (2) <= ok;                
            end if;
        end if;      
    end process;
    
    end Behavioral;