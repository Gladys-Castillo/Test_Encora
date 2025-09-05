Feature: PUT /usuarios/{_id} - Actualizar email y password de un usuario existente

  Background:
    * url 'https://serverest.dev'
    * header Content-Type = 'application/json'

  Scenario: Actualizar email y password de un usuario existente
    * def existingUserId = '1d2Yntb02GKzr1f3'

    * def payload =
    """
    {
      "nome": "pp",
      "email": "encoraprueba@example.com",
      "password": "321",
      "administrador": "true"
    }.
    """
    Given path 'usuarios', existingUserId
    And request payload
    When method put
    Then status 200
    And match response.message == 'Registro alterado com sucesso'

    Given path 'usuarios', existingUserId
    When method get
    Then status 200
    And match response.email == payload.email


  Scenario: Actualizar un usuario existente con un email inválido
    * def existingUserId = '27dgATVYDUVSi3hZ'

    * def payload =
    """
    {
      "nome": "Joel Kassulke",
      "email": "correo-invalido",
      "password": "huzmi0orvy1f",
      "administrador": "true"
    }
    """

    Given path 'usuarios', existingUserId
    And request payload
    When method put
    Then status 400
    And match response.email == 'email deve ser um email válido'