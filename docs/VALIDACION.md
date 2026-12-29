# Compilación y simulación

El proyecto original se desarrolló en Windows con Intel Quartus Prime. La configuración del repositorio corresponde a Quartus Prime Lite 20.1 y utiliza `uP` como entidad superior.

## Compilar en Quartus

1. Abre [uP.qpf](../quartus/uP.qpf).
2. Comprueba el dispositivo en **Assignments → Device**.
3. Ejecuta **Processing → Start Compilation**.
4. Revisa los resultados de compilación y timing.
5. Antes de programar la FPGA, configura los pines según tu placa.

El informe identifica la placa como EP4CE10E22C8N, mientras que el proyecto selecciona EP4CE10E22C6. Comprueba la referencia del chip antes de programarlo.

## Simular

Se conservan los archivos de formas de onda usados durante el curso:

- [Waveform.vwf](../sim/waveforms/Waveform.vwf)
- [Waveform1.vwf](../sim/waveforms/Waveform1.vwf)
- [Waveform2.vwf](../sim/waveforms/Waveform2.vwf)

Ábrelos en el editor de formas de onda de Quartus. Si el simulador solicita actualizar su configuración, selecciona la instalación local.

## Estado del proyecto

Las [fotografías y capturas](EVIDENCIAS.md) muestran las pruebas originales. El código VHDL no se ha modificado; solo se reorganizaron los archivos y actualizaron las rutas del proyecto y de los vectores. Todavía no se ha repetido la compilación ni la simulación con esta estructura.

## Aspectos por revisar

- Verificar la asignación de pines y las restricciones de reloj de la placa.
- Comprobar las operaciones y flags de la ALU. Su proceso combinacional lee señales que también actualiza, lo que puede producir desfases en simulación.
- El pipeline no tiene una unidad explícita de detección de hazards ni forwarding; el programa utiliza NOP para separar instrucciones dependientes.
