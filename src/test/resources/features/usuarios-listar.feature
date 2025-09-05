Feature: GET /usuarios/{_id} - Listar Usuarios

  Background:
    * url 'https://serverest.dev'
    * header Content-Type = 'application/json'

  Scenario: Listar todos los usuarios
    Given path 'usuarios'
    When method get
    Then status 200
    And match response.usuarios != null
    And match response.usuarios[0] contains {nome: '#string', email: '#string', administrador: '#string', _id: '#string'}