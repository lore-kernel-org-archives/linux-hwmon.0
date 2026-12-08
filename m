Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.169.129
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796719842;
	b=ePRjDE0vEbDjde2prJmmRAYntriJ2fZuC2UO17pFvf+VZKnDdzk+VzPQLT7Y6Ag20li/
	 alB3WLpZXsEjiTDVWr7HFEfPO+2Dt9D2en25WDKOOJr9dRcIbPpNeDeDXUsRgYYieZ5Sj
	 EcDgodpM89CUBsA+N5j6VE3A4DDduzjN/unIwNcASOQm5gmYIXLlYTMlv7yNMGVkcg4Nc
	 bLcOePNE8sv8DRl/3Rid0OMbe1bOGLW/2DYKm6kYPgcrkJanUJWpfBkYXDz0m7yVRXbIY
	 +HQVMDCL6A0e3kJaLWGEP2nhcREx2ARXOUfYZ9y4uL5r9uGpy0yCVUH1t+I0f9QY49Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719842;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=A8nNMqqzP9Mt7+uwOwIaQjQVIru3g0gFJQTP4i2TGMk=;
	b=puG6YgVChv5b1l7WKk874N3ZBjO25ll2lrgBQJ2v7g3NmYhPRlfUEZ+RAq6n40yTRZ48
	 JR4mvjubWU+iU5hmSH7TU7B41aZxaHiuMGAERq8FoEE8RrkGIn5xIiitNe1OnB2EJnE9q
	 nhOyBrgC5F3cgPxZNG5D0Q0dfMZFKIm1yTQ2J40/cJviGYk+pC3uIlxicYkGEGwGLDPrh
	 RPtU4j9woMMvdHtsoKPR3htLMEhkuwc2FcIzNfXmIv8j88gGij395rRBlWvHYmGCDhWp4
	 6YdUmFe4SzjrAGEwQuk5CwRX9YSz2GBIso9jB6K79vyZWMMDxiSof+7FCAwlH4gyGcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schellhasconsulting.de;
	spf=pass smtp.mailfrom=schellhasconsulting.de;
	dkim=pass header.d=schellhasconsulting.de header.i=@schellhasconsulting.de header.a=rsa-sha256 header.s=selector1 header.b="RnWv/08G";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.169.129
Received: from BEUP281CU002.outbound.protection.outlook.com (mail-germanynorthazon11020129.outbound.protection.outlook.com [52.101.169.129])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE70606A31D
	for <linux-hwmon@vger.kernel.org>; Tue,  8 Dec 2026 08:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBE70606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schellhasconsulting.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=schellhasconsulting.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schellhasconsulting.de header.i=@schellhasconsulting.de header.a=rsa-sha256 header.s=selector1 header.b=RnWv/08G
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BX9+4hGwX1Q0WpSetAqOIyMEM3zgSmSPpU34g4j4L5eNruMfUlcxUIkyzUiBTaNHgrv8i3eQ9/xYr+P7cICA0e/DktGtgxDtsVc0pgTyZg3rCr1+uQEv59aY1hrsM6nV/AgVajTMTb+gMO+1iZ89V3LrCXIrStZazLMW893xi26uxTQe0yLpge1B46302Wyw77tW86nkSfJFofv3PL57WlLH6DUFeYOa9Da7tvI6IVJgU/scLBDesFg4aB8cCUdlmTR6C/kKxXm+vu8gMcHa1SauKXn+cpb61mJrqyqWok8bdd25uGpBvx9kKihqRTJavdFZlQT+ZPeaUBY1Vwj+HA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A8nNMqqzP9Mt7+uwOwIaQjQVIru3g0gFJQTP4i2TGMk=;
 b=p9KjmKtbfHiK4rTHKK3mcpnv2dGu07vnGksWK2gmYpSZCWid5uGFP/y/V4XaLMjPw8YzmmyyF3ySxRLRCrzGkNGG9SLQpl5IoIhE2m48t6HL+xDtR4b7kjxk5T1Wr70YcffDGjCMP6NnlL9zE+uoAvkBMkarCo5yc0sl8J7/N0adPeoUyJleqVp0XTmpaUUqHpcqV2et8dNo6nxkyKP+cb6Y8VvcMpS1yuOfTAGUuy4kkmaPtEnKz1gIRYfkF/nIWROCNy2fuCnp5n41tNbMtrXtA3O5OpOHyBLOIGcqihCt9rC+KWjYu1c5uvI62Uc0hhWPWrHYFd+9lrVVAV+7Pg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=schellhasconsulting.de; dmarc=pass action=none
 header.from=schellhasconsulting.de; dkim=pass
 header.d=schellhasconsulting.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=schellhasconsulting.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=A8nNMqqzP9Mt7+uwOwIaQjQVIru3g0gFJQTP4i2TGMk=;
 b=RnWv/08GJ/DfEWiurriR7j9AnfZDYlXkezTfLY0r4ZYwuBxZRJpJo9M0ytCSlSCxCCB50R1W0Iw1D/8bkC2/U3UNdbHAGjyY8lhZCP+owWmEA9+C5kfelUwrBkKAZ/bU37MEVpTuFnMaIzg17IWUGrrtMsLtN58gLVvK0JWPXzakCWHohTHeV8W4QexGDq8yQKAihzOXNeJ+ZzzDpZ/e3YJp38gOjrwRVyWHUcFmToVFL0f1+l3Q1UnhRuJ8qhjc0jC3y4mPJSRTyABxeyxr+dXRB8jHaIrsPvIamAWSrjH7ZwuYSvKq34830zWJJ8Tn02vMmSV+pcxvu8pa43yLAQ==
