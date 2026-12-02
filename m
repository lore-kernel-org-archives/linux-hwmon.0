Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796175199;
	b=S9szWuisM4xBdA51mRUNUg6Dy73qdld7OnyfGfwNGgEde1if1gS4m3DRrnQjz8+Bfd3d
	 kRN+W9mAh1mXkqB/1qpGdTMKdxC5DSXdFPT+qdAfgYfZH/PvNH02KBheuBMX8WM/Xgb7R
	 hJ6yXNGGtdEsj5991/UEAyP0CNwL4Yo4V7Z4tun4hVXqirwfrnQXOArioCbEqZG4DJH1u
	 rNCZmLmRor2/kBCliMuZaTGVFHNlKPVUrjJt/B1QGRzMOOmAKDBkK38PxI7pibZrJXBUo
	 Wx5EcyH9Dda5Td3XWERPOHsAPWXQj0x5HmAVuLKy4eyJ9iqLj8wuhqAU1J8dGz3g/cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796175199;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg:
	 X-Proofpoint-Reinject:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vh+YJQcL/dnrIdkYpKpRYTntW3veMSbLDoHUTeYWMec=;
	b=fzrf5j2HKVNXu0uZE4GP1iPF//17fDMkT7xvJjxirDHar4wYdEdOHxv4VG/4BgeWsKyT
	 JnDlTohMo5cb5p8ZEJMmerZMwbd3ABnciolRe6ZQbo16TGZ8c5+EcFNDk/igi9x0p7vS7
	 B++YJhnIIPOPxESeZCnqizpDHiSxfkpfPIvLOtMy2U76D6gWWURIvwWHSnFYovYpM6K5n
	 4QrB922pj9FIcsfAX7cRIV7D0qCDKTiSnOOj/G7tvLbOa/2zX5aR7fu8eFG9Ikne7Zraj
	 CzlAy7KEJ+xdyle12VY044ayilYs7RIPKpb74OhPZCO7JouKtSn4JCTeSBS8+lzHRxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=Z96pxfAT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
