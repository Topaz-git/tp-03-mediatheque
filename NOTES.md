# MED-302 - Écarts API / contrat

- `POST /api/reservations` renvoyait `200` lorsqu'une réservation était refusée,
  alors que le contrat prévoit `409 Conflict`. Le statut de réponse a été corrigé
  dans `ServeurApi`.
