Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796958887;
	b=Hl3WQjumW+jFW1qFt7XOL+po0yVezZKk2XAK9Y6pST1otzsOcAbCYwO79VhgEDjZpkgX
	 ybn9UxX8/u3kQDwz8xuqJmcvVWVpyCyqE1aOO4qfPLrUJ65RL4P1870V154zhBYz94gH8
	 UbZpxKwVEMZwoWPlFI88+5H02IRN4ygJDK7i4tKgovC0F80uxcZHGAihFd+SmIcRtm3MO
	 cO3NxOZnAgjYG2mTJRD1NKVrPgvSDPbtLaB2IT7kSvSaqsR9MmQXr+0p5gyihajCGGepj
	 cpZK7T9dxv7Chda6IckSUUsFJCfNM4/BLCnqmKyeiIOIvNiP1f7QSf5E/qiIwDd5vjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958887;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-HPE-SCL:X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Reason:
	 X-Proofpoint-Spam-Details;
	bh=cKkkCad4ENhM5BjzybiX02cU/LbPngtvgnN4GwB7g7Q=;
	b=sxYof1EFhMqUtyWdAPZCoA74sF3YVJjl/325kZmb2c35sFsfMYv2EvOCLDRaDaULYCyD
	 JuRwqbiO/JciZQz7kJdzM77CVV46Z4im6HkBnhzyHFb5xd2+BACuK+uC/cYZuuQcNs7aN
	 BH4xjxLFVuyrVm9JpVyAQi56L7YrbSrgWSoZ7JRclqlN6GszR1wb54nmh3bqMrodXKOcd
	 Yi1TuJGTFA6RZXEsp9QARaCDcfh+sFpeTxBKP9xJBij+VTnaUGMHURmOJNxMjUwR+rYoM
	 FqEsDcl+vzq1eeO/JY4I8nseZ12B4EWhT7VOenHITkZPwMCA+R0LJdw29idJj+yR9Wg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=juniper.net;
	spf=pass smtp.mailfrom=juniper.net;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=XA655tSH;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=GKNXxOU8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
