Feature: PetStore API - Gestión de Mascotas
  Como usuario de la API PetStore
  Quiero gestionar mascotas
  Para probar las operaciones CRUD de la API

  Background:
    * url baseUrl
    * def testData = read('data/pets.json')

  @addPet
  Scenario: Añadir una mascota a la tienda
    Given path '/pet'
    And request
      """
      {
        "id": #(testData.petId),
        "name": #(testData.petName),
        "status": #(testData.statusAvailable),
        "category": #(testData.category),
        "photoUrls": [#(testData.photoUrl)],
        "tags": [#(testData.tag)]
      }
      """
    When method POST
    Then status 200
    And match response.id == testData.petId
    And match response.name == testData.petName
    And match response.status == testData.statusAvailable
    And print 'Mascota creada exitosamente:', response

  @getPetById
  Scenario: Consultar la mascota ingresada previamente (Búsqueda por ID)
    # Primero añadimos la mascota
    Given path '/pet'
    And request { "id": #(testData.petId), "name": #(testData.petName), "status": #(testData.statusAvailable), "photoUrls": [] }
    When method POST
    Then status 200

    # Luego consultamos por ID
    Given path '/pet', testData.petId
    When method GET
    Then status 200
    And match response.id == testData.petId
    And match response.name == testData.petName
    And print 'Mascota encontrada por ID:', response

  @updatePet
  Scenario: Actualizar el nombre de la mascota y el estatus a sold
    # Primero añadimos la mascota
    Given path '/pet'
    And request { "id": #(testData.petId), "name": #(testData.petName), "status": #(testData.statusAvailable), "photoUrls": [] }
    When method POST
    Then status 200

    # Actualizamos nombre y estatus a "sold"
    Given path '/pet'
    And request
      """
      {
        "id": #(testData.petId),
        "name": #(testData.petNameUpdated),
        "status": #(testData.statusSold),
        "photoUrls": []
      }
      """
    When method PUT
    Then status 200
    And match response.name == testData.petNameUpdated
    And match response.status == testData.statusSold
    And print 'Mascota actualizada a sold:', response

  @getPetByStatus
  Scenario: Consultar la mascota modificada por estatus (Búsqueda por estatus)
    Given path '/pet/findByStatus'
    And param status = testData.statusSold
    When method GET
    Then status 200
    And match response == '#array'
    And match each response contains { status: 'sold' }
    And print 'Mascotas con estatus sold encontradas:', response.length