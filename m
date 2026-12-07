Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.29])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13307.1796638927899349126
 for <docs@lists.yoctoproject.org>;
 Mon, 07 Dec 2026 02:22:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ericsson.com header.s=selector2 header.b=J/T4iMSI;
 spf=pass (domain: ericsson.com, ip: 52.101.72.29, mailfrom: daniel.turull@ericsson.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r3GW6/nHwiULcFkdsJ7HIut+qFfTbEpLl/iox0NsOU8D4fmgYm4EveAFOphQEySHlj9tp36BA3kZN3StPc8CFWz1nL9fS0X80oEC2W9EVn7ejP6Zq7qYfPdWs16ugjOJvXBVYIFJiHzOeTQ+AwORU5gJikBedEOYKqjZLpxxPgzYY/kIILxkAY3KFqMbtvJmhkNrCr4r9jXZQKFYPsYo4kvTGcrNZiego8QZh9jLAdn6kyEs/yC7zX2+AULJpnfn9YnhX/D0Zr1ut5S3hjNfvFaIF8Jcq1pQuwzdvu7iNAREmyZW1uXb5Sn+19JMWGwxd3vwvRXmyBZo7Yp1Dhe+DQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bcAbq9ajGWgbauvkxXp4+W19dsTtNaCTaAqmTROROCI=;
 b=hg1CLnq8SJaqELhcuI/T0ZqWTO+14Fr6sDNbSC3m3XOBoLWOlF80Okkgb7DkknaX0xPSdX8FHIMkwTw2ZZCvdLrSNynDqlx3SzuFtAZZD2W7MvHW6QvdqIvMBt+qnturvwFIFMRU9EG5mynzF2ehboNCZoYs8maORgHVFCd7VuZ7V2OR9UIbklTWkUIKMrQt/dwToUt6MKXvIuaausKEIcVPiG2leSkgLz3PJTbwaY9+TYSTpzsCzQMlZkmT/RQi3D6EYgkQfXFiDauSEa2tMWCktAipVXB4YwFBywuey5PG1or12Qi8H9yGPgQjjUhVAAZPJGaT3a8ZkJ5m5CezVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ericsson.com; dmarc=pass action=none header.from=ericsson.com;
 dkim=pass header.d=ericsson.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ericsson.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bcAbq9ajGWgbauvkxXp4+W19dsTtNaCTaAqmTROROCI=;
 b=J/T4iMSI5to9HiFY5kn45f81ERuToOFRlfz9gHiWvmgJzegtCo+9cEymoaDe3kUYvOt6e1ZAF5hbTM72Av4bmvLEgcSkHTSG3GXbZNOwKZMh6S9H8yYzMlkoDs8mHmq9J2L/klXIPO+0iAaqlehJ9covWJ+d30dEgh8elnoav1kyygkW2ATGUtumet3c9Y9e5Edpjg6R+RoeNDMQXUHATke+M480DcuxwDJtaytgArUidAY8X60mXU5a+PWluod6MQ50Y9Q4f5tFFOqbvneATbSX5XUWm3Yy3501UyMTux4brWbP8I75BHIImqpL3UofWpefwxgy9bkzRKW8/kkBXw==
Received: from AM7PR07MB6437.eurprd07.prod.outlook.com (2603:10a6:20b:140::11)
 by VI0PR07MB10913.eurprd07.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 10:22:03 +0000
Received: from AM7PR07MB6437.eurprd07.prod.outlook.com
 ([fe80::fb9c:237c:ec12:2db0]) by AM7PR07MB6437.eurprd07.prod.outlook.com
 ([fe80::fb9c:237c:ec12:2db0%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 10:22:03 +0000
From: Daniel Turull <daniel.turull@ericsson.com>
To: "docs@lists.yoctoproject.org" <docs@lists.yoctoproject.org>,
	"antonin.godard@bootlin.com" <antonin.godard@bootlin.com>
CC: "paul@pbarker.dev" <paul@pbarker.dev>
Subject: Re: [docs] [PATCH] contributor-guide/submit-changes.rst: document
 sending patches via B4 Relay
Thread-Topic: [docs] [PATCH] contributor-guide/submit-changes.rst: document
 sending patches via B4 Relay
Thread-Index: AQHdhizCXtkpa/ZI/kq+rEi6aQ8VSLdRUY0AgAAGTgCAAASVAIAAAM8A
Date: Mon, 7 Dec 2026 10:22:03 +0000
Message-ID: <ebb629de7b481401798fb6cdebf41810308afc0b.camel@ericsson.com>
References: <20261207-b4-send-v1-1-4b718c6d2129@ericsson.com>
	 <DNEEGCRKJB1L.3SRN9ZBKR3D9O@bootlin.com>
	 <ed96e470394bb02baef5fecb9ecbe6e2fb9cb53b.camel@ericsson.com>
	 <DNEFA6UGSV9K.1WVK0UDWOSKYL@bootlin.com>
In-Reply-To: <DNEFA6UGSV9K.1WVK0UDWOSKYL@bootlin.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.52.3-0ubuntu1.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ericsson.com;
x-ms-traffictypediagnostic: AM7PR07MB6437:EE_|VI0PR07MB10913:EE_
x-ms-publictraffictype: Email
client-request-id: 7295924b-b3ad-4e14-8aad-a945d7499c73
request-id: bc7561c2-f994-4e60-938b-08df544beff5
x-ms-office365-filtering-correlation-id: bc7561c2-f994-4e60-938b-08df544beff5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|10070799003|366016|376014|23010399003|18002099003|22082099003|38070700021|10067099003|261102123227099003|56012099006|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261022105027099003|261022075727099003|261022115727099003|261022113327099003|261028144727099003|261021121427099003|261021130227099003|261021123027099003|261021133027099003|261021135927099003|261009223027099003|11063799006|4143699003|6133799003|4133799003;
x-microsoft-antispam-message-info: 1LVIcGcN66h0c56XqlB8b5bWm0m+lkumDz5DFvgndzuuCLSi0HNu5PavcDLK5DOWovxIr0/pzJF853o+e47g72RB5r5sm3pBb7ZNT9flmvPrCHbMQ/KkTJfeE2+ELttffM4X8FFPwO/qTOiGNhMb6EteT1ANmGD3A5sGqCkcvLyjPokr6GZjFwaejnHMau75/yQSboNJCYOggmxgaJGDz58NL0uQNbUqF1xkCkT26jEEhGCQU8Y17D1ZJndfdpaTIm/37EdCV3if+lubKjp4jMyd/pmXrVk0r5hYVMsyipS84z8seBQVfbrNQe61R6KYaRYYyW0SyqmGhwkrXPgUOROMsAoJGetZ7JUk4HtMnJ3dAjoToE87g6FvnVH0T1mx9E9QChZu688ZTHGXLEhyalYH1snLD1j+rR5v5uBDgKo9tATd0AfJ/xsGjgkua57pTMY7d2VSXSIO0oXoPFib2GPNBdjxMwNi1rKZ7f4cgSXdVvLKI2Oncci4tm5GSJo8u59qFCnN7KCEuILXttN/je7B8xY30CgS/EN7jDTqKomQ8A0cHuJK/s7djCj2NTyIx/PFy9bc5h4kdNFQdHG/I1WSDLxT3xG+SE627HCD366q96wMlBl5WA/Z1AWkbce0vo0ZcCH0humeTMKKo3Jhvo2vMaDobN3fkPy2TEzNbtI=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(366016)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261022105027099003)(261022075727099003)(261022115727099003)(261022113327099003)(261028144727099003)(261021121427099003)(261021130227099003)(261021123027099003)(261021133027099003)(261021135927099003)(261009223027099003)(11063799006)(4143699003)(6133799003)(4133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RTNMVDJFVE9CelBITkJtZEltNkt3QlBhWTVkYXFjZkEyTWJMOFVBQ2p4dVRp?=
 =?utf-8?B?aVFwYmF6aVFFQnFGVGxSY20wOTVRWjBlbytOMW1zOVVmdFdVSGtFWWtxQXJB?=
 =?utf-8?B?cW5iQklTOTMveU9mTWxqdkMyanlVOVg5VVZrUGFwYjQzM2hpeHQ5YXErdUU0?=
 =?utf-8?B?NEgxRmdjSjNzbTJZdytQZnQvdGMyOXczaHVSbmJ4aUdTYk42c1Z1ZGo2L1JC?=
 =?utf-8?B?MVQ3RmJqcC9jMlRUN1YyRFJEdDltcVVtVmNzdVljb0tReG1xUDBGZnJYU3hC?=
 =?utf-8?B?N1NIb3pvbVZBRnBqdlRBV3ZWWTlCZFdJL1c4WlZIbmt6SU5QVGk4NW1oN20r?=
 =?utf-8?B?NGVwWGFnK0E2SjdYTHNmUVhmakN6SEtnMXQ3ZmdxUkNCSUtxYzNYZHdzV3ZH?=
 =?utf-8?B?UGZGaE95czlqRm1lOVRmTVpEWTdvKzRPTlc2T2F4U2dTdXI4bGl5NEZEVVZT?=
 =?utf-8?B?S2ZDbXZ0clpmM3NhQ3FkUTFBUzNaWDZRaHZQNjFSMUM0S3RqWEU4SWl4UE5Y?=
 =?utf-8?B?T25sUkh2UkJ6UWY4VzFxeGY5WGFhdlc2TTFBcURQejRCbWtwRjJ2TkdnN1Y2?=
 =?utf-8?B?cnNIaUVlbExHMHVHeDViMGVLVXlieWdwUnY2SXdXR0RmL0UyYmNkM2tnSGdy?=
 =?utf-8?B?ZW1sck9vcHhNcTVEbVlCOHd4V0JOQXNlVUdQNEROaTBGU2hIS2VweHB4WnNZ?=
 =?utf-8?B?T3BPV3RFektTdGtXaWNpa2N4aFVhaHZweFU4NDZJZGtkSlVYbm5aSnI1bnRi?=
 =?utf-8?B?b2FqU2dWK0F5RUhMR3E4R3JEZFZoMGp0NjY0dmZYQ2Y1ZXhuM2w5ZU1scU5L?=
 =?utf-8?B?c3VpdVZrNXl2ODhDdmMrakJiS0NqU1BpSDVhSFQwc3RlaUR5ZGMxVERKWGp3?=
 =?utf-8?B?Y1BtVVk4UUo2aUpqLy9wVnUvaktiMjJveEJVQUp4RkdiR0R0QnBIZ3dXMzVz?=
 =?utf-8?B?U21hTUtKRlJhem52RjE4N2VDY3pmbnhXcVBPQlZBNWZ1eW41Z1VoZ25lL0hV?=
 =?utf-8?B?UmVhU1B6ZkpkcXd5cEtJeExnRGkzSWdDUE05VGx5TXVid1BHUmVkdGMrSVk2?=
 =?utf-8?B?cUFzc3hXdkNpRUg5blEyOWVyNDFKdXlHY3l3OGZZTEdPUmNVNWJkeTRaVTVt?=
 =?utf-8?B?YWRNMmNkb2R0REFQOHZ5eWpveWNmbUhHYllFYlYxTlN3c3FWaTlMazRyN2to?=
 =?utf-8?B?S1YvZ1pVVW1xNW1ZdHp2RldsYXZSVDZaVEt0RHNOdDR5MzVib1pFUk9KYnFx?=
 =?utf-8?B?Q2lDTlY0OGdpMDJZbkRWcVFuU09wajVvb1FTOHREejhSS0Z4TSs4NlRuTFFW?=
 =?utf-8?B?SlZic0hSUldDRmpoRnFnbzV6b1kyajQzenVYOWltTGV1T1VSR2o2MStVS2lO?=
 =?utf-8?B?MndQTVhyV3dXSWFoSVVBbnhHanpGQldDbjh0VzhUYXpIL1o1RDVLZXQwZTA2?=
 =?utf-8?B?MXRLRDR4a1VaL1BrcmYwS1M3aEd0SkVETmM3THdibkp6K3lnc29XZDk0Tkgz?=
 =?utf-8?B?Y3F0RDJWTGV5RFA0VGQxeFZJNWVKKzdXQzI1bDV2cm1iamJCV3BvOWkyUFdQ?=
 =?utf-8?B?OTc5aG0xVmgwMVdkeE5ocTVxRXNzSFJsSzFlZ0NQd0dqVHJNMENhNnh5d1dm?=
 =?utf-8?B?emhOTDRLRzR5RXVrOGVuM3NId1FuN216OGZ1ZHd5MUFHa1hPT2FWZ3ZrTkdG?=
 =?utf-8?B?Vm9rK29LQ0FTYmgrdUtjb3huSE8yakgzODlPOFQwMlV3S3ZkS25yMmc5Z1lK?=
 =?utf-8?B?YlFMZW44YkFwVGFYRlZXSTEvSldYRW9ZV3libVdHV0lyK1REV0dvZnFQcWNp?=
 =?utf-8?B?VXIvczBtTVpldzhYWE1WOXVocUI0dUlwZlJZL3lhNzd3TTZnV3F0dERpWHRF?=
 =?utf-8?B?SjJWSmJ2VnhxVFdGZzNFOEl1VmNUbUdKVHVHTFk1VCtPMi9KQUkva0t6ZW5W?=
 =?utf-8?B?VW1aSy9WQWFwdHp0YTVJN1gyWkNuSFRhNkxKTVpDOERWQlFsTEpVSkJROVlM?=
 =?utf-8?B?N1l2bzNNVnN0Rm81Z0FyVHdhTmQ0OUo5anIxcmdRWWYwcmJrQUlENEs2WCtx?=
 =?utf-8?B?Y0xxSElBLzZ3bkoxVTM2VXd1NnNLdXd0dUF6UUg1YU4yQ3MzOXYxUUlQNEw1?=
 =?utf-8?B?Wnl1djU2WVo1ejY5RGRzOHl1a3ZqTTgvTDRmQmw5am9YdUoxWEtib1ZMTDRJ?=
 =?utf-8?B?bjhjZGo3Q2VWa05rc1ZTTlZUajAwYWdVcVRsdnNxTGVRRkJlbk5lMzFRd1pr?=
 =?utf-8?B?U21jQUtzajhEdDU0WGpoNFM2YlU0VmpmNGg5dWxTcFVMUFJiU1owV0FWMU9J?=
 =?utf-8?B?V25rY0ZnU1dLQnh2RDl0dFF3WkJSeGFQSHlnbVYvL3RZY3N5YUFFMFR6ZXBO?=
 =?utf-8?Q?lB+DQaSCmtq4PhoG+Sdbu6XdnoM/bc0vHxlbdOgRACFRL?=
x-ms-exchange-antispam-messagedata-1: lfX3DNUlzYmqDg/iC4G6yhrDsGNlaXL/z/o=
Content-Type: text/plain; charset="utf-8"
Content-ID: <DC2D83689FB3B1409FD3114F906918E0@eurprd07.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: ericsson.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM7PR07MB6437.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bc7561c2-f994-4e60-938b-08df544beff5
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 10:22:03.4381
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 92e84ceb-fbfd-47ab-be52-080c6b87953f
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: gYUVEwqjdZaDfmF7WNhV+gy+nl9HJ06GpdLBQ/1yYeSqWQ5lKUwOams0b3aqYwvHSn0WeTEQduhvqTt3iiHPxAFNyCW07YCfG229V5CUzeU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR07MB10913
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Mon, 07 Dec 2026 10:22:13 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10926

T24gTW9uLCAyMDI2LTEyLTA3IGF0IDExOjE5ICswMTAwLCBBbnRvbmluIEdvZGFyZCB3cm90ZToN
Cj4gT24gTW9uIERlYyA3LCAyMDI2IGF0IDExOjAyIEFNIENFVCwgRGFuaWVsIFR1cnVsbCB3cm90
ZToNCj4gWy4uLl0NCj4gPiA+IEhlcmUsIHlvdSBjYW4gcmVjb21tZW5kIHRoZSBhbHRlcm5hdGl2
ZSBhcHByb2FjaCB3aGljaCBpcyB0byB1c2UgLS1zZXQtcHJlZml4ZXMsDQo+ID4gPiB3aGljaCBw
cmVkYXRlcyAtLXNldC1wcmVzdWJqZWN0Lg0KPiA+ID4NCj4gPiA+IE5vdGUgdGhhdCBzZXR0aW5n
IHByZXN1YmplY3QvcHJlZml4ZXMgbWF5IHZlcnkgd2VsbCBiZSBhbHJlYWR5IHNldCBieSB0aGUN
Cj4gPiA+IC5iNC1jb25maWcgZmlsZS4gWW91IGNhbiBzYXkgdGhhdCwgc28gdGhhdCB1c2VycyBj
YW4gYXZvaWQgaXQgaWYgbm90IG5lZWRlZC4NCj4gPiA+DQo+ID4NCj4gPiBTb21laG93IHRoZSBw
cmVmaXggZnJvbSAuZ2l0L2NvbmZpZyBkaWQgbm90IHdvcmsgbmljZWx5IHdpdGggdGhlIGF1aCBh
bmQgSSB3YXMNCj4gPiBnZXR0aW5nIHJlamVjdGVkIGJ5IHRoZSByZWxheQ0KPiA+DQo+ID4gRm9y
IGV4YW1wbGU6DQo+ID4gLmdpdC9jb25maWc6DQo+ID4gW2Zvcm1hdF0NCj4gPiAgICAgICAgIHN1
YmplY3RwcmVmaXggPSAiYXVoXVtQQVRDSCINCj4gPg0KPiA+IGdpdCBmb3JtYXQtcGF0Y2ggZ2l2
ZXMgYSBzdWJqZWN0IGxpa2U6DQo+ID4gU3ViamVjdDogW2F1aF1bUEFUQ0hdIGFiYw0KPiA+DQo+
ID4gYjQgY2hhbmdlcyBpdCB0bzoNCj4gPiBbYXVoIFBBVENIXSBhYmMNCj4gPg0KPiA+IENhdXNp
bmcgdGhlIGVycm9yIGluIHRoZSBlbmRwb2ludA0KPiA+DQo+ID4gUmVmbGVjdGluZyB2aWEgd2Vi
IGVuZHBvaW50IGh0dHBzOi8vbGttbC5rZXJuZWwub3JnL19iNF9zdWJtaXQNCj4gPiBFcnJvciBm
cm9tIGVuZHBvaW50OiBUaGlzIHNlcnZpY2Ugb25seSBhY2NlcHRzIHBhdGNoZXMNCj4gPiAtLS0N
Cj4gPiBDUklUSUNBTDogV2FzIG5vdCBhYmxlIHRvIHNlbmQgbWVzc2FnZXMuDQo+ID4NCj4gPiBU
aGVuIHdpdGggcHJlZml4ZXM6DQo+ID4gYjQgcHJlcCAtLXNldC1wcmVmaXhlcyAiW2F1aF0iDQo+
ID4NCj4gPiBiNCBjcmVhdGVzIGEgc3ViamVjdA0KPiA+ICBbUEFUQ0ggW2F1aF1dDQo+ID4NCj4g
PiB3aGljaCBjaGFuZ2VzIGhvdyBmb3JtYXQtcGF0Y2ggc2VuZHMgdGhlIGVtYWlscyBhbmQgaXQg
aGFzIGJlZW4gZG9jdW1lbnRlZC4NCj4gPg0KPiA+IFRoZSBvbmx5IHdheSB0aGF0IEkgZm91bmQg
aXQgdG8gd29yayB3YXMgd2l0aCBwcmVzdWJqZWN0Lg0KPg0KPiBZZXMsIHRoYXQncyBhIGtub3du
IGlzc3VlLCBhbmQgaXQgaXMgdGhlIHJlYXNvbiB3aHkgSSBjb250cmlidXRlZCB0aGUgcHJlc3Vi
amVjdFsxXQ0KPiBmZWF0dXJlIGluIHRoZSBmaXJzdCBwbGFjZS4gU28geW91IGhhdmUgdG8gcmVz
b3J0IHRvIC0tc2V0LXByZWZpeGVzICJhdWgiLiBUaGUNCj4gcGF0Y2ggd2lsbCBzaG93IGFzICJb
UEFUQ0ggYXVoXSIsIGJ1dCB0aGF0J3MgZmluZSBJIGd1ZXNzLg0KPg0KPiBbMV06IGh0dHBzOi8v
bG9yZS5rZXJuZWwub3JnL3Rvb2xzLzIwMjUwNjI3LXNlbmQtcHJlc3ViamVjdC12MS0xLWY4ZTEx
ZmRhMTU0M0Bib290bGluLmNvbS8NCj4NCg0KTmljZSB0byBrbm93IHRoYXQgeW91IHdlcmUgdGhl
IGF1dGhvciBvZiB0aGUgcHJlc3ViamVjdC4gSSdsbCBzZW5kIGxhdGVyIHRvZGF5DQp0aGUgdjIg
d2l0aCBhbGwgdGhlIGNoYW5nZXMuDQoNCkRhbmllbA0KPiBBbnRvbmluDQoNCg==
