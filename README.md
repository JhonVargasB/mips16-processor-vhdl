# Procesador de 16 bits en VHDL

Procesador inspirado en MIPS, diseñado por Jhon Vargas para una FPGA Cyclone IV como parte del curso de Arquitectura de Microprocesadores y Microcontroladores de la UNSAAC.

Este repositorio reúne mi aporte al trabajo grupal: el diseño de la arquitectura y su implementación en VHDL. La integración con el PIC y el desarrollo del compilador estuvieron a cargo de otros integrantes del equipo.

El proyecto se desarrolló en Windows con Quartus Prime. El objetivo fue implementar un procesador con segmentación de cinco etapas y utilizar sus interrupciones para construir una calculadora digital.

## Implementación en FPGA

| Resultado: 157 | Resultado: 10 |
| :---: | :---: |
| ![FPGA mostrando 0157](docs/imagenes/fpga/resultado_157.webp) | ![FPGA mostrando 0010](docs/imagenes/fpga/resultado_10.webp) |
| 122 + 35 = 157 | 102 − 92 = 10 |

## Microarquitectura

![Microarquitectura del procesador](docs/imagenes/arquitectura/microarquitectura.webp)

El procesador cuenta con cinco etapas: Fetch, Decode, Execute, Memory y Writeback.

| Característica | Especificación |
| --- | --- |
| Datapath | 16 bits |
| Instrucciones | 16 bits, opcode de 5 bits |
| Banco de registros | 8 × 16 bits |
| Memoria de instrucciones | 256 × 16 bits |
| Memoria de datos | 32 × 16 bits, con dos direcciones para E/S |
| Interrupciones externas | 5, con prioridad fija |
| FPGA | Cyclone IV E |

El conjunto de instrucciones es propio, inspirado en MIPS. No es compatible con la ISA MIPS estándar.

[Arquitectura y módulos](docs/ARQUITECTURA.md) · [Conjunto de instrucciones](docs/ISA.md)

## Simulación

Primero se probaron las instrucciones aritméticas con un programa cargado directamente en la ROM. Luego se utilizaron las interrupciones para recibir operandos, seleccionar una operación y mostrar el resultado.

**Suma: 55 + 20 = 75**

![Simulación de suma](docs/imagenes/simulacion/interrupciones_suma_75.png)

**Resta: 55 − 20 = 35**

![Simulación de resta](docs/imagenes/simulacion/interrupciones_resta_35.png)

Las capturas y fotografías corresponden a las pruebas del curso. Puedes consultar el [programa aritmético y los detalles de las pruebas](docs/EVIDENCIAS.md).

## Abrir el proyecto

- Windows.
- Intel Quartus Prime Lite 20.1, versión configurada en el proyecto.
- Soporte para FPGA Cyclone IV E.

1. Descarga o clona este repositorio.
2. Abre [quartus/uP.qpf](quartus/uP.qpf) con Quartus Prime.
3. Compila el diseño desde **Processing → Start Compilation**.
4. Para las simulaciones, utiliza los archivos `.vwf` de [sim/waveforms](sim/waveforms).

Antes de programar la FPGA, revisa el dispositivo y la asignación de pines de tu placa. La compilación en la nueva estructura aún está pendiente. [Notas de validación](docs/VALIDACION.md).

## Estructura del repositorio

| Carpeta | Contenido |
| --- | --- |
| [rtl/](rtl) | Módulos VHDL del procesador |
| [quartus/](quartus) | Proyecto de Quartus Prime |
| [sim/](sim) | Archivos de simulación |
| [docs/](docs) | Arquitectura, instrucciones y resultados |

## Autor

**Jhon Yunior Vargas Basurco** — Diseño de la arquitectura e implementación del procesador en VHDL.

Ingeniería Electrónica — UNSAAC.  
Docente: Ing. Melvin Acuña Chávez.
