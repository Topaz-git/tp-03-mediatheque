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

- Le contrôle 10098 (configuration CORS) passe après restriction de l'en-tête :
  le contrat indique que seul le portail de la ville appelle l'API depuis un
  navigateur, donc l'origine est `https://portail.ville-les-tilleuls.example`
  plutôt que `*`.
- Les en-têtes `Server` et `X-Powered-By` révélaient la version de l'application et
  de Java ; ils ont été retirés. ZAP confirme que les règles 10036 et 10037 passent.
- L'alerte 10020 (anti-clickjacking) est traitée avec `X-Frame-Options: DENY` et
  `frame-ancestors 'none'`.
- L'alerte 10021 (MIME sniffing) est traitée avec `X-Content-Type-Options: nosniff`.
- L'alerte 10038 (CSP absente) est traitée avec une politique restrictive :
  `default-src 'self'; frame-ancestors 'none'`.
- L'alerte 10049 (contenu stockable) est traitée avec `Cache-Control: no-store`,
  également sur les réponses d'erreur.
- L'alerte 10063 (Permissions Policy absente) est traitée en désactivant la
  caméra, le microphone et la géolocalisation, inutiles à l'API.
- L'alerte 90004 (COEP absent) est traitée avec
  `Cross-Origin-Embedder-Policy: require-corp`.
- Ces six alertes ont été corrigées dans le code ; elles ne sont pas ignorées dans
  `.zap/rules.tsv`. Le scan doit être relancé sur GitHub pour confirmer les
  corrections.
