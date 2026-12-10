Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796923362;
	b=fHDeC/yZJ+llyyMF0Cw/ycK61s7JIImx9rs890KzqghIXnRg2uOdSGQ2pkPNnL8Gl+Y4
	 chJ4sg/AdFJ3ta8AfVsUov2BVCchPP6pKbGEwTmnIdEmRg2WJreUP/aOvkb+A3i8Eaz9A
	 nEVleqRYF1Tv1y8lUypy54Xk8apVG79TrE1oL54+0EJ4USD/hyhr7NLAqI4QmwUeAQJmY
	 DhtnuiSNTGvzGE3IRT03rkofvHtyYoGn5aPZqvJdfuhYAK1TZs3VE0h5g053gsHmQSj/0
	 1uQHrYuAoY8QmRsfUN6bmUDYIaATbDnsYd4blABDSELZekv48j1+Hx4ymHGoyfqDyKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923362;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-mailer:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-HPE-SCL:X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Reason:
	 X-Proofpoint-Spam-Details;
	bh=us4nlBEocs8sk2tlJAGyWCKocFla50A8qCxgXs5WaUM=;
	b=htLOFSWxAzNAD/Ws7CFINQarLNEpC5x1U1vmvhNRsimmnnpy/03M2NXPn2AG3E/pdIiQ
	 bKxsGB5utaK8trh5ngrghyuNuS50w7aikonTLfCwAb41+xbeXd+AI9/3Vs+3nht0lX5h7
	 IMeOOFV3lK3ASz43Wo4e9XOrCV/8gAIzqV4F/b/qOyn8UrS4x1UN7Uap1oXjDNmtODlSO
	 00LyLBCPhVhjnbTDE3Qu2Zaavb8ztERVQBln+jcUouqd6uOu2Jk6W8dJy/EUROWEJI8Ey
	 fBqqPbWF9ygqiqJb2cNgJTnOJmP76Gniah4CzGBQMNE4v8XbVvKNroMpD2MT5ZLJUfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=juniper.net;
	spf=pass smtp.mailfrom=juniper.net;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=aktGQc0U;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=OCUAm88G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
