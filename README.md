# PetStore API Automated Tests

Este proyecto contiene pruebas automatizadas para la API de PetStore utilizando Karate DSL.

## Prerrequisitos
- Java JDK 11 o superior
- Maven 3.6 o superior
- Conexión a internet para descargar dependencias y acceder a https://petstore.swagger.io/

## Estructura del Proyecto
- `src/test/java/examples/petstore/petstore.feature`: Archivo principal con los escenarios de prueba.
- `src/test/java/examples/petstore/PetStoreTest.java`: Runner de JUnit 5.
- `karate-config.js`: Configuración global de Karate.

## Instrucciones de Ejecución

1. Abra una terminal en la raíz del proyecto.
2. Ejecute el siguiente comando para correr las pruebas:
   ```bash
   mvn test
   ```

## Reportes
Una vez finalizada la ejecución, puede encontrar el reporte detallado en formato HTML en:
`target/karate-reports/karate-summary.html`

Abra este archivo en su navegador web para ver los resultados paso a paso, incluyendo requests y responses.
