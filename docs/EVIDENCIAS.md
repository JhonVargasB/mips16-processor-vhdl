# Evidencias del desarrollo original

Las imágenes fueron aportadas por el autor del repositorio y corresponden al trabajo final de Arquitectura de Microprocesadores y Microcontroladores de la UNSAAC. Se conservan sin modificaciones. Los resultados mostrados documentan etapas del proyecto académico, no una nueva ejecución del código actualmente publicado.

## 1. Programa aritmético en la ROM

![Listado de instrucciones de la prueba](imagenes/programas/programa_prueba_aritmetica.webp)

El informe (figura 9) describe la carga de R2 = 20, R3 = 102 y R5 = 78, seguida de operaciones aritméticas y de salida. Las dos fotografías suministradas permiten documentar:

| Operación | Resultado esperado | Evidencia |
| --- | ---: | --- |
| ADD de R2 y R3 | 122 | Descrito en el informe; no hay foto independiente en este conjunto |
| ADDI sobre R7: 122 + 35 | 157 | Display `0157` |
| SUBI sobre R3: 102 − 92 | 10 | Display `0010` |

### Resultado de 157

![Placa OMDAZZ Cyclone IV con display de siete segmentos mostrando 0157](imagenes/fpga/resultado_157.webp)

### Resultado de 10

![Placa OMDAZZ Cyclone IV con display de siete segmentos mostrando 0010](imagenes/fpga/resultado_10.webp)

El listado y el texto del informe muestran diferencias en la instrucción ANDI y en su resultado anotado; no se toma ese caso como validado. El [IMemory.vhd publicado](../rtl/IMemory.vhd) contiene un programa posterior con rutinas de interrupción, no el listado aritmético exacto de la figura. Las fotos son evidencia del funcionamiento mostrado en el informe, no de que el programa se ejecute sin cambios desde la rama actual.

## 2. Calculadora por interrupciones

El informe presenta una interfaz de cálculo mediante cinco señales de interrupción. Se cargan dos operandos externos y se activa una rutina de suma o resta antes de mostrar el resultado.

### Suma

![Simulación de suma por interrupciones, Entrada 55 y 20; Salida 75](imagenes/simulacion/interrupciones_suma_75.png)

En la captura se observan los pulsos de interrupción, el contador de programa, dos valores de entrada (55 y 20) y el valor de salida final 75. Corresponde a la figura 16 del informe.

### Resta

![Simulación de resta por interrupciones, Entrada 55 y 20; Salida 35](imagenes/simulacion/interrupciones_resta_35.png)

La secuencia de entrada es 55 y 20; el valor final visible es 35. Corresponde a la figura 17 del informe.

Las capturas muestran valores históricos del PC (por ejemplo 238 y, en la resta, 223) que no coinciden exactamente con los vectores 240 y 225 del [controlador actual](../rtl/InterruptHandler.vhd). No se modifica el RTL para forzar esa coincidencia: hace falta una nueva prueba con la ROM y controlador de la versión publicada.

## 3. Procedencia

Informe del curso: «Diseño de un Microprocesador e Integración con un Microcontrolador para la Implementación de una Calculadora Digital», UNSAAC. Equipo: Mateo Paul Aguilar Quispe, Jhon Yunior Vargas Basurco y Helsvin Irvin Ttito Huayllaro. Las figuras de microarquitectura, programa de prueba, simulación y montaje pertenecen a esa etapa académica.

Consulta [VALIDACION.md](VALIDACION.md) para las instrucciones de reproducción y el estado de las pruebas actuales.
