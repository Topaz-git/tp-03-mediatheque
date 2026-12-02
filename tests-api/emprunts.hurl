POST {{base}}/api/emprunts
{ "adherent": "A-0002", "document": "L-00002" }
HTTP 201
[Asserts]
jsonpath "$.adherent" == "A-0002"
jsonpath "$.document" == "L-00002"
jsonpath "$.dateEmprunt" exists
jsonpath "$.dateRetourPrevue" exists

POST {{base}}/api/emprunts
{ "adherent": "A-0002" }
HTTP 400
[Asserts]
jsonpath "$.erreur" exists

POST {{base}}/api/emprunts
{ "adherent": "A-0003", "document": "X-99999" }
HTTP 404
[Asserts]
jsonpath "$.erreur" exists

POST {{base}}/api/emprunts
{ "adherent": "A-0002", "document": "L-00002" }
HTTP 409
[Asserts]
jsonpath "$.erreur" exists
