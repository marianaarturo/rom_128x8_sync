--  rom_128x8_sync.vhd
--  Program ROM de 128 x 8 bits (direcciones 0..127) - Lectura SINCRÓNICA
--  Según el capítulo 13: program memory con constantes de mnemónicos y
--  enable interno por rango de direcciones

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity rom_128x8_sync is
  port (
    clock    : in  std_logic;                       -- reloj del sistema
    address  : in  std_logic_vector(7 downto 0);    -- dir. 8 bits (PC -> memoria)
    data_out : out std_logic_vector(7 downto 0)     -- byte leído (opcode/operando)
  );
end rom_128x8_sync;

architecture arch_rom_128x8_sync of rom_128x8_sync is
  -- 1) Tabla de OPCODES
  -- Usa constantes para que la ROM sea legible al programar en VHDL.
  constant LDA_IMM : std_logic_vector(7 downto 0) := x"86";
  constant LDA_DIR : std_logic_vector(7 downto 0) := x"87";
  constant LDB_IMM : std_logic_vector(7 downto 0) := x"88";
  constant LDB_DIR : std_logic_vector(7 downto 0) := x"89";
  constant STA_DIR : std_logic_vector(7 downto 0) := x"96";
  constant STB_DIR : std_logic_vector(7 downto 0) := x"97";
  constant ADD_AB  : std_logic_vector(7 downto 0) := x"42";
  constant SUB_AB  : std_logic_vector(7 downto 0) := x"43";
  constant AND_AB  : std_logic_vector(7 downto 0) := x"44";
  constant OR_AB   : std_logic_vector(7 downto 0) := x"45";
  constant INCA    : std_logic_vector(7 downto 0) := x"46";
  constant INCB    : std_logic_vector(7 downto 0) := x"47";
  constant DECA    : std_logic_vector(7 downto 0) := x"48";
  constant DECB    : std_logic_vector(7 downto 0) := x"49";
  constant BRA     : std_logic_vector(7 downto 0) := x"20";
  constant BMI     : std_logic_vector(7 downto 0) := x"21";
  constant BPL     : std_logic_vector(7 downto 0) := x"22";
  constant BEQ     : std_logic_vector(7 downto 0) := x"23";
  constant BNE     : std_logic_vector(7 downto 0) := x"24";
  constant BVS     : std_logic_vector(7 downto 0) := x"25";
  constant BVC     : std_logic_vector(7 downto 0) := x"26";
  constant BCS     : std_logic_vector(7 downto 0) := x"27";
  constant BCC     : std_logic_vector(7 downto 0) := x"28";


  -- 2) Definición de la ROM (128 x 8) e INICIALIZACIÓN del "programa"
  --    Ejemplo: LDA_IMM x"AA"; STA_DIR x"E0"; BRA x"00" (bucle infinito)
  --    -> Es el mismo patrón didáctico del capítulo para encender un puerto.
  
  type rom_type is array (0 to 127) of std_logic_vector(7 downto 0);

  constant ROM : rom_type := (
    0 => LDA_IMM,  1 => x"AA",
    2 => STA_DIR,  3 => x"E0",
    4 => BRA,      5 => x"00",
    others => x"00"
  );

  
  -- 3) Enable interno por rango válido (0..127). 
  --    Evita accesos fuera del array (error de simulación/síntesis)
  
  signal en : std_logic;
begin
  en <= '1' when (to_integer(unsigned(address)) >= 0 and
                  to_integer(unsigned(address)) <= 127)
        else '0';


  -- 4) Lectura SINCRÓNICA: el dato se actualiza en flanco de subida de 'clock'
  --    Sólo si 'en' = '1' (dirección en rango). Si no, mantiene el valor previo.
  
  process (clock)
  begin
    if rising_edge(clock) then
      if en = '1' then
        data_out <= ROM(to_integer(unsigned(address)));
      end if;
    end if;
  end process;
end arch_rom_128x8_sync;