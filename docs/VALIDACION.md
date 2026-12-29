# Reproducción y estado de validación

## Entorno del proyecto publicado

- FPGA: Intel Cyclone IV E EP4CE10E22C6.
- Quartus Prime Lite 20.1.
- Entidad superior: `uP`.
- Vectores originales: [Waveform.vwf](../sim/waveforms/Waveform.vwf), [Waveform1.vwf](../sim/waveforms/Waveform1.vwf) y [Waveform2.vwf](../sim/waveforms/Waveform2.vwf).

El informe académico identifica la FPGA física como EP4CE10E22C8N, mientras que el QSF publicado selecciona EP4CE10E22C6. Confirmar el código del encapsulado/dispositivo en la placa antes de cambiar el proyecto o programarla.

## Reproducir

1. Ejecutar `make analyze` para analizar el diseño RTL en GHDL (requiere `-fsynopsys` por los paquetes utilizados en el código original).
2. Ejecutar `make sim` para generar el VCD de la prueba unitaria del controlador de interrupciones.
3. Abrir `build/ghdl/interrupts.vcd` en GTKWave si la simulación pasa.
4. Abrir `quartus/uP.qpf` o ejecutar `make fpga` para compilar el proyecto con Quartus.
5. Revisar la asignación de pines y las restricciones de reloj según la placa antes de programarla.

Para reutilizar los vectores de Quartus desde el editor de formas de onda, abrir los archivos del directorio `sim/waveforms`; si Quartus solicita regenerar la configuración del simulador, seleccionar la instalación local. Las rutas absolutas antiguas de la cabecera de simulación se han convertido en rutas relativas al proyecto. Los estímulos no cambian.

## Qué se conserva y qué falta comprobar

| Elemento | Estado |
| --- | --- |
| RTL | Fuentes originales sin modificaciones |
| Proyecto Quartus | Rutas actualizadas al nuevo árbol de archivos |
| Vectores históricos | Conservados; cabeceras de rutas actualizadas |
| Prueba GHDL de interrupciones | Añadida; pendiente ejecutar |
| Síntesis Quartus y análisis de timing | Pendientes de repetir en la nueva estructura |
| Simulaciones originales | Capturas de suma y resta incorporadas como evidencia histórica |
| Pruebas físicas | Fotografías de resultados 157 y 10 incorporadas como evidencia histórica |

Las capturas y fotografías del trabajo original se describen en [EVIDENCIAS.md](EVIDENCIAS.md). No se han repetido las pruebas en esta reorganización; no se presentan como resultados del RTL actual.

## Observaciones técnicas

- En `ALU.vhd`, el proceso combinacional lee señales a las que asigna valores en la misma activación (por ejemplo `temp` y `alu_result`). Las actualizaciones diferidas de señales pueden producir resultados o flags desfasados en simulación. Conviene contrastar cada operación con un testbench y corregirlo en una revisión funcional separada.
- El diseño no tiene una unidad explícita de detección de hazards ni de forwarding.
- No hay una asignación de pines o una restricción SDC específica de la placa en el proyecto original publicado. Verificarlas antes de la prueba física.
