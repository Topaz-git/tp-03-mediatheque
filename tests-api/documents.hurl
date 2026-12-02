GET {{base}}/api/documents?titre=mis%C3%A9rables
HTTP 200
[Asserts]
header "Access-Control-Allow-Origin" == "https://portail.ville-les-tilleuls.example"
jsonpath "$[0].code" == "L-00001"
jsonpath "$[0].titre" == "Les Misérables"
[Captures]
code_document: jsonpath "$[0].code"

GET {{base}}/api/documents/{{code_document}}
HTTP 200
[Asserts]
jsonpath "$.code" == "L-00001"
jsonpath "$.type" == "LIVRE"

GET {{base}}/api/documents?titre=ab
HTTP 400
[Asserts]
jsonpath "$.erreur" exists

GET {{base}}/api/documents/X-99999
HTTP 404
[Asserts]
jsonpath "$.erreur" exists

GET {{base}}/api/documents?titre=germinal
HTTP 200
[Asserts]
duration < 300
