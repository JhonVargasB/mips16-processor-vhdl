# Arquitectura

El módulo superior es [uP.vhd](../rtl/uP.vhd). La CPU implementa un datapath segmentado de 16 bits, con cuatro registros entre etapas.

| Registro | Etapas | Ancho | Contenido principal |
| --- | --- | ---: | --- |
| reg1 | IF/ID | 24 | Instrucción y PC |
| reg2 | ID/EX | 72 | Operandos, inmediato y control |
| reg3 | EX/MEM | 60 | Resultado, flags, dirección de salto y control |
| reg4 | MEM/WB | 37 | Datos de memoria, resultado de ALU y control de escritura |

## Diagrama funcional

```mermaid
flowchart TB
    INT["INT0 ... INT4"] --> IH["InterruptHandler"]
    IH --> MUXINT["Mux de interrupciones"]
    PC["Registro del PC"] --> SUM["PC + 1"]
    SUM --> MX["Mux secuencial / salto"]
    MX --> MUXINT
    MUXINT --> PC
    MUXINT --> ROM["IMemory"]
    ROM --> R1["reg1: IF/ID"]
    R1 --> CU["Control_U"]
    R1 --> RF["regfile"]
    R1 --> SE["signex"]
    CU --> R2["reg2: ID/EX"]
    RF --> R2
    SE --> R2
    R2 --> ALU["ALU"]
    R2 --> BR["Cálculo de salto"]
    BR --> R3["reg3: EX/MEM"]
    ALU --> R3
    R3 --> MX
    R3 --> MEM["memoria"]
    MEM <--> IO["Entrada / Salida"]
    MEM --> R4["reg4: MEM/WB"]
    R3 --> R4
    R4 --> WB["Mux write-back"]
    WB --> RF
```

Diagrama conceptual derivado de las instancias y señales del RTL; no es un netlist de síntesis.

## Módulos

| Archivo | Función |
| --- | --- |
| [uP.vhd](../rtl/uP.vhd) | Integración de la CPU |
| [Control_U.vhd](../rtl/Control_U.vhd) | Decodificación de opcodes y palabra de control |
| [ALU.vhd](../rtl/ALU.vhd) | Operaciones aritméticas, lógicas y flags |
| [regfile.vhd](../rtl/regfile.vhd) | Banco de registros 8 × 16 |
| [IMemory.vhd](../rtl/IMemory.vhd) | ROM de instrucciones |
| [dmem.vhd](../rtl/dmem.vhd) | Memoria de datos |
| [memoria.vhd](../rtl/memoria.vhd) | Subsistema RAM y E/S |
| [AddrDecoder.vhd](../rtl/AddrDecoder.vhd) | Selección de regiones mapeadas |
| [IOD.vhd](../rtl/IOD.vhd) | Interfaz simple de datos |
| [InterruptHandler.vhd](../rtl/InterruptHandler.vhd) | Selección de vector por prioridad |
| [registro.vhd](../rtl/registro.vhd) | Registro genérico de pipeline |
| [registroMEM.vhd](../rtl/registroMEM.vhd) | Registro de salida habilitable |
| [mux.vhd](../rtl/mux.vhd), [MUX_3to1.vhd](../rtl/MUX_3to1.vhd), [demux8.vhd](../rtl/demux8.vhd) | Selección de señales |
| [sum.vhd](../rtl/sum.vhd), [sumb.vhd](../rtl/sumb.vhd), [signex.vhd](../rtl/signex.vhd) | Aritmética de dirección y extensión de signo |

## Interfaz superior

- `Entrada`, `Salida`: buses de 16 bits de E/S.
- `clk`: reloj.
- `INT0` a `INT4`: entradas de interrupción.
- `contadorP`: valor del siguiente PC seleccionado (8 bits).
- `ALU11`, `ALU22`: 11 bits inferiores de los operandos internos de la ALU.

El banco de registros lee asincrónicamente y escribe en el flanco descendente del reloj; los registros del pipeline utilizan el flanco ascendente. El registro 0 devuelve cero en las lecturas.

El controlador de interrupciones selecciona un vector fijo en el flanco ascendente. No se ha documentado aquí un mecanismo de retorno automático o guardado de contexto; las rutinas de ejemplo en ROM contienen saltos explícitos.

## Diseño original

Los archivos VHDL se conservan sin cambios funcionales en esta reorganización. El pipeline no contiene lógica explícita de forwarding, stalls o flush general. La ROM incluye NOP y rutinas de demostración. 
