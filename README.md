# Microprocesador de 16 bits en VHDL

Proyecto académico de Ingeniería Electrónica — Universidad Nacional de San Antonio Abad del Cusco (UNSAAC), desarrollado en el curso de Arquitectura de Microprocesadores y Microcontroladores.

Diseño de un microprocesador de 16 bits inspirado en MIPS, con un conjunto de instrucciones propio, pipeline de cinco etapas, memoria mapeada para entradas y salidas, y cinco interrupciones externas. El proyecto está preparado para una FPGA Cyclone IV E utilizando Intel Quartus Prime Lite 20.1.

> No implementa la ISA MIPS estándar: el formato de instrucciones pertenece a este diseño educativo.

## Arquitectura

```mermaid
flowchart LR
    IRQ["INT0–INT4"] --> CTR["Control de interrupciones"]
    CTR --> PCM["Selección del PC"]
    PC["PC + 1"] --> PCM
    PCM --> ROM["ROM de instrucciones"]
    ROM --> IFID["IF/ID"]
    IFID --> ID["Decodificador y banco de registros"]
    ID --> IDEX["ID/EX"]
    IDEX --> EX["ALU y saltos"]
    EX --> EXMEM["EX/MEM"]
    EXMEM --> MEM["RAM / E/S"]
    MEM --> MEMWB["MEM/WB"]
    MEMWB --> WB["Write-back"]
    WB --> ID
    EXMEM --> PCM
    IO["Entrada / Salida"] <--> MEM
```

| Bloque | Implementación |
| --- | --- |
| Datapath | 16 bits |
| Instrucciones | 16 bits; opcode de 5 bits |
| Pipeline | IF, ID, EX, MEM y WB |
| Banco de registros | 8 × 16 bits; dos lecturas y una escritura |
| ROM | 256 × 16 bits |
| RAM | 32 × 16 bits con dos direcciones reservadas para E/S |
| Interrupciones | Cinco entradas, prioridad fija |
| FPGA objetivo | Cyclone IV E EP4CE10E22C6 |

[Arquitectura y módulos](docs/ARQUITECTURA.md) · [Instrucciones y mapa de memoria](docs/ISA.md)

## Simular y compilar

Para analizar el RTL con GHDL y ejecutar una prueba de la prioridad de interrupciones:

```bash
make analyze
make sim
```

Requisitos: GNU Make y GHDL con soporte de los paquetes Synopsys de VHDL. La prueba genera `build/ghdl/interrupts.vcd`, que puede abrirse en GTKWave.

Para compilar el proyecto con Quartus (Cyclone IV E):

```bash
make fpga
```

También puedes abrir directamente [quartus/uP.qpf](quartus/uP.qpf) en Quartus Prime Lite 20.1 y ejecutar *Compile Design*. Los vectores originales están en [sim/waveforms](sim/waveforms).

**Estado:** se conservan las fuentes del trabajo académico. Los nuevos comandos y la prueba de interrupciones no han sido ejecutados en esta reorganización; no sustituyen una validación completa. Consulta [reproducción y estado de validación](docs/VALIDACION.md) antes de programar una placa.

## Organización

| Carpeta | Contenido |
| --- | --- |
| [rtl/](rtl) | Diseño VHDL original, incluyendo el top-level `uP` |
| [quartus/](quartus) | Configuración del proyecto FPGA |
| [sim/](sim) | Vectores originales y testbench de interrupciones |
| [docs/](docs) | Arquitectura, ISA y estado de validación |

## Alcance y siguientes pasos

El diseño permite estudiar el funcionamiento de una CPU desde el conjunto de instrucciones hasta el datapath y las interfaces externas. La versión académica utiliza NOP para separar instrucciones dependientes; no incorpora una unidad explícita de forwarding o stalls.

Queda pendiente automatizar las pruebas del procesador completo, revisar el comportamiento combinacional de la ALU y verificar el timing y la asignación de pines para la placa física.

**Autor:** Jhon Vargas — Ingeniería Electrónica.
