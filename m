Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796169533;
	b=Syc7LgAraemIX6Wbb4cTGG6wSxJ5nYqjHC5bYT98EhE+ggTq9fZj/GM42B7DAZx3Cdx1
	 yT9OCOWyX3Bt9T1wkYfcO736wfLrV6/4RqUu+JUXdl9KDKOYAyZjmKTqWEF6QmSs2RUVI
	 /Ar/Skj2ciCa/49Rm5L2XDgfg4AVW4+Xo/6mgCxuk6uLfycxGKyalx5+ZVdeyK4KlBrw1
	 CtbeHpEdwERZsq7kDgXypAx8V0gtFrfVPqHqwWm4IAIPTLzq/1OiOMjCZ4Z/6XqUzzNq3
	 e93t7z41ymNMuFnsoBLmkBHyGrhcExGCwFqdk7KkuRfasudG2piawzW99qw5LEWUqcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169533;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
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
	 X-Proofpoint-Reinject:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6QmAHIaXNiR4NCGKepZTv0Ft7wVqEvrax+lHgXAql2M=;
	b=No6bmXRZ5RBxSk08ejEHfZfiFs1sjF7qN/YqflGUFbEWmsT/N1rD3dgdD59IK0GXvvNj
	 HT22v9qfTToE5jeOthiCVzHoeonUr4WM+oNMavK6TrPtUbBws5Yhmv4nlVkPAODejzhkp
	 N+ODcSCwBCiLe62yRRLtGSYoEjEjGaRyhQtFqK6oA8IIX/9et27ybeuWNAphkxwYMtWcD
	 aeazPdoB6paQRHY2q116k44gkQvL9auj1Gk1R+fv/U8vMv/17J4YkbzmbmNyHzy94tJ+9
	 8FlDETuq4m+52jdMoJ7B2Vin33JH3tQmVBGaMO7bpc61u1md18C0c3DXtCgiogXT10Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=B5ujRMRP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E4D7606A31A;
	Tue,  1 Dec 2026 23:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E4D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=B5ujRMRP
