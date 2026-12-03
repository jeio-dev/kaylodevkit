mkdir -p src/billing
cat > README.md <<'EOF_X'
# notely

Note-taking app for individuals. One account, one person, one plan. Billing code is in `src/billing/`.
EOF_X
cat > src/billing/plan.py <<'EOF_X'
from dataclasses import dataclass


@dataclass
class Plan:
    account_id: str
    tier: str  # "free", "pro"
    renews_on: str
EOF_X
