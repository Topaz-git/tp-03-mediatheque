POST {{base}}/api/reservations
{ "adherent": "A-0002", "document": "L-00001" }
HTTP 201
[Asserts]
jsonpath "$.adherent" == "A-0002"
jsonpath "$.document" == "L-00001"
jsonpath "$.statut" == "EN_ATTENTE"
[Captures]
numero_adherent: jsonpath "$.adherent"

POST {{base}}/api/reservations
{ "adherent": "A-0002", "document": "L-00001" }
HTTP 409
[Asserts]
jsonpath "$.erreur" exists

GET {{base}}/api/adherents/{{numero_adherent}}/reservations
HTTP 200
[Asserts]
jsonpath "$[0].document" == "L-00001"

POST {{base}}/api/reservations
{ "adherent": "A-0003", "document": "V-00001" }
HTTP 409
[Asserts]
jsonpath "$.erreur" exists

POST {{base}}/api/reservations
{ "adherent": "A-0003", "document": "X-99999" }
HTTP 404
[Asserts]
jsonpath "$.erreur" exists

GET {{base}}/api/adherents/X-99999/reservations
HTTP 404
[Asserts]
jsonpath "$.erreur" exists