Received: from pps.filterd (m0134421.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1NUjlk1037850;
	Tue, 1 Dec 2026 23:58:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=cc
	:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pps0720; bh=6QmAHIaXNiR4NCGKepZTv0Ft7wVqEvrax+lHgXAql2M=; b=B5uj
	RMRPwRCxo3ZRiZR9Q+yJUApIzgLwFiv38IXu77qa0Ykb3m+Y00B3enEXClb9fKsU
	WCXeXe59pqUGpVzdqKRA/vFtckjxY7sJhn8IK9p+TF7lkCUshUVn26Yk3zb4Gu1x
	9xUlOlNWHTlflaxL/Ygb9UsqI4pwwgBMmHmVUOC4Y+h+m3S/H/qs+dZAUpN2xDm8
	p1WZFrXOrKLg01TskbjL/ov52VTEjZc5b5nFTZM6qL7cvh0mo06QBPerBgsQbkPI
	Hnlbnxlkhl0fdj2/YoA00qKpjxxYNi50yF90gfvy7aGt5UZ/Ao4rpMg2vUPOzz3/
	qwqXMSGhnNImJdz/2g==
Received: from p1lg14879.it.hpe.com (p1lg14879.it.hpe.com [16.230.97.200])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4ja2cgvtmb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 23:58:38 +0000 (GMT)
Received: from p1wg14925.americas.hpqcorp.net (unknown [10.119.18.114])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by p1lg14879.it.hpe.com (Postfix) with ESMTPS id A33DF1319A;
	Tue,  1 Dec 2026 23:58:37 +0000 (UTC)
Received: from p1wg14927.americas.hpqcorp.net (10.119.18.117) by
 p1wg14925.americas.hpqcorp.net (10.119.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43; Tue, 1 Dec 2026 11:58:37 -1200
Received: from p1wg14925.americas.hpqcorp.net (10.119.18.114) by
 p1wg14927.americas.hpqcorp.net (10.119.18.117) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43; Tue, 1 Dec 2026 11:58:36 -1200
Received: from p1wg14919.americas.hpqcorp.net (16.230.19.122) by
 p1wg14925.americas.hpqcorp.net (10.119.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43 via Frontend Transport; Tue, 1 Dec 2026 11:58:36 -1200
Received: from PH0PR07CU006.outbound.protection.outlook.com (192.58.206.35) by
 edge.it.hpe.com (16.230.19.122) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.43; Tue, 1 Dec
 2026 11:58:36 -1200
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SEBr6Ud/xWqN8rbWOGaahHHlw9va8RDsLaFI1vxrudPDZEg2y5IdiBpmKlVQd2r9mZAQmbQL/tMXw9c2evBo8qFvGxSeS3QBy713DZShah5JLDj/kgfEhdMd7ysKSItWJ+08EZ9P9URhXYjM24Hc1KZWKxlfZ2YLWCOOmCK/mHQJW35pF+3T2BnHF2+TE6YC8u9v8KDGqMK2W5+dY402hS2NhRmHTxxkKETfMlQ4RDLZb1GUUeZ2rrNHGpIuyzMBM3xoikx4lwBxGPxKDeo7OKWrwDh9bEDAF8e7EqczrHdxa9GYU42ELQBPiXDd1whIJwxDhrIAnDbVW1W22B+hJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6QmAHIaXNiR4NCGKepZTv0Ft7wVqEvrax+lHgXAql2M=;
 b=EwF1tFGDXhX6sWnaz1BpPCZ+pyTl4qGaLnpDercdxrXpM3ygDXlQ0em/wWu4lCzSwiujQJCnK0mbUtZtR58+RvreaeKtrYc4JZJaUwRM0aIio/y02RqolzL2hx1XFGbbUApWjqZqfItcSALshDSmX1Xyxf6I6y/auBl3D/d/Vm+WF3wY0jeT4EJLHRE0JnIv/QRkwIbR73aFs24iZTvlGrWVS+N7cL2CIfgsSQvQGtCiVZI55a+uXxWK7FRML21tM42l8GnzC0YB+8WGj7iW+oR/k6iXDfjpa2vGPtRQLB/n0WVTK0XjcAhPPDQolwnFSXbyrR3/b/W2fGsWnJL1iQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=hpe.com; dmarc=pass action=none header.from=hpe.com; dkim=pass
 header.d=hpe.com; arc=none
Received: from MW4PR84MB1803.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:303:1b2::19)
 by CY5PR84MB3074.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:930:2a::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 23:58:32 +0000
Received: from MW4PR84MB1803.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::da5e:5622:f454:97d4]) by MW4PR84MB1803.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::da5e:5622:f454:97d4%6]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 23:58:32 +0000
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
Subject: Re: [PATCH 1/3] hwmon: (max20751): Add support for MAX20754
Thread-Topic: [PATCH 1/3] hwmon: (max20751): Add support for MAX20754
Thread-Index: AQHdgcNI1GuHMkpFJEG6rC0TGqcI+7dIhawAgABIM4CAAA5LAA==
Date: Tue, 1 Dec 2026 23:58:32 +0000
Message-ID: <8C69F66A-6E28-438C-9EFD-91AC955E5E43@hpe.com>
References: <20261201183859.2704824-1-dghosh@juniper.net>
 <20261201183859.2704824-2-dghosh@juniper.net>
 <sashiko-outbox-243998@kernel.org>
 <bd7be2cd-3fdd-42fe-a682-4fb2490de285@roeck-us.net>
