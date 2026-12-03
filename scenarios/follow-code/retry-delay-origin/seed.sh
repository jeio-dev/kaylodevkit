mkdir -p src/sync
cat > src/sync/retry.js <<'EOF_X'
const RETRY_DELAY_MS = 7000;

async function withRetry(call) {
  try {
    return await call();
  } catch (error) {
    await new Promise((resolve) => setTimeout(resolve, RETRY_DELAY_MS));
    return call();
  }
}

module.exports = { withRetry };
EOF_X
cat > history.txt <<'EOF_X'
commit 9f03b6e1aa
Author: Tom Reyes <tom@example.com>
Date:   Thu Jul 17 16:40:02 2026 +0200

    Raise retry delay to 7s: the CRM's lock on a record lasts 6s after a failed write

commit 4c1e9a7d2b
Author: Lena Brandt <lena@example.com>
Date:   Tue Jun 3 10:12:44 2026 +0200

    Retry once after a pause
EOF_X
