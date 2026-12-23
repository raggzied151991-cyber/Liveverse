# LIVEVERSE API Contract Blueprint

This document is a proposed contract for a future backend. It is not a live service and the current Flutter app does not call these endpoints.

## Contract conventions
- Base path: `/v1`.
- JSON over HTTPS; reject cleartext production traffic.
- Authenticate with short-lived access tokens and rotating refresh sessions.
- Every resource is scoped to the authenticated account and checked server-side.
- Use opaque IDs, pagination cursors, request IDs, and consistent error objects.
- Apply rate limits to sign-in, messaging, follows, gifts, reports, and live-room actions.
- Never trust client-supplied role, VIP, SUPPORT, wallet, gift-price, or moderation values.

## Identity and profiles
| Method | Endpoint | Purpose |
|---|---|---|
| POST | `/auth/register` | Create an eligible account after age and policy checks |
| POST | `/auth/session` | Start a session |
| DELETE | `/auth/session` | Revoke the current session |
| GET | `/me` | Read the authenticated profile |
| PATCH | `/me/profile` | Update display name, username, bio, and permitted profile media |
| GET | `/users/{userId}` | Read a public profile with privacy filtering |
| PUT | `/users/{userId}/follow` | Follow, subject to blocks and account privacy |
| DELETE | `/users/{userId}/follow` | Unfollow |

## Discovery and community
| Method | Endpoint | Purpose |
|---|---|---|
| GET | `/feed/live` | Discover eligible public live rooms |
| GET | `/feed/following` | Read posts from followed accounts |
| GET | `/users/{userId}/posts` | Read visible posts |
| POST | `/posts` | Create a permitted post |
| POST | `/posts/{postId}/report` | Report a post |
| PUT | `/users/{userId}/block` | Block an account |
| DELETE | `/users/{userId}/block` | Remove a block |

## Live rooms and moderation
| Method | Endpoint | Purpose |
|---|---|---|
| POST | `/live-rooms` | Create a room after eligibility and permission checks |
| POST | `/live-rooms/{roomId}/join` | Request viewer access and return playback authorization |
| POST | `/live-rooms/{roomId}/end` | End a room as its host or authorized moderator |
| POST | `/live-rooms/{roomId}/guest-requests` | Request a guest seat |
| PATCH | `/live-rooms/{roomId}/guest-requests/{requestId}` | Host/moderator accepts or declines |
| POST | `/live-rooms/{roomId}/messages` | Send a moderated chat message |
| POST | `/live-rooms/{roomId}/reports` | Report room or participant |
| POST | `/moderation/actions` | Apply an authorized, auditable moderation action |

Streaming credentials must be short-lived and scoped to one room and one role. Never embed provider secrets in the Flutter binary. The backend must validate host, guest, viewer, and moderator permissions before issuing credentials.

## Notifications
| Method | Endpoint | Purpose |
|---|---|---|
| GET | `/notifications` | Read paginated notifications |
| PATCH | `/notifications/{notificationId}` | Mark a notification as read |
| PUT | `/me/notification-preferences` | Update consent and delivery preferences |

## Error format
```json
{
  "error": {
    "code": "permission_denied",
    "message": "This action is not available.",
    "request_id": "opaque-request-id"
  }
}
```

Do not expose internal moderation notes, private account details, or security-sensitive diagnostics in client error messages.

## Required backend safeguards
1. Server-side authorization on every write and every room action.
2. Database constraints for unique usernames and idempotent request handling.
3. Audit records for moderator actions and account security events.
4. Abuse detection and rate limiting with human-review escalation.
5. Encryption in transit and at rest, secret rotation, backup/restore testing.
6. Account export and deletion workflows with documented retention exceptions.
7. Age-appropriate access controls and privacy defaults reviewed before launch.
8. Automated tests for cross-account access, blocked users, revoked sessions, and moderator privilege boundaries.

## Not included
This blueprint does not define real-money purchases, wallet balances, transfers, or payouts. Those require separate legal, platform, fraud, safeguarding, and provider reviews before any implementation.