In-Reply-To: <bd7be2cd-3fdd-42fe-a682-4fb2490de285@roeck-us.net>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=hpe.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR84MB1803:EE_|CY5PR84MB3074:EE_
x-ms-office365-filtering-correlation-id: 1207c80e-bc22-4a92-21d5-08df5007014c
x-ld-processed: 105b2061-b669-4b31-92ac-24d304d195dc,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|38070700021|10067099003|56012099006|261026140227099003|261022105027099003|261028144727099003|261026121527099003|261009223027099003|22082099003|18002099003|4143699003;
x-microsoft-antispam-message-info: R1X+OhXCHVSReWBqTwMSFxA6289wSwX4oDYa1Qt6hkq7XMSE79M3i/+fOoFn8vTa5drALjbjpiOoH7V0cQ2culMjfsBmVU9yrXGh5AjInhyS2ZqmyRLx+bisYUc/Ba3qiMlbcStoXn5jI5mNcA28rnThVd/9gCDyi7INBxKMD2qwe+/zAkIX34ruW6ApJyquy4OtSrDkFRLbCjovpifMAUSctd8ErgsLpkrUux/J+5HCb35g56RjKyiSfAyyd8t071+ujTrxaFVfhExExT5eZsyp9ap7KAeBGLvlxDUMknKCK4LOu7CiDMTeKh2x3eL6gh323F6fNGmY60waIkTCt92y4qV+UrxS5qsp1SLdBvsXqFNSTaTn9PE+y6HhK2dkaPlf9rV3DdnFj2Los552BuLo75upMRsxbY/uA5NgecWyaSpRo8Nz4RuzuJ548cVJpUIZmJsT9ofCrRyq65/W64x226Q8IdpxSlLLzk/Qxm2w7XSG1YQZbSUEMDQkJr1G3Ju8VCbUskQuJbX/EVmmKv+i1llroohsd6ZbxXjLFrZlQ0mspqXSFHWftP56FnZuFuXpsU4jnW7f8HQ6Lxyrb5c6XWnD17mJlP+vB/08gviSUgNKxx4IDjZ9ZDrYsKgmo1Q4IDxI9L9O7l9KKCi5O3F2u4TnHQBNWgHciGJDByM=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR84MB1803.NAMPRD84.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(38070700021)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261009223027099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cVd1YURrblhZMmltRDVsZHdQMUY0dUlHS2pzcGszbllGRWxNbTU3ZHF4YmxE?=
 =?utf-8?B?bTN4a2dqa3VqU3dkd3dzVVFkWExudlFHdVpmcHBvUENFZWg0Z253T3hJdmR2?=
 =?utf-8?B?MDJUaFNoV2p3M0VpKyt6Zmc3THptbk5Ja3ZDVUhFZ2I2dlh5WHliQzUxcUwx?=
 =?utf-8?B?RGZCbXFWYW1LajZXWnVqREYxVEc5Y24wTmRQbEdKVyt3NVR5QjZ3YWF1aXRj?=
 =?utf-8?B?T3JNMUxGeG1VN0Rsc1lxeTRJSi8yQjhMYlZIZ1d1VllOTHAvQUw4K0VuZWJq?=
 =?utf-8?B?YjNBbC9PZTdTYUhNYUh2d20rR1ZiNDEzT1J5VmdvWWpZRG4zZnBKRUZBMXhK?=
 =?utf-8?B?aEdPMFlUbk02WnkvWEFqcFd2b3Jucnh0bTBiRXdoS1Z6UVY3MkcxUWoyR2NJ?=
 =?utf-8?B?Wlhxd3plSW5yZDQyTnltWXRTTGRJZXJLdmVXZktrb2h4eGRjRkNTWmpMdmNy?=
 =?utf-8?B?Y0tSc3NpQk1BQU94ZWpkeWVtUXVEUDBQSFl2WGxEM3NZVHFPY2hJVVlFTkVz?=
 =?utf-8?B?WDk0R3JtbXpqVFdzcHYvVE8vMHhaOEZIcEY5eWVXa0R1Uml2enkzbm1RdjlV?=
 =?utf-8?B?cjhaRVE2ckFyL29kNmhTaktIUlVOYXE2NW1Tck1qQkVNZGx2bXhmTlZEQTdz?=
 =?utf-8?B?N25GSW1uT3Fsa1pZb3VEL1cvOThTbnBTRy9neEpFRDlFbVpQeGFuY1VsYUd5?=
 =?utf-8?B?UW0rcXE2Y2c4VVlYYVlTK2VoU2NIWUJUd212eXp1dnJiNGVWZ1J2QktyOVdJ?=
 =?utf-8?B?T2UyRU5uM1l5emNBOFF1S1diWk0wdHZVUDVxQjhDT0xTNExzcXJYMmJXWER5?=
 =?utf-8?B?V1J6VWNKdUN3MDF0UkVMZHBRUVVxMDZoeVhkSEJVY1Myb1FCanBuNG9ScUZG?=
 =?utf-8?B?cHg2ZDE2SzZZODdVM25ZeGVZbWd5ZjJjRjRSRWs3aGNTVXZINEUvaTc1Ymdl?=
 =?utf-8?B?Ukt0VEdFcmpwOHU5aGZIQlRLVzRkbGM1QjJ0SFVSTG9pK1UrekF4Vm9IUXVV?=
 =?utf-8?B?Nk5PajZKVUdYemVxemtEQjlzOVFBUVVUR2pUS1JqSlhxeitXaGtWdGszU3Rz?=
 =?utf-8?B?Q0N2SSs5cHpWMHQxNGs4blVETi93MDFJQm1UOXVtM3BVWnMxc3EzaFo4V3Q3?=
 =?utf-8?B?WlVxWGd6dHRGSmVLNk9KRG10QUFTVlNJcDZueXkrc1Z3QXZkRlB4QjQvWTdE?=
 =?utf-8?B?dW8yS3VvRmloVW5MVHc0aVE2U0NCNHFobGpTNWJUVmVFcGFobkpRSEloaU4z?=
 =?utf-8?B?UmUxY3JNV1dKYmgwRXZFTEdFak5WYXRLT2FmZVZUc1E5YWhZUGRwRlY1SW5i?=
 =?utf-8?B?VWoxNzBoYW9RVFJ0dnViREgwdWwxWFo3RlkvbVJ3SXlRR0hqdUFERUZ4K1Nh?=
 =?utf-8?B?b01EL25NSHdHdWdhaFVxeG9zZ2FlQXVWWElWRnRmY05od0FnK1REQ1RyTDFI?=
 =?utf-8?B?MGpoRG1LbUo5TGxhb1UxaUVINEY5Y0RGMEVzT1paNUpkaXRPSElOQXZZZHE1?=
 =?utf-8?B?VEltaFJWN1Y2Ly9CaGVoZWlMTy9RUXRRMmNVOEhhZkxMV2xvU1ZvTDUwUEJN?=
 =?utf-8?B?cjJuZGtXLzJzbFNTcjV6dFhKanZzN25JclZla2VnME5jTUY4Wm92WUwreGQw?=
 =?utf-8?B?cnNSSFNyRldnN0RUdk9HaXlvbXEwRXcxSmI4U0ZnLzNxZ0xYY3o2LzNidmtL?=
 =?utf-8?B?VzhFTnR5dGFJZERCT2Q5SDRoWXduRFJJanQ4ZjBINXZQS0taM0FDNFd5cHd5?=
 =?utf-8?B?VnZZeHNZZ3FOeUYycWppTlllM0k5OUFjWXdNMERFZ1NUa0NKMXpOcCs4VUJU?=
 =?utf-8?B?TzV4OGtFSXkxQlRLZm04QWJHWkFKSFdEemE1L0tVY3RQZWZFczVORTJBNzFU?=
 =?utf-8?B?RkJ4dU0xU0ZsUllXdk1jaUszbzYwTDJNeVM2aWl4eEhqS3Rnb05hL0ZtOUxU?=
 =?utf-8?B?RWxkZzdlTDRyaHdQMEM4RGNpT3kwQUIxRVZtK0V5bURNU0lHbGEybkN2NkhH?=
 =?utf-8?B?NjNKSnFDOWIvWGZsVHFlTjAvbzk0YTlEYmJNT0Y1ZG56M1hZOFgxWGRIUlJG?=
 =?utf-8?B?ZnVxUlR0MVc1SXJYbG1mVFVhOVk5eERldmEva0lsMHk2L2ZJSmdSdFkwcS9L?=
 =?utf-8?B?dVorWU5FeGdXYW5iTVM4NS9lNHJzVk96R1J3anNvWElrNUVhYjhhUURDYzVi?=
 =?utf-8?B?ZTQ1dThGaXIweDR6ckowcEZmMTkrRXdXWVY0bzltT2hOZFV3N2FqRjJHa3M2?=
 =?utf-8?B?RmFjbUNQemJDOXloblpxcDQ5SS9rZGV2RzN3TDlIdnNJcEdFMk4rckxQNXE3?=
 =?utf-8?B?K0VHeWZsQXpnbHlodTJCd1ZwalZ3WEIxbVgwSlZNZHpLUlg3OWxUZz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <79BA6EA7B281EB40A84EAE3844AC5164@NAMPRD84.PROD.OUTLOOK.COM>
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
X-Exchange-RoutingPolicyChecked: As7j9S/y/h18grMlHEIP7hhwYTFQ87S23WinuRaSNODEi5b3ovnJS8lhvCifFVjkbRqkSaJuAaZEnI0LE0qSf7L+lTighfzmitXx7XIHUtJJ9+RDORIdlZ+zLO+hW4FEX12xAYVXQPNXu7IcFVbqR3jXA1IKxI6Ax3BsR5Cc8D03+3Lyv+E4coUfxPMTgdeRstyFjCOpl+h+MW9/m7PdmJr+x17NeXiBNJn/Z+77adUcJ6N36rRF72sytaPN6/3JgCmL8vzORhM9LDvyfC76QRSWgh3KT0BLarnN4q8rnvxjWDV74CE/r2G1onbQ8TmYbe0qjsiFgSma65miRWAfiA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR84MB1803.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 1207c80e-bc22-4a92-21d5-08df5007014c
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 23:58:32.6027
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 105b2061-b669-4b31-92ac-24d304d195dc
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: V9g7LwiH58QUb61zV1uiaQVR99v36VTFGWgF8Q9xpNQq+8CpS1OiwGS3ka9/k+5sgWo2wsa9nA/Eq4De/ZPDjQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR84MB3074
X-OriginatorOrg: hpe.com
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: fHH9QRWLiV2jeSoP0sg18lT8x4tnrP0Z
X-Authority-Analysis: v=2.4 cv=ebao7LEH c=1 sm=1 tr=0 ts=6b0f5f2e cx=c_pps
 a=5jkVtQsCUlC8zk5UhkBgHg==:117 a=5jkVtQsCUlC8zk5UhkBgHg==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22 a=ay80y3fxfMS_JZZz1qJy:22
 a=VwQbUJbxAAAA:8 a=OUXY8nFuAAAA:8 a=_jlGtV7tAAAA:8 a=2_n2TabdGyFhH0TwZeIA:9
 a=QEXdDO2ut3YA:10 a=cAcMbU7R10T-QSRYIcO_:22 a=nlm17XC03S6CtCLSeiRr:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA5NSBTYWx0ZWRfX8u2M+eKl1Xaw
 DlbQW6efHoXPuCnXPEo/TuoMn3hIkxdHWQ+W1YINLsDwnOAKcqr5d93Mju4zD4ekkLI6ytbnSRo
 3sJr/qFhg71DqxAkMcWAbIZAAGavJqQfGNR66g4WUUz+9oiFLA/HkQ1kcPXjOVe+IFcEpzihSSf
 ACL8Kpm73ivrOvo2eI18T0B+JiLEGtTylaOMC1UK3zoGzxQTK0rJY1WeXx3Wcj3u//ihxerhNWS
 rdsVc6AFeAq8Snl2mY5MFkGVEYLNXqc6wIfCNC2y2OcE+gGOGVUpCtaSalzfUguTRiTZmQkmfgD
 5lvMmBasIp92MKHqR41a3xxScNCkVzawEfHmwamsM4TLvroQ/s4EhDVIGx6Nl1EySuHpHt3M6PT
 tellFP5jhTRvHJgaNk8e4648IXXjG4UUH/VjFOyfULlA6xXKPnVj9AtrJzRnWIlxH3kK0rDd/AJ
 VWy9BQ/3nq5vA4hG3pQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA5NSBTYWx0ZWRfX8abZ0/J9v3mS
 11SKMQ0iqAmp2kCAWiIsG7QWW8nD9Fcda23AZVSY3GBTZqIq7Pr8B3aEvNbjB8PBaicBrNL08wL
 yjcokNsm4VicN5PWRdZpFctIbGlYCKI=
