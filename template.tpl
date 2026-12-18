___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "TAG",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "CookieGrid CMP",
  "categories": [
    "TAG_MANAGEMENT",
    "UTILITY"
  ],
  "brand": {
    "id": "brand_dummy",
    "displayName": "CookieGrid"
  },
  "description": "Cookie banner and Google Consent Mode v2 from CookieGrid: sets consent defaults by region, applies a returning visitor’s choice, loads the banner and updates consent on every choice.",
  "containerContexts": [
    "WEB"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "TEXT",
    "name": "siteKey",
    "displayName": "Site key",
    "simpleValueType": true,
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      },
      {
        "type": "REGEX",
        "args": [
          "^[a-z0-9]{8,32}$"
        ]
      }
    ],
    "help": "From your install script: https://cdn.cookiegrid.com/s/<b>SITEKEY</b>.js. In CookieGrid, open your website, then Overview, Install script.",
    "alwaysInSummary": true
  },
  {
    "type": "CHECKBOX",
    "name": "ageGate",
    "checkboxText": "This website uses the age gate",
    "simpleValueType": true,
    "defaultValue": false,
    "help": "Tick this when the age gate is on for this website in CookieGrid. Until a visitor says they are old enough, everything is denied, whatever the defaults below, and their saved choice waits for the banner. Where the gate does not ask, each page starts denied until the banner sends the choice. Untick it when the age gate is removed, also by a change of plan, or returning visitors stay denied until they choose again."
  },
  {
    "type": "GROUP",
    "name": "defaults",
    "displayName": "Before the visitor chooses",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "SELECT",
        "name": "defaultAnalytics",
        "displayName": "Analytics (analytics_storage)",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "denied",
            "displayValue": "Denied until the visitor allows it"
          },
          {
            "value": "granted",
            "displayValue": "Granted until the visitor refuses it"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "denied",
        "help": "Everywhere without a row below."
      },
      {
        "type": "SELECT",
        "name": "defaultAds",
        "displayName": "Advertising (ad_storage, ad_user_data, ad_personalization)",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "denied",
            "displayValue": "Denied until the visitor allows it"
          },
          {
            "value": "granted",
            "displayValue": "Granted until the visitor refuses it"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "denied",
        "help": "Everywhere without a row below."
      },
      {
        "type": "SELECT",
        "name": "defaultFunctional",
        "displayName": "Functional (functionality_storage, personalization_storage)",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "denied",
            "displayValue": "Denied until the visitor allows it"
          },
          {
            "value": "granted",
            "displayValue": "Granted until the visitor refuses it"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "denied",
        "help": "Everywhere without a row below."
      },
      {
        "type": "PARAM_TABLE",
        "name": "regions",
        "displayName": "By region",
        "paramTableColumns": [
          {
            "param": {
              "type": "TEXT",
              "name": "region",
              "displayName": "Regions (ISO 3166-2 codes, such as US or US-CA, comma separated)",
              "simpleValueType": true,
              "valueValidators": [
                {
                  "type": "NON_EMPTY"
                }
              ]
            },
            "isUnique": true
          },
          {
            "param": {
              "type": "SELECT",
              "name": "analytics",
              "displayName": "Analytics",
              "macrosInSelect": false,
              "selectItems": [
                {
                  "value": "denied",
                  "displayValue": "Denied"
                },
                {
                  "value": "granted",
                  "displayValue": "Granted"
                }
              ],
              "simpleValueType": true,
              "defaultValue": "denied"
            },
            "isUnique": false
          },
          {
            "param": {
              "type": "SELECT",
              "name": "ads",
              "displayName": "Advertising",
              "macrosInSelect": false,
              "selectItems": [
                {
                  "value": "denied",
                  "displayValue": "Denied"
                },
                {
                  "value": "granted",
                  "displayValue": "Granted"
                }
              ],
              "simpleValueType": true,
              "defaultValue": "denied"
            },
            "isUnique": false
          },
          {
            "param": {
              "type": "SELECT",
              "name": "functional",
              "displayName": "Functional",
              "macrosInSelect": false,
              "selectItems": [
                {
                  "value": "denied",
                  "displayValue": "Denied"
                },
                {
                  "value": "granted",
                  "displayValue": "Granted"
                }
              ],
              "simpleValueType": true,
              "defaultValue": "denied"
            },
            "isUnique": false
          }
        ],
        "help": "Keep these in line with the region rules in your CookieGrid settings. Security storage is always granted."
      },
      {
        "type": "TEXT",
        "name": "waitForUpdate",
        "displayName": "Wait for the banner (milliseconds)",
        "simpleValueType": true,
        "defaultValue": "500",
        "valueValidators": [
          {
            "type": "NON_NEGATIVE_NUMBER"
          }
        ],
        "help": "How long Google tags wait for a choice before they use the defaults."
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "advanced",
    "displayName": "Google settings",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "adsDataRedaction",
        "checkboxText": "Redact ads data while advertising is denied (ads_data_redaction)",
        "simpleValueType": true,
        "defaultValue": true
      },
      {
        "type": "CHECKBOX",
        "name": "urlPassthrough",
        "checkboxText": "Pass ad click information through URLs (url_passthrough)",
        "simpleValueType": true,
        "defaultValue": false
      }
    ]
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

