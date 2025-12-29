================================================================================
                    README - QA CHALLENGE API KARATE
                    Automatización con Karate Framework
================================================================================

DESCRIPCIÓN:
Pruebas automatizadas de la API REST de PetStore que incluyen:
- Añadir una mascota a la tienda (POST /pet)
- Consultar la mascota ingresada previamente - Búsqueda por ID (GET /pet/{petId})
- Actualizar el nombre de la mascota y el estatus a "sold" (PUT /pet)
- Consultar la mascota modificada por estatus - Búsqueda por estatus (GET /pet/findByStatus)

================================================================================
1. PREREQUISITOS
================================================================================

Para ejecutar este proyecto se requiere tener configurado en la máquina local:

- Sistema Operativo: Windows 10 / Windows 11
- IDE: IntelliJ IDEA 2023.1 o superior
- JDK: versión 17 (debe estar en la variable de entorno JAVA_HOME)
- Gradle: versión 7.6.1 (debe estar en la variable de entorno PATH)

VERIFICAR INSTALACIÓN:

    java -version
    (Debe mostrar: openjdk version "17.x.x")

    gradle -v
    (Debe mostrar: Gradle 7.6.1)

================================================================================
2. COMANDOS DE INSTALACIÓN
================================================================================

PASO 1: Ingresar al directorio del proyecto

    cd qa-challenge-api-karate

PASO 2: Descargar todas las dependencias del build.gradle

    gradle clean build -x test

================================================================================
3. INSTRUCCIONES PARA EJECUTAR LOS TESTS
================================================================================

PASO 1: Ejecutar los tests

    gradle clean test

PASO 2: Esperar a que finalice la ejecución (aproximadamente 10 segundos)

PASO 3: Verificar el resultado en la consola

    BUILD SUCCESSFUL

PASO 4: Abrir el reporte de Karate

    start target/karate-reports/karate-summary.html

UBICACIÓN DE REPORTES:

    Reporte Karate HTML: target/karate-reports/karate-summary.html
    Reporte Cucumber HTML: target/cucumber-html-reports/overview-features.html

================================================================================
4. INFORMACIÓN ADICIONAL
================================================================================

ESTRUCTURA DEL PROYECTO:

    qa-challenge-api-karate/
    ├── src/test/java/
    │   ├── karate-config.js        (Configuración global)
    │   └── petstore/
    │       ├── PetStoreRunner.java (Test Runner)
    │       ├── pets.feature        (Escenarios Gherkin)
    │       └── data/
    │           └── pets.json       (Datos parametrizados)
    ├── build.gradle
    ├── readme.txt
    └── conclusiones.txt

TECNOLOGÍAS Y VERSIONES:

    | Tecnología       | Versión  |
    |------------------|----------|
    | Java             | 17       |
    | Gradle           | 7.6.1    |
    | Karate Framework | 1.4.1    |
    | JUnit            | 5        |
    | Cucumber Reports | 5.7.7    |

DATOS DE PRUEBA (Parametrizados en archivo JSON):

    | Campo            | Valor                          |
    |------------------|--------------------------------|
    | petId            | 12345                          |
    | petName          | Firulais                       |
    | petNameUpdated   | Firulais Updated               |
    | statusAvailable  | available                      |
    | statusSold       | sold                           |

API UTILIZADA:

    URL Base: https://petstore.swagger.io/v2
    Documentación: https://petstore.swagger.io/

================================================================================
AUTOR: Kevin Donoso
================================================================================