X-Proofpoint-ORIG-GUID: _XnRZFRW90QJGUGWLFk5WscGu9_rzXPx
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_05,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 spamscore=0 clxscore=1011
 phishscore=0 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010095

SGkgR3VlbnRlciwNCg0KVGhhbmtzIGZvciB0aGUgcmV2aWV3Lg0KDQo+IE9uIERlYyAxLCAyMDI2
LCBhdCAzOjA34oCvUE0sIEd1ZW50ZXIgUm9lY2sgPGxpbnV4QHJvZWNrLXVzLm5ldD4gd3JvdGU6
DQo+IA0KPiBPbiAxMi8xLzI2IDEwOjQ4LCBzYXNoaWtvLWJvdEBrZXJuZWwub3JnIHdyb3RlOg0K
Pj4gVGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91
bmQgMiBwb3RlbnRpYWwNCj4+IGlzc3VlcyB0byBjb25zaWRlcjoNCj4+IC0gW0xvd10gZG9jczog
aHdtb246IGJyb2tlbiBtYXgyMDc1NCB0b2N0cmVlIGVudHJ5IGluDQo+PiAgIERvY3VtZW50YXRp
b24vaHdtb24vaW5kZXgucnN0DQo+PiAtIFtMb3ddIGh3bW9uOiAobWF4MjA3NTEpIEtjb25maWcg
YW5kIHN5c2ZzIGRvYyBub3QgdXBkYXRlZCBmb3IgTUFYMjA3NTQNCj4+IC0tDQo+PiBjb21taXQg
ZjhjMWExMmQxOTJiNDVkZjNlNWYyYTJiNGZlMWM2ZWQ0Yzc1ZjAyZQ0KPj4gQXV0aG9yOiBHZW9y
Z2kgVmxhZXYgPGd2bGFldkBqdW5pcGVyLm5ldD4NCj4+IGh3bW9uOiAobWF4MjA3NTEpOiBBZGQg
c3VwcG9ydCBmb3IgTUFYMjA3NTQNCj4+IFRoaXMgY29tbWl0IGFkZHMgc3VwcG9ydCBhbmQgZG9j
dW1lbnRhdGlvbiBmb3IgdGhlIE1heGltIE1BWDIwNzU0IFBNQnVzIHBvd2VyDQo+PiBjb250cm9s
bGVyIHRvIHRoZSBtYXgyMDc1MSBkcml2ZXIuDQo+Pj4gZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRp
b24vaHdtb24vaW5kZXgucnN0IGIvRG9jdW1lbnRhdGlvbi9od21vbi9pbmRleC5yc3QNCj4+PiBp
bmRleCBkZGZjZDA3N2Q5NmU3Li5mNmI0ODkyNjBiMzBjIDEwMDY0NA0KPj4+IC0tLSBhL0RvY3Vt
ZW50YXRpb24vaHdtb24vaW5kZXgucnN0DQo+Pj4gKysrIGIvRG9jdW1lbnRhdGlvbi9od21vbi9p
bmRleC5yc3QNCj4+PiBAQCAtMTczLDYgKzE3Myw3IEBAIEhhcmR3YXJlIE1vbml0b3JpbmcgS2Vy
bmVsIERyaXZlcnMNCj4+PiAgICAgbWF4MTc2MTYNCj4+PiAgICAgbWF4MjA3MzANCj4+PiAgICAg
bWF4MjA3NTENCj4+PiArICAgbWF4MjA3NTQNCj4+PiAgICAgbWF4MjA4MjYNCj4+PiAgICAgbWF4
MjA4MzANCj4+PiAgICAgbWF4MjA4NjBhDQo+PiBbU2V2ZXJpdHk6IExvd10NCj4+IERvZXMgYWRk
aW5nIG1heDIwNzU0IHRvIHRoZSB0b2N0cmVlIGluIERvY3VtZW50YXRpb24vaHdtb24vaW5kZXgu
cnN0IGJyZWFrDQo+PiBtYWtlIGh0bWxkb2NzPyAgTUFYMjA3NTQgaXMgZG9jdW1lbnRlZCBpbiBE
b2N1bWVudGF0aW9uL2h3bW9uL21heDIwNzUxLnJzdA0KPj4gcmF0aGVyIHRoYW4gaW4gYSBzZXBh
cmF0ZSBEb2N1bWVudGF0aW9uL2h3bW9uL21heDIwNzU0LnJzdCBmaWxlLg0KPj4gWyAuLi4gXQ0K
PiBZZXMsIHRoaXMgaXMgd3JvbmcuDQoNClRoaXMgaXMgZm9sbG93aW5nIHRoZSBleGlzdGluZyBj
b252ZW50aW9uLg0KDQo+IA0KPj4+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2h3bW9uL3BtYnVzL21h
eDIwNzUxLmMgYi9kcml2ZXJzL2h3bW9uL3BtYnVzL21heDIwNzUxLmMNCj4+PiBpbmRleCBlODU2
NzY0MzNkY2ExLi45MjEwM2NhNWI1NzU4IDEwMDY0NA0KPj4+IC0tLSBhL2RyaXZlcnMvaHdtb24v
cG1idXMvbWF4MjA3NTEuYw0KPj4+ICsrKyBiL2RyaXZlcnMvaHdtb24vcG1idXMvbWF4MjA3NTEu
Yw0KPj4+IEBAIC0xLDYgKzEsNiBAQA0KPj4+ICAvLyBTUERYLUxpY2Vuc2UtSWRlbnRpZmllcjog
R1BMLTIuMC1vci1sYXRlcg0KPj4+ICAvKg0KPj4+IC0gKiBIYXJkd2FyZSBtb25pdG9yaW5nIGRy
aXZlciBmb3IgTWF4aW0gTUFYMjA3NTENCj4+PiArICogSGFyZHdhcmUgbW9uaXRvcmluZyBkcml2
ZXIgZm9yIE1heGltIE1BWDIwNzUxLCBNQVgyMDc1NA0KPj4+ICAgKg0KPj4+ICAgKiBDb3B5cmln
aHQgKGMpIDIwMTUgR3VlbnRlciBSb2Vjaw0KPj4+ICAgKi8NCj4+PiBAQCAtMTIsMjcgKzEyLDQ3
IEBADQo+Pj4gICNpbmNsdWRlIDxsaW51eC9pMmMuaD4NCj4+PiAgI2luY2x1ZGUgInBtYnVzLmgi
DQo+Pj4gIC1zdGF0aWMgc3RydWN0IHBtYnVzX2RyaXZlcl9pbmZvIG1heDIwNzUxX2luZm8gPSB7
DQo+Pj4gLSAucGFnZXMgPSAxLA0KPj4+IC0gLmZvcm1hdFtQU0NfVk9MVEFHRV9JTl0gPSBsaW5l
YXIsDQo+Pj4gLSAuZm9ybWF0W1BTQ19WT0xUQUdFX09VVF0gPSB2aWQsDQo+Pj4gLSAudnJtX3Zl
cnNpb25bMF0gPSB2cjEyLA0KPj4+IC0gLmZvcm1hdFtQU0NfVEVNUEVSQVRVUkVdID0gbGluZWFy
LA0KPj4+IC0gLmZvcm1hdFtQU0NfQ1VSUkVOVF9PVVRdID0gbGluZWFyLA0KPj4+IC0gLmZvcm1h
dFtQU0NfUE9XRVJdID0gbGluZWFyLA0KPj4+IC0gLmZ1bmNbMF0gPSBQTUJVU19IQVZFX1ZJTiB8
IFBNQlVTX0hBVkVfVk9VVCB8IFBNQlVTX0hBVkVfU1RBVFVTX1ZPVVQgfA0KPj4+IC0gUE1CVVNf
SEFWRV9JT1VUIHwgUE1CVVNfSEFWRV9TVEFUVVNfSU9VVCB8DQo+Pj4gLSBQTUJVU19IQVZFX1RF
TVAgfCBQTUJVU19IQVZFX1NUQVRVU19URU1QIHwNCj4+PiAtIFBNQlVTX0hBVkVfUE9VVCwNCj4+
PiArZW51bSBjaGlwcyB7IG1heDIwNzUxLCBtYXgyMDc1NCB9Ow0KPj4+ICsNCj4+PiArc3RhdGlj
IHN0cnVjdCBwbWJ1c19kcml2ZXJfaW5mbyBtYXgyMDc1MV9pbmZvW10gPSB7DQo+Pj4gKyBbbWF4
MjA3NTFdID0gew0KPj4+ICsgLnBhZ2VzID0gMSwNCj4+PiArIC5mb3JtYXRbUFNDX1ZPTFRBR0Vf
SU5dID0gbGluZWFyLA0KPj4+ICsgLmZvcm1hdFtQU0NfVk9MVEFHRV9PVVRdID0gdmlkLA0KPj4+
ICsgLnZybV92ZXJzaW9uWzBdID0gdnIxMiwNCj4+PiArIC5mb3JtYXRbUFNDX1RFTVBFUkFUVVJF
XSA9IGxpbmVhciwNCj4+PiArIC5mb3JtYXRbUFNDX0NVUlJFTlRfT1VUXSA9IGxpbmVhciwNCj4+
PiArIC5mb3JtYXRbUFNDX1BPV0VSXSA9IGxpbmVhciwNCj4+PiArIC5mdW5jWzBdID0gUE1CVVNf
SEFWRV9WSU4gfCBQTUJVU19IQVZFX1ZPVVQgfA0KPj4+ICsgUE1CVVNfSEFWRV9TVEFUVVNfVk9V
VCB8DQo+Pj4gKyBQTUJVU19IQVZFX0lPVVQgfCBQTUJVU19IQVZFX1NUQVRVU19JT1VUIHwNCj4+
PiArIFBNQlVTX0hBVkVfVEVNUCB8IFBNQlVTX0hBVkVfU1RBVFVTX1RFTVAgfA0KPj4+ICsgUE1C
VVNfSEFWRV9QT1VULA0KPj4+ICsgfSwNCj4+PiArIFttYXgyMDc1NF0gPSB7DQo+Pj4gKyAucGFn
ZXMgPSAxLA0KPj4+ICsgLmZvcm1hdFtQU0NfVk9MVEFHRV9JTl0gPSBsaW5lYXIsDQo+Pj4gKyAu
Zm9ybWF0W1BTQ19WT0xUQUdFX09VVF0gPSBsaW5lYXIsDQo+Pj4gKyAuZm9ybWF0W1BTQ19URU1Q
RVJBVFVSRV0gPSBsaW5lYXIsDQo+Pj4gKyAuZm9ybWF0W1BTQ19DVVJSRU5UX09VVF0gPSBsaW5l
YXIsDQo+Pj4gKyAuZnVuY1swXSA9IFBNQlVTX0hBVkVfVklOIHwgUE1CVVNfSEFWRV9TVEFUVVNf
SU5QVVQgfA0KPj4+ICsgUE1CVVNfSEFWRV9WT1VUIHwgUE1CVVNfSEFWRV9TVEFUVVNfVk9VVCB8
DQo+Pj4gKyBQTUJVU19IQVZFX0lPVVQgfCBQTUJVU19IQVZFX1NUQVRVU19JT1VUIHwNCj4+PiAr
IFBNQlVTX0hBVkVfVEVNUCB8IFBNQlVTX0hBVkVfU1RBVFVTX1RFTVAgfA0KPj4+ICsgUE1CVVNf
SEFWRV9URU1QMiwNCj4+PiArIH0sDQo+Pj4gIH07DQo+PiBbU2V2ZXJpdHk6IExvd10NCj4+IFNo
b3VsZCBTRU5TT1JTX01BWDIwNzUxIGluIGRyaXZlcnMvaHdtb24vcG1idXMvS2NvbmZpZyBhbmQg
dGhlIFN5c2ZzIGVudHJpZXMNCj4+IHRhYmxlIGluIERvY3VtZW50YXRpb24vaHdtb24vbWF4MjA3
NTEucnN0IGFsc28gYmUgdXBkYXRlZCBmb3IgTUFYMjA3NTQ/DQo+PiBLY29uZmlnIG9ubHkgbWVu
dGlvbnMgTUFYMjA3NTEsIGFuZCBEb2N1bWVudGF0aW9uL2h3bW9uL21heDIwNzUxLnJzdCBkb2Vz
IG5vdA0KPj4gZG9jdW1lbnQgdGhlIHRlbXAyIGF0dHJpYnV0ZXMgZW5hYmxlZCBieSBQTUJVU19I
QVZFX1RFTVAyIG9yIG5vdGUgdGhhdCB0aGUNCj4+IHBvd2VyMSBhdHRyaWJ1dGVzIGFwcGx5IG9u
bHkgdG8gTUFYMjA3NTEuDQo+IFBsZWFzZSBtYWtlIHRoZXNlIGNoYW5nZXMuDQoNCkNoYW5nZXMg
YXJlIG1hZGUgdG8gdjINCmh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC8yMDI2MTIwMTIzNTEy
OC4yODAwNTUxLTEtZGdob3NoQGp1bmlwZXIubmV0Lw0KDQpSZWdhcmRzLA0K4oCURGViaml0DQoN
Cg0K
