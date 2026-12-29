# Microprocesador de 16 bits en VHDL

Proyecto académico de Ingeniería Electrónica — Universidad Nacional de San Antonio Abad del Cusco (UNSAAC), desarrollado en el curso de Arquitectura de Microprocesadores y Microcontroladores.

Diseño de un microprocesador de 16 bits inspirado en MIPS, con un conjunto de instrucciones propio, pipeline de cinco etapas, memoria mapeada para entradas y salidas, y cinco interrupciones externas. El proyecto está preparado para una FPGA Cyclone IV E utilizando Intel Quartus Prime Lite 20.1.

> No implementa la ISA MIPS estándar: el formato de instrucciones pertenece a este diseño educativo.

## Montaje físico

| Resultado 157 | Resultado 10 |
| --- | --- |
| ![Placa Cyclone IV indicando 0157](docs/imagenes/fpga/resultado_157.webp) | ![Placa Cyclone IV indicando 0010](docs/imagenes/fpga/resultado_10.webp) |
| R7: 122 + 35 = 157 | R3: 102 − 92 = 10 |

Fotografías de las pruebas del curso (no de una compilación nueva). El proyecto académico incluyó la integración con PIC18F4550 y ESP32 para una calculadora por interrupciones; este repositorio contiene el RTL del procesador.

## Arquitectura

![Microarquitectura RISC de cinco etapas: Fetch, Decode, Execute, Memory y Writeback](docs/imagenes/arquitectura/microarquitectura.webp)

Diagrama original del trabajo académico. La [documentación de arquitectura](docs/ARQUITECTURA.md) incluye también un esquema del RTL publicado con el controlador de interrupciones.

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

## Pruebas del proyecto original

### Programa aritmético

![Programa de prueba codificado en la ISA de 16 bits](docs/imagenes/programas/programa_prueba_aritmetica.webp)

La carga de registros, las operaciones aritméticas y la salida se probaron con un programa en ROM. El listado de la figura corresponde a una versión anterior a la ROM de interrupciones publicada actualmente.

### Calculadora por interrupciones

**Suma de 55 + 20 = 75**

![Simulación histórica de la suma por interrupciones en Quartus](docs/imagenes/simulacion/interrupciones_suma_75.png)

**Resta de 55 − 20 = 35**

![Simulación histórica de la resta por interrupciones en Quartus](docs/imagenes/simulacion/interrupciones_resta_35.png)

[Detalles de las pruebas y su alcance](docs/EVIDENCIAS.md).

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
| [docs/](docs) | Arquitectura, ISA, evidencias y estado de validación |

## Alcance y siguientes pasos

El diseño permite estudiar el funcionamiento de una CPU desde el conjunto de instrucciones hasta el datapath y las interfaces externas. La versión académica utiliza NOP para separar instrucciones dependientes; no incorpora una unidad explícita de forwarding o stalls.

Queda pendiente automatizar las pruebas del procesador completo, revisar el comportamiento combinacional de la ALU y verificar el timing y la asignación de pines para la placa física.

## Créditos

Trabajo académico «Diseño de un Microprocesador e Integración con un Microcontrolador para la Implementación de una Calculadora Digital».

Equipo del informe: Mateo Paul Aguilar Quispe, Jhon Yunior Vargas Basurco y Helsvin Irvin Ttito Huayllaro. Docente del curso: Ing. Melvin Acuña Chávez.

Repositorio mantenido por Jhon Vargas — Ingeniería Electrónica, UNSAAC.
