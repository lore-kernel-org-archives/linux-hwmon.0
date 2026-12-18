Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797610470;
	b=rt656nscjLiGOPlTEe/WHIndmwN0yDgDYIOTx4cnWyrdlFQ/kANFoyXs7pYjBf/DqxnS
	 q80n/eKGntKqolvg36hRK913WTQcONA9fPsOP9LDqvChfr9hFl6iKnqr1FfDIM87LDpRn
	 Qb3rX3OIk4Y25M40LN9FiC2hIySmKgZ764DXl5sAJqEmb/fvJYbcZmzt8PAZzLGAWTZK6
	 zoXJDN4YlMc0u9qKJhEIi8XPomhHPFtwvYy3EJdPwarx2BG/RKgVMpungxrhM9zL27KEv
	 We2D0PakIUAdJ7zNcoQrYgMd7qQQ4X2pBOpxLQAP4r4WLdWgWPUp5eZTVoznXEjIoiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610470;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-HPE-SCL:X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RrqihHWL8CpfGvOlrctg6czqzqUb9tfyUHQ2sD8FAHU=;
	b=f28obhVIhQbwZNP02J3ilRqsONDYEsvKVvbZ/vFXNAagWrnfpEmzqyDBc4udNYjb4gZg
	 vadwQkUSZR+2hRTCt6OYKQx2EfmfMgLHkiGhKFG9NQmDXBt/Yhwp7HBOfXEAMsYmHp/nn
	 EOT1P4wYssbNqE20pRVF5veKZ45XrIxTpRp3abZNkBoCzNsQu3Cvlr7ytnCxYgyb4fgw2
	 TaCiXh51Rgtzvx9Hp/VS9TbtRypywzGL/hE+m00amWrB4bU93AwFuojs6AjOaPHDEwmNt
	 DrN8JAT3FDtlcue72llI5HGNRyAdC5Em1FVfkqErYMvIFJfm4BnGiNWaOfeQLyJ1KlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=L5bvutdR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ECD6606A32E
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 16:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ECD6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=L5bvutdR
Received: from pps.filterd (m0150242.ppops.net [127.0.0.1])
	by mx0a-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFw4NB2317988;
	Fri, 18 Dec 2026 16:13:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pps0720; bh=Rr
	qihHWL8CpfGvOlrctg6czqzqUb9tfyUHQ2sD8FAHU=; b=L5bvutdRql3m1eu2we
	PUGqjlbABeiABh7/+UFGAovwM6ZaTERie7l1zN+MxtRPrEgAkshNQ1/wL6gAMKMw
	KkfvIRpcwfgz8biiTptn0ulbI9hSrBA/7PDb/tF0BZ4Z1hjTFkANtmhJ7M0LXh/t
	ud4H418PywqQBqVltPOJR0cM2zrli3YM99p7XJ798ts7KbJB46W1pSTfaY3L1vQ6
	bClB/F7bXIBu+5Z1lazam6PASEdydOJjIK8mh+aiB1W1X8NW7+H3jLnyhA14z3I9
	H7hsE4AEors5GGNjdW1S2Ka34tsOFIW740RNfyFqzDlYWVKEUGUjdPkZKNDlnLEa
	2Xew==
Received: from p1lg14879.it.hpe.com (p1lg14879.it.hpe.com [16.230.97.200])
	by mx0a-002e3701.pphosted.com (PPS) with ESMTPS id 4jn395bpsh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 16:13:42 +0000 (GMT)
Received: from p1wg14923.americas.hpqcorp.net (unknown [10.119.18.111])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by p1lg14879.it.hpe.com (Postfix) with ESMTPS id 6A9531314B;
	Fri, 18 Dec 2026 16:13:41 +0000 (UTC)