Received: from mx0b-002e3701.pphosted.com (mx0b-002e3701.pphosted.com [148.163.143.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADBAB606A31A;
	Thu, 10 Dec 2026 17:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADBAB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=juniper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=juniper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=aktGQc0U;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=OCUAm88G
Received: from pps.filterd (m0134423.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAD0VtN2465362;
	Thu, 10 Dec 2026 17:22:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	jnprhpepp0429; bh=us4nlBEocs8sk2tlJAGyWCKocFla50A8qCxgXs5WaUM=; b=
	aktGQc0UBihGAa9J/a68xJ8ug+Kq7HlBI0ElO1H4PpvXndTFGtLaTfm/lE1JvXu9
	Fmh8yeEFqT9pqoq5Tu35jaMbhZvYw8GoCBrH66h0FzPo+0+uW+kbFc67GoV3y/2F
	CbN9P6ZAWD1dNJPLp4AY03TzG3jDc7KxaOP0MQ8fvu0LRpWjoAh50335ipWP5tHt
	fJrM8OTJnMxYLPhj9PbFiDKDBAbSRGs9XKJyD8h3Skadp5Fptt8YT6Bj7PeJkRmv
	Evost4t+MfBjoivGyIfyVahpKNN00eLVlzrmYttqV78GGhGGh3UnF7t5HoV4j4+t
	ao5QFBOI/eIm6/cgnkrGmA==
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011003.outbound.protection.outlook.com [40.107.208.3])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4jfvk8kyv8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 17:22:15 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oqpyeQIJWud3L0FjG6chptycOtTT4PlvgKAaCdhxbt8IpVjwlpRqQnjDnGpc9Q6kVXblyreXdd5+185Fnv8A1HJZQD5IyaXLXRspT0WeaLG2oYOeSSc/ScYxM2a20qL6xdpnj6m4372zcCl2m1KLSSrEbjLJ+4FLAGUlMQ5399R3iY2l2xJFx6rOS8F7KuUXWjiMCtGTVVzNV3ODByuAEjZ4FTRBhweLHdbvPjVMiKT8ba0tYNjoUI27vvvImhl56QIr0URsFHMgkZ6Nb6HRZY3NIhQDT98qNHw+lZ1W5Q4JFouvW04S+CT8jZi0rZ3OVDJ6SlW7MyxD5CY4jVA8lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=us4nlBEocs8sk2tlJAGyWCKocFla50A8qCxgXs5WaUM=;
 b=hWcr+sNDenGRwiuXGCS2OzC5ayUZBWwXGROjOmFUkQXfjvEY6YbghwkN2FnYN2nCj3Zjg+XUX6odofz/+jwSN+6VYJgT/ZD/drhIjq+Gp3dtaw+Q5x3m7n0EVdE/3fX6xDW3KRo3n40nKhMiXPmpW4ePh9nTjvtw+429YQQVIWksRTwIPDB2O5a4dhMB1GfPM1KaIuoufsU8PFd9+upVNT+eCYI6LCRgJJpGfJVwDL0LhEypolzrU3c0i/hNZgOUN6Md7t053jJwdgLcig628tbSwlAnLRZYaMBtBmLpZKQARBOiFfteHCegT23X/Eeyj/km6ZOfLNb0bidZtb8b5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=juniper.net; dmarc=pass action=none header.from=juniper.net;
 dkim=pass header.d=juniper.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=us4nlBEocs8sk2tlJAGyWCKocFla50A8qCxgXs5WaUM=;
 b=OCUAm88GV8qZdKz+5uYpdyvBUmtKYmfXSKIKRFCV/8BxcPNJGpwXxDtBLetdsbE8qpPrK5jzVJi+gNp/RNmbVnIwvj0ARbyfQm4d85Dj/6nnGPPra1LhnWO0gOtP+9+AmHM9xv6pa3GboI+5VG1W08iP90C2czxrAmcJTp/jzu8k0jGKDW+GPW1oshWCROXUIVGWb41rn4i+2+1lshWEr2tUgT6Ngqg2mKeepjtAZs1Fz2wQnnJZRFDH1MVjunS/43SjjbB0xLiB1B1xRRU66IbpBznc7A9CxXgP455x7i80uiE542+vW6vs+AbQ9qn26fpBLlWTwxDqBjw/hbSWFw==
Received: from CC6PR05MB334553.namprd05.prod.outlook.com
 (2603:10b6:170:205::7) by DS4PR05MB762423.namprd05.prod.outlook.com
 (2603:10b6:8:505::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 17:22:11 +0000
Received: from CC6PR05MB334553.namprd05.prod.outlook.com
 ([fe80::c8a6:3754:bd16:5d78]) by CC6PR05MB334553.namprd05.prod.outlook.com
 ([fe80::c8a6:3754:bd16:5d78%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 17:22:11 +0000
From: Debjit Ghosh <dghosh@juniper.net>
To: Guenter Roeck <linux@roeck-us.net>
CC: Rob Herring <robh@kernel.org>, Charles Hsu <ythsu0511@gmail.com>,
        "linux-hwmon@vger.kernel.org" <linux-hwmon@vger.kernel.org>,
        Jonathan Corbet
	<corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap
	<rdunlap@infradead.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor
 Dooley <conor+dt@kernel.org>,
        "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>,
        "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>
Subject: Re: [PATCH v2 2/2] hwmon: pmbus/mpq8785: Add support for MPS mpq8645
 device
Thread-Topic: [PATCH v2 2/2] hwmon: pmbus/mpq8785: Add support for MPS mpq8645
 device
Thread-Index: AQHdiEQIR0HNqVjS3kC9DGJroVAUk7dWhWUA
Date: Thu, 10 Dec 2026 17:22:11 +0000
Message-ID: <FDB3E422-F9BD-410B-9594-1E8307B3A94B@juniper.net>
References: <20261210004134.3463111-1-dghosh@juniper.net>
 <20261210004134.3463111-3-dghosh@juniper.net>
 <bdf866d3-8922-43ee-9418-b4965c7ccaec@roeck-us.net>
In-Reply-To: <bdf866d3-8922-43ee-9418-b4965c7ccaec@roeck-us.net>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-mailer: Apple Mail (2.3864.700.51.1.4)
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=juniper.net;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CC6PR05MB334553:EE_|DS4PR05MB762423:EE_
x-ms-office365-filtering-correlation-id: f5104f45-6db6-4c22-6839-08df56e2203a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|11063799006|56012099006|4143699003|3023799007|38070700021|22082099003|18002099003|261021121427099003|261102123227099003|261028144727099003|10067099003|261026140227099003|261009223027099003|261021123027099003|261026121527099003|261022075727099003|261022105027099003;
x-microsoft-antispam-message-info:
 eIJIzLRDz0Yt3AbgulyutKKIxv/2H3TWu8TOwUpsIDVBVY9nhpMLimMROzemvfcff9vr9v9IYkNRifOa8SomO2mvxiJh+6NOzqvW206gUXErItucDEyAnEgcZtpk1DZWqoBgH1OC6KkLJHUhY307OqT90bfFbaI9KPSUHdyTY02DVpN5t8W4WgozZWjmQwTQR+LA0Pz6CSoAoV1CBeuDvhf2lxIps8AVHSZDx6ZDXFm/qMi6it6iUeXsbfMim/wp+CvgPen2W+eR9V070P8gd2SxhG/zlktvpaAwTiJc2uOQoNdDAUDGwOGKJbrfvVQaxpuJKpEpWmOOBu0Rvo6j5b6bW6d3umBiFPPJ4l+M9jJX1hsVrMXcVXIUWWlnY1DFP6qR8X2KGwhcWCS3Pxgv/gNotEiUjP/Jow5ga7W+VXHmeN/SwgpcDsz0MlX6bszj0zq9ZSf88mvRp2+BmRvqep/tE5asHOBG8nlVeBOZ74231hQnuAC48b+JMawhHX5Suuymb2DM+Vdhjq01zjhw75hWqzFVildRYqwFxAIertQTwZCtctWjLRjYbHLbh2iiv4j9VobeJrsf8+rLSrUyYGUCJWivWXsrcIyGTsKXIanbHSG46EK1BBYRjz8CGnWLmMRO727zlopDpf1Jxbpw6yWW6NlCgyq8EprLYezhaXc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CC6PR05MB334553.namprd05.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(56012099006)(4143699003)(3023799007)(38070700021)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261028144727099003)(10067099003)(261026140227099003)(261009223027099003)(261021123027099003)(261026121527099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?M01FTnA4eEw4OUYvaXdqSzMwUGREYjRnMUl3MENoKzFGeWhENU5JTnNsSkpD?=
 =?utf-8?B?dEs3S3B1Q3NVZUFCSjBuM0p1Q05Jb2xrZzROdnRqUCtlYk1XbFA5dmpTS0Yy?=
 =?utf-8?B?WWw0WDJ0VjJyTmRLVkVEU043dlUyejQ1YmVON1VMQ1F1eFpRQklXWE9vTUdy?=
 =?utf-8?B?NjNqcUpDUmVoUUl1Uk9TSjJmZHZtUnRTelREb3hoNUVUYXNwbFdwUGZ5dmU2?=
 =?utf-8?B?WDFzaDUvMDliL3BzRnhSVjRxdjZpZlJDMGszVEl0eWFRYjFFN05FNEtQSjFn?=
 =?utf-8?B?QUkzWmRsUTZvUzMwRjdaZnZua2FxV0V6NlZpdE1JdDFjbWJxdTdUR0MyajNu?=
 =?utf-8?B?WGNWcUVKVk90c3Y5emFpUUpHRlVEOVBUVlpGamxLSnU2Q3NTWktyZW9PN05Q?=
 =?utf-8?B?TjgraWxyU3pUZ09wNUd6Zk93SzBGRlh5WGZHZHZSbFc4d3Fkb3h5eHlubXgw?=
 =?utf-8?B?WnZEK1VtL0RBK1g4QW03WHAwb2xhcDZrSXNwVFd4N3IwNTBYYlY2VFV5MlhU?=
 =?utf-8?B?QzBuaWlxbkNRaWZ6N2IxV1kwWER2K3RhV3d2R21FcXBMc0FnR0djcVhzMVBR?=
 =?utf-8?B?U3hZUi9jc1dQWXhuUlQyb0hFd0o4d010S0hOdXh2dHVIOUVNajNFOW8xamR0?=
 =?utf-8?B?SFFtdEVQWW1JMU41a3NPUFF4NCt4bmd4S3A3cGE2Rm1ncFJGcXB3QktLcW9x?=
 =?utf-8?B?RnI5c2xlb3pPUHJ1YzJkNTVISCtJWjBSWCtJSUxTUy82YTBTRTRGczJXNk1k?=
 =?utf-8?B?QVNIKytwUG5RaHZvL2FSVXNCcDBPNm84LzFDYlVzK055blpnd09VazVnY2E4?=
 =?utf-8?B?bld1VUp3VFVPTnQwWG45T0gwenA5eENGVjg3VmVXWkJJc1VFbzhEOUh2WWp3?=
 =?utf-8?B?bElUZnZiRDF0WUc3ZTl2RmFNNHhYMGx4WHRsN29rM1RPcVR3MjJrYkJ0Q1p3?=
 =?utf-8?B?d1piYXRpWVNVd210SVZoUDF2bEVoMkhXOFNBaCt4U210UmRrUC9rYXJibGtN?=
 =?utf-8?B?eUd1SlNhMVVKSU56QVc2dVA4RTZlemJ3UkVCWWYxanM0ek9KcXphY3FwcWND?=
 =?utf-8?B?VVRUdG1HeEtuREFvcVQ1ZkYzdWdSOEl1QzU0d2ZHVitxS21ORTEwMi9DYmJx?=
 =?utf-8?B?cWRRV1kvNkd5YkVOc25qZjJJa1JSRVRHUGx3aHM3c2NDdUxoRk5ldyt6aUhL?=
 =?utf-8?B?ck9BTFZvb1UyY2t6WWFtWmk3VGdRRzFJTGtJa3NoTHRPN1NKN3B0SWxNdU9W?=
 =?utf-8?B?T3R6azF5di9WOGNwb0lJM0R5YjNVWEFMUTYvdTYvMWN5YXJyeVF3bGxFdW0w?=
 =?utf-8?B?dXBXenpicVVOWjY1SXRGb21KeHF6UXF4d1M1UktCeWcvZTJEWG5vQVJrbm9R?=
 =?utf-8?B?cWk0elIreXhXTzJxbWQzVGkzeW8rMzJNNG0zc0M5TU1DYXFLNDNLNWJ4VUg2?=
 =?utf-8?B?RHJBQ1N3NG5SekhMVEV6QmlKQmREcmNHYUJQSC95VVFuWVROcXpvalppVFR4?=
 =?utf-8?B?WnA0b0hsYU8ycHkxSHlSRWplcWtjMUZ1RHZDQ1VpQWpPUmJBM3E2MG5KSHh2?=
 =?utf-8?B?RG1uQXdWQWhXL2Z1U2FSVms3alAwN241cWlKc1JrUWxTYVd2Y1JOOUg4czRZ?=
 =?utf-8?B?WnhSQUxNSDNyaGErSVZKZDJVQ2NEUFVBdWdDR2hhUU9FUDhOQ0NMaFAzelpE?=
 =?utf-8?B?bXQyUERwc1B0dHUyWkNJdk5CeWdEUEpaNHhtYlEwZjdQSW9rWTRzdlFiZDhS?=
 =?utf-8?B?dmROY0xibmJWbHd1UHlFVGEwVnFTbmJuQndJdGQ3Z1NFMmVrcjJMSDFJbXJF?=
 =?utf-8?B?UGZBNEx0K3g0N2lpeXhrcUhSdHdFbDRVOEhDQVlUL3hWclRXbHhRYWEyWnNp?=
 =?utf-8?B?VDRjdTJRNnFHMlRQR1JhekdtanVzZnpmU1l5Y3ExS202Q2cyVkNpbDVrc0tm?=
 =?utf-8?B?aTJFbkM3b0NzSmU5NHhiZzRZRDF6UmppTWMxOWdZblc2a0RFTS94c0l2OWI2?=
 =?utf-8?B?Q3pEdi9TLzBPLzM1WFgwU0dUeUptOEM0Um9IZFdRSXdHb044c3ZCSmFvbnhV?=
 =?utf-8?B?Skk4K0JCekVYQWRsOTJUL05LZGV3YldoQk1sV2o0UVRMOCs2RVJEOGwzck1Q?=
 =?utf-8?B?UkY1U0RwYkRIeG1VL2hDSm9YSDhwQlAxTnB0aHBuZjgySXN6ZDdSRFpnQWFG?=
 =?utf-8?B?czh3VHoxNXlZeVkzc2U4ZmtONlpWUjRzYzQyQ0pQRmk2bXNOUU0vbCtMdFcz?=
 =?utf-8?B?TGVYcHRmSDlxVDZqMVpSaHNhTGtyZVpaclpraXRjOXMzN2xTb0IyclluZEpU?=
 =?utf-8?B?U1Z6Vi95bmhIajJ0UEZGaGp4YkNXMUNZNEVtaXpubkZTWWpUa1gxQT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <590484576D64594E8A17AC74A2B50CDA@namprd05.prod.outlook.com>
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
	GbHaEKSpgpYXSHj02cOl4hm8oqFsPH/ZHOd70ACXhW1/b+zdEj+KCgX4YdsxXS3qljaiw+PnAlYz1a0yrz6QgJJGOPNJ5Rw69Uu9G5CIlGl3W8QDDcHpypvYo/Ic5FHU8RpYfpfydU5e59oTxspTtQ6D4KQ7Se1mmwsSCBMp9bABJR1CuRhCHNcB/hp4XIp2McDD0M78fRsLBAY+GK3ee490EpusoQ/Uoa2RXyN2dIjhZXfl5eaiSZUi4/NZcDirQz0gFaaToiFW/lZQ7c8bp729xonUxTOA1QGZCqX1/qXKOOAzoZ7HUN3Ie+JysoqU1AnxvestjSPpUQkF9DMl4g==
X-OriginatorOrg: juniper.net
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CC6PR05MB334553.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f5104f45-6db6-4c22-6839-08df56e2203a
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 17:22:11.2783
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: J8GYDbTI8MTBTnGTOPLwnXRvFgzbWYmyf4zDavBZUd7R6QsRHTQRxqgsCkcanGR7E80ksSIamCxANAe+Ij9C/Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR05MB762423
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2OSBTYWx0ZWRfXwhlUXCcQG5CP
 eF1g+6SXJnBjapFsJ+HIxyV86HlawZ0xRthDI9jDbhYDHYfqtwLZ69oGc63NDzMqeEKcgYy1JIX
 pW5aDK5Sh4ZuR3xJoCUP6GnxyF1Gr7LHxHKjt0lleLeuFol6fzVOodY5WVwj4S9Avpgk4JgqZKV
 KPYc9IedlcOrOAA2P4KK+iPg6AXLWc1kcL0jSEVbISTADEMD2eZcGdqJUTe28xDs5hA7tAJpizi
 zSviWUJEKJxCfTHCuuZAGHowZQYFHX522tw4J5r6P2TuxwBKb0PyUaOAsV2fApqgvnOobnCDPEc
 TUrTKSmP0AcpTzJGKCoUN/l2TNGg575UTj3a3bvF5HnZtlCfNoezcjdw4f/xjGZhBIIEr9tubEN
 m69a9YEYiSVjeW6swaFmYtydQuv9PFCk6/WCTnl2h3VmCtY3gsKenBE7chVoJp/nrs3UflGMtY4
 JFUay8sAVUljGIriuaw==
X-Proofpoint-GUID: s01kH6l_kpXYwnsJHpPzwUp4HiUcf6EG
X-Proofpoint-ORIG-GUID: s01kH6l_kpXYwnsJHpPzwUp4HiUcf6EG
X-Authority-Analysis: v=2.4 cv=K7G3jCWI c=1 sm=1 tr=0 ts=6b1adfc7 cx=c_pps
 a=8jXpZF9zWVkTg+MA9bOgkg==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=rhJc5-LppCAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=gQcMVamqm3wCPoSYhaRC:22 a=g3u0LPWLDYfGfufhFw6-:22 a=VwQbUJbxAAAA:8
 a=KtC3Zy30AAAA:8 a=_jlGtV7tAAAA:8 a=MvuuwTCpAAAA:8 a=zih_6NPLJ2QoLvvDoTAA:9
 a=QEXdDO2ut3YA:10 a=ZiCp3jveahJobFVY1DVN:22 a=nlm17XC03S6CtCLSeiRr:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2OSBTYWx0ZWRfXyo2XSZCkWJnw
 GPJSlBBvIUdKMpm/CBmRHM68cY79I3XSAInov/jNdf7eM1LG3GSPATwK0UOxNVQmKtqfRm3Sd2o
 fzNrdvI99fE5XfutWdKP9iWSSwdwD4w=
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Reason: orgsafe
X-Proofpoint-Spam-Details: rule=outbound_safe policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=orgsafe scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100069

SGkgR3VlbnRlciwNCg0KDQo+IE9uIERlYyA5LCAyMDI2LCBhdCA1OjE14oCvUE0sIEd1ZW50ZXIg
Um9lY2sgPGxpbnV4QHJvZWNrLXVzLm5ldD4gd3JvdGU6DQo+IA0KPiBIaSBEZWJqaXQsDQo+IA0K
PiBPbiAxMi85LzI2IDE2OjQxLCBEZWJqaXQgR2hvc2ggd3JvdGU6DQo+PiBGcm9tOiBEZWJqaXQg
R2hvc2ggPGRlYmppdC5naG9zaEBocGUuY29tPg0KPj4gTVBTIE1QUTg2NDUgaXMgYSBmdWxseSBp
bnRlZ3JhdGVkLCBoaWdoLWZyZXF1ZW5jeSwgc3luY2hyb25vdXMgYnVjaw0KPj4gY29udmVydGVy
IGFuZCBvZmZlcnMgYSB2ZXJ5IGNvbXBhY3Qgc29sdXRpb24gdGhhdCBhY2hpZXZlcyB1cCB0byAz
MEEgb2YNCj4+IG91dHB1dCBjdXJyZW50IHBlciBwaGFzZS4gVGhlICdQJyB2YXJpYW50IGlzIFBN
QnVzICgxLjMpIGNvbXBsYWludC4NCj4+IFNpZ25lZC1vZmYtYnk6IERlYmppdCBHaG9zaCA8ZGVi
aml0Lmdob3NoQGhwZS5jb20+DQo+IA0KPiBJIGhhdmUgYW5vdGhlciBwYXRjaCBwZW5kaW5nIGZv
ciB0aGUgc2FtZSBkcml2ZXIsIGFkZGluZyBzdXBwb3J0IGZvciBNUFE4NzQ2Lg0KPiBJdCBlc3Nl
bnRpYWxseSBjbGFpbXMgKG9yIGF0IGxlYXN0IHN1Z2dlc3RzKSB0aGF0IHNjYWxpbmcgb2YgdmFy
aW91cyBsaW1pdA0KPiBhdHRyaWJ1dGVzIGZvciBtcHE4Nzg1IGlzIHdyb25nLg0KPiANCj4gaHR0
cHM6Ly9wYXRjaHdvcmsua2VybmVsLm9yZy9wcm9qZWN0L2xpbnV4LWh3bW9uL3BhdGNoLzIwMjYx
MjA5MDMzNjM2LjE0ODE2NTgtMi13ZW5zd2FuZ0B5ZWFoLm5ldC8gIA0KPiBBc3N1bWluZyAoaG9w
aW5nKSB5b3UgaGF2ZSBkYXRhc2hlZXRzLCBjYW4geW91IHRha2UgYSBsb29rID8NCg0KVW5mb3J0
dW5hdGVseSwgSSBkb24ndCBoYXZlIG1wcTg3NDYgZGF0YXNoZWV0IGFuZCBpdCdzIGFsc28gbm90
IHB1YmxpY2x5DQphdmFpbGFibGUuDQoNCkhvd2V2ZXIsIEkgZGlkIHJldmlldyB0aGUgZXhpc3Rp
bmcgbXBxODc4NSAoYW5kIG1wcTg3NDYgY2xhaW1zIHRvIGhhdmUgc2ltaWxhcg0KZnVuY3Rpb25h
bGl0eSkgYW5kIHRoZSBzY2FsaW5nIGZhY3RvciBtZW50aW9uZWQgaW4gdGhlIHBhdGNoIHNlZW1z
IHRvIGJlIGNvcnJlY3QNCi0gcGVyIG1wcTg3ODUgc3BlYywgc2NhbGluZyBvZiBQTUJVU19WSU5f
T1ZfWFhYIGlzIGNhbGN1bGF0ZWQgdG8gYmUgOCAoMjAwLzI1KQ0KYW5kIFBNQlVTX0lPVVRfT0Nf
WFhYIGlzIDE2ICgxMDAwLzYyLjUpLg0KDQpJZiB0aGUgc3VibWl0dGVyIGlzIGFibGUgdG8gc2hh
cmUgbXBxODc0NiBkYXRhc2hlZXQsIEkgY2FuIHRha2UgYSBsb29rLg0KDQoNClJlZ2FyZHMsDQri
gJREZWJqaXQNCg0KDQo+IA0KPiBUaGFua3MsDQo+IEd1ZW50ZXINCj4gDQo+PiAtLS0NCj4+IENo
YW5nZXMgaW4gdjI6DQo+PiAtIG5vIGNoYW5nZQ0KPj4gIERvY3VtZW50YXRpb24vaHdtb24vbXBx
ODc4NS5yc3QgfCA3ICsrKysrKysNCj4+ICBkcml2ZXJzL2h3bW9uL3BtYnVzL0tjb25maWcgICAg
IHwgNSArKystLQ0KPj4gIGRyaXZlcnMvaHdtb24vcG1idXMvbXBxODc4NS5jICAgfCA2ICsrKysr
LQ0KPj4gIDMgZmlsZXMgY2hhbmdlZCwgMTUgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkN
Cj4+IGRpZmYgLS1naXQgYS9Eb2N1bWVudGF0aW9uL2h3bW9uL21wcTg3ODUucnN0IGIvRG9jdW1l
bnRhdGlvbi9od21vbi9tcHE4Nzg1LnJzdA0KPj4gaW5kZXggMTk4ZDVkZmQ3YzMwLi5jYWIxYzAw
NWQ1NzggMTAwNjQ0DQo+PiAtLS0gYS9Eb2N1bWVudGF0aW9uL2h3bW9uL21wcTg3ODUucnN0DQo+
PiArKysgYi9Eb2N1bWVudGF0aW9uL2h3bW9uL21wcTg3ODUucnN0DQo+PiBAQCAtNyw2ICs3LDcg
QEAgU3VwcG9ydGVkIGNoaXBzOg0KPj4gICAgICAqIE1QUyBNUE0zNjk1IGZhbWlseQ0KPj4gICAg
KiBNUFMgTVBNODI1MDQNCj4+ICsgICogTVBTIE1QUTg2NDVQDQo+PiAgICAqIE1QUyBNUFE4Nzg1
DQo+PiAgICAgICAgUHJlZml4OiAnbXBxODc4NScNCj4+IEBAIC0zMiw2ICszMywxMiBAQCBUaGUg
ZGV2aWNlIGNhbiBhbHNvIG9wZXJhdGUgaW4gcGFyYWxsZWwgd2l0aCB0aGUgTVBNMzY5NS0xMDAg
YW5kIGFkZGl0aW9uYWwNCj4+ICBNUE04MjUwNCBkZXZpY2VzIHRvIHByb3ZpZGUgYSBoaWdoZXIg
b3V0cHV0IGN1cnJlbnQuIFRoZSBNUE04MjUwNCBvcGVyYXRlcw0KPj4gIGF0IGhpZ2ggZWZmaWNp
ZW5jeSBhY3Jvc3MgYSB3aWRlIGxvYWQgcmFuZ2UuDQo+PiAgK1RoZSBNUFE4NjQ1UCBpcyBhIGZ1
bGx5IGludGVncmF0ZWQsIFBNQnVzLWNvbXBhdGlibGUsIGhpZ2gtZnJlcXVlbmN5LCBzeW5jaHJv
bm91cw0KPj4gK2J1Y2sgY29udmVydGVyLiBUaGUgTVBRODY0NVAgb2ZmZXJzIGEgdmVyeSBjb21w
YWN0IHNvbHV0aW9uIHRoYXQgYWNoaWV2ZXMgdXAgdG8NCj4+ICszMEEgb2Ygb3V0cHV0IGN1cnJl
bnQgcGVyIHBoYXNlLCB3aXRoIGV4Y2VsbGVudCBsb2FkIGFuZCBsaW5lIHJlZ3VsYXRpb24gb3Zl
ciBhDQo+PiArd2lkZSBpbnB1dCBzdXBwbHkgcmFuZ2UuIFRoZSBNUFE4NjQ1UCBvcGVyYXRlcyBh
dCBoaWdoIGVmZmljaWVuY3kgb3ZlciBhIHdpZGUNCj4+ICtvdXRwdXQgY3VycmVudCBsb2FkIHJh
bmdlLg0KPj4gKw0KPj4gIFRoZSBNUFE4Nzg1IGlzIGEgZnVsbHkgaW50ZWdyYXRlZCwgUE1CdXMt
Y29tcGF0aWJsZSwgaGlnaC1mcmVxdWVuY3ksIHN5bmNocm9ub3VzDQo+PiAgYnVjayBjb252ZXJ0
ZXIuIFRoZSBNUFE4Nzg1IG9mZmVycyBhIHZlcnkgY29tcGFjdCBzb2x1dGlvbiB0aGF0IGFjaGll
dmVzIHVwIHRvDQo+PiAgNDBBIG91dHB1dCBjdXJyZW50IHBlciBwaGFzZSwgd2l0aCBleGNlbGxl
bnQgbG9hZCBhbmQgbGluZSByZWd1bGF0aW9uIG92ZXIgYQ0KPj4gZGlmZiAtLWdpdCBhL2RyaXZl
cnMvaHdtb24vcG1idXMvS2NvbmZpZyBiL2RyaXZlcnMvaHdtb24vcG1idXMvS2NvbmZpZw0KPj4g
aW5kZXggMGYxNjA1OTNhMWIzLi4yMDZhZmRjMjRjZjIgMTAwNjQ0DQo+PiAtLS0gYS9kcml2ZXJz
L2h3bW9uL3BtYnVzL0tjb25maWcNCj4+ICsrKyBiL2RyaXZlcnMvaHdtb24vcG1idXMvS2NvbmZp
Zw0KPj4gQEAgLTY1MSwxMCArNjUxLDExIEBAIGNvbmZpZyBTRU5TT1JTX01QUTgyRDAwDQo+PiAg
ICBiZSBjYWxsZWQgbXBxODJkMDAuDQo+PiAgICBjb25maWcgU0VOU09SU19NUFE4Nzg1DQo+PiAt
IHRyaXN0YXRlICJNUFMgTVBRODc4NSINCj4+ICsgdHJpc3RhdGUgIk1QUyBNUFE4Nzg1IGFuZCBj
b21wYXRpYmxlcyINCj4+ICAgaGVscA0KPj4gICAgSWYgeW91IHNheSB5ZXMgaGVyZSB5b3UgZ2V0
IGhhcmR3YXJlIG1vbml0b3JpbmcgZnVuY3Rpb25hbGl0eSBzdXBwb3J0DQo+PiAtICBmb3IgcG93
ZXIgbWFuYWdlbWVudCBJQyBNUFMgTVBRODc4NS4NCj4+ICsgIGZvciBwb3dlciBtYW5hZ2VtZW50
IElDIE1QUyBNUE0zNjk1LCBNUE0zNjk1LTI1LCBNUE04MjUwNCwgTVBRODY0NVANCj4+ICsgIGFu
ZCBNUFE4Nzg1Lg0KPj4gICAgICBUaGlzIGRyaXZlciBjYW4gYWxzbyBiZSBidWlsdCBhcyBhIG1v
ZHVsZS4gSWYgc28sIHRoZSBtb2R1bGUgd2lsbA0KPj4gICAgYmUgY2FsbGVkIG1wcTg3ODUuDQo+
PiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9od21vbi9wbWJ1cy9tcHE4Nzg1LmMgYi9kcml2ZXJzL2h3
bW9uL3BtYnVzL21wcTg3ODUuYw0KPj4gaW5kZXggYmJkZTU1MDI4MjkwLi42ZmRlYjFkMWJlNjAg
MTAwNjQ0DQo+PiAtLS0gYS9kcml2ZXJzL2h3bW9uL3BtYnVzL21wcTg3ODUuYw0KPj4gKysrIGIv
ZHJpdmVycy9od21vbi9wbWJ1cy9tcHE4Nzg1LmMNCj4+IEBAIC0xMiwxMiArMTIsMTMgQEANCj4+
ICAgICNkZWZpbmUgTVBNODI1MDRfUkVBRF9URU1QRVJBVFVSRV8xX1NJR05fUE9TIDkNCj4+ICAt
ZW51bSBjaGlwcyB7IG1wbTM2OTUsIG1wbTM2OTVfMjUsIG1wbTgyNTA0LCBtcHE4Nzg1IH07DQo+
PiArZW51bSBjaGlwcyB7IG1wbTM2OTUsIG1wbTM2OTVfMjUsIG1wbTgyNTA0LCBtcHE4NjQ1cCwg
bXBxODc4NSB9Ow0KPj4gICAgc3RhdGljIHUxNiB2b2x0YWdlX3NjYWxlX2xvb3BfbWF4X3ZhbFtd
ID0gew0KPj4gICBbbXBtMzY5NV0gPSBHRU5NQVNLKDksIDApLA0KPj4gICBbbXBtMzY5NV8yNV0g
PSBHRU5NQVNLKDExLCAwKSwNCj4+ICAgW21wbTgyNTA0XSA9IEdFTk1BU0soOSwgMCksDQo+PiAr
IFttcHE4NjQ1cF0gPSBHRU5NQVNLKDksIDApLA0KPj4gICBbbXBxODc4NV0gPSBHRU5NQVNLKDEw
LCAwKSwNCj4+ICB9Ow0KPj4gIEBAIC0xMTMsNiArMTE0LDcgQEAgc3RhdGljIGNvbnN0IHN0cnVj
dCBpMmNfZGV2aWNlX2lkIG1wcTg3ODVfaWRbXSA9IHsNCj4+ICAgeyAubmFtZSA9ICJtcG0zNjk1
IiwgLmRyaXZlcl9kYXRhID0gbXBtMzY5NSB9LA0KPj4gICB7IC5uYW1lID0gIm1wbTM2OTUtMjUi
LCAuZHJpdmVyX2RhdGEgPSBtcG0zNjk1XzI1IH0sDQo+PiAgIHsgLm5hbWUgPSAibXBtODI1MDQi
LCAuZHJpdmVyX2RhdGEgPSBtcG04MjUwNCB9LA0KPj4gKyB7IC5uYW1lID0gIm1wcTg2NDVwIiwg
LmRyaXZlcl9kYXRhID0gbXBxODY0NXAgfSwNCj4+ICAgeyAubmFtZSA9ICJtcHE4Nzg1IiwgLmRy
aXZlcl9kYXRhID0gbXBxODc4NSB9LA0KPj4gICB7IH0NCj4+ICB9Ow0KPj4gQEAgLTEyMiw2ICsx
MjQsNyBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IG9mX2RldmljZV9pZCBfX21heWJlX3VudXNlZCBt
cHE4Nzg1X29mX21hdGNoW10gPSB7DQo+PiAgIHsgLmNvbXBhdGlibGUgPSAibXBzLG1wbTM2OTUi
LCAuZGF0YSA9ICh2b2lkICopbXBtMzY5NSB9LA0KPj4gICB7IC5jb21wYXRpYmxlID0gIm1wcyxt
cG0zNjk1LTI1IiwgLmRhdGEgPSAodm9pZCAqKW1wbTM2OTVfMjUgfSwNCj4+ICAgeyAuY29tcGF0
aWJsZSA9ICJtcHMsbXBtODI1MDQiLCAuZGF0YSA9ICh2b2lkICopbXBtODI1MDQgfSwNCj4+ICsg
eyAuY29tcGF0aWJsZSA9ICJtcHMsbXBxODY0NXAiLCAuZGF0YSA9ICh2b2lkICopbXBxODY0NXAg
fSwNCj4+ICAgeyAuY29tcGF0aWJsZSA9ICJtcHMsbXBxODc4NSIsIC5kYXRhID0gKHZvaWQgKilt
cHE4Nzg1IH0sDQo+PiAgIHt9DQo+PiAgfTsNCj4+IEBAIC0xNDgsNiArMTUxLDcgQEAgc3RhdGlj
IGludCBtcHE4Nzg1X3Byb2JlKHN0cnVjdCBpMmNfY2xpZW50ICpjbGllbnQpDQo+PiAgIGNhc2Ug
bXBtMzY5NToNCj4+ICAgY2FzZSBtcG0zNjk1XzI1Og0KPj4gICBjYXNlIG1wbTgyNTA0Og0KPj4g
KyBjYXNlIG1wcTg2NDVwOg0KPj4gICBpbmZvLT5mb3JtYXRbUFNDX1ZPTFRBR0VfT1VUXSA9IGRp
cmVjdDsNCj4+ICAgaW5mby0+bVtQU0NfVk9MVEFHRV9PVVRdID0gODsNCj4+ICAgaW5mby0+YltQ
U0NfVk9MVEFHRV9PVVRdID0gMDsNCj4gDQoNCg==
