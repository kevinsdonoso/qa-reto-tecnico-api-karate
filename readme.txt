================================================================================
                    README - QA RETO TECNICO API KARATE
                    Automatizacion con Karate Framework
================================================================================

DESCRIPCION:
Pruebas automatizadas de APIs REST utilizando Karate Framework.

EJERCICIO #1 - PetStore API (10 escenarios)
URL: https://petstore.swagger.io/v2
- Anadir una mascota a la tienda (POST /pet)
- Consultar mascota por ID (GET /pet/{petId})
- Actualizar nombre y status a "sold" (PUT /pet)
- Consultar por status (GET /pet/findByStatus)
- Verificar persistencia de actualizacion
- Consultar mascota actualizada por ID
- Validar respuesta 404 para ID invalido
- Validar respuesta vacia para status invalido
- Actualizar mascota inexistente
- Verificar ciclo de vida completo de mascota

EJERCICIO #2 - Reqres API
URL: https://reqres.in
- Consultar usuario por ID (GET /api/users/{id})
- Actualizar datos de usuario (PUT /api/users/{id})
- Eliminar usuario (DELETE /api/users/{id})
- Verificar usuario eliminado no existe en lista

================================================================================
1. PREREQUISITOS
================================================================================

Para ejecutar este proyecto se requiere tener configurado en la maquina local:

- Sistema Operativo: Windows 10 / Windows 11
- IDE: IntelliJ IDEA 2023.1 o superior
- JDK: version 17 (debe estar en la variable de entorno JAVA_HOME)
- Gradle: version 7.6.1 (debe estar en la variable de entorno PATH)

VERIFICAR INSTALACION:

    java -version
    (Debe mostrar: openjdk version "17.x.x")

    gradle -v
    (Debe mostrar: Gradle 7.6.1)

================================================================================
2. ESTRUCTURA DEL PROYECTO
================================================================================

qa-reto-tecnico-api-karate/
├── src/test/java/
│   ├── karate-config.js          (Configuracion global)
│   ├── petstore/
│   │   ├── PetStoreRunner.java   (Test Runner Ejercicio 1)
│   │   ├── pets.feature          (Escenarios Gherkin)
│   │   └── data/
│   │       └── pets.json         (Datos parametrizados)
│   └── reqres/
│       ├── ReqresRunner.java     (Test Runner Ejercicio 2)
│       ├── users.feature         (Escenarios Gherkin)
│       └── data/
│           └── users.json        (Datos parametrizados)
├── build.gradle
├── readme.txt
└── conclusiones.txt

================================================================================
3. COMANDOS DE INSTALACION
================================================================================

PASO 1: Ingresar al directorio del proyecto

    cd qa-reto-tecnico-api-karate

PASO 2: Descargar todas las dependencias del build.gradle

    gradle clean build -x test

================================================================================
4. COMANDOS DE EJECUCION
================================================================================

# Ejecutar todos los tests
gradle clean test

# Solo PetStore (Ejercicio #1)
gradle clean test --tests "petstore.PetStoreRunner"

# Solo Reqres (Ejercicio #2)
gradle clean test --tests "reqres.ReqresRunner"

================================================================================
5. TAGS DISPONIBLES
================================================================================

| Tag              | Descripcion                        |
|------------------|------------------------------------|
| @petstore        | Tests de PetStore API              |
| @reqres          | Tests de Reqres API                |
| @positive        | Tests con resultado positivo       |
| @negative        | Tests con resultado negativo       |
| @crud            | Tests CRUD basicos                 |
| @edge            | Tests de casos limite              |
| @addPet          | Anadir mascota                     |
| @getPetById      | Consultar por ID                   |
| @updatePet       | Actualizar mascota                 |
| @getPetByStatus  | Buscar por status                  |
| @getUserById     | Consultar usuario                  |
| @updateUser      | Actualizar usuario                 |
| @deleteUser      | Eliminar usuario                   |
| @verifyDeletedUser | Verificar eliminacion            |

================================================================================
6. REPORTES
================================================================================

Despues de ejecutar los tests, los reportes se generan en:

    Reporte Karate HTML: target/karate-reports/karate-summary.html
    Reporte Cucumber HTML: target/cucumber-html-reports/overview-features.html

Abrir reporte en Windows:

    start target/karate-reports/karate-summary.html

================================================================================
7. TECNOLOGIAS Y VERSIONES
================================================================================

| Tecnologia       | Version  |
|------------------|----------|
| Java             | 17       |
| Gradle           | 7.6.1    |
| Karate Framework | 1.4.1    |
| JUnit            | 5        |
| Cucumber Reports | 5.7.7    |

================================================================================
8. APIs UTILIZADAS
================================================================================

PETSTORE API (Ejercicio #1):
    URL Base: https://petstore.swagger.io/v2
    Documentacion: https://petstore.swagger.io/

REQRES API (Ejercicio #2):
    URL Base: https://reqres.in
    Documentacion: https://reqres.in/

================================================================================
AUTOR: Kevin Donoso
================================================================================