Received: from p1wg14925.americas.hpqcorp.net (10.119.18.114) by
 p1wg14923.americas.hpqcorp.net (10.119.18.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43; Fri, 18 Dec 2026 04:13:27 -1200
Received: from p1wg14921.americas.hpqcorp.net (16.230.19.124) by
 p1wg14925.americas.hpqcorp.net (10.119.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43 via Frontend Transport; Fri, 18 Dec 2026 04:13:27 -1200
Received: from SJ0PR08CU001.outbound.protection.outlook.com (192.58.206.35) by
 edge.it.hpe.com (16.230.19.124) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.43; Fri, 18 Dec
 2026 04:13:27 -1200
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tHhuaVO5jsVe83LcE47iPAjLekVA5aUz4w6H4tYeyOSK9IPYDhsxI3fisIWQtxfgcQUb0FdB8Fh8wD6Lnbr16lwS326aTWomCpCMaSm7ar58pIHN/XJac8sRNMoXbrlB5RzXzFDTFImvyUQW9IPwe1On4mGNSAbXxjzlPeDS0U7HzS/WwgGoe9di6Uhki5dLQ0RDBGNXeVloIPeQcP65vKhwqK5vlULE5gsPnP0NfO5g/oF5ahKlqLHdddOd9lT/dgVMz+GCM1q8mKoLXVnPPtvASKPNhW7Tfr3zWBHvWp1bjoOLEmIKHTNQ/YzW4V9CpDRjoO+bvlvAN3hLZZj1Qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RrqihHWL8CpfGvOlrctg6czqzqUb9tfyUHQ2sD8FAHU=;
 b=DgetKLCy61M1Md0c9GLJO6w0J++6312E0j7W1S1btre3ycXL4lTQANu4W4pWGWwXKNmm8SjEDFRRZ9NGXANyCOpZfhttI11Yv28Ct1xcgaAs9O/xAg7hEr6DxfZjW8EcPNSvog4CTaVuFKbGtjHq3zUY/dvplcD7IoqhokRf+Rr53q+winwLosFOe//jouMV6E4vktsSemRCmFS0ayBjOqclj6hAOCV5B85/O4GR9X2N8WV6ZOfWRCn+o7cYjY2DLL/j/5veQPqU3bonhmtp+93M6sivOQ5nZEafihFUWO0ZaNy1Mydz9rW0gQtTmaV5nobEwrxsDE219Ndk1TAt1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=hpe.com; dmarc=pass action=none header.from=hpe.com; dkim=pass
 header.d=hpe.com; arc=none
Received: from CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:610:1cc::7)
 by PH7PR84MB3159.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:510:1b2::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 16:13:25 +0000
Received: from CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::2c54:3534:122f:e74f]) by CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::2c54:3534:122f:e74f%4]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 16:13:25 +0000
From: "Pradhan, Sanman" <sanman.pradhan@hpe.com>
To: Guenter Roeck <linux@roeck-us.net>
CC: "linux-hwmon@vger.kernel.org" <linux-hwmon@vger.kernel.org>,
        "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
Subject: Re: [PATCH] hwmon: (ina2xx) Fix INA234 power LSB factor
Thread-Topic: [PATCH] hwmon: (ina2xx) Fix INA234 power LSB factor
Thread-Index: AQHdjlvC2LznSpsuekiosTlokF0E9bdhnI6AgAA9iQCAAR6WAA==
Date: Fri, 18 Dec 2026 16:13:25 +0000
Message-ID: <20261218161320.1141843-1-sanman.pradhan@hpe.com>
References: <20261217192055.1117785-1-sanman.pradhan@hpe.com>
 <sashiko-outbox-276050@kernel.org>
 <f8f0d75a-db7b-485d-9909-c16ec908b51f@roeck-us.net>
