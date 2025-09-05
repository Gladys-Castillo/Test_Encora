Feature: GET /usuarios/{_id} - Buscar usuario por ID

  Background:
    * url 'https://serverest.dev'
    * header Content-Type = 'application/json'

  Scenario: Buscar un usuario existente por ID
    * def usuarioId = '0uxuPY0cbmQhpEz1'

    Given path 'usuarios', usuarioId
    When method get
    Then status 200
    And match response._id == usuarioId

  Scenario: Buscar un usuario que no existe
    * def usuarioId = '0uxuPY0cbmQhp000'

    Given path 'usuarios', usuarioId
    When method get
    Then status 400
    And match response.message == 'Usuário não encontrado'