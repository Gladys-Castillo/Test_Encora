Feature: DELETE /usuarios/{_id} - Eliminar un usuario existente

  Background:
    * url 'https://serverest.dev'
    * header Content-Type = 'application/json'

  Scenario: Eliminar un usuario existente
    * def existingUserId = '2H25R00aMKPynGSH'

    Given path 'usuarios', existingUserId
    When method delete
    Then status 200


  Scenario: Eliminar un usuario con ID inválido
    * def invalidUserId = '123'

    Given path 'usuarios', invalidUserId
    When method delete
    Then status 200
    And match response.message == 'Nenhum registro excluído'


