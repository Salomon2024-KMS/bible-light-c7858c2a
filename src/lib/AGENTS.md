# Live audience

- Audience uses authenticated per-page server leases, deduplicated per user, expiring after 30 seconds; this counts connections rather than historic invitations.
- Keep approved memberships separate from presence and return zero off-air; this preserves regie access without implying absent viewers are online.