Feature: Reqres API - Gestión de Usuarios

  Background:
    * url reqresUrl
    * def testData = read('data/users.json')

  @getUserById @positive @reqres
  Scenario: Consultar un usuario creado por ID
    Given path '/api/users', testData.userId
    When method GET
    Then status 200
    And match response.data.id == testData.userId
    And match response.data contains { email: '#string', first_name: '#string', last_name: '#string' }

  @updateUser @positive @reqres
  Scenario: Actualizar datos de un usuario y verificar
    Given path '/api/users', testData.userId
    And request testData.updateData
    When method PUT
    Then status 200
    And match response.name == testData.updateData.name
    And match response.job == testData.updateData.job
    And match response contains { updatedAt: '#string' }

  @deleteUser @positive @reqres
  Scenario: Eliminar un usuario del sistema
    Given path '/api/users', testData.deleteUserId
    When method DELETE
    Then status 204

  @verifyDeletedUser @positive @reqres
  Scenario: Consultar lista y verificar que usuario eliminado no existe
    # Paso 1: Eliminar el usuario
    Given path '/api/users', testData.deleteUserId
    When method DELETE
    Then status 204

    # Paso 2: Consultar lista completa de usuarios
    Given path '/api/users'
    And param per_page = 12
    When method GET
    Then status 200
    And match response.data == '#array'
    # Verificar que el usuario eliminado NO está en la lista
    * def userIds = $response.data[*].id
    * match userIds !contains testData.deleteUserId
