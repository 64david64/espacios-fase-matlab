# Espacios de Fase en Movimientos Ondulatorios

Este script en MATLAB permite generar gráficas de espacio de fase a partir de datos experimentales o simulados de un movimiento ondulatorio.

## Descripción

El programa solicita al usuario seleccionar de forma local un archivo en formato CSV, separado por comas, que contenga la información del sistema en tres columnas:

- `t`: tiempo
- `x`: posición
- `vx`: velocidad
- `ax`: aceleración

A partir de estos datos, el script construye la visualización del espacio de fase, lo que permite analizar de manera gráfica la evolución dinámica del movimiento.

## Objetivo

Representar el comportamiento del sistema en un espacio de fase para facilitar el estudio de relaciones dinámicas entre variables del movimiento, especialmente en el contexto de movimientos ondulatorios.

## Formato del archivo de entrada

El archivo debe estar separado por comas y contener las columnas en un formato similar al siguiente:

```csv
t,x,vx,ax
3,33E-02;-8,73E-02;7,05E-02;2,06E+00
5,00E-02;-8,58E-02;1,02E-01;1,82E+00
6,67E-02;-8,39E-02;1,28E-01;1,28E+00
```

## Funcionamiento del script

1. El usuario ejecuta el archivo en MATLAB.
2. El programa abre una ventana para seleccionar un archivo CSV local.
3. El script lee las columnas de tiempo, aceleración y posición.
4. Con estos datos, genera la gráfica correspondiente del espacio de fase.
5. La visualización permite interpretar el comportamiento dinámico del sistema oscilatorio u ondulatorio.

## Aplicación

Este script sirve como apoyo para el análisis de movimientos ondulatorios y oscilatorios, permitiendo relacionar los datos medidos o simulados con una representación gráfica útil para la interpretación física del fenómeno.

## Observaciones

- El archivo CSV debe estar correctamente estructurado.
- Se recomienda verificar que las columnas estén nombradas exactamente como `t`, `a` y `x`.
- Si el archivo no cumple con el formato esperado, el script puede presentar errores en la lectura de datos.

## Autor

Juan David Acosta Rodríguez,
Universidad Distrital Francisco José de Caldas.
