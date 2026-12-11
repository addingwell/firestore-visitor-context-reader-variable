# Firestore Visitor Context Reader by Addingwell

A Google Tag Manager **Server-Side** variable template that returns everything known about the visitor of the current event: ad clicks with their session attributes and landing device, consent, identity, landing page and UTMs. The data is stored by the [Firestore Visitor Context Writer](https://github.com/addingwell/firestore-visitor-context-writer-tag) tag.

Use it to enrich events that do not come from the browser, such as offline conversions or CRM events, with the visitor's ad click history. Tags such as [Data Manager API Conversions](https://github.com/addingwell/data-manager-api-conversions-tag) read it from event data `aw_visitor_context`.

![Overview: a conversion event, online or offline, reaches the Firestore Visitor Context Reader variable in an Augment event transformation; it reads the visitor's document from Firestore (email first, then browser), filters it by consent and adds it to the event as aw_visitor_context for downstream tags](./overview.svg)

## Features

- **Lookup by email, then by browser**: the `em_` document of the event's email (SHA-256) first, then the `cid_` document of the GA4 client ID. A browser linked to an email returns that person's full history across devices.
- **Consent from the event**: reads the event's `consent` object, or one setting per category. Whatever consent does not allow is left out.
- **Meta click window**: a Meta click older than 7 days is not returned, as Meta accepts click IDs only up to 7 days after the click. The Google Ads click has no such limit.
- **Read only**: the variable never changes the stored document.
- **Never fails a tag**: when consent blocks the lookup, the visitor is unknown or Firestore fails, it returns `undefined`.
- **Status logs** in the Preview console, never in production and never with a raw email.

## Prerequisites

- The [Firestore Visitor Context Writer](https://github.com/addingwell/firestore-visitor-context-writer-tag) tag set up in the same container, with its Firestore database.
- The sGTM service account needs the **Cloud Datastore User** role (or at least read access) on the Firestore project.

## Configuration

| Field | Description |
| --- | --- |
| GCP project ID | The Google Cloud project where the Writer stores visitors. Use the same value as in the Writer tag. |
| Email override | Optional. A plain or hashed email, for example a variable. Otherwise the email is read from event data: `user_data.sha256_email_address`, `user_data.email_address`, `user_data.email`. |
| Consent | *Read the event's consent* (default) or *Set consent for each category*. |
| Analytics / Advertising / User data | With *Set consent for each category*: granted, denied, or a variable. Default denied. |
| When consent is missing | *Treat as denied* (recommended, default) or *Treat as granted*. |
| Logs | Log to the console during debug and preview (default), or not at all. |

### Consent

With *Read the event's consent*, the variable reads the `consent` object sent with the event:

```json
"consent": {
  "analytics_storage": "granted",
  "ad_storage": "granted",
  "ad_user_data": "granted"
}
```

Values are `granted` / `denied` in any case; `true` / `false`, `1` / `0`, `yes` / `no` and `CONSENT_GRANTED` / `CONSENT_DENIED` also work. A missing object, key or value follows *When consent is missing*.

| Signal | Without it |
| --- | --- |
| `analytics_storage` | Nothing is returned and Firestore is not read. |
| `ad_storage` | `ad_click` is left out. |
| `ad_user_data` | The email is not used for the lookup (browser only), and `identity.email_sha256`, `identity.user_data`, `identity.user_id` and the landing IP addresses are left out. |

## Setup

1. Import `template.tpl` (**Templates → Variable templates → New → ⋮ → Import**), open it and run its tests in the **Tests** tab.
2. Create a variable from the template and set the GCP project ID.
3. Create an **Augment event** transformation with the parameter `aw_visitor_context` = this variable. Apply it to the tags that need it, never to the Writer tag.
4. Downstream tags read `aw_visitor_context` from event data.

Each run reads Firestore (one to three requests). If your container evaluates the transformation once per affected tag, limit it to the tags that need it.

## Output

The full visitor document, filtered by consent, with two extra fields:

- `_doc_id`: the document that was read (`em_…` or `cid_…`);
- `_resolved_via`: `email`, `client_id`, or `alias` (a browser linked to an email).

Example (shortened):

```json
{
  "doc_type": "visitor",
  "identity": {
    "type": "email",
    "email_sha256": "86e0b9e5…",
    "client_ids": ["1234567890.1791187920", "9876543210.1792080900"],
    "user_data": {"sha256_email_address": "86e0b9e5…", "hashed": true}
  },
  "landing": {"url": "https://example.com/offer?gclid=…", "referrer": "https://www.google.com/"},
  "utm": {"source": "google", "medium": "cpc", "campaign": "pmax_ios"},
  "ad_click": {
    "google_ads": {
      "gclid": null,
      "gbraid": "0AAAAAoMobileBBB222",
      "clicked_at": 1792080900000,
      "session_attributes": {"gad_source": "1", "gad_campaignid": "21987654321"},
      "landing_device": {"ip_address": null, "user_agent": "Mozilla/5.0 …"}
    },
    "meta": null
  },
  "_doc_id": "em_86e0b9e5…",
  "_resolved_via": "alias"
}
```

## Documentation

Full setup guide: [English](https://docs.addingwell.com/en/firestore-visitor-context) · [Français](https://docs.addingwell.com/fr/firestore-visitor-context).

## Support

Open an [issue](../../issues) or contact [support@addingwell.com](mailto:support@addingwell.com).

## Open Source

The Firestore Visitor Context Reader is developed and maintained by [Addingwell](https://www.addingwell.com) under the Apache 2.0 license.
