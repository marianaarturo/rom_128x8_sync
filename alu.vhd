library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity alu is
  port (
    A       : in  std_logic_vector(7 downto 0);      -- Operando A
    B       : in  std_logic_vector(7 downto 0);      -- Operando B
    ALU_Sel : in  std_logic_vector(2 downto 0);      -- "000"=Suma, "001"=Resta
    Result  : out std_logic_vector(7 downto 0);      -- Resultado de la ALU
    NZVC    : out std_logic_vector(3 downto 0)       -- N Z V C (N=bit7 resultado)
  );
end alu;

architecture arch_alu of alu is
begin
  -- Proceso de la ALU (misma estructura del libro: Sum_uns de 9 bits)
  ALU_PROCESS : process (A, B, ALU_Sel)
    variable Sum_uns : unsigned(8 downto 0); -- [8]=acarreo, [7..0]=resultado
  begin
    -- Valores por defecto (si no entra en los casos usados)
    Result <= (others => '0');
    NZVC   <= (others => '0');  -- luego ajustamos N/Z/V/C en cada operación

    if (ALU_Sel = "000") then
      
      -- SUMA: A + B
      Sum_uns := unsigned('0' & A) + unsigned('0' & B);

      -- Resultado (8 bits)
      Result  <= std_logic_vector(Sum_uns(7 downto 0));

      -- N (Negativo): bit 7 del resultado
      NZVC(3) <= Sum_uns(7);

      -- Z (Cero): 1 si el resultado es 0x00
      if (Sum_uns(7 downto 0) = x"00") then
        NZVC(2) <= '1';
      else
        NZVC(2) <= '0';
      end if;

      -- V (Desbordamiento en 2’s complemento):
      -- ocurre si POS+POS=NEG o NEG+NEG=POS (mirando signos de A, B, y resultado)
      if ((A(7)='0' and B(7)='0' and Sum_uns(7)='1') or
          (A(7)='1' and B(7)='1' and Sum_uns(7)='0')) then
        NZVC(1) <= '1';
      else
        NZVC(1) <= '0';
      end if;

      -- C (Acarreo): bit 8 de la suma
      NZVC(0) <= Sum_uns(8);

    elsif (ALU_Sel = "001") then
	 
      -- RESTA: A - B  (implementada como A + (~B) + 1)
      Sum_uns := unsigned('0' & A) + unsigned('0' & (not B)) + 1;

      -- Resultado (8 bits)
      Result  <= std_logic_vector(Sum_uns(7 downto 0));

      -- N (Negativo)
      NZVC(3) <= Sum_uns(7);

      -- Z (Cero)
      if (Sum_uns(7 downto 0) = x"00") then
        NZVC(2) <= '1';
      else
        NZVC(2) <= '0';
      end if;

      -- V (Desbordamiento en resta, 2’s complementO):
      -- ocurre si (signo A ≠ signo B) y (signo del resultado ≠ signo A)
      if ((A(7) /= B(7)) and (Sum_uns(7) /= A(7))) then
        NZVC(1) <= '1';
      else
        NZVC(1) <= '0';
      end if;

      -- C (Acarreo del sumador en A+(~B)+1):
      -- En resta se interpreta como: C=1 => no hubo como un “préstamo”; C=0 => sí hubo “préstamo”
      NZVC(0) <= Sum_uns(8);

    else
      -- deja ceros para evitar salidas indeterminadas)
      Result <= (others => '0');
      NZVC   <= "0100";  -- N=0, Z=1, V=0, C=0 (resultado 0)
    end if;
  end process;
end arch_alu;