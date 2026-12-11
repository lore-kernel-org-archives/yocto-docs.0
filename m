Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8185.1796981232731593879
 for <docs@lists.yoctoproject.org>;
 Fri, 11 Dec 2026 01:27:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ericsson.com header.s=selector2 header.b=PcrXRJ3A;
 spf=pass (domain: ericsson.com, ip: 52.101.72.46, mailfrom: daniel.turull@ericsson.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AwtAxWWTdcXpGpujfwR2n4bZXh9qSJSccmgASNB7wPTjmP3khfMW0RWKtXEl0+xiDcu4p3DyQPL2kFXaguVqd62/NmBzFS65imuuquo5DanWjd/IZDH1rRO5t5ug8z1YkpZ/p7gpm63Rz6+5woERkjYj9tPHOvrARzbUjtYxZEtHAQZzE3C7gpbHLaz9+gIPiPuS0Z7qd0uoJ68CJk/SDUwg31XDsCcyFDSP16b19uPp1sb8HnWY1ekbjAZq24h5CrXaWHVOi22++2P3GErcNBYnRiqrNaK8x2p/TdF3RLnzsLOkCxfQpkZm5Ro08S3D8llhj8TRRv2C4PDZzNQlKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d6pUC5Z43GOfaMIrrTb9jAvp2vLCtlbqCXAP461E9fw=;
 b=bFlLjvQq46eVpLXRku7YYJjd2fAkitGvu49O4Gi2bRImV7s5j7uI9Ns0ePdsRdZ+KRbtTbypb6G+Z0OlTYP2gCmR91h19CMEsNnAZSV9wlEv89w3oHZ48hgTolQH0yYZGNFbypRmRKmVMX4eoZnadn491IQsb56VAdCvuMv30o59dDcrCBcMcyDL00A7jEeogtUXBc1xk8BSj8FGNc7+Bmim7sW9VYn86lnGQfBU2mvnyjqfXGdxYybTIvaETY+O2uaorRMfVv06101REilWubzOJRx4Tx4DDmBcFz9SohOhVVg5Hoc4mAFDPZB3c/do0weZ2JWxjV8LmwicaNh40Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ericsson.com; dmarc=pass action=none header.from=ericsson.com;
 dkim=pass header.d=ericsson.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ericsson.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=d6pUC5Z43GOfaMIrrTb9jAvp2vLCtlbqCXAP461E9fw=;
 b=PcrXRJ3Aq1cM6gowOu4ueAeGqd0sUvY8sYz+0tfUY/ZzOX27fiPqHUsqzPDcm1nVnbtP9b/+N7xmC3W3BLyXUl3BS1DeuYecz6aEUq16CUwMl1uEnobMTVIwcqywIRaqBzAxmVPAWjcN/Ngn81X7JAyZdWiSxxwRN/qmkEaPYcLuRiZUXy/DzTwav0cc9TfG9dNbFXizZZN4JIgsAlxGe2OblbEE6sl+Gq7Fei8Pl6V0jODn8HXT8ClUi/Dvbf9s1jGAAfGN0z03V36ZXYGtZWGmYIRAjYa7J0rpxje6/khCWGDLOzt3wuoozjhJpQ+MtMwq1bqPMsJqIx9oMegUsA==
Received: from AM7PR07MB6437.eurprd07.prod.outlook.com (2603:10a6:20b:140::11)
 by MI9PR07MB997885.eurprd07.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 09:27:09 +0000
Received: from AM7PR07MB6437.eurprd07.prod.outlook.com
 ([fe80::fb9c:237c:ec12:2db0]) by AM7PR07MB6437.eurprd07.prod.outlook.com
 ([fe80::fb9c:237c:ec12:2db0%5]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 09:27:09 +0000
From: Daniel Turull <daniel.turull@ericsson.com>
To: "docs@lists.yoctoproject.org" <docs@lists.yoctoproject.org>,
	"antonin.godard@bootlin.com" <antonin.godard@bootlin.com>
CC: "paul@pbarker.dev" <paul@pbarker.dev>
Subject: Re: [docs] [PATCH v2] contributor-guide/submit-changes.rst: document
 sending patches via B4 Relay
Thread-Topic: [docs] [PATCH v2] contributor-guide/submit-changes.rst: document
 sending patches via B4 Relay
Thread-Index: AQHdhjdVRyxbrDPVtEC+qE0Z4qTjrbdXlkOAgAAA5AA=
Date: Fri, 11 Dec 2026 09:27:09 +0000
Message-ID: <a98f50d530316cc39e8af8b0be1cc06c610b308d.camel@ericsson.com>
References: <20261207-b4-send-v2-1-07d6324d6616@ericsson.com>
	 <DNHSM46QE2IU.MOWZ4WE1ITG9@bootlin.com>
In-Reply-To: <DNHSM46QE2IU.MOWZ4WE1ITG9@bootlin.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.52.3-0ubuntu1.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ericsson.com;
x-ms-traffictypediagnostic: AM7PR07MB6437:EE_|MI9PR07MB997885:EE_
x-ms-publictraffictype: Email
client-request-id: d1b01bbe-a2d1-416c-a538-24a304b261a1
request-id: 7bc2f730-eabb-4236-8e38-08df5768ee24
x-ms-office365-filtering-correlation-id: 7bc2f730-eabb-4236-8e38-08df5768ee24
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|10067099003|261026140227099003|261021121427099003|38070700021|261026121527099003|56012099006|261022105027099003|261021123027099003|261102123227099003|261028144727099003|261009223027099003|22082099003|18002099003|11063799006|5023799004|4143699003|6133799003;
x-microsoft-antispam-message-info: nAmWt9EWfvHBe+r0cu177o9xf6SnyP1IeIIuVREsdyCTPLcBtoCW3iQkXJv7Rudb3I7bfAoFDVAx6v3s38DxiTFRB/gZiyj/N5D9IYHE6M2wjl8CxF+FLP+/rhlYjAPhZPhs7eR1G5e2EAl7VAxNIG5++goCLZIKTdN0Nronq1ON9Eg0ah0l4Lb157sMsePN4TcnuI3TyALX+QcNvZJmeo9UQiMiuWQKQKWMk6D5gZmaXhPjxDDO6TntdglcIjvxvT/7gseM5nSd9cmNNZgs8D03B+LLHWkmNdjqhPCkDSZEzgbVprkHCRx8iRkv6uh8OICrtpLr46kx7HWDEHNhx4pD70Bfpi3u4gvjlt73FjDkItAvU52PTHMBenmIhC0a48RX3EyUyt3Z9ZNxVeXsSPTMdkgmKiqWy02jTPkqdND7PVAsCftlx9hFznOjnVgab8hfDuHoRGAJ13kCozOUPnvboISYRJwOUkDTKot8Uj3PzOYsve+cBrPZ1p6PFZCbOMOdnX7+MM6gnw9adoIZUMclhDTdCpMVsVCnhBNNV2iPboW3pfztxljO1zdhTddHHvWHwMqdE4IdZB/r+G+hfyRHQqZMdQPIRlTRD7kQF50xT38B0CdJJOrfWDj2+C12xOpu4yy+RoH9uGt9oHJLzc4p04ZOCcOE0d8wNxuSYz+oJ2Euw5lV/0vJFxvQyk47pZMT49EjL0GKAK81F9lgK7m3D1IP9ZKc1gvq9NuJ6a8=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(10067099003)(261026140227099003)(261021121427099003)(38070700021)(261026121527099003)(56012099006)(261022105027099003)(261021123027099003)(261102123227099003)(261028144727099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(5023799004)(4143699003)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cHhlcHVDRm1GMUJ6RkNWeWltdm5yb0M1NWdRbHc2S1ZTbnhCQTVpZjB6ZkFJ?=
 =?utf-8?B?RHJlTC9vR3dHWC9EeTdxWGducEo0ek5aSjBYZ2xhNXl2dlpZWDJMOXZNc2Mv?=
 =?utf-8?B?eXd3N2paVE1kNVJPRGQ3azJnNzMwMjRjaXRpZDRiYVl4Q09JNFJ3TVRWNGMz?=
 =?utf-8?B?RUM5Y0lCMHlBcEpJLzI4UG9obldTRDdoTk9zN0NmelVCWTNNT09jaTJmZWRQ?=
 =?utf-8?B?L1NyNFRNWCtKM2RZK3pRNnJtcTl4U2thblJaVXk3SEMveG9ncDd0RVlKU0tQ?=
 =?utf-8?B?MXpOcXdmWDB4NnptSGxqUCs1TjBVUjZzNFhCcHZpbFRGbzN4TmZZN2haYks1?=
 =?utf-8?B?NVdmdURtK2Fmby80ZTY0V1NEZ0VrQldlR3FMTnNOOElSNlMrbWF6WmF4aUxo?=
 =?utf-8?B?OTNsQjV2Y1B5TkdQRm9Oc1BTbDk2TXZIdkkvSjlzM3hVZ0xBb3I5SUJOeGZi?=
 =?utf-8?B?dUdrR1NRRTdBZVVKYlVYb3RNSVU1cDRuMTFGWkxCL0VhMU9SVEVpRW9mN3Zu?=
 =?utf-8?B?THpaYUo2ZWFQNVplbHB4RWZQQ0VJQzhDbjcrb1h4Wk9QbWpRU3F1RUFnWHdV?=
 =?utf-8?B?a3FBMXFxNTNySkdMbXZwMkFYbjdSNXNtQWtmYTFQQTV3ZDJoTFdqenlwWTlk?=
 =?utf-8?B?YnFtNjcyR0p5UW83aWVJTEpqTWhrRW1nOXU2aVpvaGd4N3B2Ukw4WSt3TTln?=
 =?utf-8?B?N0J0cHJONGlTNGVENFMyLzB4d1FyQVJsKyszSE1obktKQzltSTJrN3BOd0RR?=
 =?utf-8?B?WDdVSzE3dktWS2xELzdtM2thd0E3VmJWMnVqTDlsd000K0JQNXN3RnBaODg0?=
 =?utf-8?B?NS9pVnM4aDNscUtqVHF4d1RiV3NmTm9VU2IwQ3RZSXl5ZmMrRjgrS1hEdDZC?=
 =?utf-8?B?d1IreDhlOTZUZFN4c2ZjQnJ5WlFBRXVFTDh2MDBjaVBDM0g0c0hwMFlUT2Nm?=
 =?utf-8?B?bzJaL2JGenZuelQzMWFVcUJheTFtS1VWOE1DMCs5djcyam8vWUx1Zko2ZjM2?=
 =?utf-8?B?cm8wUVBLZjg3dHZ0UWt4dVBPYVplRGJML0pSdHBtSzN0TnJkLzlwVjMvenhR?=
 =?utf-8?B?QjBtd1lFRDJhc2hnYWt0MjVPd1BEakcva1dZc0trSndtM09pdHlXQmhlS3RF?=
 =?utf-8?B?ZnA0Ni9FMEVwUXJUR0xSOVVSRjhyeEsrWUpnZ292TlBHYStnOUR5UGxmT3o5?=
 =?utf-8?B?aEJMbjhmcUV1WEhUaHJuVW8zQXU2Y0dKRko5WkkrNmRYT0JxTFhxY3FRWVlH?=
 =?utf-8?B?WkF4STJ5UU00NkhLcU1pQkZObWhYS1lQSHE2OGlzRmp5WlVsMldvdUUwb0ht?=
 =?utf-8?B?RUpRQlNrVGVMVG9iQ1E0UjUvU3g0YXJwbHlWSjQ0U1JRUWRHMFJLdUY1WlY2?=
 =?utf-8?B?emo1YnV3bEYzVG5iZXlKcTRrZ0xlQ2NtWURabjVVcC82Z2M4S0hYeFdOOGJx?=
 =?utf-8?B?TGlIdytmTmRaY0V2VWR4VllWWUNUSmk4cTIrVmR3N1NoWEdUS0JrYkxDSWhS?=
 =?utf-8?B?YTE5YnFvK29WZ0cybFFYVFYycWtmUkFBMUhUMHNrbjN4Z0xIWS9PbWRuajNH?=
 =?utf-8?B?azdMd1BWelAzN0RjYytNSlNyRE5ySEMrRjBXOWQ1TUJnRU1zOWphTExrdXlz?=
 =?utf-8?B?R3ZsN3dWd2hSdkc4SUVtS3diWCtLKzlLYWFMTlN4d0lSK1hJWFlYdlZOTE1j?=
 =?utf-8?B?TlNBM1l2MGxGVVpsYWEzODhrdXU5WlphTy9vUnRXc0NPa2pQZndtanlSV0pL?=
 =?utf-8?B?cDlOVzdyMWNPaHV1eXN2cmtWcHdoOW5aakVrMjVzTEVNREdZQlZZbGFINXFT?=
 =?utf-8?B?L3JTSUF2Qk1aN1lZWlM3ZFdacmlhUDEzdnhWc2hkZi9yM05NTWRhWUtzV3li?=
 =?utf-8?B?UlBUbkV1WE5Ic1dCdTFLQnlwMVcvOXQrWUN1NWlCODk4MXZZVW5CWEp0VHdN?=
 =?utf-8?B?eTJlSVlWRXRLT3dIczVlTGR0OXJOSUR5RHlzSXp3aTZQL0Z2WUZXcVFmekt0?=
 =?utf-8?B?a3lraFNyYVkrb04zL2JOTGtNbTNSeU1GWUtGMW4zWlZ1SHFGeHlERTVZd1Z6?=
 =?utf-8?B?ZlpXT1RId1I2RWYyeHpUcFpyV1FEdXFNb0RzSEduanZPcFl2UE11QTZvWDN0?=
 =?utf-8?B?OStLbERKNXRaYnRxVUNNMEJQTG1uTFV0b1RoTDIvdzF2MkRRY3ROdWNxSkpH?=
 =?utf-8?B?K0Q2alUzbTYyUTdSQk8zUFVqclkrTEg3V2ttMlJtQk1TRW1IYlVrc0xIYWFu?=
 =?utf-8?B?eXlHWXJEaE9pZVU0TFVsSFR4SWZhUGQvaEFCTk52WjlHVExHYk1MOHR3dDZR?=
 =?utf-8?B?VnY0K2srdU1MTUtRSXVYdzhZbldBWjBVM0RKMFlCT2I5cUJwQ25QM3kwa1Mr?=
 =?utf-8?Q?UBz9n6Dttiy60g8s=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <3B1616E246DC68479DD0FDD1F219D275@eurprd07.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: ericsson.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM7PR07MB6437.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7bc2f730-eabb-4236-8e38-08df5768ee24
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 09:27:09.3107
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 92e84ceb-fbfd-47ab-be52-080c6b87953f
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DUQDe3y6mJsHtfVnL8n6kkYb+rKD5XStnU/loYpFw8N2DQCdzMoLLf7CYPppJCjnHqCOfCd9vUD+mjqEX4KsUWZuonFbyfSRCjniiP3MpW0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR07MB997885
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Fri, 11 Dec 2026 09:27:17 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10954

T24gRnJpLCAyMDI2LTEyLTExIGF0IDEwOjIzICswMTAwLCBBbnRvbmluIEdvZGFyZCB3cm90ZToN
Cj4gT24gTW9uIERlYyA3LCAyMDI2IGF0IDExOjM5IEFNIENFVCwgRGFuaWVsIFR1cnVsbCB2aWEg
ZG9jcyB3cm90ZToNCj4gWy4uLl0NCj4gPiArWW9jdG8gUHJvamVjdCBTcGVjaWZpY3MNCj4gPiAr
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0NCj4gPiArDQo+ID4gK1JlcG9zaXRvcmllcyBzdWNoIGFz
IGBgYml0YmFrZWBgLCBgYG9wZW5lbWJlZGRlZC1jb3JlYGAsIGBgbWV0YS15b2N0b2BgIGFuZA0K
PiA+ICtgYHlvY3RvLWRvY3NgYCBoYXZlIGEgYGAuYjQtY29uZmlnYGAgZmlsZSBhdCB0aGVpciB0
b3AgbGV2ZWwsIHdoaWNoIHNldHMgdGhlDQo+ID4gK21haWxpbmcgbGlzdCBmb3IgeW91ciBwYXRj
aGVzLCBhbmQgcG9zc2libHkgdGhlIHN1YmplY3QgcHJlZml4ZXMuIFlvdSBkbyBub3QNCj4gPiAr
bmVlZCB0byBwYXNzIHRoZSBgYC0tdG9gYCBvcHRpb24gb3Igc2V0IHRoZSBwcmVmaXhlcyBhZ2Fp
biBmb3IgdGhlc2UNCj4gPiArcmVwb3NpdG9yaWVzLg0KPiA+ICsNCj4gPiArRm9yIDpvZV9naXQ6
YG1ldGEtb3BlbmVtYmVkZGVkIDwvbWV0YS1vcGVuZW1iZWRkZWQvPmAsIHNldCB0aGUgbGF5ZXIg
bmFtZSBhcw0KPiA+ICt0aGUgc3ViamVjdCBwcmVmaXgsIHRvIGdldCBzdWJqZWN0cyBzdWNoIGFz
IGBgW21ldGEtb2VdW1BBVENIXWBgOjoNCj4gPiArDQo+ID4gKyAgICQgYjQgcHJlcCAtLXNldC1w
cmVzdWJqZWN0ICJbbWV0YS1vZV0iDQo+IA0KPiBSZWFkaW5nIHRoZSBwYXJhZ3JhcGgsIEkgZmVl
bCBsaWtlIHVzZXJzIG1pZ2h0IHVuZGVyc3RhbmQgdGhhdCBhbnkgbGF5ZXIgZnJvbQ0KPiBtZXRh
LW9wZW5lbWJlZGRlZCBzaG91bGQgaGF2ZSB0aGUgbWV0YS1vZSBwcmVmaXgsIGJ1dCBJIHRoaW5r
IHRoYXQncyB0cnVlIG9ubHkNCj4gZm9yIG1ldGEtb3BlbmVtYmVkZGVkL21ldGEtb2U/DQo+IA0K
PiBDb3VsZCB3ZSBiZSBhIGJpdCBtb3JlIHByZWNpc2UgaGVyZT8NClN1cmUuIEkgY2FuIHByb3Zp
ZGUgZGlmZmVyZW50IGV4YW1wbGVzIGFuZCBwb2ludCB0byBmb2xsb3cgdGhlIGd1aWRlbGluZXMg
Zm9yDQplYWNoIGxheWVyLiBJIGNhbiBhbHNvIGhhdmUgaXQgZ2VuZXJpYyBsaWtlIGxheWVyLXN1
YmplY3QgYW5kIHRoZW4gcHJvdmlkZSBhDQpjb3VwbGUgb2YgZXhhbXBsZXMuDQoNCkNoZWVycw0K
RGFuaWVsDQo+IA0KPiBUaGFua3MhDQo+IEFudG9uaW4NCg0K
