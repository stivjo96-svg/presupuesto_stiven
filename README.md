# Mi viaje ideal - Calculadora de presupuesto

## Datos del estudiante

- **Estudiante:** Stiven Joseph Vallejo Ruales
- **Carrera:** Desarrollo de Software
- **Asignatura:** Programación de Aplicaciones Móviles
- **Actividad:** S5.01 - Práctica de Presupuesto

## Descripción

Mi viaje ideal es una aplicación desarrollada en Flutter que permite estimar los gastos de hospedaje y alimentación para planificar un viaje de uno o siete días.

La interfaz utiliza tonalidades verdes, botones horizontales y una tarjeta superior donde se visualiza el presupuesto calculado.

## Objetivo

Desarrollar una aplicación móvil interactiva utilizando el manejo de estados, operaciones matemáticas y validación de entradas de datos.

## Funcionalidades

- Ingreso de costos diarios de hospedaje y alimentación.
- Cálculo del presupuesto para un día.
- Cálculo del presupuesto para siete días.
- Validación de campos vacíos.
- Detección de texto inválido y valores negativos.
- Manejo de valores decimales.
- Limpieza de campos y resultados.
- Desplazamiento vertical en pantallas pequeñas.

## Tecnologías utilizadas

- Flutter
- Dart
- Visual Studio Code
- Google Chrome
- Git y GitHub

## Implementación técnica

- StatefulWidget
- TripBudgetScreen
- TextEditingController
- TextField
- Scaffold
- SafeArea
- SingleChildScrollView
- Row y Expanded
- ElevatedButton
- OutlinedButton
- double.tryParse()
- setState()
- dispose()

## Operaciones matemáticas

**Presupuesto diario:**

`Total = Hospedaje + Alimentación`

**Presupuesto semanal:**

`Total = (Hospedaje + Alimentación) * 7`

## Pruebas realizadas

| Prueba | Resultado obtenido |
|---|---|
| Hospedaje 30.50 y alimentación 18.25, cálculo diario | $48.75 |
| Hospedaje 30.50 y alimentación 18.25, cálculo semanal | $341.25 |
| Limpiar datos | Campos y resultado restablecidos |
| Campos vacíos | Debes completar los dos campos |
| Texto inválido | Mensaje de validación |
| Valores negativos | No se permiten costos negativos |
| Valores en cero | $0.00 |
| Pantalla móvil de 360 x 740 | Sin overflow visible |

## Ejecución del proyecto

Desde la terminal, ejecutar:

`flutter pub get`

`flutter run -d chrome`

## Conclusión

Con esta práctica logré comprender el funcionamiento de StatefulWidget, la actualización dinámica de información mediante setState() y la importancia de validar los datos ingresados por el usuario. También pude aplicar métodos reutilizables para mantener un código organizado y facilitar el diseño de la aplicación.