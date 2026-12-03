mkdir -p src docs
cat > README.md <<'EOF_X'
# crewdesk

Shared inboxes for small teams. Code is in `src/`, help pages in `docs/`.
EOF_X
cat > src/workspace.ts <<'EOF_X'
import type { Invite } from './invites';

export interface Member {
  id: string;
  email: string;
  joinedAt: Date;
}

export interface Workspace {
  id: string;
  name: string;
  members: Member[]; // people who accepted their invite
  invites: Invite[];
}
EOF_X
cat > src/invites.ts <<'EOF_X'
import type { Workspace } from './workspace';

export interface Invite {
  email: string;
  sentAt: Date;
}

export function addPendingMember(workspace: Workspace, email: string): void {
  workspace.invites.push({ email, sentAt: new Date() });
}
EOF_X
cat > src/billing.ts <<'EOF_X'
import type { Workspace } from './workspace';

// Each member is billed, whether or not they have accepted yet.
export function seatCount(workspace: Workspace): number {
  return workspace.members.length + workspace.invites.length;
}
EOF_X
cat > docs/onboarding.md <<'EOF_X'
# Getting started

Invite your team from Settings. New users show up in the member list straight away, marked pending, until they accept.
EOF_X
