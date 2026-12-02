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