Received: from BEZSPRMB0002.DEUP281.PROD.OUTLOOK.COM (2603:10a6:b10:29::7) by
 BE3P281MB060961.DEUP281.PROD.OUTLOOK.COM (2603:10a6:b10:13d::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 08:50:38 +0000
Received: from BEZSPRMB0002.DEUP281.PROD.OUTLOOK.COM
 ([fe80::58a9:6dd5:d6a6:4264]) by BEZSPRMB0002.DEUP281.PROD.OUTLOOK.COM
 ([fe80::58a9:6dd5:d6a6:4264%7]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 08:50:37 +0000
From: Lars Schellhas van Kisfeld
	<lars.schellhas-van-kisfeld@schellhasconsulting.de>
To: "sashiko-bot@kernel.org" <sashiko-bot@kernel.org>
CC: "linux-hwmon@vger.kernel.org" <linux-hwmon@vger.kernel.org>
Subject: Re: [PATCH 1/8] platform/surface: aggregator_registry: Add thermal
 sensors and fan speed for Surface Book 3
Thread-Topic: [PATCH 1/8] platform/surface: aggregator_registry: Add thermal
 sensors and fan speed for Surface Book 3
Thread-Index: AQHdhl7TAcK4h3+oCk+skObnsG7MubdRwjYAgAEQtgA=
Date: Tue, 8 Dec 2026 08:50:37 +0000
Message-ID: <pqSm1iUTNhR8MCgT.580968@schellhasconsulting.de>
References:
 <20261207-surface-sb3-dptf-v1-1-491025abc4f8@schellhasconsulting.de>
 <sashiko-outbox-254463@kernel.org>
In-Reply-To: <sashiko-outbox-254463@kernel.org>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=schellhasconsulting.de;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BEZSPRMB0002:EE_|BE3P281MB060961:EE_
x-ms-office365-filtering-correlation-id: a1611aa2-c36f-480b-333e-08df550854a4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|4143699003|6133799003|18002099003|22082099003|7055299009|260925021911599003|260925021311599003|260925022911599003|10067099003|56012099006|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003|261021135927099003|38070700021;
x-microsoft-antispam-message-info:
 PkNWNEKFjdfeyz6tcGR+Fabjd3g2tuTExUFCRiboTt6fXg4JYvvgGqJhW/DYg846XOnqL+dT4FRKuSqUl8Pqa0IxdkmSi7CToAwAsd5J/PuHSCsT5eugUXMit+1dqbzeKbwCgTWTTzqeoHB0v5eFFzjqPn5FIZwE9TuJqxStFcohXBHXEfhijM0jwvnzF+U08WXaJehq2Y1o+fDRZA2We4DMYJ5VtNioCpefA1TDYd/J2mmLjNyN5jxR5iUo4WJoYV05Q/6OqRY32xjpNIUUDq/cFUrpzgm4SL7bIOTLXAQBOJtJcP+ao4hYRTCpayqGXhAjtCP8xMJvpxl6FysKohkZ73yl0MwSBVvzOgmTdaL7R9sasbSoGQligWOcEM4ELWDpeQ/dkj/fPgBJIK42KXxy7DE1faqhIbRYSYAt4UvwpBM2tf+twrf+2fjE7+TVUGzsqCBZhYFufemGRL9iu39YcKOvm+YJxmMuHqhoOmh5PSTt2S2lfSc4fu/J51mosVq0mVbPLD5oajWtvKc1kRPcf15aj/Lg7sZug25qimFTxgYgIfLcRgN2CXoNWdlvOlm//JgCIiX+Uvu0u3tmQIBVL+ignbV17dWuXUC8esfTgE6KN+5c0Q1h7AgQcNRpQpvI0UhgyDrUVP5pYP3/rMT5aLgiN8E5Xv8YcBjCAZXxlRofPbhzgrebAsxzLUQ0Tx1lVKc2SjzPwu79kGdX77P1lNcQb95NPIpX92BcXxQanbyEdDqk0zkkVKHjvrHV
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BEZSPRMB0002.DEUP281.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(4143699003)(6133799003)(18002099003)(22082099003)(7055299009)(260925021911599003)(260925021311599003)(260925022911599003)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003)(261021135927099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?rExnGr6wJPCUJMRYiQ0aQAi1qBICrJW2BEG314H0NcjwkntfyykwbC57Oa?=
 =?iso-8859-1?Q?P3ckxs6D1h91iYVO4eAvXLRaOidCaf2oGc8CeCZG6Dn3FGNrBaljy0Vrgd?=
 =?iso-8859-1?Q?mPzR/f7OH+U3ebcBq+1HIEpC2vwFiWQYMTleIoxMtC+TgU4HmRiaMVckB9?=
 =?iso-8859-1?Q?z1DUIE5+1uJ1M7vvDzLuOuOd8sB3haTKdi1viluPkZv9yAfHDzW4VyJzf+?=
 =?iso-8859-1?Q?O1qc/MJDlzRPjJpeleucmXzwubtmBc9YxNXm85Bz6fEabpYWNZPx7/JRhz?=
 =?iso-8859-1?Q?5t+qgVtXeUBxfjdKs9dFzHaLzAU8lisM6nOP9o2KjyyWXH0yz7TxfOQQdb?=
 =?iso-8859-1?Q?qSC5HhwDEKx0fTArvKD3+AqwFVE5H09gvEQrQuBuObDEaFyzkZM7UgQQeR?=
 =?iso-8859-1?Q?yKKR4bU2MKCBlkXlWsmSWEqoU6J/TVUZJ8ipse4fTmhkMHAtgGQ7JoQE2D?=
 =?iso-8859-1?Q?V/6hv14mjf2ZeQj3NSLdKrW32Wa/NZUUXL9mOyPPTHIyCG+uGv6n2KiGAp?=
 =?iso-8859-1?Q?6uI/VB6t+oj3g2SeNo4O99zTvuPJsWuz+Z+8O3nUmEUeTBfafjeneJY2JQ?=
 =?iso-8859-1?Q?lnK/4uXdnsIJZbGKUksfbL18pSuyag5d7ScPNnFJmLof5w3bCob6mR5qeL?=
 =?iso-8859-1?Q?MppGpp4yMBJgz8LdOUYdfc1m6mDXJZYkZjmyVfLysC789XcpX8dP2LEeAC?=
 =?iso-8859-1?Q?gWeJxplhK501IOSJcm8sgFM6imj3inbJIgbIJC8pc4AwPVCVIrjHHD+UrD?=
 =?iso-8859-1?Q?rbOv9bkAhLvWAEw1tCBVt7MIyHplLhoYZPFpn5KvCeLuQkBLHgz1TW9Nty?=
 =?iso-8859-1?Q?FYkOqLRPWudVu3Q2VWTl/aAHfP91Y1D1/l6/2+8Me2zk1Duwi1iQLetcY4?=
 =?iso-8859-1?Q?4SM4s+2r8YaafC4LUVoAHJgLLgiRNWBvmOJ7tnVLpv3J6Ijy4xtwjWQgcz?=
 =?iso-8859-1?Q?a5xOdiEZZSYW3RtWXVi4rjQOPVI9ZVkvzvsy4QKN3QUWfFJYXsESodGlT4?=
 =?iso-8859-1?Q?imVptyp4sGnCwG5TBfwhxL+yKQUW11Vbcr2MTOqVWM+vTe42Wnw8K0m1f1?=
 =?iso-8859-1?Q?O4YQ6K1Ss6YW9ZM5/uLrwCpI1fJ9JuPh5gMCdvgaGfOPWEEIQQmC987a/V?=
 =?iso-8859-1?Q?57VWdI9SeaCUhR2ek3i9xGX1O8EoYemEvxB2c0v3u1s/4m2uR5uNpL+GQ+?=
 =?iso-8859-1?Q?LvpvIc8a7CDhsAu928zSCXubQr7r3TbABspPh9/bk5xY+TbvvPWT96pych?=
 =?iso-8859-1?Q?TbXFS9aUgILvVbnB4otfaUC2ouaEiCVzHrSYxEO+r6w8+U4gfFshfUrcF0?=
 =?iso-8859-1?Q?D6kOvxG5eR+oYTXXyFJl8hRl93MaarrmBOgkcT3IBSUyWE/wB0kcJDIvNF?=
 =?iso-8859-1?Q?i+9IIITPIFuUGZVTvhu2c07ecQzFXXeybYAtsqo7mFaK+9ZFVlWpuG7SSG?=
 =?iso-8859-1?Q?G2n+incbyMMDWx/Gc4oCLsitFPqdjRVTNT+DWePzx/5unTg0i0Jf+H9fA+?=
 =?iso-8859-1?Q?orl7A/N1GB6ZVvRNVCpZsdYuJ1eRboydjYQMqliUBl+ylUkbKYeJ/zJOkd?=
 =?iso-8859-1?Q?rX0OYdQPRoxJGg5MyUb4as4Qi4eRZRnDLP7EUSOiUED7RpcSeB281KwEfw?=
 =?iso-8859-1?Q?5dCHAl+TwSX0oUOpRF8eJfxdey3P6sbGP8LG6r8RQ3qS3n8/JTW+MtHJbP?=
 =?iso-8859-1?Q?IAvrgDn9wncBTDUHE+vnZNyepLw7fnGIxD+05soNiOwgBQ8pooQl9gP8PT?=
 =?iso-8859-1?Q?PqMa+7mTkRCBJX3jHih6PNj/2vDz5gpwjhwMFwAj71wd3Hs0aXJW5skIkT?=
 =?iso-8859-1?Q?55IbMIw7cM6fFTSxbdU/by3k6BiqT7ibjmpKLMOBel1Bvh/DCAFm/6zPeW?=
 =?iso-8859-1?Q?rc?=
x-ms-exchange-antispam-messagedata-1: bY4UStzYr3SjXA==
Content-Type: text/plain; charset="iso-8859-1"
Content-ID: <359B8BD70F48474AA47F7FF931BAA20D@DEUP281.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: a1611aa2-c36f-480b-333e-08df550854a4
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 08:50:37.7854
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2749c6d-a11c-4d42-b10b-9f24df02f86b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: oLDT8KJLhCib1lOpOQDGyDjZDNxxkFLJ4UUmOCCWwfMfkSFSO3UnmiJdnoGEf/4FSIn1GlDTpe7zGEpjpmMZGui2TvENrpT5fsv8osqTMYQ4WWcKBEnP6Rs3F/lOH8IF7/7tig1EeXxfHa/JTDdGVnUXg1merdHVBx7lxaGCiU4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BE3P281MB060961

> Can unconditionally adding ssam_node_fan_speed to ssam_node_group_sb3=0A=
> disrupt SSAM communication on fanless 13.5-inch Surface Book 3 models?=0A=
=0A=
This applies to the base fans in patch 5 as well, and the concern is=0A=
valid. My changelogs understate it.=0A=
=0A=
I measured it on my Surface Book 3 15" (linux-surface 7.3.6) by sending=0A=
the fan speed request through the SSAM debug device. The three existing=0A=
fans answer within 2-4 ms. Requests for fan instances that do not exist=0A=
(SAM 2 and 3, KIP 3 and 4, twice each) were never answered and ended=0A=
with -ETIMEDOUT after 3 s. A request to an existing fan right afterwards=0A=
was answered normally, and the kernel log stayed empty.=0A=
=0A=
So a node for a fan that does not exist stalls every read of its=0A=
fan1_input for 3 s and occupies one pending request slot meanwhile.=0A=
surface_fan does not retry, and the hwmon core serializes reads per=0A=
device, so each such node holds at most one slot at a time. Requests=0A=
beyond the three pending ones wait, they are not dropped.=0A=
=0A=
I could not test a 13.5" model. Reports on the web (not a=0A=
specification) say that the 13.5" i5 has no fan and the 13.5" i7 has=0A=
fans only in the base. Both sizes use MSHW0117. When this came up in=0A=
the linux-surface review, Maximilian suggested merging it there and=0A=
watching for reports:=0A=
https://github.com/linux-surface/kernel/pull/190#issuecomment-6958488299=0A=
The nodes are in linux-surface releases since 7.3.5-1; I have not seen=0A=
a report about them since, but that does not tell much.=0A=
=0A=
For v2 I would keep the temperature sensor nodes for both sizes (the=0A=
Windows power management configuration of the 13.5" model reads those=0A=
sensors) and add the three fan nodes only on the 15" model, through a=0A=
second node group that the hub selects by the DMI product SKU=0A=
(Surface_Book_3_1899). I would not probe in surface_fan, because a=0A=
missing fan only shows as a 3 s timeout. Is a DMI check in the registry=0A=
acceptable, or would you rather have the fan nodes left out of this=0A=
series until a 13.5" model has been measured?=