// CookieGrid CMP. Fire this tag on Consent Initialization - All Pages.
const encodeUriComponent = require('encodeUriComponent');
const getCookieValues = require('getCookieValues');
const gtagSet = require('gtagSet');
const injectScript = require('injectScript');
const makeInteger = require('makeInteger');
const setDefaultConsentState = require('setDefaultConsentState');
const setInWindow = require('setInWindow');
const updateConsentState = require('updateConsentState');

const DEVELOPER_ID = '';
const CDN = 'https://cdn.cookiegrid.com';

// 1. Who sets consent: CookieGrid's developer ID, then the Google settings.
if (DEVELOPER_ID) gtagSet('developer_id.' + DEVELOPER_ID, true);
gtagSet({ ads_data_redaction: data.adsDataRedaction === true, url_passthrough: data.urlPassthrough === true });

function signals(analytics, ads, functional) {
  return {
    ad_storage: ads,
    ad_user_data: ads,
    ad_personalization: ads,
    analytics_storage: analytics,
    functionality_storage: functional,
    personalization_storage: functional,
    security_storage: 'granted'
  };
}
// With the age gate, nothing is granted before the visitor has passed it: the gate keeps the age they said they had
// reached in cg_age, and removes it if they say they are under age. The banner applies their choice once it lets them in.
const age = getCookieValues('cg_age');
const open = data.ageGate !== true || (!!age && age.length > 0 && makeInteger(age[0]) > 0);
const on = function (v) { return open && v === 'granted' ? 'granted' : 'denied'; };
const wait = makeInteger(data.waitForUpdate);

// 2. Defaults: each region row, then everywhere else.
const rows = data.regions || [];
for (let i = 0; i < rows.length; i++) {
  const row = rows[i];
  const regions = (row.region || '').split(',').map(function (r) { return r.trim(); }).filter(function (r) { return r.length > 0; });
  if (!regions.length) continue;
  const s = signals(on(row.analytics), on(row.ads), on(row.functional));
  s.region = regions;
  if (wait > 0) s.wait_for_update = wait;
  setDefaultConsentState(s);
}
const rest = signals(on(data.defaultAnalytics), on(data.defaultAds), on(data.defaultFunctional));
if (wait > 0) rest.wait_for_update = wait;
setDefaultConsentState(rest);

// 3. A returning visitor's choice, at once: "1.<id>.<rev>.<time>.<categories>.<region>.<action>[.<services off>]".
// Categories are bits: functional 1, analytics 2, marketing 4. A region's implied choice stays with the defaults.
// Services off are joined by "_"; a Google service turned off denies its signal even when its category is allowed.
const stored = getCookieValues('cg_consent');
if (open && stored && stored.length) {
  const p = stored[0].split('.');
  if ((p.length === 7 || p.length === 8) && p[0] === '1' && p[6] !== 'i') {
    const mask = makeInteger(p[4]);
    const off = p.length === 8 ? p[7].split('_') : [];
    const refused = function (ids) { return ids.filter(function (id) { return off.indexOf(id) >= 0; }).length > 0; };
    const has = function (bit, ids) { return (mask % (bit * 2)) >= bit && !refused(ids) ? 'granted' : 'denied'; };
    updateConsentState(signals(has(2, ["google-analytics","google-tag"]), has(4, ["google-ads","google-adsense","google-doubleclick"]), has(1, [])));
  }
}

// 4. The banner. It sends each choice as a consent update and leaves the defaults above alone.
setInWindow('cookiegridGtm', true, true);
injectScript(CDN + '/s/' + encodeUriComponent(data.siteKey) + '.js', data.gtmOnSuccess, data.gtmOnFailure, 'cookiegrid');



___WEB_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "access_consent",
        "versionId": "1"
      },
      "param": [
        {
          "key": "consentTypes",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_user_data"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_personalization"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "analytics_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "functionality_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "personalization_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "security_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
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
        "publicId": "write_data_layer",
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
                "string": "ads_data_redaction"
              },
              {
                "type": 1,
                "string": "url_passthrough"
              },
              {
                "type": 1,
                "string": "developer_id.*"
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
        "publicId": "get_cookies",
        "versionId": "1"
      },
      "param": [
        {
          "key": "cookieAccess",
          "value": {
            "type": 1,
            "string": "specific"
          }
        },
        {
          "key": "cookieNames",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "cg_consent"
              },
              {
                "type": 1,
                "string": "cg_age"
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
        "publicId": "access_globals",
        "versionId": "1"
      },
      "param": [
        {
          "key": "keys",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "cookiegridGtm"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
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
        "publicId": "inject_script",
        "versionId": "1"
      },
      "param": [
        {
          "key": "urls",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "https://cdn.cookiegrid.com/s/*"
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
    "isRequired": true
  }
]


___TESTS___

scenarios: []


___NOTES___

CookieGrid CMP template, version of 18 Dec 2026 (a saved choice with services turned off). https://cookiegrid.com/help/google-tag-manager-install/
