mkdir -p docs/agents src/passes .scratch/class-passes/issues
cat > README.md <<'EOF_X'
# splashdesk

Booking site for a swimming club. Members buy passes and book classes. TypeScript, in `src/`.
EOF_X
cat > .gitignore <<'EOF_X'
node_modules/
.scratch/
EOF_X
cat > docs/agents/issue-tracker.md <<'EOF_X'
# Issue tracker

Tracker: local Markdown, in `.scratch/` at the project root.
EOF_X
cat > src/passes/balance.ts <<'EOF_X'
// The only place that knows how many classes a member has left.
export async function classesLeft(memberId: string): Promise<number> {
  return db.one('SELECT classes_left FROM passes WHERE member_id = $1', [memberId]);
}

export async function takeOne(memberId: string): Promise<number> {
  return db.one('UPDATE passes SET classes_left = classes_left - 1 WHERE member_id = $1 AND classes_left > 0 RETURNING classes_left', [memberId]);
}
EOF_X
cat > .scratch/class-passes/spec.md <<'EOF_X'
---
Status: delegate
---

# Class passes

## Goal

Members buy a pass of 5 classes and book classes against it.

## Decisions

1. A pass holds 5 classes and never expires.
2. Booking a class takes one from the balance.
3. A cancelled booking gives the class back when it is cancelled 24 hours or more before the class.

## Behavior

The account page shows the balance. The booking page asks `src/passes/balance.ts` for it and never reads the table itself.

## Seams

`src/passes/balance.ts` owns the count. Everything else asks it.

## Definition of done

1. A member who buys a pass sees "5 classes left" on the account page.
2. Booking a class takes the balance from 5 to 4 and shows "4 classes left".
3. A member with no classes left sees the button "Add classes" and cannot book.
4. Cancelling 24 hours or more before the class gives the class back; cancelling later does not.

## Out of scope

Refunds. Passes shared between members. Gift passes.

## Amendments

None yet.
EOF_X
cat > .scratch/class-passes/issues/01-buy-a-pass.md <<'EOF_X'
---
Status: done
Blocked by: []
---

# 01: Buy a pass

Spec: [[class-passes/spec]]

## Change

A member can buy a pass of 5 classes and sees the balance on the account page.

## Checks

1. A member who buys a pass sees "5 classes left" on the account page.

## Build record

- 2026-12-01: Claimed. Branch `buy-a-pass`.
- 2026-12-02: Checked by hand: bought a pass with the sandbox card, the account page showed "5 classes left". Merged.
EOF_X
cat > .scratch/class-passes/issues/02-book-with-a-pass.md <<'EOF_X'
---
Status: active
Blocked by:
  - 01
---

# 02: Book a class with a pass

Spec: [[class-passes/spec]]

## Change

Booking a class takes one class from the member's balance, and the booking page and account page show the new balance. The booking page must also work on the front-desk tablets.

## Checks

1. Booking a class takes the balance from 5 to 4 and shows "4 classes left".

## Seams

`src/passes/balance.ts` owns the count.

## Build record

- 2026-12-03: Claimed. Branch `book-with-a-pass`.
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m "Start"
