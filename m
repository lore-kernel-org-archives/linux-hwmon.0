Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.171.130
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796719975;
	b=dA8L+0g8k+ByI+oTvnckjXwMY7NIZb2PshyE4FehFLw+udJsXq79v50UxXPBsnu52x6l
	 wKGEXr/gvUPe2Wvu5RevHWq8HNrXNJbLUDWrN4+f45KdXnGuzBLzMy3nKRVFNC58z7hUm
	 jBBE3006HLFU8/hLB9PkybgoPORl5jVBiw+YGC9ssshF9zDIlk7Rm6bWxdpVl5QNEP97x
	 5z+p1dQFhsP6KFaNRdhkxyxkaG+aCq2dPQ9QZ8KyooU0t294barrkys6FokRmY8iiUYOY
	 huQDLAVvuEYxu5m2Sn1ZSxhGJfD3J1f2SjyLeRilN7R1JRWTeH9mj9bmAvEOzQfXQmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719975;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=c0q9d5Ox+pChN7YrJM28XpjlRZwot+cRCKaLFU+EKq0=;
	b=IEg2PSyqTsrkydKDVfBxU7N+f4nmdqVOAOkUKUlBPGNNL7uzg8sKgBMKGWtTt6wr+GcD
	 cGrKqgS8dAhK73clAMTTgVzCXjpeC10TLZf5Jnkh6+nZEFK39K2OCAeVWUTEVpQEYE6ES
	 4PLmYjePF7xqwtGgZMeU07PlSa0hwbKG4J3q8AA/3NvPOhdo6lzQHY7+0V+SMYDjEklIy
	 xpCT/3atu55HENDU26LFEysVXhRj2C93FHzotvLuN802rJ1RsOlwhWBdE3hUBxo07yFgS
	 Dcz3ET2jh6XAZa/IkWkg26fGru/iTwyX71X9t+d5wMguAmcnNSVKM+nnYfgvUzspCDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schellhasconsulting.de;
	spf=pass smtp.mailfrom=schellhasconsulting.de;
	dkim=pass header.d=schellhasconsulting.de header.i=@schellhasconsulting.de header.a=rsa-sha256 header.s=selector1 header.b=NjH28M5s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.171.130
