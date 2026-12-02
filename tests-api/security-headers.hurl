GET {{base}}/
HTTP 200
[Asserts]
header "X-Frame-Options" == "DENY"
header "X-Content-Type-Options" == "nosniff"
header "Content-Security-Policy" contains "base-uri 'none'"
header "Content-Security-Policy" contains "object-src 'none'"
header "Content-Security-Policy" contains "frame-ancestors 'none'"
header "Cache-Control" contains "no-store"
header "Permissions-Policy" contains "camera=()"
header "Cross-Origin-Embedder-Policy" == "require-corp"
header "Cross-Origin-Opener-Policy" == "same-origin"