In-Reply-To: <f8f0d75a-db7b-485d-9909-c16ec908b51f@roeck-us.net>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=hpe.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR84MB3523:EE_|PH7PR84MB3159:EE_
x-ms-office365-filtering-correlation-id: afa38ed3-d3e5-44b6-cda8-08df5d21d871
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|38070700021|10067099003|261009223027099003|56012099006|4143699003;
x-microsoft-antispam-message-info: fugmMYKQlkB9tLVMhFx1Y3PIrjsFs9xK+mj+SXr+7YjahUf2b73FsdtLpSDdiMiP0iLWrLrFBhy9ukNvP/Brif6dulU4LmELUPRGDiIh4k6Nk7mnIZUTA/D1gbrA0H22a7Qk1Vc4SQ1ct7YrpMKg4HrEfEE2J4VU5r+1Cnj07Ecq2mLeQfwUz2f/TCvQ1Y++1rSDAFyu3HjvBo65r2z4TddE4LZ55oEkNHic3Z8N6+v6V7T8ruuOeWOWrkT978DgTMOcXfZhmmOD7cDs6DZk6bHIMXcnndCF+qmd398VT7eeeG9TJhkpkNGd4JnI2KbCU+gnnYCi2x+IuM9k5T+Pvysgjvz/aKKr7phSHlSdsYfX2L6v8Mql7tm1fLiKURoAVB6vU6dV3IoCIDeAiGKu8JxwmRI/U3n2B7bmG/ii7fm5S4iTsd2qgLSak6qTBs2nSf7q+sreQND4GNo1F1JWGU11Mg7mqYzXjJSMYj/PMs1StRhsMd/XDl4V8c0ja8wYL5ydw5YzeiIYpFrRR/Ezm7pMtQjlbbuhSy7qD+yAp4aHBumejVDGq8i3TVVYuZmxeuQoI9zBERwxsPkNuzzto7JkM5KMdOwTDtL4oNK6EMXZCNeiJH2DppqibR61D0cpQ75ZfP5EQbUk4LSzKyOrejjNU/mR32dZInWX2dCoZ++HwwhyOzS7YtcABbk3IshUfBdosMNLR3QkPwILfXmcBykwnBCAGQshsYdHD+LgjfU=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261009223027099003)(56012099006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?TEMyRWtaVko1ZFFQdEd1SFdVUkRURGI4VWp5UFpiakppQlBTL3pDNjVuOGJs?=
 =?utf-8?B?OENCc0dKQ01EeVAvQjJkV3hjZXFDaFROWDYwOTFJUzRLcjlXeDFqeEoxZ01U?=
 =?utf-8?B?TTc4VFF2S3B3Qit3dmJreWYxQjZ1RDdCT3pvdmxhakRtZWJKNEVXV3NuRHV3?=
 =?utf-8?B?Y2ZoOFBGYWZqbnk5UzhZQ25CRlVML3NjQVowaXc1cEYrU2VpdFlGRjViN3dF?=
 =?utf-8?B?dkZjajNLUlJsVjltOWpUYWJpbHdTOHNBYmVBWGNrOURhYWpnS2IybTNYR3BZ?=
 =?utf-8?B?QkJBbWVzLytHb09WeWZKMEdYRWpMTWNObkJNcjlUd0huWGxhdXVMaFNDUHZR?=
 =?utf-8?B?c09pSm5ONVlyQUtuVUxoVGR6azZKS1NaQ2w5SXRqNEFEeFNJTWdCNWh2WTRw?=
 =?utf-8?B?Sy9kM2NoV0FOMHg4WENIMDQrS1ZCRVhFNDl1MjdQVEVaWE8rVjk1M084a2gx?=
 =?utf-8?B?ZkJKZnZ0KzhFZDBqemtkekVUUXZkM0MvU0dPd1Z3K2dPbHFKcTdwTkxhU29G?=
 =?utf-8?B?KzVVcTNQYkRxSmVuUFJRQS9Kb3Y0WlNpdFhCRk42YWlsaXZRYXZSWkJzSGJP?=
 =?utf-8?B?THFoSWoyK25hbUJ5UnQ2ZFVLM0JlUHB4MWpNa1Q3SHZCME5CVVRSYW82aXkr?=
 =?utf-8?B?L3dCT1NnQzRValVyZkdrRmJLcG4yVWx4L2lveEM1cGZIR3ZTUmpqdTl4MW5i?=
 =?utf-8?B?ZTUwbVpTZjlienlnbzFwbkxsUENUQVVhYTBQWHlHS3FmTUh0azRmZGx1dHBK?=
 =?utf-8?B?YzBaQkQyeEc4K3RMSTBwbkV6TU5BclNXQzhPSDJZSW9mVEk5b1BkSU5kQTla?=
 =?utf-8?B?enFBdVZibGJOQ2luUGt3YmpVRmxzY2dNZzZLbHdrNzdkMkpSQ0dXOWtaTjZR?=
 =?utf-8?B?b1RDTU1RTk1PTERrcWVUdmc1UTNubnZGdG5ZNE5JZDdJaWU2V1pYdkxzdFFN?=
 =?utf-8?B?K0FnQnJUU3hKOXM3NWozcHpTOEZVNHpiYnp4OUk1WmNabHEwblkrZ2swYU85?=
 =?utf-8?B?L1JacmJoR3RwUnNJQktlR0RwdGV1blBMUHBOVnhkMWcxd1JpVnNNQUJJQU1u?=
 =?utf-8?B?bEJuMDVaWUZ1VnJmYzZBUmJMdkI3b2FKVHpqSEQ5a0cxengrdzI2VzAySUs0?=
 =?utf-8?B?clhnRVRhajdNVDc0R0twTTBlRnlRdVhxaWNJQ2NwOFg1dEorL2dXZTRvSWtk?=
 =?utf-8?B?YVpjOVRxSVBBKzFsdVVQQzJXTFdtREIwVG5jeE1VNG1IRE9STGljRHI0ODQ0?=
 =?utf-8?B?QzhCNCtKSEZDRHAwd3piNjlUUWdTelVxUWhvYVJ1UlNycVdNUDlYM3hSWFBM?=
 =?utf-8?B?bXpHbk5kY3Zmd2hQdm1TUS9kZjFFcWt5QU9SSHh1MURFdEkyYUVib0J2N3RL?=
 =?utf-8?B?VXFBVjlmZ2x2ZWpyR25Vd01zbE9tU1pEazZJOCttaEhSdHl4TFhRd2JUN1Fn?=
 =?utf-8?B?TktXa082UTNOSnMyYVB4d21EakZwZUNVdEhYYkpnUS9RNW5uMjBCK1g4cXRE?=
 =?utf-8?B?NEQ2b0V5ZDVTT2ozeEM3cUVuUlJlQUlLK2NOcFpDdndyOGJsS0FVRjNjK1o0?=
 =?utf-8?B?d01pSHIzcDFia3JzQVZMZzVkZ1p0TUc1QnBrREIwZ2FLdW0wOHJ3bmx1bWhq?=
 =?utf-8?B?ek9mSWt6Q0VWL1AyajRzSmlDdC9qS3RBUGRvUzd4Rko0UHZmMkZQT0YwZ1I1?=
 =?utf-8?B?TFdHd2svMTBUMjFOR0ZDTkdEblBwQVhvQnZrSDRJR3N1M2t2c1RObDlFTTR0?=
 =?utf-8?B?bWtXS0t0NFRqaUlxYXBvWUFtdVh5NzV3aG9mWVFkK2RSc1hWMmpJYVNCbjJH?=
 =?utf-8?B?Tlc5UTRmeVppcjcxN0p6NWQ4Y1ZGaW5jVkhtUXNmNTJadXhpNFVXa2dVTHhk?=
 =?utf-8?B?VjN1YjlZTFQrb1lzWFVjYlB2TkEzVllDd1c2TllIam9GMkNHdkh5NHd6a1lG?=
 =?utf-8?B?TE9HMVNLWjNWNkZOVk5pRDdRd0U2TFdNTzAxRjBTUGZld29mSGNiTFYvWDhr?=
 =?utf-8?B?U05pYktBVjR5UHN2VEN0N3BEbFVtMCsrNHh6Y25zRzBBSUtESzY3T3ZST2J0?=
 =?utf-8?B?UWRCcitGaXVsQUg4aXB1cHZORmRlQUNtb1MvNVFrWDZmc3RaY0w2UHFqdm9U?=
 =?utf-8?B?MXZlYmVoNUVaS1FobG90Z25YQ0NwWEwwdGtwYXhOQW10aWc3RExuTWUxOHQr?=
 =?utf-8?B?NWNJVVFyLzFGUnJKME5Mc0ZxVFIrSkl1UU1EWjFIOElLSllzV0N6TVN3ZU1T?=
 =?utf-8?B?VmJYL1hlNjJJQ2hPcjVJZjZvcjRiQW9vRkdCTzNpdlpVYkp2M3Z0UzZYMXY1?=
 =?utf-8?B?MXoyM3JhT1JxVlh5WlRIajNPMzFxN2tuVmE3ZDc2MFE5SGtXenQyUT09?=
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
X-Exchange-RoutingPolicyChecked: X3gtvRBq5Tz4lzzZvuXvbQnLWRba7QbpGoV3ekc8iAFGC/XbCfyFG3VnKUF/quY+ItKU0YN6QC/O7vZ4wk6P7bBm6YXpV9+fxGSD+ABpbc6bAXprjs3OYCP+aENiJwAtbx9pNXiFMh0Vr7P1NGDMjbwO+Nw1/YFDVR1PPSBHSJsrvVfkjGO08sk5PjynmNC0g+pZU69iwloOql19/juOI3F9NenIextupFASL0JQAICVas0bKtOYFIdwmmM0fTb42EqMX4aTf1hhPwEYfItN0A4/I0TZUB1slGAeOrKef3ex8RwgY8g/JqQ8zeTuQYgSkGkWI+e5a0CZP9iKppzRyg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: afa38ed3-d3e5-44b6-cda8-08df5d21d871
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 16:13:25.6033
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 105b2061-b669-4b31-92ac-24d304d195dc
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: hDlNU79c5nG6fEVxDPXbIZfruZNFfamRQLqQl5+OHHRh34SBdoWylfI2qcor0IpnAWpnYbsVAReV2y7Lxsy/mA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR84MB3159
X-OriginatorOrg: hpe.com
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2NCBTYWx0ZWRfX25IhfIm5Uai1
 n9EB7ojp6NWOKO3cN2hD9fb+ghX6g6u0PHrHx01EDtB0cY6N7/Xmmy6Xqtq3gZTzjH/l5NYy3db
 4SsoSwas77ieOFC+eKOUOZKU78uoX6zwvnR4prx1jTov+/35D21BxrmPLm+JZoR1HPTSOsMvS04
 ZwQFkfy33z+XKUTP7e9JwVsd8InDMX7QeFOfakXFVKcn2DWv1RD4ZF5aICE5KPOJIVEjHhAhuZr
 Syc26zbNIpQoECh8Wdil/xl7ZrpAiOVluFLprPQkBCPcqAm3osXSlZxcNHnEhunhW4OKM+dAY3H
 OqCc2ac9cy1+9A/TWLqo4fQxP1wm7onzg/wPnFMcrbkZ3D/5HXrdHjv7Jc1lApn9k42XYSQx/Mb
 yn9jnT4+aR/XkfTlGbZLgrI4rOZwA0Lpgbkh/+2vfDuzJfCYKlHcvfxjxppp1ucoOumdqaDfj04
 nkQPwqtEcEik4mflSqw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2NCBTYWx0ZWRfX1MnmfsQ+ZHEB
 9ke73i501QBFTKjs9YqkxvcbUSbPqdzfikWUQA0jy/yroX4jTm+MXnsox5YevObh4pImafujlAE
 mC+W+aC1/xrAN/WLyqT7Jy3JIfcb7rM=
X-Authority-Analysis: v=2.4 cv=d/xgWhjE c=1 sm=1 tr=0 ts=6b255bb6 cx=c_pps
 a=5jkVtQsCUlC8zk5UhkBgHg==:117 a=5jkVtQsCUlC8zk5UhkBgHg==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22 a=J0OTuHAx6l5K1fCpvPfz:22
 a=VwQbUJbxAAAA:8 a=kzh3vd5B6t9IkFvvBdwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: WymQRePGXtf2wp3u-jhF3LL1KVPfMHCp
X-Proofpoint-GUID: WymQRePGXtf2wp3u-jhF3LL1KVPfMHCp
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1011 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 suspectscore=0 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180064

T24gMTIvMTcvMjYgMTU6MDcsIEd1ZW50ZXIgUm9lY2sgd3JvdGU6Cj4gT24gMTIvMTcvMjYgMTE6
MjcsIHNhc2hpa28tYm90QGtlcm5lbC5vcmcgd3JvdGU6Cj4+IFNob3VsZCBwb3dlcjFfbWF4IGJl
IHBvd2VyMV9jcml0IGhlcmU/Cj4+Cj4+IGluYTJ4eF9pbmZvIHJlZ2lzdGVycyBIV01PTl9QX0NS
SVQgcmF0aGVyIHRoYW4gSFdNT05fUF9NQVgsIGFuZAo+PiBpbmEyeHhfcG93ZXJfcmVhZCgpIGFu
ZCBpbmEyeHhfcG93ZXJfd3JpdGUoKSBvbmx5IGhhbmRsZSBod21vbl9wb3dlcl9jcml0Lgo+Pgo+
PiBBbHNvLCB3aGlsZSByZWFkaW5nIHBvd2VyMV9jcml0IHJlcG9ydHMgYSB2YWx1ZSAxNiB0aW1l
cyB0b28gaGlnaCwgd3JpdGluZwo+PiBpdCB2aWEgaW5hMjI2X2FsZXJ0X2xpbWl0X3dyaXRlKCkg
LT4gaW5hMjI2X2FsZXJ0X3RvX3JlZygpIGRpdmlkZXMgYnkKPj4gcG93ZXJfbHNiX3VXIGFuZCBw
cm9ncmFtcyB0aGUgaGFyZHdhcmUgYWxlcnQgbGltaXQgMTYgdGltZXMgdG9vIGxvdy4KPj4KPiBQ
bGVhc2UgZml4LgoKSGF2ZSBmaXhlZCBpbiB2Mi4gdjIgZml4ZXMgdGhlIGNvbW1pdCBtZXNzYWdl
IChwb3dlcjFfY3JpdCwgcGx1cyB0aGUgYWxlcnQgbGltaXQKd3JpdGUgcGF0aCkuIE5vIGNvZGUg
Y2hhbmdlLgoKVGhhbmsgeW91LgoKUmVnYXJkcywKU2FubWFuIFByYWRoYW4K
