# Firestore - Structure MVP Akwaba Trust & Explore

## Collections principales

### `Sites`
Documents de sites culturels.
- `name` (string)
- `city` (string)
- `location` (GeoPoint)
- `tags` (array<string>)
- `storyWeight` (number)
- `spiritualWeight` (number)
- `artisanatWeight` (number)
- `natureWeight` (number)
- `popularity` (number)

### `Artisans`
Informations des artisans et chefs de village.
- `name` (string)
- `village` (string)
- `specialty` (string)
- `bio` (string)
- `audioUrl` (string)
- `verified` (bool)

### `Billets`
Billets QR générés.
- `ticketId` (string)
- `userId` (string)
- `siteId` (string)
- `visitDate` (timestamp)
- `qrHash` (string)
- `status` (string: `issued`, `used`, `revoked`)
- `txId` (string)

### `Certificates`
Certificats d'authenticité d'objets.
- `objectName` (string)
- `artisanId` (string)
- `imageUrl` (string)
- `hash` (string)
- `status` (string)
- `txId` (string)
- `createdAt` (timestamp)

## Exemple document `Billets/{ticketId}`
```json
{
  "ticketId": "170000001",
  "userId": "visitor_demo_01",
  "siteId": "grand_bassam",
  "visitDate": "2026-03-03T10:00:00Z",
  "qrHash": "a1b2c3...",
  "status": "issued",
  "txId": "ATE-ABC123"
}
```
