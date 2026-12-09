Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796858462;
	b=lYzc86pQhXyfHlINoMjDxaj35ViBM9XPpmWTAQi671FS5MPDDZx3bvF3qrCQG3dtLuje
	 qRLvdLti4mfFC+W+zC1HpkPc0mWaay25t08blp6k4DaZACfERWk6J3oSWITWrlfpAlkcy
	 YTyTIED8h8gYM8VtKd5t9/x4GAvQCRLNPykAbRNOnlPHrka1RNnXAI5x9rzTrsAFcDcOy
	 NPvW40LgwPwQYjfhmutZZ52PQctnjWCDxrHrXZY054wOxsxpJ4HINWYlAo+G11HTPVEa0
	 vwbBSXlBzANGZ4f+YDx+VnSyC6lPsPIqFg/cqEvCM7/Xm6sS5l+HGhKRsoYow9XTWJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858462;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=X8cYN2tq4E+jgvzNWCIXKMQaTMk/qS59t5h7/Y5HZns=;
	b=TsbUJmM5CoAfaO2tvwa4UEY3GooaO6nkleYCEBJCzY779mw0Quz5hrs8mmQ3TzI26624
	 tJPaCXwyEKxsbS8tZUsWbZcha6pQVPEud4qoOX0m4dOX6uIVKVol4jzaOiCkjXQ++reCG
	 /lsXs1kuwpWITK/vnJPrisyyeuITT35XR9Bh7aotBgOUXR/iZD7BMUJtLgsuB015TtYlm
	 kqGqGi0J2d2uRHhhuTP/hqHGCa7MpvufMyAargtUbgFFwnapQOuzMMXB4/mB7YbpGeYLx
	 eMFAoRh64v47/fceENGJcyZYZ1j2glr+zWol5ObR1NzGuxWaogBrNc06/LSLkDtv/+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=SlOcsRMY;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b="Dycm+/7c";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F00DD606A31D;
	Wed,  9 Dec 2026 23:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F00DD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=SlOcsRMY;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Dycm+/7c
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9JY49i720374;
	Wed, 9 Dec 2026 18:20:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=X8cYN2tq4E+jgvzNWCIXKMQaTMk/qS59t5h7/Y5HZns=; b=SlOcsRM
	YA3WV0aeIctiNLiNLQ4tbO44e1LvUNPV1Msmo8wMeF0QmRC5PdpVjRsphXMDktLc
	I9Ywsz5nIYPtsb6MUahUOXDUGV5ZEBzGtYbkhdV+IctSxhv39TFb+/OtGaU8uMGd
	IS0XANh/eJQ6C/HNz/KXUinsN2TrVJfWo+yz405gwyE/XqmlJXAaSkyOZ8doBoou
	cvuDHw71DFLuG4mysqAoJluj21eYWkCcPWZCw4JhC1Njr530G7dC08t07XHuW7eg
	jR4uR3uiUVji4rQgxEKDKyVWKxbkUIUhTpz7tGofjgABS0PeUhUy47JSANnPaURI
	Vofl29OfHgRndIg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=X8cYN
	2tq4E+jgvzNWCIXKMQaTMk/qS59t5h7/Y5HZns=; b=Dycm+/7cmjEwo+ey43A8t
	gxUd8ui0tWY0jWYe2Cp1Gxyk5kAVgYPqQk9miCWqwBqkoDvQ2/bOVnBTM1Iz0Lwm
	PvRn/fD2daxEMpliKb8REhjV7j4sZKbfaHZPWyOYGAv7EA2MCRPjLooZODID+f33
	Kij0bhafI5c6F2qiWzFtC02UVQu9sGsW1mVUWMzZEuNlOCnhixUXizUeuMtyyai0
	9/j1IoLKN/JhJ1K+4rHUN85y8Dp6tFVZIBdLCD9X0DgLnx2G4KbE+k7czoEAFD2Y
	iELZ5j2p3wpf+gN+bSbi2putiYUdouvAES5iKteaifakCw+742BP6xVIKLGt49pg
	A==
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11012060.outbound.protection.outlook.com [52.101.43.60])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jew8he9dn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 18:20:36 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pxQJSbHLr6108bB8bT8FGEo3oP2D47cSGZqRSQ4+XfqSSqjeHqMXmSLPWr6sylgbxLbyOqMB009XMkoo5EDuw1KXK/CrfdpZCk8NypAGtIko2VvtTI3fYr1EbilOcO11OJBI8KDLfGR4D9UGt3xEnBfLpHzdhaJ52kDQF6zjl0P7lVrkIGkoTk7HlWgkgJAjZD+94BeCgZQnPHAJJItykM8LbyvaufMep+JHaMTxKENoZLQ+KbqeEV2QDP4/y+fIy4BoXhojlUS/vr8ISB2B2t1AixTR0D1Eyb9cFTeLkvFCFcHBi6kHEpqBN6BJShHJgyDs5w7Eo1fmWMTHcN8ehw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X8cYN2tq4E+jgvzNWCIXKMQaTMk/qS59t5h7/Y5HZns=;
 b=TCqKKWwsFAg6c2cOpIamoAFAPDqYhq73y8+ge05UHtnrNRAQW2m3ybC40FUa7E9fl+mmuO9VfUMNZEeWg9gwQwZqoRlCCfIl9uLfF3tGqEeKdBponkuWd+JK/QrqzjvW8GEX4b8zzBi6/pxYTonakpHMjUaWAMMlobPXFnD4bQFvUQtDSnOqplqiZ9u5sC1RrixfKyh3OZu0l5H5kuVsuQeVQqkUHs1MEplhkypAGWSabP+Xtwv2xr9xQguaBOYsLXldpHGLNk46KARqpHMZdKds+g0UjL1lkaN0D26/JJpNafF2rk31kjY0cKJdTBlSV10jCIsl0tFm4XsunGL/ig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Received: from PH0PR03MB6351.namprd03.prod.outlook.com (2603:10b6:510:ab::18)
 by MN2PR03MB5359.namprd03.prod.outlook.com (2603:10b6:208:19f::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 23:20:34 +0000
Received: from PH0PR03MB6351.namprd03.prod.outlook.com
 ([fe80::1578:4572:29b5:2442]) by PH0PR03MB6351.namprd03.prod.outlook.com
 ([fe80::1578:4572:29b5:2442%5]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 23:20:33 +0000
From: "Torreno, Alexis Czezar" <AlexisCzezar.Torreno@analog.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
CC: "Sa, Nuno" <Nuno.Sa@analog.com>, Guenter Roeck <linux@roeck-us.net>,
        Rob
 Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor
 Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan
	<skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Linus
 Walleij <linusw@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "linux-gpio@vger.kernel.org" <linux-gpio@vger.kernel.org>,
        "linux-hwmon@vger.kernel.org" <linux-hwmon@vger.kernel.org>,
        "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>
Subject: RE: [PATCH v3 1/3] dt-bindings: hwmon: ltc4283: add ltc4284
Thread-Topic: [PATCH v3 1/3] dt-bindings: hwmon: ltc4283: add ltc4284
Thread-Index: AQHddm2Lj23pdZl5oEigx0cwgwMlALc6Tt+AgACMLJCAGp7EMA==
Date: Wed, 9 Dec 2026 23:20:33 +0000
Message-ID:
 <PH0PR03MB6351757EFF6AF81BDE68BE50F1552@PH0PR03MB6351.namprd03.prod.outlook.com>
References: <20261117-staging-ltc4284-v3-0-326bb844e08c@analog.com>
 <20261117-staging-ltc4284-v3-1-326bb844e08c@analog.com>
 <20261122-organic-tacky-chupacabra-5dff9c@quoll>
 <PH0PR03MB6351E0A89FBE4C46B03C9EB2F1452@PH0PR03MB6351.namprd03.prod.outlook.com>
In-Reply-To:
 <PH0PR03MB6351E0A89FBE4C46B03C9EB2F1452@PH0PR03MB6351.namprd03.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_6f6009df-2ca4-4367-bcab-2c4d10a08d53_ActionId=074646dc-1317-4762-b625-12e8cdc6f8e8;MSIP_Label_6f6009df-2ca4-4367-bcab-2c4d10a08d53_ContentBits=0;MSIP_Label_6f6009df-2ca4-4367-bcab-2c4d10a08d53_Enabled=true;MSIP_Label_6f6009df-2ca4-4367-bcab-2c4d10a08d53_Method=Standard;MSIP_Label_6f6009df-2ca4-4367-bcab-2c4d10a08d53_Name=ADI
 Proprietary;MSIP_Label_6f6009df-2ca4-4367-bcab-2c4d10a08d53_SetDate=2026-12-09T23:16:34Z;MSIP_Label_6f6009df-2ca4-4367-bcab-2c4d10a08d53_SiteId=eaa689b4-8f87-40e0-9c6f-7228de4d754a;MSIP_Label_6f6009df-2ca4-4367-bcab-2c4d10a08d53_Tag=10,
 3, 0, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR03MB6351:EE_|MN2PR03MB5359:EE_
x-ms-office365-filtering-correlation-id: 764bc150-bbed-4a94-4440-08df564b0639
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|22082099003|18002099003|38070700021|10067099003|261026121527099003|261021123027099003|261022105027099003|261022075727099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|56012099006|261009223027099003|4143699003|11063799006;
x-microsoft-antispam-message-info:
 qwvGjzR7Ai6mFjJEhpkw49/f+Tu/bTw1hr9ze3CwYUN6ighH4kRaZ7aTCZLUDRmvio+sIi7T6yCV1P4105A5yh1+00A3OvB7CapMIxY8+wXbxH9km4NHxGTXa90MXMc6KVfTXcxdE+XlidZt1TnY7D7gGnQYoAPNknMQalUIYYqUkImYWHSWIxwDHevSY2xd41mcPPpp9uaqOYLrbIXEICrs4sNyq0MIulTG6ueCpaWORwr44NEmiHuH+U/Follx281PISbIqI5jKh0DzsKsLJj+U+7/vZpBRFF258Fl+h3DnEzLZkkGipVE8R5BhNJX8Nqb3bx6CJVCiym8Sw8SiNITSodyJmocPcmmN1scPZsMbxfcpO4FJu/72axLnCKcNsHE5+9r3nuM00b1BZ/AL7X6eEF83bguEswC0hwgR/FwgyMoBVYQ9VgrwoEIA4tVx+l9fItDWdudheFmbeOb0qQuYW4oLAUGTWlrXqS3F4gUUzMz7shygOFtJQzbkP1w0tcRfM+KZmXe9I3/z1VOSM00+iYnUk/PzY05Nz0Prq6bX37wJPRTcdD/aE0IkZH9YzrXlyvUfZk+8z7rs4ntvDg+ZH/E8iKCffgLhSGI+9RGfFGJDupawgnSFyi80yySueIIAMj+1DcVCE3NhXKjtPxQcoP5QnYSPp7cUT+PXhal9NYwprJjT/kQmUcDbEn0slfjz3pjU4Hpaw7AFHeN4Mn1NCSPpl+/Yw7tLbZyYyk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR03MB6351.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(22082099003)(18002099003)(38070700021)(10067099003)(261026121527099003)(261021123027099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(56012099006)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?WFk2YWJyTzAwTUZtVDIxeFFyUmlzVnJyQ2RQb0k5ZThYWnYwSVN2U3hqL0J3?=
 =?utf-8?B?Q3psdWRxNGtURExDSVl0UDh1YUNxakEyZHJnNi9zM1pzcXlYUUlpOUg5cG0r?=
 =?utf-8?B?TU5oc0VmQk9iMlQ0dEZONTA0N2tZQ0hZcFAyTUF0bHRUYTBVZFJSMytIR0Rk?=
 =?utf-8?B?dGp0WnpmOVhhNFBjdHp5SlJ0b1A4Sm5pN1N1ODY2Q0NnUnFsWU93Z290TURL?=
 =?utf-8?B?VFVUZ2tEeVNkc0FuYkRTTmhjV05WVjVrcmVxOW5mY1hPL0VxZXNwd3hqbHlq?=
 =?utf-8?B?eGZoMDBQRjl4eWR2MEtzdlpSQXo1UTFmQW00Ui9nam5NbXdvTkVHaGtVRWZh?=
 =?utf-8?B?NGI1cmVzaWM4aEEyM3A0aC9nV2NMeWJ6a0lVbWJ0WEM5T1g2bjlZbEZSRGZW?=
 =?utf-8?B?M25sU0U3REI1L25JeW1OMHFKTi9jRFVGbzFDU1B2Mnpmenhjdm1pYTVsM3hM?=
 =?utf-8?B?bURPN0hnL2tNc0xrT1BLUjl3d3ZQQkx1ZXJOcUpSUU5xcEd3TkhHTjJUQkU1?=
 =?utf-8?B?SWI4RDFVTHZ5cEMwQ0hnN3ZUUVJiU3hFOVltRTFIdjl0TmVXN0Z3dE5iVDlk?=
 =?utf-8?B?UGFkV2FjRUc3d0thQnFjMDF5Y3JaMW91WWU3Y0FqYmp4OTFJSm43dWFvcVBH?=
 =?utf-8?B?V0tSMEUvNkRKNnBkTERVekxCSEZVQXluYmZvYU1XZStIdnYyZVNMdHR6ODFw?=
 =?utf-8?B?dWFVUGozMEJTSzBxdEhtMHpyY0hqYUwxNlpNWUdpT0pVbW5zcWdqV3JpVUNr?=
 =?utf-8?B?NDdXNnRwU3lBeE9Vd1hLNGVMTkRsbTdCYWJzblU4NmJrbmhmd0p4aHo2dWhV?=
 =?utf-8?B?ZjZYV1dBM3NaK0R3TTQ0M2xYaSt3UUNPTEswNzB3RTJPRFl1c09aS3JsblA5?=
 =?utf-8?B?TTJjR3hLVElMd25BSGp6NTNrZkN2MlRsUXBuUG5IaGpOUHBqZWpUODhVNU5D?=
 =?utf-8?B?SHR0U21Qek96ckxtQWZjcUV6V3MyQUZTNjJMczg5M2h3ZFhTR3l0SldldXky?=
 =?utf-8?B?K0NIekpDblVSRVZ2c1ZmajNETE1udWZLbktQRDNHZ2w3Mm1UaVk2MXM3VCs5?=
 =?utf-8?B?ZHN5dnAxOUNybUdaeDJ3RWFaYzFJVE1ZY0g3U21DNHVueE41M2ZnNTk0azdH?=
 =?utf-8?B?eitBeloxelBLOHhXODg0aUJHRHdkUERlaGVXekJ5UFBQTG1Hc2llaWFTZFJB?=
 =?utf-8?B?QjU5OXFza1ByOUo4cTJ4RERlQVRYbHB2Y0tmQWlOdUMxdkNPZVJoV1IvUEtZ?=
 =?utf-8?B?UlgveWM4Vjd5c203enpDYzlFSmhFcWJFZGNXQm9wWnEvYnlBUmtqMlhwVGNO?=
 =?utf-8?B?UGJhLzBwN3ZCQ3Fvb2lndXBIRExmOGhoR0hBVTllUWs3RU5qR3d6L2QxYVZ3?=
 =?utf-8?B?NFlvL0FDY3pnUE9nbFJVeHZ1OHI1SmxLcHBTQ1M4bGQ5ZEV6Z0txbDVSMmdV?=
 =?utf-8?B?aGVIMjFrMkFOWTRZL2Y3OGJJT0xwaGZkZ1EwRk5LbjFtSUU5K1d4UHVMNXox?=
 =?utf-8?B?bnM2Mi9yWGhIaHFRbkl4Z0U3eDJQbENQSTZWWEdzeVRUOWhhbEMwVmQyWS94?=
 =?utf-8?B?bXhRQ2ZUK3ZicnAwMitYbWp2VVZGdFZOM1RIWUpNck5NMENrenpJNE13QVNF?=
 =?utf-8?B?eXRkVy9CRDE0ZXh3RnBqbE1KZ29ZaHBTTnJuNjNIZFRHZjFlZW5pc053bERD?=
 =?utf-8?B?NVlnMzVqK1FENVgvNVREVFRjSE5XSDBSLzNtc2o1aGt4WWViT1AveE5DRlhw?=
 =?utf-8?B?VWVsVWZlRlAraktra3lGTCtkTFJMalgwdURDQitXS21GdVJ5OXBrR042ZS9B?=
 =?utf-8?B?L3NaR3l4VlNUME5NODdIY2hjcWdTRW1lSEo3aGE5eVVKOVJla1RjR1o5MjBp?=
 =?utf-8?B?VGozVXJLVVF4UXVNMk1EYmU1d1RPVVJnVHdVaTV5Y29ubnBJNzZDWmRaN29Q?=
 =?utf-8?B?ZXJWbnVtV2gxUDRUdGNWdzM1ZXdLSjRyU3Y2OVRRbDlBTUY1NFZGNXhuY2VM?=
 =?utf-8?B?VGQ1aXlYc2NYSUgvc0ZhTUZUZmtNcnBFWThvYVFQejNvUWFueHFtUm11bDRt?=
 =?utf-8?B?WEYwUDhqRXcvN2dUWXo3eGw0RTRJSCtmaExEMVZuczJuMk15cFZOelNFVTF2?=
 =?utf-8?B?K1BUQTJZazk5UGFXcjVyTXJjQjRNVGV1dExDazh3QnByUlZrYSt2SlRPY1V5?=
 =?utf-8?B?ajEyVjQ5dmhUZW1PaU5CelFZT3VQaTNMQUF0cTQyRkEvR2dwTE9XY000eU4z?=
 =?utf-8?B?VW85Uk00TnBITjlsdC95ZWdGZ0QwNitQTUovM2twUkJSemZxa1pBcjNXYVF0?=
 =?utf-8?B?VnRkOEV4NzA3c2hoWGNkNUlnMFhUQVQxRzhoY2ZzeGFaR3IreHNUL3p0LzB2?=
 =?utf-8?Q?RxukKEqTyhygDczg=3D?=
Content-Type: text/plain; charset="utf-8"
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
X-Exchange-RoutingPolicyChecked:
	Fg5ydA+2b5sA834QgUb4H/h9JKtegp0Lq0B3XAQw2f013BAvxnG0FbmaH9CmDVhHTdRwADFAYKI8c5RDk5RaMjrbUzADk2ESVxioBXeIGxUjqm7GZnlYf0OD5kaaQDSzQm3xdrQmHYEirKb/SgCF5qyJ0tr5G9KP0McJ2RXzE8U1gdSG+P7aerPVfMes/cYT1FiZuUOMSHDtfn3eQDDFZufxgKVaXnMhYGUyq65RXMIm+TsHf1QVSff2uNwY1t1ejLKXUEb7CuwQ27dh71wPsJhMjDMiXue2AB3co8LC61+88PLaUwRKOkBEe2452kE4XQZESfU+03gwxFdIOZkBcg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR03MB6351.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 764bc150-bbed-4a94-4440-08df564b0639
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 23:20:33.5916
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DshYamte2A1+7oFStB+xXl1vHTA0tSn7nZ4+EcjaDk+IZWE4tkSj2PPM2WMNR4N4G/+XnjBFBranTfsCzaD9j6IgYYjiGw49Oyoswb8w26Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR03MB5359
X-Proofpoint-GUID: IooXh1QI7g0_Zvurfs0uClkFk04FFGx7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA4OSBTYWx0ZWRfX3ntkyMhbxTuw
 so0UNyFcchi8wGN9aBr1hTSuSITX6sYKY3DFCIt7cPV38DRjQjonsuB85RpaPNZ9nDo3GQy+sMj
 xpX+vcCtswuf+gO/sAqzqznYpyH2r3G/PVb5KoFqK0lxG2fRLdcMnG5iun54iPmaslMB+3ANdsO
 JvhBOKAZ3sZ9PoAe5DhBYW5buHYVhkvnT1K39zsX3IW99Id/ruVhU9fUoa5N7RrIw+OtmZnh0EX
 AbcgDCCSPSwH7V3QA0zgmTqDcRLGff0Oh5dCDkHrNzRieKBd+M/EQ4oGw35DeW0GtudNjmWOu6K
 08voFcaR5iMiTTlrE3HGWrbTK20IrP4oR6paGEei/XxFkRWRmaS9JNFxkWiegflz0470oiMNA/W
 SM/kbp7thKajZchI1qu3S1Y6A3Bre7kVhpY8phWqjfX/96cGgHMJYuBt+kjEBNfaasmz0fRAAjp
 sQG/Q3AiOKh66sRdZJA==
X-Authority-Analysis: v=2.4 cv=e8GT2qp/ c=1 sm=1 tr=0 ts=6b19e244 cx=c_pps
 a=Ie8oki5xhBv/1/1SVvCQdA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=OmVn7CZJonkx5R5zMQLL:22 a=gAnH3GRIAAAA:8 a=VwQbUJbxAAAA:8 a=_jlGtV7tAAAA:8
 a=07d9gI8wAAAA:8 a=ag1SF4gXAAAA:8 a=JfrnYn6hAAAA:8 a=IuMBFJN7Wsiem7WutxIA:9
 a=QEXdDO2ut3YA:10 a=nlm17XC03S6CtCLSeiRr:22 a=e2CUPOnPG4QKp8I52DXD:22
 a=Yupwre4RP9_Eg_Bd0iYG:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA4OSBTYWx0ZWRfX/qduizbN+hu0
 X+P6V+e3YhrOQ8rYqZc/7D0FmCwg5VjAZnIqHNe/96xf5pVmHs7ZacFk+IXexD7OtUHj7vZQQt5
 CkuhIkLGJ9SsHQOK4zhCoUR9kvHujtoUaEiP/cb5IfMEDJ88jNou
X-Proofpoint-ORIG-GUID: IooXh1QI7g0_Zvurfs0uClkFk04FFGx7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090089

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogVG9ycmVubywgQWxleGlz
IEN6ZXphciA8YWxleGlzY3plemFyLnRvcnJlbm9AYW5hbG9nLmNvbT4NCj4gU2VudDogTW9uZGF5
LCBOb3ZlbWJlciAyMywgMjAyNiA4OjU4IEFNDQo+IFRvOiBLcnp5c3p0b2YgS296bG93c2tpIDxr
cnprQGtlcm5lbC5vcmc+DQo+IENjOiBTYSwgTnVubyA8TnVuby5TYUBhbmFsb2cuY29tPjsgR3Vl
bnRlciBSb2VjayA8bGludXhAcm9lY2stdXMubmV0PjsNCj4gUm9iIEhlcnJpbmcgPHJvYmhAa2Vy
bmVsLm9yZz47IEtyenlzenRvZiBLb3psb3dza2kgPGtyemsrZHRAa2VybmVsLm9yZz47DQo+IENv
bm9yIERvb2xleSA8Y29ub3IrZHRAa2VybmVsLm9yZz47IEpvbmF0aGFuIENvcmJldCA8Y29yYmV0
QGx3bi5uZXQ+Ow0KPiBTaHVhaCBLaGFuIDxza2hhbkBsaW51eGZvdW5kYXRpb24ub3JnPjsgUmFu
ZHkgRHVubGFwDQo+IDxyZHVubGFwQGluZnJhZGVhZC5vcmc+OyBMaW51cyBXYWxsZWlqIDxsaW51
c3dAa2VybmVsLm9yZz47IEJhcnRvc3oNCj4gR29sYXN6ZXdza2kgPGJyZ2xAa2VybmVsLm9yZz47
IGxpbnV4LWdwaW9Admdlci5rZXJuZWwub3JnOyBsaW51eC0NCj4gaHdtb25Admdlci5rZXJuZWwu
b3JnOyBkZXZpY2V0cmVlQHZnZXIua2VybmVsLm9yZzsgbGludXgtDQo+IGtlcm5lbEB2Z2VyLmtl
cm5lbC5vcmc7IGxpbnV4LWRvY0B2Z2VyLmtlcm5lbC5vcmcNCj4gU3ViamVjdDogUkU6IFtQQVRD
SCB2MyAxLzNdIGR0LWJpbmRpbmdzOiBod21vbjogbHRjNDI4MzogYWRkIGx0YzQyODQNCj4gDQo+
ID4NCj4gPiBPbiBUdWUsIE5vdiAxNywgMjAyNiBhdCAwNDoyNjo0OFBNICswODAwLCBBbGV4aXMg
Q3plemFyIFRvcnJlbm8gd3JvdGU6DQo+ID4gPiBUaGUgTFRDNDI4NCBpcyBhIG5lZ2F0aXZlIHZv
bHRhZ2UgaG90IHN3YXAgY29udHJvbGxlciB0aGF0IGRyaXZlcyBhbg0KPiA+ID4gZXh0ZXJuYWwg
Ti1jaGFubmVsIE1PU0ZFVCB0byBhbGxvdyBhIGJvYXJkIHRvIGJlIHNhZmVseSBpbnNlcnRlZCBh
bmQNCj4gPiA+IHJlbW92ZWQgZnJvbSBhIGxpdmUgYmFja3BsYW5lLg0KPiA+ID4NCj4gPiA+IE5v
dGUgdGhhdCB0aGlzIGRldmljZSBoYXMgYSBNT0RFIHBpbiB0aGF0IGlzIGRldGVybWluZWQgYnkg
ZGlmZmVyaW5nDQo+ID4gPiB2b2x0YWdlIGxldmVscyAoVkVFLCBWSU4sIElOVFZDQywgb3IgbGVm
dCBvcGVuKSBhbmQgY2Fubm90IGJlDQo+ID4gPiBjb250cm9sbGVkIHZpYSBzb2Z0d2FyZSBvciBH
UElPLg0KPiA+ID4NCj4gPiA+IFNpZ25lZC1vZmYtYnk6IEFsZXhpcyBDemV6YXIgVG9ycmVubw0K
PiA+ID4gPGFsZXhpc2N6ZXphci50b3JyZW5vQGFuYWxvZy5jb20+DQo+ID4gPiAtLS0NCj4gPiA+
ICAuLi4vZGV2aWNldHJlZS9iaW5kaW5ncy9od21vbi9hZGksbHRjNDI4My55YW1sICAgICB8IDU2
DQo+ID4gKysrKysrKysrKysrKysrKysrKystLQ0KPiA+ID4gIDEgZmlsZSBjaGFuZ2VkLCA1MiBp
bnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQ0KPiA+ID4NCj4gPg0KPiA+IEkgZG9uJ3Qgc2Vl
IGNoYW5nZXMgaW4gdGhlIGRlZmF1bHRzLiBZb3Ugc2FpZCB0aGVyZSBhcmUgZGVmYXVsdHMsIHNv
DQo+ID4geW91IG5lZWQgImRlZmF1bHQ6Ii4NCj4gPg0KPiANCj4gSSB3YXMgdHJ5aW5nIHRvIHBh
dHRlcm4gaXQgdG8gJ3JzZW5zZScgaW4gTFRDNDI4My4gVGhlIGRlZmF1bHQgaW4gdGhlIG9yaWdp
bmFsDQo+IGRyaXZlciBpcyB0byBhbGxvdyBwcm9iaW5nIHdpdGhvdXQgRlcgcHJvcGVydGllcy4g
SGVuY2UgJ3JzZW5zZScgaW4gdGhlIGRyaXZlcg0KPiBkaWRuJ3QgaGF2ZSAnZGVmYXVsdCcgYmlu
ZGluZyBlbnRyeS4gSSBkaWRuJ3QgYWRkICdkZWZhdWx0JyB0byB0aGUgYmluZGluZyBmb3IgJ3Jh
ZGMnDQo+IGFuZCAncnNlbnNlMicNCj4gZHVlIHRvIHRoZSBzYW1lIHJlYXNvbmluZy4NCj4gDQo+
IEFib3V0IHRoZSBvbGQgbWVzc2FnZSwgSSBndWVzcyBmb3IgY2xhcml0eSBzYXNoaWtvIHdhcyB0
YWxraW5nIGFib3V0IG15IGxhY2sgb2YNCj4gc29mdHdhcmUgZGVmYXVsdHMuDQo+IA0KDQpIaSwN
Cg0KSnVzdCBmb2xsb3dpbmcgdXAgb24gdGhpcyBwYXRjaCBzZXJpZXMuIElzIHRoZSBwcmV2aW91
cyBlbWFpbC9yZXBseSBnb29kIG9yIGlzIHRoZXJlDQphbnl0aGluZyBlbHNlIG9uIG15IHNpZGU/
DQoNClRoYW5rIHlvdSwNCkFsZXhpcw0K
