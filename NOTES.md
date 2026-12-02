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
- L'alerte 10038 (CSP absente) est traitée avec une politique restrictive.
- L'alerte 10049-1 (`Non-Storable Content`) est informative et résulte de
  `Cache-Control: no-store`, conservé pour empêcher le stockage des réponses API
  et des réponses d'erreur. Elle est ignorée avec justification dans
  `.zap/rules.tsv`; le test Hurl vérifie que `no-store` reste présent.
- L'alerte 10063 (Permissions Policy absente) est traitée en désactivant la
  caméra, le microphone et la géolocalisation, inutiles à l'API.
- Le contrôle 90004-2 (COEP) passe avec `Cross-Origin-Embedder-Policy: require-corp`.
  Le nouvel avertissement 90004-3 (COOP absent) est traité avec
  `Cross-Origin-Opener-Policy: same-origin`.
- L'avertissement 10055-13 (directive CSP sans fallback) est traité en définissant
  explicitement `base-uri`, `object-src`, `frame-ancestors` et `form-action`.
- Les alertes corrigées ne sont pas ignorées. Le scan doit être relancé sur GitHub
  pour confirmer les corrections.
