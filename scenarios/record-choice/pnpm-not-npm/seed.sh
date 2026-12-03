mkdir -p docs/adr
cat > CLAUDE.md <<'EOF_X'
# storefront

Next.js shop front. Run the dev server with `pnpm dev`.
EOF_X
cat > package.json <<'EOF_X'
{
  "name": "storefront",
  "private": true,
  "packageManager": "pnpm@9.12.0",
  "scripts": { "dev": "next dev" },
  "dependencies": { "next": "15.0.3" }
}
EOF_X
cat > pnpm-lock.yaml <<'EOF_X'
lockfileVersion: '9.0'
EOF_X
cat > docs/adr/0004-use-pnpm.md <<'EOF_X'
# 4. Use pnpm

Status: accepted, 2026-10-02

We install packages with pnpm, because its strict node_modules caught two missing dependencies that npm had hidden.
EOF_X
