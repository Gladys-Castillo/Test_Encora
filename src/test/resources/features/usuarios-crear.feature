Feature: POST /usuarios - Crear usuario

  Background:
    * url 'https://serverest.dev'
    * def data = read('classpath:helpers/data.js')()
    * def usuario = data.getUsuario('qaGladys')
    * header Content-Type = 'application/json'

  Scenario: Crear un usuario válido
    Given path 'usuarios'
    And request usuario
    When method post
    Then status 201
    And match response contains { message: '#string', _id: '#string' }
    * def createdId = response._id

  Scenario: Crear un usuario sin email
    * def data = read('classpath:helpers/data.js')()
    * def usuarioSinEmail = data.getUsuarioSemEmail('qaGladys')
    Given path 'usuarios'
    And request usuarioSinEmail
    When method post
    Then status 400