Received: from mx0b-002e3701.pphosted.com (mx0b-002e3701.pphosted.com [148.163.143.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8328E606A323;
	Wed,  2 Dec 2026 01:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8328E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=Z96pxfAT
Received: from pps.filterd (m0134424.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B20F0hT1964510;
	Wed, 2 Dec 2026 01:33:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=cc
	:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pps0720; bh=vh+YJQcL/dnrIdkYpKpRYTntW3veMSbLDoHUTeYWMec=; b=Z96p
	xfATNCfjLrnzaiGH1BTajgkjwfmk2oQj2mXB2XyVcmB+r7bFTxTZZfYZ9qIixoch
	dtCBsWFB2d065t9EJ8HF5/QyQ3okeMMbuvn588+bETKRww6OyF08ctCMEHjmhbgK
	To2FBXIBVV+MZaqgwdMxOnnDLTkfrTCsec/gxI+ZZCdHYxuinIcf4KdC9nLK3ghm
	IvwurPIDPkdlvljdG1ZaIqZCZrZd1RVJ0bHHgwQDeMZLkGmyB8RoRoISfh7BXx4Y
	NAGq7pdgiCNYxRBIlr9D4QEUny4MjHKkcx6maGnvV10azFbpsJAgsBj5XjYmrvM5
	0Ul066itQzUMWBJIow==
Received: from p1lg14880.it.hpe.com (p1lg14880.it.hpe.com [16.230.97.201])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4ja8mfruc5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 01:33:01 +0000 (GMT)
Received: from p1wg14924.americas.hpqcorp.net (unknown [10.119.18.113])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by p1lg14880.it.hpe.com (Postfix) with ESMTPS id CB2FD800456;
	Wed,  2 Dec 2026 01:33:00 +0000 (UTC)
Received: from p1wg14923.americas.hpqcorp.net (10.119.18.111) by
 p1wg14924.americas.hpqcorp.net (10.119.18.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43; Tue, 1 Dec 2026 13:33:00 -1200
Received: from p1wg14920.americas.hpqcorp.net (16.230.19.123) by
 p1wg14923.americas.hpqcorp.net (10.119.18.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43 via Frontend Transport; Tue, 1 Dec 2026 13:33:00 -1200
Received: from BN1PR07CU003.outbound.protection.outlook.com (192.58.206.38) by
 edge.it.hpe.com (16.230.19.123) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.43; Tue, 1 Dec
 2026 13:33:00 -1200
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KIcPKT6Pojsy9fiCFNEjysM5jsmwW84i7GKInLEngvq60wZYEjZcE6OmEEZ58o060Hs51WVkD/d3r1zgMQD9adRxpMwMKs/EH0YMq/cjJqmjrLoZoxH6mwBOrRx6Ez5GGazJeykL0J48OYEaXJ3bL+ub1vxqGPxjJ7j2toX/f/rpPsDVaXdnsjTlg3ZbXErTyuCYQ+2Wha8UvRDe1ewcffcxIYMPhIYCBh4m8huZFJGWxfqzzjr2FaxWKXzgtG1fQ4lcS25bRCw5ch28VX3ga8VxNvzmCmTb/8+bQ6UVvfBos6Z+nl2/S1eDmTpIJTH8w0/eyZvmEbBsPXME2nguGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vh+YJQcL/dnrIdkYpKpRYTntW3veMSbLDoHUTeYWMec=;
 b=Bku+5e54DtyCOorrI9O6XLZ7rnIKq369gXUGGF3WrcbvhSmjVUTtatkUjgkr0nhDW0+fr5nQ7tMbQWi6Vv4hN9574AFlPBl3HuFhJMj/FhtCBWtZWsbIQsJ6J4r2/8JxLTOp21JQxbF/d0UUpFY4DZwq+njawDu5H0o1KaQSysXU7qKVWpIP8xCUv+PLmsuaWamajLkFw/I9doyecXEELadAtpEXU62CZtTvlzmqWXyLMgbQr6jkgTt1tPMnjBi78XicQKAVoFMflan7MA+YEeLmUUU+i7lXyax4+G5HipGLHlrrZ0Ye0dF45/CPRVzLutGZsPqKVDPDvllO3U3gjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=hpe.com; dmarc=pass action=none header.from=hpe.com; dkim=pass
 header.d=hpe.com; arc=none
Received: from MW4PR84MB1803.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:303:1b2::19)
 by DS0PR84MB3974.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:8:226::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 01:32:57 +0000
Received: from MW4PR84MB1803.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::da5e:5622:f454:97d4]) by MW4PR84MB1803.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::da5e:5622:f454:97d4%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 01:32:56 +0000
From: "Ghosh, Debjit" <debjit.ghosh@hpe.com>
To: Guenter Roeck <linux@roeck-us.net>
CC: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
        Debjit Ghosh <dghosh@juniper.net>,
        "linux-hwmon@vger.kernel.org"
	<linux-hwmon@vger.kernel.org>,
        "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>,
        "robh@kernel.org" <robh@kernel.org>,
        "conor+dt@kernel.org" <conor+dt@kernel.org>
Subject: Re: [PATCH v2 1/3] hwmon: (max20751): Add support for MAX20754
Thread-Topic: [PATCH v2 1/3] hwmon: (max20751): Add support for MAX20754
Thread-Index: AQHdge7zbJn47MlccEWMn9g7uYDJtLdI3QqAgAAQsQCAAAh1AA==
Date: Wed, 2 Dec 2026 01:32:56 +0000
Message-ID: <3AA757E8-1251-4C7D-913F-70D6289995C6@hpe.com>
References: <20261201235128.2800551-1-dghosh@juniper.net>
 <20261201235128.2800551-2-dghosh@juniper.net>
 <sashiko-outbox-244441@kernel.org>
 <b638457f-fdd8-417a-bf43-63acec60e10f@roeck-us.net>
In-Reply-To: <b638457f-fdd8-417a-bf43-63acec60e10f@roeck-us.net>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=hpe.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR84MB1803:EE_|DS0PR84MB3974:EE_
x-ms-office365-filtering-correlation-id: cb7a82b4-83b0-41bb-443f-08df50143169
x-ld-processed: 105b2061-b669-4b31-92ac-24d304d195dc,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|4143699003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261022105027099003|261022113327099003|261028144727099003|261026121527099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info: fw6X/TL9m0uDG0Nq9JoB0nyWWBDS47WmeAvT1DKmP5RuqKg3FKUXLCF9yOPgAagIZ8SnRDmECDwAB1LVlyoIzxYXCS+aAC+/dxkUREDfCcK/QuMRlVxbji3FjKX+LDBT7Q9slAgK+TpqgLlBMCcZJnkKonXnR2lWNSA6u4dXtkjleGxU/OahteUSLWJYDnUTMLf0ADefjYtf4KyrjIaIM/KUSfrtA/c/0BXwa5sFghBXTu6ARJelwemQg56TxKVWmJZ/TJrs97ojC6eQal9eqnAejNSExdnafJFiV3h3XRPIcPanaOXMI0iF7PxvcUvntlvZUDklC/gumdqcxEbveVPFeinbcGMGYIwi1PVOQYKCAz1FrmVbRpkhywI4bpwIIdF2lrRobp4f5Wz2YCkUox9gJSgHRp5bCN405sz8+mR0brhOHPuZoUvi3pOhMDUHQLOQS+VV0c9l7eNaGRk6pnRb440aqpZcwqKZN/DQ09W2DUjP3CXiqbK0SmvCaXxYG6W/piIHLALTGsTFLUQy0q9DB97Hn/BJ4/AfSTmX5/jz/ZlIffhmM1mS22887ktfbtcQFbXyQeFrHI872Fnrq/epwMLZ69304zzpiBoo2ikmdQtBq8C+4K/D4AwUAlCJRJEWWSO59ePuTDEfPmTAYx3CfiopUD+guWcSS8fY3IE=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR84MB1803.NAMPRD84.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261022105027099003)(261022113327099003)(261028144727099003)(261026121527099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?dG10eUlXTSswN1F5MDVpREpuWGZGbSs2REQrajNvb2w1MkFDbkZ5eVcvSkN6?=
 =?utf-8?B?bVVtQm4wV05tY2hSci9SaUdNaEZaZEZqSW9BNVFUd09oU1NObjVZb3A0Q1RD?=
 =?utf-8?B?aWlkaWlyRVVNK0VUN0NPWW5EK25VSVkyb2srZ1RoblhsZHJ2SkpaVDh4VFlx?=
 =?utf-8?B?WWhxeWwzdmpPR1RIa0ZUY0k4VDZveHo0NU9iNndUSzVEMWg2VUZjRk5sUUtW?=
 =?utf-8?B?QXJKaUtTd1F5V3VGQ25YMGE4SHU1RXUwazRzSDROM0k2MEx6V3FvUkZia3FQ?=
 =?utf-8?B?NzVVMHJLUlQvMm9TZndJd0dERCtoZE9aYlpOc3RCUlk2eUZhakJUcVEyVC9X?=
 =?utf-8?B?WmJCcXg4LzhKdXZSTWxOaGRuWTRvbndsTks1dkpxY0tCUTdSQWlNQzJqMmNV?=
 =?utf-8?B?NUY1OU5Pb0dtcFpnVlNhYTJ5Sm9vdnFkcjh4SHFBblpOZk9TblB1elR1T2JO?=
 =?utf-8?B?MWhOcWNGTXhMYXVMMXc5VXYveHRCL1RVejNpR1VBNGM2M1lRZGt4bzF5bHhY?=
 =?utf-8?B?QkpGbnRqTDFzM0ZLQllIOXNhRHlkRlpLKzRXNHVudHgvUUVPR0h1U20zajFN?=
 =?utf-8?B?cVZwUmZ1VkJvOHRYNDFLMEdmQlVLVTI1UG03U2F6ei94eHF1UW16WXhRWnU2?=
 =?utf-8?B?SFR5OTBlQVV6ek5uTVlXdnZCSGprTHdzaWVKUlpZRVF6LzM0aXRSMWZaM0Y4?=
 =?utf-8?B?aEMzeVZpSUJ6UXo1dFM3Q1ZGR1lVOWdWQzJkWklMdVFXUWVETXowZjhjcXRQ?=
 =?utf-8?B?R2hpVCs3ajJldk53ajFsVTlZRkE1am02ZGJEZytuRU5qZWRGZmpGTzVPc3FY?=
 =?utf-8?B?QlluVGpFZForSkQ3N0wyTmdNUVBwUkVJSUNub1hadnNqa29PckhOSEh5NEIy?=
 =?utf-8?B?KzFYVEJGeVNwcVVqa0t4V1lDcU5vQ3o2WjIwemkzTWNic0RsK2FaZTB4VFZs?=
 =?utf-8?B?KzJFeXhNQUpSQmY0UkFIZFNPK3dGcUh1WTBTcHFQaXZFaDBHRURMaER0TE1C?=
 =?utf-8?B?RmNidWFLNUdkQllUdGRENWNhVEowc09qdXVmMERSbm5KYXMxODFBS1djUk9H?=
 =?utf-8?B?VGNabUtsMHo4bUdCb2FGVEkyRVVmbEorUzYvbGtZU0F4U3dUdWxJRUhjMmx1?=
 =?utf-8?B?QVZUZ2pTWG9jUjlraXRQYnVHdjUzOHJkWWxydE94N3AreDFXUzloeTArLzkz?=
 =?utf-8?B?RUNsS2oxc2dQS3BpaFhJN2E0RS9QMTJNZG9ITXdVN2Y0YnZScm1ZNXdQZjYv?=
 =?utf-8?B?eDVYNVJzSmZ3NE5ubXl0Z1l0bU5kTTNDdFBobVNvYXhVVm9pMDRBMVFwVmRy?=
 =?utf-8?B?S0dhY3ZSV0R0a0R3TXJ1cUhrZlkveVVpeTNlQ0Z4YUwrT3RnNU4zbW9Ebi9m?=
 =?utf-8?B?SGNHeXpmVDRqWUsreE5XWG4xVy85c0plVE5sS2dCbEZYUU1LbWF1eFpFOG1v?=
 =?utf-8?B?WE9jOXBDaUdobnlrVHdUSWoza0pBaitKNS9McUNYczBoKzljWGpYL1o1clpR?=
 =?utf-8?B?Y0RYV2VtNDVVQXpKRkhtallId29lOWtaME9QYjJ6MkNiK1VIT0FFWW43N1d2?=
 =?utf-8?B?Z0dQY1ZzeC93dmFaQ2JSVXZVdjlWZWZrMzNVMjc2cWs4ZWJBVUhidDFIZVRW?=
 =?utf-8?B?a3gxcGhadnBXcHBDMWFCck4xcHVVcitXTEc3N0I0eUVlVllSUWJDYk40amVN?=
 =?utf-8?B?Ym5JU25IcGxVZzNFQjkxem1VT256VkhLOEcvbzZBTmRxRWErNnhoTWVzTkZ5?=
 =?utf-8?B?Zy9ZMldrUStGTFpRbU0zdFcySVdkUVNWS2kxdE5XTWpHbGt0ZXZrNkY0d3V6?=
 =?utf-8?B?L1RmRDNiLzV4R2ZobGtoM0lxemxsL1g0LzRaUkJyNWt3dU94L1J3VzNyVmN0?=
 =?utf-8?B?ZktRWW9KRlE5alVyck5QejA2akJjSWE1VE5pUVNEeUtHUGV0aVQxdWxCOG1Q?=
 =?utf-8?B?N242aHduQVozWHNDM1Fnc1pxc3pqdnpmUXdoZWNLcjB1UFpBa3JHWVU0TXRW?=
 =?utf-8?B?ZU04SHIvYnYvckg2ZzRqaVo1VDh0Z0NCdmFhd0o4OFcraHJZeU1qNWE4ZXJI?=
 =?utf-8?B?My9ySm9kQUVwRkNvVlc2eTBOOTFSMk5tSlZPY0tFOGVnbExZeW5FRG13bVQ0?=
 =?utf-8?B?UVJjUFQrczB3cHNkZFJycVp5OFpXT29UbWRMaHNLUVBsMllVRnJUUXAvQ1Y3?=
 =?utf-8?B?dmNoakxzeDFFL1UyeHZhd2VySTF4K0hRNk40MjErSXE0WjJDY1pIYUxFbFFr?=
 =?utf-8?B?b042Y0RKcVpsdm1YVFpDbEo0MCszam5nbE5Wa002Mlh0bmtkc3ZuUlJuWFpo?=
 =?utf-8?B?aE94VU5uenM2dk1yS3k5aEEvOHgvUkx5QmpPZXJJK0hKMVlPcDRyZz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <4F8589F777180F47B12C82FF44450643@NAMPRD84.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: I9L7m/+8+C0bX/kjE+pgMlVW9i0iRvDBbhAqQl9z39VmY/71veldyALKiOTsvfbd8tWYb3xBphpQNtBCodAmVEpe+dJhKQncJthtJj6A3x/3uEgYGYPCclWb5Ax2k1B2xxnLjJLszT0Xi+cIvqQiFiVWQMrq+0r2rmBvwssOHVPNW45aK5G1LkP/drO4CEdm5APGG4XbBgC0VY12Nwb6ZbnwkFdS/6I5ulaZDugf8zaRzr3t4HvRwD/WtCtywSJYuw3H7WZmsP2HvbvY+5zVWmpHGxnt4DR4LCfVt8Zo8/O1f0Pp1Z+h3NDZG8CT9gMpfX75tuWN4Zu9qGnOwDScRA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR84MB1803.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: cb7a82b4-83b0-41bb-443f-08df50143169
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 01:32:56.8060
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 105b2061-b669-4b31-92ac-24d304d195dc
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zdszYegv8cZPbuBDG72Wfq+LZZkk109yFUkD2iXSXp0FskyfrKoa7b2lzFhhkDJr6ZrWBQqVzEQ2O70lmTNPRA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR84MB3974
X-OriginatorOrg: hpe.com
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=W9OtxhWk c=1 sm=1 tr=0 ts=6b0f754d cx=c_pps
 a=A+SOMQ4XYIH4HgQ50p3F5Q==:117 a=A+SOMQ4XYIH4HgQ50p3F5Q==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22 a=3haJ9R1Aw3gUfsUHDaCR:22
 a=VwQbUJbxAAAA:8 a=OUXY8nFuAAAA:8 a=_jlGtV7tAAAA:8 a=S6-Pg7f2436QMMZWcj8A:9
 a=QEXdDO2ut3YA:10 a=cAcMbU7R10T-QSRYIcO_:22 a=nlm17XC03S6CtCLSeiRr:22
X-Proofpoint-ORIG-GUID: 6aBYmogNOPOuQ6tPO5FAQQcqTnWm2u-r
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAwNSBTYWx0ZWRfX2SyYqMEnr7qw
 qASoi+QjnFBxR78kjid3pPeeXwyfGuKiAdmCMLAUI8dygN4kniszF4XFvdjZrUWmFcw86AjU5Qb
 w5+GbEdi/w4D9sAdUzP6pu+aCgrc3F8vKaXeV8EQn8JaOmIal7KgdIxpitLSw+uMzjaMni3JTEN
 OIgR+QmO3gb9kgRrNg4jnXoMjitrSEZQDuOV10e7We5+gxppEfQEc8eHRx7rd8jAqs3AhIDLIX1
 C4XXwT5d6MokAyNJRmIVWPllMCKPQBzXQMUm3AL5EcuVjZhnWkRcolbcvv6SD/5Khxrsqu6l9Ke
 22s5dAB+tjGM0QKPwMy2+MnF12I2aHh+BwQOLrZt5LexDIeRhNHcZppi12dNP4eDEcQ3lAPsy+v
 sDYjeQ7J0ECFgJNtlE8kKo8maUnngnIYlJFkJcL18hT4n3j1+NSFa+xJI9rWJFPZI+Bt6q/dkF+
 ZaS+TFFOw1aK76IQ+ZQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAwNSBTYWx0ZWRfX3c8kaVsqrAiu
 9H3kXGaC6guWfpNcFLDqBm4zzVIl+Bonu7iXIZFUiQTmSYF9+ZkSslV9yEYcPzt5BGOgh3FguVQ
 z9Te7iy7YL4iJ2179h3mCAJ3q7I4rHA=
X-Proofpoint-GUID: 3dOLzId4CDquA2cCgnONCdO4oT6gn3zx
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_05,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 impostorscore=0 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020005

SGkgR3VlbnRlciwNCg0KDQo+IE9uIERlYyAxLCAyMDI2LCBhdCA1OjAy4oCvUE0sIEd1ZW50ZXIg
Um9lY2sgPGxpbnV4QHJvZWNrLXVzLm5ldD4gd3JvdGU6DQo+IA0KPiBPbiAxMi8xLzI2IDE2OjAy
LCBzYXNoaWtvLWJvdEBrZXJuZWwub3JnIHdyb3RlOg0KPj4gVGhhbmsgeW91IGZvciB5b3VyIGNv
bnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQgMSBwb3RlbnRpYWwNCj4+IGlzc3Vl
IHRvIGNvbnNpZGVyOg0KPj4gLSBbTG93XSBkb2NzOiBod21vbjogYnJva2VuIG1heDIwNzU0IHRv
Y3RyZWUgZW50cnkgaW4NCj4+ICAgRG9jdW1lbnRhdGlvbi9od21vbi9pbmRleC5yc3QNCj4+IC0t
DQo+PiBjb21taXQgOTY2ZjdjM2M4MDNiYjdkYjlmMDMzMzVhZmViNzA5MmE0MTdkYjA0Yg0KPj4g
QXV0aG9yOiBHZW9yZ2kgVmxhZXYgPGd2bGFldkBqdW5pcGVyLm5ldD4NCj4+IGh3bW9uOiAobWF4
MjA3NTEpOiBBZGQgc3VwcG9ydCBmb3IgTUFYMjA3NTQNCj4+IFRoaXMgY29tbWl0IGFkZHMgaGFy
ZHdhcmUgbW9uaXRvcmluZyBzdXBwb3J0IGFuZCBkb2N1bWVudGF0aW9uIGZvciB0aGUNCj4+IE1h
eGltIE1BWDIwNzU0IFBNQnVzIG11bHRpcGhhc2UgcG93ZXIgY29udHJvbGxlciB0byB0aGUgbWF4
MjA3NTEgZHJpdmVyLg0KPj4+IGRpZmYgLS1naXQgYS9Eb2N1bWVudGF0aW9uL2h3bW9uL2luZGV4
LnJzdCBiL0RvY3VtZW50YXRpb24vaHdtb24vaW5kZXgucnN0DQo+Pj4gaW5kZXggZGRmY2QwNzdk
OTZlNy4uZjZiNDg5MjYwYjMwYyAxMDA2NDQNCj4+PiAtLS0gYS9Eb2N1bWVudGF0aW9uL2h3bW9u
L2luZGV4LnJzdA0KPj4+ICsrKyBiL0RvY3VtZW50YXRpb24vaHdtb24vaW5kZXgucnN0DQo+Pj4g
QEAgLTE3Myw2ICsxNzMsNyBAQCBIYXJkd2FyZSBNb25pdG9yaW5nIEtlcm5lbCBEcml2ZXJzDQo+
Pj4gICAgIG1heDE3NjE2DQo+Pj4gICAgIG1heDIwNzMwDQo+Pj4gICAgIG1heDIwNzUxDQo+Pj4g
KyAgIG1heDIwNzU0DQo+Pj4gICAgIG1heDIwODI2DQo+Pj4gICAgIG1heDIwODMwDQo+Pj4gICAg
IG1heDIwODYwYQ0KPj4gW1NldmVyaXR5OiBMb3ddDQo+PiBEb2VzIGFkZGluZyBtYXgyMDc1NCB0
byB0aGUgdG9jdHJlZSBpbiBEb2N1bWVudGF0aW9uL2h3bW9uL2luZGV4LnJzdA0KPj4gYnJlYWsg
dGhlIGRvY3VtZW50YXRpb24gYnVpbGQ/ICBNQVgyMDc1NCBpcyBkb2N1bWVudGVkIGluc2lkZQ0K
Pj4gRG9jdW1lbnRhdGlvbi9od21vbi9tYXgyMDc1MS5yc3QgcmF0aGVyIHRoYW4gaW4gYSBzdGFu
ZGFsb25lDQo+PiBEb2N1bWVudGF0aW9uL2h3bW9uL21heDIwNzU0LnJzdCBmaWxlLCBzbyBTcGhp
bnggd2lsbCByZXBvcnQgYSBtaXNzaW5nDQo+PiB0b2N0cmVlIGRvY3VtZW50IHdoZW4gYnVpbGRp
bmcgaHRtbGRvY3MuDQo+IA0KPiBEZWJqaXQgLSBEaWQgeW91IGZvcmdldCB0aGlzIG9yIGlzIHRo
ZXJlIHNvbWUgcmVhc29uIHdoeSB5b3UgZGlkIG5vdA0KPiBkcm9wIGl0ID8NCg0KSSBkaWQgbm90
IHJlYWxpemUgdW50aWwgSSByYW4gJ21ha2UgaHRtbGRvY3PigJkgbm93LiBJdCdzIG5vdyB0YWtl
biBjYXJlIGluIHYzDQoNCmh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC8yMDI2MTIwMjAxMjc0
NC4yODAyNDc4LTEtZGdob3NoQGp1bmlwZXIubmV0LyANCg0KDQpSZWdhcmRzLA0K4oCURGViaml0
