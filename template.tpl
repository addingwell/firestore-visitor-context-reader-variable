___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "MACRO",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "Firestore Visitor Context Reader by Addingwell",
  "description": "Gives your tags the visitor\u0027s history stored by the Firestore Visitor Context Writer: ad clicks, consent, identity and landing page. Use it once per event in an Augment event transformation.",
  "containerContexts": [
    "SERVER"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "LABEL",
    "name": "readerIntro",
    "displayName": "Gives your tags everything known about the visitor of this event: ad clicks, consent, identity, landing page and campaign. Add it to an Augment event transformation as \u003cb\u003eaw_visitor_context\u003c/b\u003e. The visitor is found by email first, then by browser; a browser already linked to an email returns that person\u0027s full history across devices. It returns nothing when consent does not allow it or the visitor is unknown."
  },
  {
    "type": "TEXT",
    "name": "projectId",
    "displayName": "GCP project ID",
    "simpleValueType": true,
    "valueHint": "my-gcp-project",
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      }
    ],
    "help": "The Google Cloud project where the Writer tag stores visitors. Use the same value as in the Writer tag."
  },
  {
    "type": "TEXT",
    "name": "email",
    "displayName": "Email override",
    "simpleValueType": true,
    "valueHint": "e.g. {{Customer email}}",
    "help": "Optional. Use it when the email is not in the event\u0027s user data, for example a variable holding the customer\u0027s email. Plain or already hashed. Leave empty to use the email sent with the event, looked up in this order: \u003cb\u003euser_data.sha256_email_address\u003c/b\u003e, \u003cb\u003euser_data.email_address\u003c/b\u003e, \u003cb\u003euser_data.email\u003c/b\u003e."
  },
  {
    "type": "GROUP",
    "name": "readerConsentGroup",
    "displayName": "Consent",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "LABEL",
        "name": "readerConsentHelp",
        "displayName": "Consent comes from the event itself (for example an offline conversion), not from the browser. Analytics consent is needed to return anything. Without ads consent, ad clicks are left out. Without user data consent, the email, personal data and IP address are left out."
      },
      {
        "type": "SELECT",
        "name": "consentSource",
        "displayName": "Consent",
        "macrosInSelect": false,
        "simpleValueType": true,
        "defaultValue": "payload",
        "selectItems": [
          {
            "value": "payload",
            "displayValue": "Read the event\u0027s consent"
          },
          {
            "value": "custom",
            "displayValue": "Set consent for each category"
          }
        ],
        "help": "Read the event\u0027s consent: uses the \"consent\" object sent with the event, reading \u003cb\u003econsent.analytics_storage\u003c/b\u003e, \u003cb\u003econsent.ad_storage\u003c/b\u003e and \u003cb\u003econsent.ad_user_data\u003c/b\u003e, each granted or denied (CONSENT_GRANTED / CONSENT_DENIED also work). Set consent for each category: decide each one yourself, for example from a variable."
      },
      {
        "type": "SELECT",
        "name": "consentVisitData",
        "displayName": "Analytics (analytics_storage)",
        "macrosInSelect": true,
        "simpleValueType": true,
        "defaultValue": "denied",
        "selectItems": [
          {
            "value": "granted",
            "displayValue": "granted"
          },
          {
            "value": "denied",
            "displayValue": "denied"
          }
        ],
        "help": "Needed to return anything. Pick granted or denied, or a variable returning granted / denied (true / false and CONSENT_GRANTED / CONSENT_DENIED also work).",
        "enablingConditions": [
          {
            "paramName": "consentSource",
            "paramValue": "custom",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "SELECT",
        "name": "consentAdvertising",
        "displayName": "Advertising (ad_storage)",
        "macrosInSelect": true,
        "simpleValueType": true,
        "defaultValue": "denied",
        "selectItems": [
          {
            "value": "granted",
            "displayValue": "granted"
          },
          {
            "value": "denied",
            "displayValue": "denied"
          }
        ],
        "help": "Without it, ad clicks are left out. Pick granted or denied, or a variable.",
        "enablingConditions": [
          {
            "paramName": "consentSource",
            "paramValue": "custom",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "SELECT",
        "name": "consentUserData",
        "displayName": "User data (ad_user_data)",
        "macrosInSelect": true,
        "simpleValueType": true,
        "defaultValue": "denied",
        "selectItems": [
          {
            "value": "granted",
            "displayValue": "granted"
          },
          {
            "value": "denied",
            "displayValue": "denied"
          }
        ],
        "help": "Without it, the email, personal data and IP address are left out, and the visitor is found by browser only. Pick granted or denied, or a variable.",
        "enablingConditions": [
          {
            "paramName": "consentSource",
            "paramValue": "custom",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "SELECT",
        "name": "unknownConsent",
        "displayName": "When consent is missing",
        "macrosInSelect": false,
        "simpleValueType": true,
        "defaultValue": "denied",
        "selectItems": [
          {
            "value": "denied",
            "displayValue": "Treat as denied (recommended)"
          },
          {
            "value": "granted",
            "displayValue": "Treat as granted"
          }
        ],
        "help": "What to do when the event or the variable does not say whether the visitor agreed. Treat as denied returns nothing that needs that agreement."
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "readerLogsGroup",
    "displayName": "Logs Settings",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "SELECT",
        "name": "logType",
        "displayName": "Logs",
        "macrosInSelect": false,
        "simpleValueType": true,
        "defaultValue": "debug",
        "selectItems": [
          {
            "value": "no",
            "displayValue": "Do not log"
          },
          {
            "value": "debug",
            "displayValue": "Log to console during debug and preview"
          }
        ],
        "help": "Shows in the Preview console what the variable did and why: which visitor it found, or why it returned nothing. Never shown in production, and never contains an email."
      }
    ]
  }
]


___SANDBOXED_JS_FOR_SERVER___

// ---------------------------------------------------------------------------
// Shared sandboxed code. Concatenated in front of writer.js / reader.js by
// build/build.js, because sGTM templates cannot import modules.
// Sandbox rules respected here: no `new`, `typeof`, `delete`, `try`, `throw`,
// regex literals, template literals, spread or destructuring.
// ---------------------------------------------------------------------------
const JSON = require('JSON');
const Math = require('Math');
const Object = require('Object');
const Promise = require('Promise');
const getType = require('getType');
const makeString = require('makeString');
const makeNumber = require('makeNumber');
const makeInteger = require('makeInteger');
const sha256Sync = require('sha256Sync');
const parseUrl = require('parseUrl');
const getEventData = require('getEventData');
const getRequestQueryParameter = require('getRequestQueryParameter');
const getTimestampMillis = require('getTimestampMillis');
const sendHttpRequest = require('sendHttpRequest');
const getGoogleAuth = require('getGoogleAuth');
const encodeUriComponent = require('encodeUriComponent');

const DATASTORE_SCOPE = 'https://www.googleapis.com/auth/datastore';
const FIRESTORE_HOST = 'https://firestore.googleapis.com/v1/';
const SIGNALS = ['ad_storage', 'analytics_storage', 'ad_user_data', 'ad_personalization'];
const ALNUM = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
const DIGITS = '0123456789';
const HEX = '0123456789abcdefABCDEF';

// ---------- small helpers ----------

function isStr(v) { return getType(v) === 'string'; }
function isNum(v) { return getType(v) === 'number'; }
function isObj(v) { return getType(v) === 'object'; }
function isArr(v) { return getType(v) === 'array'; }
function isEmpty(v) { return v === undefined || v === null || v === ''; }

// true / "true" / 1 / "1" / "yes" (any case) → true; anything else, including empty → false.
function isTrue(v) {
  if (v === true || v === 1) return true;
  const s = trimStr(v).toLowerCase();
  return s === 'true' || s === '1' || s === 'yes';
}

// false / "false" / 0 / "0" / "no" (any case) → true; anything else, including empty → false.
function isFalse(v) {
  if (v === false || v === 0) return true;
  const s = trimStr(v).toLowerCase();
  return s === 'false' || s === '0' || s === 'no';
}

// Integer setting kept within [min, max]; empty or not a number gives the fallback.
function intInRange(v, min, max, fallback) {
  if (isEmpty(v)) return fallback;
  const n = makeInteger(v);
  if (n !== n) return fallback;
  return n < min ? min : (n > max ? max : n);
}

function onlyChars(s, allowed) {
  for (let i = 0; i < s.length; i++) {
    if (allowed.indexOf(s.charAt(i)) < 0) return false;
  }
  return true;
}

function clone(v) {
  if (v === undefined) return undefined;
  return JSON.parse(JSON.stringify(v));
}

function firstValue(v) {
  if (isArr(v)) return v.length ? v[0] : undefined;
  return v;
}

function trimStr(v) {
  if (isEmpty(v)) return '';
  return makeString(v).trim();
}

function validClickId(v) {
  if (!isStr(v)) return null;
  if (v.length < 10 || v.length > 256) return null;
  return onlyChars(v, ALNUM + '_-') ? v : null;
}

function validDigits(v, min, max) {
  if (!isStr(v)) return null;
  if (v.length < min || v.length > max) return null;
  return onlyChars(v, DIGITS) ? v : null;
}

// GA4 client IDs are `<digits>.<digits>`; server-managed ones (FPID) are base64 and
// contain `+`, `/` and `=`, e.g. `F992Ew...MUeS/MHo=.1780565293`.
function validClientId(v) {
  const s = trimStr(v);
  if (s.length < 1 || s.length > 100) return null;
  return onlyChars(s, ALNUM + '._-+/=') ? s : null;
}

// Client ID: the override field if set, else the `cid` query parameter of the incoming
// GA4 request (not event data client_id).
function requestClientId(override) {
  if (!isEmpty(override)) return validClientId(override);
  return validClientId(firstValue(getRequestQueryParameter('cid')));
}

// Firestore document IDs cannot contain `/`: map base64 to base64url (`+` -> `-`,
// `/` -> `_`, padding `=` removed). GA4 numeric IDs are unchanged.
function clientDocId(clientId) {
  return 'cid_' + clientId.split('+').join('-').split('/').join('_').split('=').join('');
}

function absoluteUrl(v) {
  if (!isStr(v) || v.length === 0) return null;
  const u = parseUrl(v);
  if (!u || !u.hostname) return null;
  if (u.protocol !== 'http:' && u.protocol !== 'https:') return null;
  return v;
}

// ---------- email ----------

// Returns the 64-char lowercase hex SHA-256 of the normalized email, or null.
function emailHash(raw, gmailNormalization) {
  let s = trimStr(raw);
  if (!s) return null;
  if (s.length === 64 && onlyChars(s, HEX)) return s.toLowerCase();
  s = s.toLowerCase();
  if (s.indexOf(' ') >= 0) return null;
  const at = s.indexOf('@');
  if (at < 1 || at !== s.lastIndexOf('@')) return null;
  let local = s.substring(0, at);
  const domain = s.substring(at + 1);
  const dot = domain.lastIndexOf('.');
  if (dot < 1 || dot === domain.length - 1) return null;
  if (gmailNormalization && (domain === 'gmail.com' || domain === 'googlemail.com')) {
    local = local.split('.').join('');
    if (!local) return null;
  }
  return sha256Sync(local + '@' + domain, {outputEncoding: 'hex'});
}

// ---------- consent ----------

function normConsentValue(v) {
  if (v === true) return 'granted';
  if (v === false) return 'denied';
  const s = trimStr(v).toLowerCase();
  // CONSENT_GRANTED / CONSENT_DENIED: the Data Manager API format, often reused in offline payloads.
  if (s === 'granted' || s === 'true' || s === '1' || s === 'yes' || s === 'consent_granted') return 'granted';
  if (s === 'denied' || s === 'false' || s === '0' || s === 'no' || s === 'consent_denied') return 'denied';
  return 'unknown';
}

const GCD_LETTERS = {t: 'granted', r: 'granted', n: 'granted', v: 'granted',
  p: 'denied', q: 'denied', m: 'denied', u: 'denied', l: 'unknown'};

function gcsValue(ch) {
  if (ch === '1') return 'granted';
  if (ch === '0') return 'denied';
  return 'unknown';
}

// cfg: {source: 'consent_mode' | 'custom', custom: {visit, ads, userData, personalization}}
// Returns {ad_storage, analytics_storage, ad_user_data, ad_personalization, source, gcs, gcd}.
function resolveConsent(cfg) {
  const out = {};
  if (cfg.source === 'custom') {
    out.analytics_storage = normConsentValue(cfg.custom.visit);
    out.ad_storage = normConsentValue(cfg.custom.ads);
    out.ad_user_data = normConsentValue(cfg.custom.userData);
    out.ad_personalization = normConsentValue(cfg.custom.personalization);
    out.source = 'custom';
    out.gcs = null;
    out.gcd = null;
    return out;
  }
  const gcs = getEventData('x-ga-gcs');
  const gcd = getEventData('x-ga-gcd');
  SIGNALS.forEach(function (s) { out[s] = 'unknown'; });
  if (isStr(gcd) && gcd.length >= 9) {
    const positions = [2, 4, 6, 8];
    for (let i = 0; i < 4; i++) {
      out[SIGNALS[i]] = GCD_LETTERS[gcd.charAt(positions[i])] || 'unknown';
    }
  } else if (isStr(gcs) && gcs.length >= 4 && gcs.substring(0, 2) === 'G1') {
    out.ad_storage = gcsValue(gcs.charAt(2));
    out.analytics_storage = gcsValue(gcs.charAt(3));
  }
  out.source = 'consent_mode';
  out.gcs = isStr(gcs) ? gcs : null;
  out.gcd = isStr(gcd) ? gcd : null;
  return out;
}

function consentAllows(consent, signal, unknownGranted) {
  const v = consent[signal];
  if (v === 'granted') return true;
  if (v === 'denied') return false;
  return !!unknownGranted;
}

function consentConfig(d) {
  return {
    source: d.consentSource === 'custom' ? 'custom' : 'consent_mode',
    custom: {
      visit: d.consentVisitData,
      ads: d.consentAdvertising,
      userData: d.consentUserData,
      personalization: d.consentPersonalization
    }
  };
}

// ---------- time ----------

function pad(n, width) {
  let s = makeString(n);
  while (s.length < width) s = '0' + s;
  return s;
}

// Epoch milliseconds -> RFC 3339 UTC text (the sandbox has no Date object).
function rfc3339(ms) {
  const totalSec = Math.floor(ms / 1000);
  let days = Math.floor(totalSec / 86400);
  const secOfDay = totalSec - days * 86400;
  // civil_from_days (Howard Hinnant)
  days = days + 719468;
  const era = Math.floor(days / 146097);
  const doe = days - era * 146097;
  const yoe = Math.floor((doe - Math.floor(doe / 1460) + Math.floor(doe / 36524) - Math.floor(doe / 146096)) / 365);
  let y = yoe + era * 400;
  const doy = doe - (365 * yoe + Math.floor(yoe / 4) - Math.floor(yoe / 100));
  const mp = Math.floor((5 * doy + 2) / 153);
  const d = doy - Math.floor((153 * mp + 2) / 5) + 1;
  const m = mp < 10 ? mp + 3 : mp - 9;
  if (m <= 2) y = y + 1;
  const hh = Math.floor(secOfDay / 3600);
  const mi = Math.floor((secOfDay - hh * 3600) / 60);
  const ss = secOfDay - hh * 3600 - mi * 60;
  return pad(y, 4) + '-' + pad(m, 2) + '-' + pad(d, 2) + 'T' + pad(hh, 2) + ':' + pad(mi, 2) + ':' + pad(ss, 2) + 'Z';
}

// ---------- Firestore value encoding ----------

function encodeValue(v) {
  if (v === null || v === undefined) return {nullValue: null};
  const t = getType(v);
  if (t === 'string') return {stringValue: v};
  if (t === 'boolean') return {booleanValue: v};
  if (t === 'number') {
    if (Math.floor(v) === v) return {integerValue: makeString(v)};
    return {doubleValue: v};
  }
  if (t === 'array') {
    if (v.length === 0) return {arrayValue: {}};
    return {arrayValue: {values: v.map(encodeValue)}};
  }
  if (t === 'object') {
    const keys = Object.keys(v);
    if (keys.length === 0) return {mapValue: {}};
    return {mapValue: {fields: encodeFields(v)}};
  }
  return {nullValue: null};
}

// Top-level `expire_at` is written as a timestampValue (TTL field).
function encodeFields(obj, topLevel) {
  const fields = {};
  Object.keys(obj).forEach(function (k) {
    if (obj[k] === undefined) return;
    if (topLevel && k === 'expire_at' && isStr(obj[k])) {
      fields[k] = {timestampValue: obj[k]};
    } else {
      fields[k] = encodeValue(obj[k]);
    }
  });
  return fields;
}

function decodeValue(v) {
  if (!isObj(v)) return null;
  if (v.stringValue !== undefined) return v.stringValue;
  if (v.integerValue !== undefined) return makeNumber(v.integerValue);
  if (v.doubleValue !== undefined) return makeNumber(v.doubleValue);
  if (v.booleanValue !== undefined) return v.booleanValue;
  if (v.timestampValue !== undefined) return v.timestampValue;
  if (v.mapValue !== undefined) return decodeFields(v.mapValue.fields || {});
  if (v.arrayValue !== undefined) return (v.arrayValue.values || []).map(decodeValue);
  if (v.referenceValue !== undefined) return v.referenceValue;
  return null;
}

function decodeFields(fields) {
  const out = {};
  if (!isObj(fields)) return out;
  Object.keys(fields).forEach(function (k) { out[k] = decodeValue(fields[k]); });
  return out;
}

// ---------- Firestore REST ----------

function fsDatabasePath(project, database) {
  return 'projects/' + encodeUriComponent(project) + '/databases/' + (database || '(default)');
}

function fsDocName(project, database, collection, id) {
  return fsDatabasePath(project, database) + '/documents/' + collection + '/' + encodeUriComponent(id);
}

let googleAuth;
function auth() {
  if (!googleAuth) googleAuth = getGoogleAuth({scopes: [DATASTORE_SCOPE]});
  return googleAuth;
}

// Resolves {status, body, ok} and never rejects; transport errors give status 0.
function fsRequest(method, url, body, timeout) {
  const options = {
    method: method,
    headers: {'Content-Type': 'application/json'},
    timeout: timeout,
    authorization: auth()
  };
  return sendHttpRequest(url, options, body === undefined ? undefined : JSON.stringify(body))
    .then(function (res) {
      const parsed = res && res.body ? JSON.parse(res.body) : undefined;
      return {status: res.statusCode, body: parsed, ok: res.statusCode >= 200 && res.statusCode < 300};
    }, function () {
      return {status: 0, body: undefined, ok: false};
    });
}

function fsErrorStatus(res) {
  if (res && isObj(res.body) && isObj(res.body.error)) return makeString(res.body.error.status);
  return '';
}

// ---------------------------------------------------------------------------
// Firestore Visitor Context Reader (variable). Appended after shared.js.
// Always resolves with a value (never rejects): a rejected async variable
// evaluates to `false` in sGTM, which downstream tags could send as a value.
// ---------------------------------------------------------------------------
const logToConsole = require('logToConsole');

const settings = {
  project: trimStr(data.projectId),
  database: '(default)',
  collection: 'aw_visitor_context',
  gmail: true, // Gmail normalization always on in both templates (decided 5 Nov 2026)
  // Consent comes from an object in event data (the offline payload), not from Consent Mode (decided 26 Nov 2026).
  // Consent: the event's `consent` object (default) or one setting per category (decided 26 Nov 2026).
  consentMode: data.consentSource === 'custom' ? 'custom' : 'payload',
  unknownGranted: data.unknownConsent === 'granted',
  timeout: 2000, // ms per Firestore read, fixed (decided 5 Nov 2026)
  debug: data.logType !== 'no' // Logs Settings; logToConsole only prints in debug / preview (logging permission)
};

// Status lines in the Preview console. Never a raw email: only document IDs (em_ = SHA-256).
function log(msg, obj) {
  if (settings.debug) logToConsole('[FS Visitor Reader] ' + msg, obj === undefined ? '' : JSON.stringify(obj));
}

// Always the full visitor document; undefined when consent blocks the lookup, nothing is found or Firestore fails
// (decided 26 Nov 2026: no output settings).
const defaultValue = undefined;

// Resolves a document's data, or null when missing. Errors resolve to {error: true}.
function readDoc(id) {
  const url = FIRESTORE_HOST + fsDocName(settings.project, settings.database, settings.collection, id);
  return fsRequest('GET', url, undefined, settings.timeout).then(function (res) {
    let doc;
    if (res.status === 404) doc = null;
    else if (res.ok && isObj(res.body)) doc = decodeFields(res.body.fields || {});
    else {
      log('Firestore read failed', {doc: id, status: res.status, error: fsErrorStatus(res) || null});
      return {error: true};
    }
    log(doc ? 'read: found' : 'read: not found', {doc: id, doc_type: doc ? (doc.doc_type || null) : null});
    return doc;
  });
}

function isErr(v) { return isObj(v) && v.error === true; }

// Resolves {doc, id, via} or null.
function byClientId(clientId) {
  const cidId = clientDocId(clientId);
  return readDoc(cidId).then(function (c) {
    if (isErr(c)) return c;
    if (!c) return null;
    // A client ID linked to an email always resolves to the email document (no setting, decided 26 Nov 2026).
    if (c.doc_type === 'alias' && isStr(c.alias_of)) {
      log('following alias', {from: cidId, to: c.alias_of});
      return readDoc(c.alias_of).then(function (t) {
        if (isErr(t)) return t;
        if (!t) return null;
        return {doc: t, id: c.alias_of, via: 'alias'};
      });
    }
    return {doc: c, id: cidId, via: 'client_id'};
  });
}

// Always email first, then client ID (no setting, decided 26 Nov 2026).
function lookup(clientId, hash) {
  if (!hash) return clientId ? byClientId(clientId) : Promise.create(function (resolve) { resolve(null); });
  const emId = 'em_' + hash;
  return readDoc(emId).then(function (e) {
    if (isErr(e)) return e;
    if (e) return {doc: e, id: emId, via: 'email'};
    if (clientId) {
      log('no email document, falling back to the client ID');
      return byClientId(clientId);
    }
    return null;
  });
}

function filtered(doc, adAllowed, userDataAllowed) {
  const out = {};
  Object.keys(doc).forEach(function (k) {
    // ad_click_history: no longer written, still hidden on documents of earlier versions
    if (!adAllowed && (k === 'ad_click' || k === 'ad_click_history')) return;
    out[k] = doc[k];
  });
  if (!userDataAllowed && isObj(out.ad_click)) {
    const ac = {};
    Object.keys(out.ad_click).forEach(function (slot) {
      const c = out.ad_click[slot];
      if (isObj(c) && isObj(c.landing_device)) {
        const copy = clone(c);
        copy.landing_device.ip_address = null;
        ac[slot] = copy;
      } else {
        ac[slot] = c;
      }
    });
    out.ad_click = ac;
  }
  if (!userDataAllowed && isObj(out.identity)) {
    const idCopy = {};
    Object.keys(out.identity).forEach(function (k) {
      if (k !== 'email_sha256' && k !== 'user_data' && k !== 'user_id') idCopy[k] = out.identity[k];
    });
    out.identity = idCopy;
  }
  return out;
}

// Meta accepts a click ID only up to 7 days after the click: an older ad_click.meta is not returned
// (decided 26 Nov 2026). Compared with the time the variable runs.
const META_CLICK_MAX_AGE_MS = 7 * 24 * 60 * 60 * 1000;

function shape(found, adAllowed, userDataAllowed) {
  const out = filtered(found.doc, adAllowed, userDataAllowed);
  if (isObj(out.ad_click) && isObj(out.ad_click.meta)) {
    const clickedAt = out.ad_click.meta.clicked_at;
    if (!isNum(clickedAt) || getTimestampMillis() - clickedAt > META_CLICK_MAX_AGE_MS) {
      log('Meta click older than 7 days, not returned', {clicked_at: isNum(clickedAt) ? clickedAt : null});
      const ac = clone(out.ad_click);
      ac.meta = null;
      out.ad_click = ac;
    }
  }
  out._doc_id = found.id;
  out._resolved_via = found.via;
  return out;
}

// The three signals the Reader uses. ad_personalization is not read: it gates nothing here.
function readerConsent() {
  if (settings.consentMode === 'custom') {
    return {from: 'settings', analytics_storage: normConsentValue(data.consentVisitData),
      ad_storage: normConsentValue(data.consentAdvertising), ad_user_data: normConsentValue(data.consentUserData)};
  }
  const obj = getEventData('consent');
  const has = isObj(obj);
  return {from: has ? 'event consent object' : 'event consent object (missing)',
    analytics_storage: has ? normConsentValue(obj.analytics_storage) : 'unknown',
    ad_storage: has ? normConsentValue(obj.ad_storage) : 'unknown',
    ad_user_data: has ? normConsentValue(obj.ad_user_data) : 'unknown'};
}

function run() {
  if (!settings.project) {
    log('no GCP project ID, returning undefined');
    return defaultValue;
  }
  let adAllowed = true;
  let userDataAllowed = true;
  // Consent is always checked (no setting, decided 26 Nov 2026).
  const consent = readerConsent();
  const signals = {from: consent.from, analytics_storage: consent.analytics_storage, ad_storage: consent.ad_storage,
    ad_user_data: consent.ad_user_data, unknown_as: settings.unknownGranted ? 'granted' : 'denied'};
  if (!consentAllows(consent, 'analytics_storage', settings.unknownGranted)) {
    log('Visit data consent (analytics_storage) not granted: no lookup, returning undefined', signals);
    return defaultValue;
  }
  adAllowed = consentAllows(consent, 'ad_storage', settings.unknownGranted);
  userDataAllowed = consentAllows(consent, 'ad_user_data', settings.unknownGranted);
  log('consent', signals);
  const clientId = requestClientId(); // always the cid parameter of the request
  let hash = null;
  if (userDataAllowed) {
    let rawEmail = data.email;
    if (isEmpty(rawEmail)) rawEmail = getEventData('user_data.sha256_email_address');
    if (isEmpty(rawEmail)) rawEmail = getEventData('user_data.email_address');
    if (isEmpty(rawEmail)) rawEmail = getEventData('user_data.email');
    hash = emailHash(firstValue(rawEmail), settings.gmail);
  }
  if (!clientId && !hash) {
    log('no client ID and no email, returning undefined');
    return defaultValue;
  }
  log('lookup: email first, then client ID', {email_doc: hash ? 'em_' + hash : null, client_doc: clientId ? clientDocId(clientId) : null});
  return lookup(clientId, hash).then(function (found) {
    if (isErr(found)) {
      log('lookup failed, returning undefined');
      return defaultValue;
    }
    if (!found) {
      log('visitor not found, returning undefined');
      return defaultValue;
    }
    const out = shape(found, adAllowed, userDataAllowed);
    log('resolved: full document', {doc: found.id, via: found.via,
      ad_click_removed: !adAllowed, user_data_removed: !userDataAllowed});
    return out;
  }, function () {
    log('unexpected error, returning undefined');
    return defaultValue;
  });
}

return run();


___SERVER_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "read_event_data",
        "versionId": "1"
      },
      "param": [
        {
          "key": "keyPatterns",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "consent"
              },
              {
                "type": 1,
                "string": "user_data.sha256_email_address"
              },
              {
                "type": 1,
                "string": "user_data.email_address"
              },
              {
                "type": 1,
                "string": "user_data.email"
              }
            ]
          }
        },
        {
          "key": "eventDataAccess",
          "value": {
            "type": 1,
            "string": "specific"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "read_request",
        "versionId": "1"
      },
      "param": [
        {
          "key": "queryParametersAllowed",
          "value": {
            "type": 8,
            "boolean": true
          }
        },
        {
          "key": "queryParameterAccess",
          "value": {
            "type": 1,
            "string": "specific"
          }
        },
        {
          "key": "requestAccess",
          "value": {
            "type": 1,
            "string": "specific"
          }
        },
        {
          "key": "queryParameterWhitelist",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "queryParameter"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "cid"
                  }
                ]
              }
            ]
          }
        },
        {
          "key": "headerAccess",
          "value": {
            "type": 1,
            "string": "any"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "send_http",
        "versionId": "1"
      },
      "param": [
        {
          "key": "allowedUrls",
          "value": {
            "type": 1,
            "string": "specific"
          }
        },
        {
          "key": "urls",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "https://firestore.googleapis.com/*"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "use_google_credentials",
        "versionId": "1"
      },
      "param": [
        {
          "key": "allowedScopes",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "https://www.googleapis.com/auth/datastore"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "logging",
        "versionId": "1"
      },
      "param": [
        {
          "key": "environments",
          "value": {
            "type": 1,
            "string": "debug"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]


___TESTS___

scenarios:
- name: analytics_storage denied returns undefined without any request
  code: |-
    eventData.consent = {ad_storage: 'granted', analytics_storage: 'denied', ad_user_data: 'granted', ad_personalization: 'granted'};
    const value = runCode(mockData);
    assertThat(value).isUndefined();
    assertApi('sendHttpRequest').wasNotCalled();
- name: No client ID and no email returns undefined
  code: |-
    query.cid = undefined;
    const value = runCode(mockData);
    assertThat(value).isUndefined();
    assertApi('sendHttpRequest').wasNotCalled();
- name: Client ID lookup reads the cid_ document
  code: |-
    let calledUrl;
    mock('sendHttpRequest', (url, options, body) => {
      calledUrl = url;
      return Promise.create((resolve) => {});
    });
    runCode(mockData);
    assertThat(calledUrl).isEqualTo('https://firestore.googleapis.com/v1/projects/my-project/databases/(default)/documents/aw_visitor_context/cid_123.456');
setup: |-
  const Promise = require('Promise');
  const mockData = {
    projectId: 'my-project',
    unknownConsent: 'granted'
  };
  const eventData = {
    consent: {ad_storage: 'granted', analytics_storage: 'granted', ad_user_data: 'granted', ad_personalization: 'granted'}
  };
  const query = {cid: '123.456'};
  mock('getEventData', (key) => eventData[key]);
  mock('getRequestQueryParameter', (name) => query[name]);
  mock('getGoogleAuth', (options) => ({}));
  mock('getTimestampMillis', () => 1791187920000);


___NOTES___

Generated by build/build.js from src/. Edit the sources, not this file.


