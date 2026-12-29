# ISA y mapa de memoria

El diseño está inspirado en MIPS, pero usa una codificación propia de 16 bits, sin compatibilidad binaria con MIPS estándar.

- Bits 15:11: opcode de cinco bits.
- Los campos restantes se interpretan según la clase de instrucción.
- El camino de inmediato extiende ocho bits a 16 con signo.
- La unidad de control produce una palabra de 13 bits.

## Formatos del informe

Los formatos documentados en el informe académico son:

| Clase | Distribución (bits) |
| --- | --- |
| Registro (R) | opcode (5), rd (3), r1 (3), r2 (3), 00 (2) |
| Inmediato (I) | opcode (5), rd (3), inmediato (8) |
| Memoria | opcode (5), rs (3), desplazamiento (8) |
| Salto condicional | opcode (5), rd (3), r1 (3), offset (5) |

Son formatos históricos de la ISA propuesta; los multiplexores y la lógica de decodificación del RTL determinan la semántica efectiva de cada instrucción.

## Opcodes

Tabla extraída de [Control_U.vhd](../rtl/Control_U.vhd). Los mnemónicos corresponden a sus comentarios; la semántica efectiva depende del datapath y requiere pruebas.

| Opcode | Mnemónico | Palabra de control |
| --- | --- | --- |
| `00000` | NOP | `0000000000000` |
| `00001` | ADD | `0100000010001` |
| `00010` | ADDI | `0100000010110` |
| `00011` | SUB | `0100000011001` |
| `00100` | SUBI | `0100000011110` |
| `00101` | AND | `0100000100001` |
| `00110` | ANDI | `0100000100110` |
| `00111` | OR | `0100000101001` |
| `01000` | ORI | `0100100101110` |
| `01001` | XOR | `0100000110001` |
| `01010` | NOT | `0100000001001` |
| `01011` | SW | `0001000000100` |
| `01100` | LW | `0110000000100` |
| `01101` | LD | `0110000000100` |
| `01110` | ST | `0001000000100` |
| `01111` | LDI | `0100000000100` |
| `10000` | MOV | `0100000000001` |
| `10001` | CLEAR | `0100000000100` |
| `10010` | JUMP | `1000000000000` |
| `10011` | BEQ | `0000100011001` |
| `10100` | BM | `0000010011001` |
| `10101` | BMI | `0000001011001` |

## Mapa de memoria de datos

| Dirección | Uso |
| --- | --- |
| 0x00–0x1D | RAM interna |
| 0x1E | Entrada externa |
| 0x1F | Salida externa |

La selección se realiza en [AddrDecoder.vhd](../rtl/AddrDecoder.vhd).

## Interrupciones

| Entrada | Vector decimal | Vector hexadecimal |
| --- | ---: | ---: |
| INT0 | 175 | 0xAF |
| INT1 | 193 | 0xC1 |
| INT2 | 210 | 0xD2 |
| INT3 | 225 | 0xE1 |
| INT4 | 240 | 0xF0 |

Prioridad fija: INT0 > INT1 > INT2 > INT3 > INT4. El [controlador](../rtl/InterruptHandler.vhd) redirige el PC cuando detecta una entrada activa.

## Programas

La [ROM original](../rtl/IMemory.vhd) contiene las instrucciones inicializadas directamente en VHDL, incluidas rutinas de ejemplo para las interrupciones. El programa aritmético anterior se conserva como [captura del listado](imagenes/programas/programa_prueba_aritmetica.webp) y se describe en [evidencias](EVIDENCIAS.md). El informe también describe un compilador académico, pero sus fuentes no están incluidas en esta versión del repositorio.
