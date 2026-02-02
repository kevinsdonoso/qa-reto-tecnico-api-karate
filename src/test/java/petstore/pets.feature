Feature: PetStore API - Gestión de Mascotas
  Como usuario de la API PetStore
  Quiero gestionar mascotas
  Para probar las operaciones CRUD de la API

  Background:
    * url baseUrl
    * def testData = read('data/pets.json')
    # ID dinámico basado en timestamp para evitar conflictos
    * def petId = Math.floor(Math.random() * 900000000) + 100000000

  # ============================================
  # ESCENARIOS POSITIVOS - CRUD COMPLETO
  # ============================================

  @addPet @positive @crud @petstore
  Scenario: Añadir una mascota a la tienda
    Given path '/pet'
    And request
      """
      {
        "id": #(petId),
        "name": #(testData.petName),
        "status": #(testData.statusAvailable),
        "category": #(testData.category),
        "photoUrls": [#(testData.photoUrl)],
        "tags": [#(testData.tag)]
      }
      """
    When method POST
    Then status 200
    And match response.id == petId
    And match response.name == testData.petName
    And match response.status == testData.statusAvailable
    # Validación de esquema JSON
    And match response ==
      """
      {
        id: '#number',
        name: '#string',
        status: '#string',
        category: { id: '#number', name: '#string' },
        photoUrls: '#array',
        tags: '#array'
      }
      """
    And print 'Mascota creada exitosamente:', response

  @getPetById @positive @crud @petstore
  Scenario: Consultar la mascota ingresada previamente (Búsqueda por ID)
    # Primero añadimos la mascota
    Given path '/pet'
    And request { "id": #(petId), "name": #(testData.petName), "status": #(testData.statusAvailable), "photoUrls": [] }
    When method POST
    Then status 200

    # Luego consultamos por ID
    Given path '/pet', petId
    When method GET
    Then status 200
    And match response.id == petId
    And match response.name == testData.petName
    # Validación de esquema JSON
    And match response contains { id: '#number', name: '#string', status: '#string' }
    And print 'Mascota encontrada por ID:', response

  @updatePet @positive @crud @petstore
  Scenario: Actualizar el nombre de la mascota y el estatus a sold
    # Primero añadimos la mascota
    Given path '/pet'
    And request { "id": #(petId), "name": #(testData.petName), "status": #(testData.statusAvailable), "photoUrls": [] }
    When method POST
    Then status 200

    # Actualizamos nombre y estatus a "sold"
    Given path '/pet'
    And request
      """
      {
        "id": #(petId),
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

  @deletePet @positive @crud @petstore
  Scenario: Eliminar una mascota de la tienda
    # Primero añadimos la mascota
    Given path '/pet'
    And request { "id": #(petId), "name": #(testData.petName), "status": #(testData.statusAvailable), "photoUrls": [] }
    When method POST
    Then status 200
    And print 'Mascota creada para eliminar:', response

    # Eliminamos la mascota
    Given path '/pet', petId
    When method DELETE
    Then status 200
    And print 'Mascota eliminada exitosamente'

    # Verificamos que la mascota ya no existe
    Given path '/pet', petId
    When method GET
    Then status 404
    And print 'Confirmado: mascota no encontrada después de eliminar'

  @getPetByStatus @positive @crud @petstore
  Scenario: Consultar la mascota modificada por estatus (Búsqueda por estatus)
    Given path '/pet/findByStatus'
    And param status = testData.statusSold
    When method GET
    Then status 200
    And match response == '#array'
    And match each response contains { status: 'sold' }
    And print 'Mascotas con estatus sold encontradas:', response.length

  # ============================================
  # ESCENARIOS NEGATIVOS - VALIDACIÓN DE ERRORES
  # ============================================

  @getPetNotFound @negative @error @petstore
  Scenario: Consultar una mascota que no existe (404)
    Given path '/pet', testData.invalidPetId
    When method GET
    Then status 404
    And print 'Respuesta esperada 404 para mascota inexistente'

  @deletePetNotFound @negative @error @petstore
  Scenario: Eliminar una mascota que no existe (404)
    Given path '/pet', testData.invalidPetId
    When method DELETE
    Then status 404
    And print 'Respuesta esperada 404 al eliminar mascota inexistente'

  @addPetInvalidData @negative @error @petstore
  Scenario: Crear una mascota con datos inválidos (400)
    Given path '/pet'
    And request
      """
      {
        "id": "invalid_id_string",
        "name": "",
        "status": #(testData.invalidStatus)
      }
      """
    When method POST
    # La API puede retornar 400 o 500 para datos inválidos
    Then assert responseStatus == 400 || responseStatus == 500
    And print 'Respuesta de error para datos inválidos:', responseStatus

  @getPetByInvalidStatus @negative @error @petstore
  Scenario: Buscar mascotas con estatus inválido
    Given path '/pet/findByStatus'
    And param status = testData.invalidStatus
    When method GET
    # La API retorna 200 con array vacío para estatus no estándar
    Then status 200
    And match response == '#array'
    And print 'Respuesta para estatus inválido:', response

  # ============================================
  # ESCENARIOS DE EDGE CASES
  # ============================================

  @updateNonExistentPet @edge @petstore
  Scenario: Actualizar una mascota que no existe (crea nueva)
    # PetStore API crea la mascota si no existe en PUT
    Given path '/pet'
    And request
      """
      {
        "id": #(petId),
        "name": "NuevaMascota",
        "status": "available",
        "photoUrls": []
      }
      """
    When method PUT
    Then status 200
    And match response.name == 'NuevaMascota'
    And print 'PUT creó nueva mascota:', response

  @findByMultipleStatus @edge @petstore
  Scenario: Buscar mascotas por múltiples estatus
    Given path '/pet/findByStatus'
    And param status = 'available,sold'
    When method GET
    Then status 200
    And match response == '#array'
    And print 'Mascotas con múltiples estatus encontradas:', response.length