Received: from FR6P281CU001.outbound.protection.outlook.com (mail-germanywestcentralazon11020130.outbound.protection.outlook.com [52.101.171.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D2A2606A32D
	for <linux-hwmon@vger.kernel.org>; Tue,  8 Dec 2026 08:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D2A2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schellhasconsulting.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=schellhasconsulting.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schellhasconsulting.de header.i=@schellhasconsulting.de header.a=rsa-sha256 header.s=selector1 header.b=NjH28M5s
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g7irHt+7+QZmcCRI1CjGzqzPMkHPcv2edtwur1wgqiTtTWXXjPV/L3RlGJiZoyYYJkoQI3q98MIUMxqea03P0VAsRAGHTjOB4kjUwscBwVSAzSolxqLcwNq411VuV++FmADIobN03OjoMKtINjZBBxQ2bHOj2kjaTc0iTGSOaeKsPQ9r5jy/jYvZ7Fcoc/dA6hZeSRaIkWwbkO50rhWlaCUGOCT7lRjqR2sHlsQMPqRaaabhBulkOAgplluqqJjIGb90sSFIt0nLLO/qY04nDgs/2qrK/fa0YgOggiyJ/JSPmmRjLGiA0q+yUM0giQ9xzLNTD6Mu7zaHB67Wcwnh/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c0q9d5Ox+pChN7YrJM28XpjlRZwot+cRCKaLFU+EKq0=;
 b=y3KUoQBHG6aFZ+igi3g0rr33+gBZV6BmT0fHcrCnJCVXgHBCpXhXg3cPd/rvJiD2mpqXWAY1inmF2B3M0fUhqclr4+iHCcC8c/7TnhgeqAiegS5sppwk8IrQn5qA7z6XxIA75NM2PIbJ2cwuIoch0258DIlMdgK7V7iqOt8K148b7Kiw3j2GxInmlyU55ESt2kahZcM0+gDOWVBsNUemMqN25k7u9MozU0Duw8wHCd4JFDh5PJ69F1Fqdq06BU4KmfRW3E9ZzMAmM9cqQ9X6JlSf91H5EZ/4jB7MxEnS+wZY4C012bIM6L3MOwlFDmkKC8YRw2dumuIbqN/lyYb1MA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=schellhasconsulting.de; dmarc=pass action=none
 header.from=schellhasconsulting.de; dkim=pass
 header.d=schellhasconsulting.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=schellhasconsulting.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c0q9d5Ox+pChN7YrJM28XpjlRZwot+cRCKaLFU+EKq0=;
 b=NjH28M5sYlnaF+ucqKA9Ufow+QSojXajnB4zTp9prsCzYzKmKHuwAQdqi6bFi1YzmxY8jDJQ/JsBaWwGBbkTBAgoMEz4UkzYmbUl+a/b8bThkLzs1MyWXfC/oQn5guKjxi6/0jQ5lNdlYUb77jyH7+B0YfihiUsO5DQyEvF8uGWyjMsf/E4TMa6ItmqdFUaumn6QYjMohQT7RmUFpS/p0SqSFtjRechh2mKuj0S98kRV0rJ9rCAZSNTPHtWCZu/oRQjruYvxRppTCC5gvWsoLaKX7lTPMHryfgfNCbHyNXMCARUixi9tlCLlE+r67Tm82GN4BqMnTzAl4GsgxcLe/A==
Received: from BEZSPRMB0002.DEUP281.PROD.OUTLOOK.COM (2603:10a6:b10:29::7) by
 FR2PPF5E59DA408.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d18:2::40) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.13; Tue, 8 Dec 2026 08:52:48 +0000
Received: from BEZSPRMB0002.DEUP281.PROD.OUTLOOK.COM
 ([fe80::58a9:6dd5:d6a6:4264]) by BEZSPRMB0002.DEUP281.PROD.OUTLOOK.COM
 ([fe80::58a9:6dd5:d6a6:4264%7]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 08:52:48 +0000
From: Lars Schellhas van Kisfeld
	<lars.schellhas-van-kisfeld@schellhasconsulting.de>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "linux-hwmon@vger.kernel.org" <linux-hwmon@vger.kernel.org>
Subject: AW: [PATCH 7/8] power: supply: surface_battery: Add DPTF battery data
Thread-Topic: [PATCH 7/8] power: supply: surface_battery: Add DPTF battery
 data
Thread-Index: AQHdhl7UD3W4CaFUTU6AX0MZLFrfN7dR1FEAgAEBrNs=
Date: Tue, 8 Dec 2026 08:52:48 +0000
Message-ID:
 <BEZSPRMB00029CEE0BC5B1EEE5B1D186E8562@BEZSPRMB0002.DEUP281.PROD.OUTLOOK.COM>
References:
 <20261207-surface-sb3-dptf-v1-0-491025abc4f8@schellhasconsulting.de>
 <20261207-surface-sb3-dptf-v1-7-491025abc4f8@schellhasconsulting.de>
 <sashiko-outbox-254612@kernel.org>
In-Reply-To: <sashiko-outbox-254612@kernel.org>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=schellhasconsulting.de;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BEZSPRMB0002:EE_|FR2PPF5E59DA408:EE_
x-ms-office365-filtering-correlation-id: 2b9313e7-047f-453a-682f-08df5508a285
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|38070700021|56012099006|260925021911599003|7055299009|260925022911599003|260925021311599003|4143699003|261022105027099003|261009223027099003|261026121527099003|261028144727099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info:
 A763o/k+jKX61kt1polFNbaDvw4F9LfUSCNh7oe1k5vsVjaJ3iHqGI6B6NeWpxnouEBExNtLXniyCUDSG2/ifRP3jKIMHKJCxVGr8OEAQtynnMBTfTF64YLO+o69HIg4YLAJEK6JSdq0knNxzwCKJfuuJs0D9KuuUQqGyNboYsVC+dgLh1roSldKnThkk3aCT/oIt+dbtuN39XeqhXeSyzuizutcgfgOj2WWjnGBpAFUQ4IztHB1UpRxInJgkIWQ/OPzKwdP4s5Dl8WvT8vqWeT8fRhoY2k8ZvjgMWpSAsNcqWNefe4qjIeuuo4t6u4vrYCb1HU3xV3WVwBar1ne06Dz0G1UV4a/Ov9gshbdWTyJje5SoyxLGlPESEnyLZ9fGltktBqKsv7aD5GgsnBN63gG+eqE0mQYKCmp5/U0vvcZY5BDgkzQsdUrC7bMq3AOBpqQHosSrrylx3sss2W7pzhSuvKy3k5mH/8Zi43klC7czK2zkqBMKodJ9FZBUS6/aKbeKHkJ5feSxvjz00V7WxZfxjPv7SagQz3iXmcZmCf9vQqLDCEGTTDIkDuC8+qcKXDfj5blPVLxK7rTu3oi4L7iliDNrFuqMj4xEH7uaZ7LzslygWv3O5IcDsXAKOcK89noi0y2TVXuwJ7Oyn8SOmQ9MB8KCgbxWLLQGTcserVQf87iQOn6E/879t32U6/Y8RWlNKJL45VVPNGQXTbt7K1RDoKEARZxkeefGeyi9PUmdsCJjAtWnxnbaZ/hco/a
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BEZSPRMB0002.DEUP281.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(38070700021)(56012099006)(260925021911599003)(7055299009)(260925022911599003)(260925021311599003)(4143699003)(261022105027099003)(261009223027099003)(261026121527099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?yQrNoDpy/thf7YIovC5hovhGga+HxBaEHEKh5mx8DDyt36hLmY9uySXsUF?=
 =?iso-8859-1?Q?gfvtTDV3UOmU+fzBrV08aKjRF77uOU9M8BlTw7Gzfp2Wad6hkiGd4SQmsM?=
 =?iso-8859-1?Q?uRTUTFI2+w/tZ7a9LLynUdGFwG9ztAGhvkgl2i0IE81OJzcbriUqQSiB5D?=
 =?iso-8859-1?Q?BnY4bMY+YYUIR4H2cAkn2+0KRy0trqZQNyiAF2TsNpNAhrVIYvs4JLF5XJ?=
 =?iso-8859-1?Q?hKc/i8/ot47WB280EzgcQAsysR3aVdaRY+8ma5qEZQ8KCk+cJg1GnS5lyu?=
 =?iso-8859-1?Q?7+IhQo2NNqh8VEg4aq29RuY/uVm613Td4tW99B4ZMsa6gHJYELhpOca+w4?=
 =?iso-8859-1?Q?rpvsLHgNfqWqmHZxDRt11amxKpypk733NTgdjxElDJVrTaXtGPKI2KKwHy?=
 =?iso-8859-1?Q?lVW3fGlIq25O1TtXxdMtojOJiw+QNqLQ2UkmdZIESgA8SV+AgQsqFyy+6B?=
 =?iso-8859-1?Q?OkE+OEN0jNck2rNU/KuN+bs427YbXERyji7CUn6C5QxtJQGw/SOL0w5BPQ?=
 =?iso-8859-1?Q?EsblRcnnJKkGydpwNg2xa7JZpzKB7ol4e7PrYXXRH2Za+dp5UAq+C4APLX?=
 =?iso-8859-1?Q?sZmBcR7JZIap2g9n4pGXJrpQcThY4DsmfiOx0+GLLELix1R+n1oGrNLQVR?=
 =?iso-8859-1?Q?3ejwG9m4sKgZxtLP8QDYSxnjfJN2DIAqwF11lQTuqebUoGOwSOgaF9iCRQ?=
 =?iso-8859-1?Q?nxaV3vVdD1+LjfEEv+PPPrxu3YuMHluebHHndTAa7MOUYt6BmHxcPynJKv?=
 =?iso-8859-1?Q?qbPgdp2wjRL51ooAFPfz5R5fgVO6EaiHZprNO8bgW7WTLQiKyxKT9+w9MU?=
 =?iso-8859-1?Q?5D3tRzND3hSszHDKtSeYEjcVFrRsRSLhG7HeAev7TgSIxaDOBNlhAlQbzE?=
 =?iso-8859-1?Q?7HR0TlAH7FP7l5gWy6urZK6Wz+lPeY13/h537VjBqU17zLTXpRiJT1oYp3?=
 =?iso-8859-1?Q?7x5shRrwrMgBO0HovqoFz74bOouJsmAhpPz2cxDOZqEikz9t32l9Ic9ymh?=
 =?iso-8859-1?Q?nQ92Og6WIgE47k+TTcNrPZOAFqtQt4lwx+e2wYmWd9gF63pGykp1QfKZYX?=
 =?iso-8859-1?Q?OmNJcMVzfKUHhzWksX12R9XdrwN77aBIrKCQOSv7MmQ/yiPPt/8KdSaf3E?=
 =?iso-8859-1?Q?1CC/4DRpH/g6v1uUTjhCX5JzjHFgCACmCR9L+LSZWrlYFas/eKibZwclUR?=
 =?iso-8859-1?Q?jnOSKlMibtQYa+MN6Jr2bNccjhkRW6+czu0qhJxsJPlg3VU7q6wuPzADR9?=
 =?iso-8859-1?Q?S0RDtX1O1iy7iJAiND9TE2C5As1vhJwBdzmlKWxj6QAdPK6sjfNysg/4uu?=
 =?iso-8859-1?Q?0qQQuqYNyP4V3nhlZzM9EouDo4pVZpPOfWKn04q7BEuGY8LfqjrzpKyTFE?=
 =?iso-8859-1?Q?AZQXUZ9GZ7IzNIAcedPnzcaysebDYFTgm8MshriWlKcx1FiURq0xlZC5de?=
 =?iso-8859-1?Q?WjGqLr7y8XJTQ8XsHDKP9ZCt5PnJRG3bBqElo5G2DWEGDlKCurxPwLd+Iq?=
 =?iso-8859-1?Q?guVWeHLiR0qDURcTcEyNB0kWCfH0tHVTBqAQlPTqLvi4ptnou974EBTeb/?=
 =?iso-8859-1?Q?csV2XaobJxtKHCk6HyGwHeAD/DPBWaWPs6XzxjRRNHPTd4120N68eVgH57?=
 =?iso-8859-1?Q?B2yvcfk6d7ew719yYfL6gr+bBnXjeKXtNDmdK5URLv9N3JKrZmhK0lKNLS?=
 =?iso-8859-1?Q?/OcdNhCH8ELBTnCvru21hqC4522Mm7OP4NTLM0dASc6enfBcuGRNe5kNsn?=
 =?iso-8859-1?Q?S6BZuU3MkSfrLszRfBlMjQOjGkaXG7Xn0ZH9knOrVwO69sm9nvT0yy7VMd?=
 =?iso-8859-1?Q?l5kafGtdh2auppG9kDMcF/pwA8pEQhRoad1Z43TU2i6VNRN3Qx9n8zedWw?=
 =?iso-8859-1?Q?3o?=
x-ms-exchange-antispam-messagedata-1: 52kpRXGPcHcPtQ==
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: schellhasconsulting.de
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BEZSPRMB0002.DEUP281.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b9313e7-047f-453a-682f-08df5508a285
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 08:52:48.4620
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2749c6d-a11c-4d42-b10b-9f24df02f86b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: YFGUFH+7OUFkSAYjvA9AKA8huWtxjvPbfGl68WH81F1DXaWgG5nLNL2TWoUdDhLvCQdVccACeuEkY2fAwDW9m7pbdVztOTiyPuBySRHirN/cJ864RRlR9klJ0YOGFb4eKtsq9/Liwsg6QatWyNLV5/aBfn5Xp0C/Uyd3IxEiAwc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FR2PPF5E59DA408

> Can a short EC response leave bat->dptf partially overwritten?=0A=
=0A=
Yes. The response is copied before its length is checked. In v2 the=0A=
request goes into a local struct, which is copied to bat->dptf only on=0A=
success, so a failed request keeps the last complete data.=0A=
=0A=
> Should this driver create a private dptf/ sysfs subdirectory with=0A=
> milli-unit attributes under /sys/class/power_supply/<supply_name>/?=0A=
=0A=
This becomes ABI, so I would like to settle it before v2. Some facts:=0A=
=0A=
- The review is right that rest_of_platform_power_mw is a name of the=0A=
  power participant (INT3407) in drivers/acpi/dptf/dptf_power.c, not of=0A=
  the battery participant (INT3532). Four of the six names are battery=0A=
  participant names, available_input_power_mw has no counterpart. My=0A=
  changelog is wrong there and will be corrected.=0A=
- The values are per battery, not platform-wide. On the Surface Book 3=0A=
  each part reports its own: with the 120 W Surface PSU, the display=0A=
  part reported 72.7 W available input power and 9.7 W rest-of-platform=0A=
  power, the base 119.25 W and 13.0 W. That is why the group sits on=0A=
  each battery. The neutral group name was suggested in the=0A=
  linux-surface review, because the data does not fit the=0A=
  dptf_power/dptf_battery split:=0A=
  https://github.com/linux-surface/kernel/pull/195#issuecomment-6927029485=
=0A=
- The no-load voltage would fit POWER_SUPPLY_PROP_VOLTAGE_OCV. For the=0A=
  high-frequency impedance I am not sure it is the same quantity as=0A=
  POWER_SUPPLY_PROP_INTERNAL_RESISTANCE.=0A=
- For peak power, sustained power, available input power and=0A=
  rest-of-platform power I found no matching property;=0A=
  input_power_limit is a configured limit, not a reported one.=0A=
=0A=
Which form would the power supply side prefer: standard properties=0A=
where they exist (in their units) and the remaining four values as=0A=
driver attributes, or the group as sent?=0A=