Received: from mx0b-002e3701.pphosted.com (mx0b-002e3701.pphosted.com [148.163.143.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B2C9606A31A;
	Fri, 11 Dec 2026 03:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B2C9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=juniper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=juniper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=XA655tSH;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=GKNXxOU8
Received: from pps.filterd (m0134425.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB2xiWn1312000;
	Fri, 11 Dec 2026 03:13:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	jnprhpepp0429; bh=cKkkCad4ENhM5BjzybiX02cU/LbPngtvgnN4GwB7g7Q=; b=
	XA655tSHzliP1M0snz6Rwz/FMjGRrAzgJETYsRZaSgFY8T/Chr5E7gIvNfTGOnJI
	gVdYI6tyzU+GaMzXqctyvKtQ356oGXXEIiTKzW6whFxkMSUoloD/QurqTQq8B++Y
	SMEOv5/RJaM8dRxH8522cwpcLcszzwyPHFZshPShM2q8IUTP3s7qaY/2o5T6KwSb
	XHKW0pk2dqzm/pdlCBfL1VnzJAM8wYsCyqQNxz4rXo4jW5cEWr7QZUe4tXjCtcDH
	o7K4l8GknsqDhDVY4Yie2LR1NSAo4PmAfAZgV99HcCLymZ5cH57kJPuLGXzFcuRd
	owdz/1yVrK6K9aHJAvDb7w==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011033.outbound.protection.outlook.com [52.101.52.33])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4jg2ja4rba-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 03:13:59 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iH7BPrd2t4vYYEoVo5FkCuDQC/SsGlBncvx73Y1tuTFMy0JUaR0Y+Dm0iKhhCGBw1HhH2jFWCLwyJLWHM4iBvt3T3OXrW5qObpNPxmfvcBRimLTLOBRRLN2JQmI0zOwttwNIGmvLGrhbTz7/I5+75FfK836gfPWTbg8QR3M8JVhAXvA1uZv+uq4jcykyrpqKVfHlHvzTICOw5goZ8TqRPJ7iG0JYYQyt4DUCJSFC75Ci2VTYUN7AWbmy4uFZOhJC8ZZtq1gNIfw8eczMMLEYm40QuPpm2DsKmzyAwkFn6W13Vgfx41P0K8Mw9QMhiz+dU3J0aMvgDa0CFZHLaEdfeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=cKkkCad4ENhM5BjzybiX02cU/LbPngtvgnN4GwB7g7Q=;
 b=POc2NBJD0SZgiisGzSZ289VU/pobBw2BHFXJv2z9syl7iC66nW/bL/cDg7Q6FnFclsbmq27Uxi6vaz6m9Ux6wIGeATjrHYePjwCvjcxu5CJuZAyPUGFVnXwGAlcHlWP83J+1FRFD24VLriyPH6GDcWM4DagJns2c1gD6xGtjQeR19wDhWr57ZYfiuR84x4t63pfKJrijdWM2/0TEWWdKcsJaO44t+u5tdnOXNhtQSL0I9HYFZFv1VimY84WxBf7fepk038YvLbiWMh/dsMu/+7nq0CMFCG3kKOaImnP/mwEHPhP6eUO0GYsNYGfi4NC/BM8Q6YCCXbCQBkcXxqomwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=juniper.net; dmarc=pass action=none header.from=juniper.net;
 dkim=pass header.d=juniper.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cKkkCad4ENhM5BjzybiX02cU/LbPngtvgnN4GwB7g7Q=;
 b=GKNXxOU858vvE7OmRuyS707kBG4OCmJfH4ciPaiLbByRqBnejxjrg0n1hEzppgM5gLRhwRTh1sGgSwOvGORUS0XJ0BBxGUY/PzKqBHbxa7h/UO7IvY6N0pceqX7gyDnf13azZJx7GQ3s3uLc/0gZCQbZcfk1OdNIwJWPEcd3ttvsg/kiJc0GGuHr3C3GUHUnoV3sGHsg10K1xRmdHvISFlhVjBz5KeZrpcon4ciUro/BlktEPWp52S/i4XopG8ywTpKr7bLklylC9X2rrJ1f0z6tQTE+VTwfhilkWJovoVUbxtlaj4Pea41c5K0bbTbySwfyQWOol4BpEUE3eJdGMw==
Received: from CC6PR05MB334553.namprd05.prod.outlook.com
 (2603:10b6:170:205::7) by DS4PR05MB234177.namprd05.prod.outlook.com
 (2603:10b6:8:505::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 03:13:58 +0000
Received: from CC6PR05MB334553.namprd05.prod.outlook.com
 ([fe80::c8a6:3754:bd16:5d78]) by CC6PR05MB334553.namprd05.prod.outlook.com
 ([fe80::c8a6:3754:bd16:5d78%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 03:13:58 +0000
From: Debjit Ghosh <dghosh@juniper.net>
To: Conor Dooley <conor@kernel.org>
CC: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
        Charles
 Hsu <ythsu0511@gmail.com>,
        "linux-hwmon@vger.kernel.org"
	<linux-hwmon@vger.kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan
	<skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Krzysztof
 Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>,
        "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>
Subject: Re: [PATCH v2 1/2] dt-bindings: hwmon: Add mps,mpq8645p compatible
Thread-Topic: [PATCH v2 1/2] dt-bindings: hwmon: Add mps,mpq8645p compatible
Thread-Index: AQHdiNiziyX3NkQAIkmkxjLZB+5R7rdXKZMA
Date: Fri, 11 Dec 2026 03:13:57 +0000
Message-ID: <47762414-43FB-46D9-9860-636CAF40C96C@juniper.net>
References: <20261210004134.3463111-1-dghosh@juniper.net>
 <20261210004134.3463111-2-dghosh@juniper.net>
 <20261210-sliver-pager-7b4bfb8d8d76@spud>
In-Reply-To: <20261210-sliver-pager-7b4bfb8d8d76@spud>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-mailer: Apple Mail (2.3864.700.51.1.4)
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=juniper.net;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CC6PR05MB334553:EE_|DS4PR05MB234177:EE_
x-ms-office365-filtering-correlation-id: fccdfda0-275a-4f9f-7fb1-08df5734cbd6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|366016|23010399003|376014|1800799024|10067099003|38070700021|261026121527099003|56012099006|261102123227099003|261009223027099003|261021121427099003|18002099003|22082099003|11063799006|4143699003;
x-microsoft-antispam-message-info:
 d/3QNwFZzZ9mOfs+RsfGXX+KVSORZwB2L0LnywAYb+iV7rQrFVBzBD/W8K6d8q4WnZwYo/9yk6OS0p7hv9uZFrHXWfIVUSiSsN39JHbqoobBIDA8QC2/MlDro+kUzEjbeF9NRxwRyVr+HkKzl/5ZBsKqWHic3+bxUjL5DyYbn6OryIE5RsTc+o44csQJvyFllFFMPUEDAscxXvLo3R1nz7+ZUPtEoAqbJMg/5eNJe+8hNKYu+j2qxJJcuSZP/dgF1he88x2KvAPplVc6QDIQwM+RbUVcjni4IJKYRV8DlWxBkIpY0A6WlkShWyrzCjbnmSrJUwPHwCjDUEyVZZCWUKgxxSocchzs2u3Q03pb5/aUvYlmCVM++9TtqFsqT9CkOCO3YkrEzT4cpHbqxAnyway0DcOQhs5ORSDCrNW2TZ4nVwb2kdEd21AdFgidaWDM5LOdTAuLNuBlcNanRusxB6TrOGaTPAFd2uH1+qFmrMASXv1tU7oVflhLb+ru4fF6FylE5OgOdgczNBS9jdse5ARX+XK3Gq58+hPjR5qQfaqnkQFpYJPj9j5ncLOxrOa99mI16Em0x68NS4RF6gICmSDLIBev3v9+VmXF1hQ3cVNhPLQA+6gTuzTqBU5e/598QvAaKbhelHpAo9K1MNAZeo8Moo6/1NpIMN7H8CSiGYEWMLCQRJCpXguFrvb+z8MJ81HVPq7DKb0ngtGXQALRe9ZuIKaV7qEpFMcvpaBT4Ik=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CC6PR05MB334553.namprd05.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(366016)(23010399003)(376014)(1800799024)(10067099003)(38070700021)(261026121527099003)(56012099006)(261102123227099003)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?dFY0aW9QM1NtUktrZFMrUGg2ejhNK1BrNVNiYk1LRGVxL2M3WlluR2R3MjRP?=
 =?utf-8?B?elFmRGxvSG0xUGpaV055MjJhQUhZWWdiMHBjQ3JZUEpBUlBxYjNZb0txdGE2?=
 =?utf-8?B?VkRsTEFtYk1IdTduVUJ5YStXeUJ5T0FzS1daSGNKdWkwcTh4LzlieUc0RTI1?=
 =?utf-8?B?NmRFNytjUmE5ZUw3UUc2RlRSZnBLZk1uQWJTSnBSSnJaRUpjaHk2UUo1UWRV?=
 =?utf-8?B?cEZQeWJEWC9PS0NXMWROaEpGRVo1a2c5M1R6anY2bDBnOVY1UGZjUVRtVnI1?=
 =?utf-8?B?czdzNUZETEdMU3Z3SEhXdU01VzRmY3NEcTFKbkw2RUIxaEEwYnA2Tms5bmY0?=
 =?utf-8?B?bDU3TkdQamE5MnQ0eXJsOU1BT0dMeDZSczYwOTBvRFM3YTdLc3hkNnBjZTA4?=
 =?utf-8?B?ZTJINktFY0cvWktrRGhMNjRhNmlIWHRvV2xuRTg2eW55a0VFWHllOU5uVVVj?=
 =?utf-8?B?di9QZDc3bmQyM0FPeEs5UkE1SDhLTUJmdTUwNlhzUG1LeVpVeGQ4MExabGs4?=
 =?utf-8?B?T2tObWMxREhFSTE2MzZld2xzOGluaHRmcXdzUnp6RVlGT2NlUmRIa0VhclNT?=
 =?utf-8?B?aDdWZ3UzS2VnR2Iwa28vcFBSREZzelpTc1RVQXRwT0J2aHJaRTFQRUdBdW5I?=
 =?utf-8?B?ZWtka3JPTVdNVVpmS1lhTCtkTEd2ZXJvd21zdW10cFA1WUMxWE1lcndyTzIy?=
 =?utf-8?B?U1ZpL2cvbU5Cc3VKZ2hlQ0V3VE9yT3JLalgxU1d6VHZwaHFSaTNwa1YvZTFp?=
 =?utf-8?B?VjNrdjcwY3owR1BDbXlDWHpRa05ON0t3Z3BFTVRmMzFQeDFhU1BvL1BtVHdP?=
 =?utf-8?B?RUNyWVpqVUxmcU1LVk9jbEhNTWRxWXk2cEJzS3g2OGV2cW5aa3M2Vlprby9i?=
 =?utf-8?B?UFo2WCtlQWwvZ0prUER5bkYyWi8wbXFOcUpwSitPNUpDVWpFS2N4UnFXM1Bp?=
 =?utf-8?B?YVhEcGhycGp6UXFGWmtVQTJlZThZeTNOV09YVjN1eUlBd0JlbnMxcVUrd0lm?=
 =?utf-8?B?c2cyeTlhOEJ2UlBWRXM5N3VtNGYrQi9WWFo3V2tsRVpFQ3ljZkdldkJGVFAy?=
 =?utf-8?B?bjRLdlN4SWx1RlpCdThrMXhjeUNHZXFwanlrWDE1d0xoc2VLWTB5cW1rVXVS?=
 =?utf-8?B?MjFnSG5UM29pM29rc1ExU2JtZG9TNW9GL2VnUnFoNWloREo5d0RRNDZoMmJj?=
 =?utf-8?B?VmFUOXF6clVERWprdUl6Q294TXQyRjdVV01BaS94cDNjd01mcW45amw3Zm5n?=
 =?utf-8?B?aXUyV1UzSlBDRUhST2NTY21yQkZrQW5KelBycGtPV1UvY2xjN0VYU2w1cE9D?=
 =?utf-8?B?dWN6a2ZIM2ZSVGo4bk90SEJVUnplMTZvclVic2pnK2N2UzM1Ti9oeWdGOXo2?=
 =?utf-8?B?aTI3UGk3YmEwblR1MUdwaFZsR200bnkwQlhDdDIrSWhkVVNqK2VKZDNMME9h?=
 =?utf-8?B?RUg1NjBwQmd1RGEyaGI3SVJCTUtHR2NtK2x3cGRkeHAraHpQQ3N0Tjh3Y2F3?=
 =?utf-8?B?b0VVN0RPVWRKaVBtWG9BNHNQdFR6OGJ4dDF5YlhiNUowUjdVdFVXRzFMMGtw?=
 =?utf-8?B?QVBsVEhINlZ1VzVTdmVGeWp6azN0NzNoQkw1eDA2UTFOajBkSTNwcXQrbG5K?=
 =?utf-8?B?Mm9lcW45RnhsdE50T1RZZ2JaNFE0aEhGR0l3ZnR1dllHdDN2VS8xN09IVzdH?=
 =?utf-8?B?eVptVHRVcCtnQ0VTMTVtcnBpcVBmV01TczdrVy9OblA3VGxGK1VxL0UxaU9Y?=
 =?utf-8?B?SVQrNThTUU83WUkwUHBaL24wSFM4OVFwVGlYaEMvK203VmlSSWJHY3UzRUFj?=
 =?utf-8?B?TWJoSVd2cURnRFFDWUpGUDZXOTdNMHowM3ArR2dsc2Nqa0F3TlNSZ29nNnc5?=
 =?utf-8?B?Mm9KQ0lSMHk3dEJyR0R0UE55b2RaUURKY1VsUTcybzlrcTBaZGhRb1U3S016?=
 =?utf-8?B?bGdBSWVZL2RLZVloMlQvVVN0a2JOVkl0aUNPVmFybjFSb1ppVDdITVdBRHhk?=
 =?utf-8?B?UEJMTnVyZHgrTXAvYi9RRFhGbndmZmx1K2tvYnNZekhZMGRRNVJab0wxcDVH?=
 =?utf-8?B?RWxzcUVzQ20wMGszTEZaMStEVmZ2dm5YTGVRMkpFaWVJbW9PQU1IQkNHQUpz?=
 =?utf-8?B?QlpBVlRWaE1nZm8vcDk4RE02WXlQK0lqaW8wRkJ2N3gxbEpVVTdPMmRTTEhv?=
 =?utf-8?B?bmE1RVBVTEtESzc4ekwvMElkUXF3R0o0VCtyZUpXdy9qMFBhYnVHbVdIcUha?=
 =?utf-8?B?aE5zR2Y5eFowRFVCdFM3R2VEMEVLalplam1HaEl0WW1yeVhQejZvanhNVURr?=
 =?utf-8?B?bTA2NTVDenU2KzRUQ2tEYVE0QndJT3pEQ1F3cjJRdDdBTTlJbDBZdz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <41C91D5F9826CF41B3CA1DE422BC9EA7@namprd05.prod.outlook.com>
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
	H485kkwEiVBpXIJoLicC8GvBK8Gkb4PylGNUU8l1xxKl79k8Qxf7ou0A4UGP2eSr5YZYzm2UKFlKsk9Rx4OP7gkFzpN7Yr5E7s5XqodYK3YHI3RaZKJH6EuNtW+t9cS/Slsp3ScHd9HJRAs0SZ9Ey+Lz3JnaqGkxznTHiuE77epAGel60p4ywGSiHO5nL3sL7Oyf0eThw6BkQAGTuK9yPMhv5qCBIVATKHgHSUnnk4rnhWuZyeSHhckI+JVp34tQgRcjmIoeCoT0tGMo7TT7BMWnxjt/z4EcZ01m81/jEzY8uOT/fkEMEqTUOhQ4VaWM2vQjJpdg706R1OIsRPQPjQ==
X-OriginatorOrg: juniper.net
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CC6PR05MB334553.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fccdfda0-275a-4f9f-7fb1-08df5734cbd6
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 03:13:57.8914
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: NXSgZ33ZFlpXAPQypyYPmudbe2y2kQcne6nvyA319cpm710quvC+2WIz84T7FvCSwsW/rQzLKFsWU5OH7MqxmA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR05MB234177
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAxMiBTYWx0ZWRfX23fBkJWhjQFy
 Pvnwz9S5/efS6nH4WLPXa12e7FSY2NJPgj3Lxk48v4d6mO5E8CIumjgxA9Xv2abArbxw32gcvKD
 LNzHiZFfPrMONEjNZB1Lg7lKLEi8VFuqHjqIGX+bsKWuH1CDsBjS9NmlNB+/K3zbVyPj/5jYwtY
 Gi0oUR2nXQPmWQkgLZVAv800WVpdnndZLouY15mo2dF5TpIRVNSjesF0E+EShoDCWDf5yTMeAgh
 sownAYxjA0SVDrQQ6R+0R7/9LgpREkCbT2b4s0P+Vq2uXrjfca5+5+g6AqAIGaB/J85I1gobOxg
 Ee31l/TFrVoppU58jRmY9w3yBPkl3iznFKkeBPYem19wzZIXTS1AT+6qlRVV/1qxMoa1LaorGHa
 GV9+lcdP/ug9QcrlSxMfF3nyOYwyy1Znp/wwKYMebG/KOD4s60vmHrx8skYVBAmUFmPo+wK8pLo
 PcPzuI2cPFjJuemCJNw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAxMiBTYWx0ZWRfX+gl2Us6LpG4G
 9MDQh8xgidiDxGv4tb7SfEzsDClWqj4fwqNPqwzGX6qDXenbRECeGGGWUpniXidD7NCpI6EfREC
 4cvLEuyLlyV7cdkwbH2er3GIZpHbqo4=
X-Proofpoint-ORIG-GUID: _yJ3WRtZklPL8cnxndaaan304sJ9EmOC
X-Proofpoint-GUID: _yJ3WRtZklPL8cnxndaaan304sJ9EmOC
X-Authority-Analysis: v=2.4 cv=Sd9i5fRu c=1 sm=1 tr=0 ts=6b1b6a77 cx=c_pps
 a=Eo0YKKWWvGv/UpXdOuOi/w==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=rhJc5-LppCAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=gQcMVamqm3wCPoSYhaRC:22 a=ZSrvDirOKP4VPF05hnFf:22 a=VwQbUJbxAAAA:8
 a=MvuuwTCpAAAA:8 a=9S4-oL67h6i7yzsBTUIA:9 a=QEXdDO2ut3YA:10
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Reason: orgsafe
X-Proofpoint-Spam-Details: rule=outbound_safe policy=outbound score=0
 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0 clxscore=1011
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=orgsafe scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110012

SGkgQ29ub3INCg0KPiBPbiBEZWMgMTAsIDIwMjYsIGF0IDExOjAw4oCvQU0sIENvbm9yIERvb2xl
eSA8Y29ub3JAa2VybmVsLm9yZz4gd3JvdGU6DQo+IA0KPiBPbiBXZWQsIERlYyAwOSwgMjAyNiBh
dCAwNDo0MTozM1BNIC0wODAwLCBEZWJqaXQgR2hvc2ggd3JvdGU6DQo+PiBGcm9tOiBEZWJqaXQg
R2hvc2ggPGRlYmppdC5naG9zaEBocGUuY29tPg0KPj4gDQo+PiBBZGQgbXBzLG1wcTg2NDVwIGNv
bXBhdGlibGUgdG8gZG9jdW1lbnRhdGlvbi4NCj4gDQo+IFBsZWFzZSBlaXRoZXIgbm90ZSB3aHkg
YSBmYWxsYmFjayBjYW5ub3QgYmUgdXNlZCBvciB1c2Ugb25lLg0KPiBwdy1ib3Q6IGNoYW5nZXMt
cmVxdWVzdGVkDQoNCk5vdGVkLiBXaWxsIGFkZHJlc3MgdGhpcyBpbiB2My4NCg0KUmVnYXJkcywN
CuKAlERlYmppdA0KDQo+IA0KPiBUaGFua3MsDQo+IENvbm9yLg0KPiANCj4+IA0KPj4gU2lnbmVk
LW9mZi1ieTogRGViaml0IEdob3NoIDxkZWJqaXQuZ2hvc2hAaHBlLmNvbT4NCj4+IC0tLQ0KPj4g
Q2hhbmdlcyBpbiB2MjoNCj4+IC0gbm8gY2hhbmdlDQo+PiANCj4+IERvY3VtZW50YXRpb24vZGV2
aWNldHJlZS9iaW5kaW5ncy9od21vbi9wbWJ1cy9tcHMsbXBxODc4NS55YW1sIHwgMiArKw0KPj4g
MSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKQ0KPj4gDQo+PiBkaWZmIC0tZ2l0IGEvRG9j
dW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2h3bW9uL3BtYnVzL21wcyxtcHE4Nzg1Lnlh
bWwgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvaHdtb24vcG1idXMvbXBzLG1w
cTg3ODUueWFtbA0KPj4gaW5kZXggNjI1N2E4MDMwZTUzLi5lNTkyZDU1NmFkYTAgMTAwNjQ0DQo+
PiAtLS0gYS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvaHdtb24vcG1idXMvbXBz
LG1wcTg3ODUueWFtbA0KPj4gKysrIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdz
L2h3bW9uL3BtYnVzL21wcyxtcHE4Nzg1LnlhbWwNCj4+IEBAIC0xOCw2ICsxOCw3IEBAIHByb3Bl
cnRpZXM6DQo+PiAgICAgICAtIG1wcyxtcG0zNjk1DQo+PiAgICAgICAtIG1wcyxtcG0zNjk1LTI1
DQo+PiAgICAgICAtIG1wcyxtcG04MjUwNA0KPj4gKyAgICAgIC0gbXBzLG1wcTg2NDVwDQo+PiAg
ICAgICAtIG1wcyxtcHE4NjQ2DQo+PiAgICAgICAtIG1wcyxtcHE4Nzg1DQo+PiANCj4+IEBAIC00
OCw2ICs0OSw3IEBAIGFsbE9mOg0KPj4gICAgICAgICAgIGVudW06DQo+PiAgICAgICAgICAgICAt
IG1wcyxtcG0zNjk1DQo+PiAgICAgICAgICAgICAtIG1wcyxtcG04MjUwNA0KPj4gKyAgICAgICAg
ICAgIC0gbXBzLG1wcTg2NDVwDQo+PiAgICAgdGhlbjoNCj4+ICAgICAgIHByb3BlcnRpZXM6DQo+
PiAgICAgICAgIG1wcyx2b3V0LWZiLWRpdmlkZXItcmF0aW8tcGVybWlsbGU6DQo+PiAtLSANCj4+
IDIuMjUuMQ0KPj4gDQoNCg==
