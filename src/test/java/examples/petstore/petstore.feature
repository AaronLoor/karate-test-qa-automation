Feature: PetStore API Tests
  As a QA Engineer
  I want to verify the PetStore API functionality
  So that I can ensure pets can be managed correctly

  Background:
    * url baseUrl
    * def randomId = Math.floor(Math.random() * 100000)
    * def petName = 'Doggie_' + randomId
    * def petPayload =
    """
    {
      "id": #(randomId),
      "category": {
        "id": 1,
        "name": "Dogs"
      },
      "name": "#(petName)",
      "photoUrls": [
        "string"
      ],
      "tags": [
        {
          "id": 0,
          "name": "string"
        }
      ],
      "status": "available"
    }
    """

  Scenario: Full lifecycle of a pet (Create, Get, Update, Search)
    # 1. Añadir una mascota a la tienda
    Given path 'pet'
    And request petPayload
    When method post
    Then status 200
    And match response.name == petName
    And match response.id == randomId
    * print 'Pet created with ID:', randomId

    # 2. Consultar la mascota ingresada previamente (Búsqueda por ID)
    Given path 'pet', randomId
    When method get
    Then status 200
    And match response.id == randomId
    And match response.name == petName
    * print 'Pet retrieved successfully'

    # 3. Actualizar el nombre de la mascota y el estatus de la mascota a “sold”
    * def updatedName = petName + '_Sold'
    * set petPayload.name = updatedName
    * set petPayload.status = 'sold'
    
    Given path 'pet'
    And request petPayload
    When method put
    Then status 200
    And match response.name == updatedName
    And match response.status == 'sold'
    * print 'Pet updated to status: sold'

    # 4. Consultar la mascota modificada por estatus (Búsqueda por estatus)
    # Note: The API returns a list, so we need to find our pet in the list
    Given path 'pet', 'findByStatus'
    And param status = 'sold'
    When method get
    Then status 200
    And match response contains deep { id: #(randomId), status: 'sold' }
    * print 'Verified pet is in the sold list'
