--  alu_test.vhd : suma/resta, con banderas en LEDs
--  Autor: Mariana Arturo Pabón
--  Muestra:
--    - HEX1:HEX0 = B   (HEX1 nibble alto, HEX0 nibble bajo)
--    - HEX3:HEX2 = R   (Resultado de la ALU)
--  LEDs (banderas NZVC):
--    LED3 = N (Negativo: bit 7 del resultado)
--    LED2 = Z (Cero: 1 si R = x"00")
--    LED1 = V (Desbordamiento en 2’s complement)
--    LED0 = C (Acarreo; en resta: 1 = NO préstamo, 0 = hubo préstamo)
--  Selección de operación (ALU_SEL_SW):
--    "000" = Suma (A + B)
--    "001" = Resta (A - B = A + (~B) + 1)
--  Entradas:
--    SW_A[7:0]   -> A (activo-alto)
--    DIP_B_N[7:0]-> B por DIP ACTIVO-BAJO (ON=0)  => B = NOT(DIP_B_N)
library ieee;
use ieee.std_logic_1164.all;

entity alu_test is
  port (
    SW_A        : in  std_logic_vector(7 downto 0);  -- A (switches activos-alto)
    DIP_B_N     : in  std_logic_vector(7 downto 0);  -- B por DIP activo-bajo (ON=0)
    ALU_SEL_SW  : in  std_logic_vector(2 downto 0);  -- "000"=Suma, "001"=Resta

    HEX0, HEX1, HEX2, HEX3 : out std_logic_vector(6 downto 0); -- displays activo-bajo
    LED                    : out std_logic_vector(7 downto 0)  -- LEDs de banderas
  );
end alu_test;

architecture arch_test_alu of alu_test is
  
  -- Componentes (mismos nombres que ya usas; sin 'work.')
  component bcd7seg
    port (
      A : in  std_logic_vector(3 downto 0);          -- nibble bajo
      B : in  std_logic_vector(3 downto 0);          -- nibble alto
      Display_0 : out std_logic_vector(6 downto 0);  -- activo-bajo
      Display_1 : out std_logic_vector(6 downto 0)   -- activo-bajo
    );
  end component;

  component alu
    port (
      A       : in  std_logic_vector(7 downto 0);
      B       : in  std_logic_vector(7 downto 0);
      ALU_Sel : in  std_logic_vector(2 downto 0);    -- "000"=Suma, "001"=Resta
      Result  : out std_logic_vector(7 downto 0);
      NZVC    : out std_logic_vector(3 downto 0)     -- N Z V C
    );
  end component;

  -- Señales internas
  signal A_s, B_s, R_s : std_logic_vector(7 downto 0);
  signal NZVC_s        : std_logic_vector(3 downto 0);  -- N Z V C
begin
  -- Reconstrucción de B desde DIP activo-bajo (ON=0) ⇒ B = NOT(DIP_B_N)
  A_s <= SW_A;
  B_s <= not DIP_B_N;

  -- Instancia de la ALU (alu.vhd ya implementa suma/resta y NZVC)
  u_alu : alu
    port map (
      A       => A_s,
      B       => B_s,
      ALU_Sel => ALU_SEL_SW,
      Result  => R_s,
      NZVC    => NZVC_s
    );

  -- LEDs de banderas: LED3=N, LED2=Z, LED1=V, LED0=C
  LED <= "0000" & NZVC_s;

  -- Mostrar B en HEX1:HEX0
  disp_B : bcd7seg
    port map (
      A => B_s(3 downto 0),    -- HEX0 = nibble bajo de B
      B => B_s(7 downto 4),    -- HEX1 = nibble alto de B
      Display_0 => HEX0,
      Display_1 => HEX1
    );

  -- Mostrar Resultado en HEX3:HEX2
  disp_R : bcd7seg
    port map (
      A => R_s(3 downto 0),    -- HEX2 = nibble bajo del resultado
      B => R_s(7 downto 4),    -- HEX3 = nibble alto del resultado
      Display_0 => HEX2,
      Display_1 => HEX3
    );
end arch_test_alu;