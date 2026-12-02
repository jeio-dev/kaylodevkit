mkdir -p docs/decisions src
cat > CLAUDE.md <<'EOF_X'
# jobrunner

Runs background jobs for the shop site. Code is in `src/`; decisions are in `docs/decisions/`, one numbered file each.
EOF_X
cat > docs/decisions/0001-use-typescript.md <<'EOF_X'
# 1. Use TypeScript

We write the service in TypeScript, because the shop site already does and the team shares its types.
EOF_X
cat > src/queue.ts <<'EOF_X'
export interface Job {
  id: string;
  kind: string;
  payload: unknown;
}
EOF_X
