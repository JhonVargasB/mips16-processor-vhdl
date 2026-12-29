# Pruebas y resultados

Estas imágenes corresponden al desarrollo del procesador durante el curso. Las pruebas se realizaron con Quartus Prime en Windows.

## Programa aritmético

![Programa de prueba en ROM](imagenes/programas/programa_prueba_aritmetica.webp)

El programa carga los registros R2 = 20, R3 = 102 y R5 = 78, ejecuta operaciones aritméticas y envía los resultados a la salida.

| Operación | Resultado |
| --- | ---: |
| ADD: 20 + 102 | 122 |
| ADDI: 122 + 35 | 157 |
| SUBI: 102 − 92 | 10 |

Las fotografías muestran los dos últimos resultados en el display de siete segmentos de la placa OMDAZZ Cyclone IV.

| 157 | 10 |
| :---: | :---: |
| ![Resultado 157](imagenes/fpga/resultado_157.webp) | ![Resultado 10](imagenes/fpga/resultado_10.webp) |

El listado corresponde a una versión anterior de la [ROM](../rtl/IMemory.vhd), que ahora contiene rutinas de interrupción. La operación ANDI no se incluye entre los resultados verificados porque su anotación difiere entre la captura y el informe.

## Calculadora por interrupciones

Las cinco interrupciones externas permiten recibir dos operandos, seleccionar la suma o la resta y mostrar el resultado.

### Suma

![Forma de onda de la suma](imagenes/simulacion/interrupciones_suma_75.png)

Se cargan 55 y 20 a través de `Entrada`. El resultado final en `Salida` es 75.

### Resta

![Forma de onda de la resta](imagenes/simulacion/interrupciones_resta_35.png)

Con los mismos operandos, el resultado final es 35.

Al comparar las capturas con el [controlador de interrupciones actual](../rtl/InterruptHandler.vhd), se observan diferencias en algunos vectores (238 y 223 frente a 240 y 225). Las imágenes documentan las pruebas del curso, no una nueva ejecución de la versión publicada.

## Integración

El trabajo final exploró la conexión del procesador con un PIC18F4550 y teclado matricial, y una alternativa con ESP32 y consola serial. Este repositorio reúne el diseño VHDL del procesador realizado por Jhon Vargas. La integración con el PIC y el compilador fueron aportes de otros integrantes del equipo y no se incluyen aquí.
