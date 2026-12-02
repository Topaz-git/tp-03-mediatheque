# MED-302 - Écarts API / contrat

- `POST /api/reservations` renvoyait `200` lorsqu'une réservation était refusée,
  alors que le contrat prévoit `409 Conflict`. Le statut de réponse a été corrigé
  dans `ServeurApi`.

## MED-304 - Performances de recherche

| État | Usagers | P95 (ms) | Débit (req/s) | Erreurs |
|---|---:|---:|---:|---:|
| Avant correction | 1 | 151.35 | 8.38 | 0/50 |
| Avant correction | 20 | 4960.60 | 7.59 | 0/1000 |
| Après correction | 1 | 13.90 | 85.62 | 0/50 |
| Après correction | 20 | 137.00 | 216.68 | 0/1000 |

## MED-305 - Scan de sécurité

- L'en-tête CORS autorisait toutes les origines (`*`). Le contrat indique que seul
  le portail de la ville appelle l'API depuis un navigateur : l'origine a été
  restreinte à `https://portail.ville-les-tilleuls.example`.
- Les en-têtes `Server` et `X-Powered-By` révélaient la version de l'application et
  de Java sans être requis par le contrat ; ils ont été retirés.
- Le scan ZAP n'a pas encore été exécuté sur GitHub Actions. Aucun résultat n'est
  donc inventorié ici ; les alertes du premier rapport devront être traitées avant
  que le job soit vert.
