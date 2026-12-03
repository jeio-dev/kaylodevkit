mkdir -p docs src
cat > README.md <<'EOF_X'
# staywell

Holiday rentals. Rules agreed with support and finance are in `docs/`; code in `src/`.
EOF_X
cat > docs/booking-rules.md <<'EOF_X'
# Booking rules

Agreed with support and finance on 2026-10-14.

1. A guest may cancel a requested booking at no charge.
2. A guest who cancels a confirmed booking less than 48 hours before check-in is refunded half; earlier than that, in full.
3. If the host cancels a confirmed booking, the guest is refunded in full.
4. Payment is taken when the host confirms. If it fails, the booking stays requested and the guest is emailed.
5. Nobody can cancel a completed booking.
EOF_X
cat > src/bookings.ts <<'EOF_X'
import { emailGuest, hoursToCheckIn, refund, type Booking } from './support';

type State = 'requested' | 'confirmed' | 'cancelled' | 'completed';
type Event = 'guest_cancel' | 'host_cancel' | 'payment_failed';

export function next(booking: Booking, event: Event): State {
  switch (booking.state) {
    case 'requested':
      if (event === 'guest_cancel') return 'cancelled';
      if (event === 'host_cancel') return 'cancelled';
      if (event === 'payment_failed') {
        emailGuest(booking, 'payment-failed');
        return 'requested';
      }
      break;
    case 'confirmed':
      if (event === 'guest_cancel') {
        refund(booking, hoursToCheckIn(booking) < 48 ? 0.5 : 1);
        return 'cancelled';
      }
      if (event === 'host_cancel') {
        refund(booking, 0.9);
        return 'cancelled';
      }
      break;
    case 'completed':
      throw new Error('completed bookings cannot change');
  }
  throw new Error(`no rule for ${event} on a ${booking.state} booking`);
}
EOF_X
