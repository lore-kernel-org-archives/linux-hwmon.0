Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797796418;
	b=QbVtd4Mdp0vd+B8BabZRqabEBEfkdgFP8WkxVr96biUk6GaJmYcNCtZz8VbeCCvhjkFy
	 9I+U4MM7iCUpSFM17qj9lJxHHp1l8AVb5DnaxKWApwe7CYi2CiO0PO367SAEKOlgcbegX
	 HwDXhBmwu7PK1DIcO89NHI0BBpjmiUMjFmXBR6XzGjJH3CNwsMlv6doG7v/NvD1EkQw7s
	 XNCY7z2d7B47iJ7/kJTnM5AWVU+7LzKj0cYhn2H9D1fXSjZBOIGRrObPpVH0Laz8wWD0k
	 u8xND7pEq7JGeA44FuKVAA6ih7cTOrKz4u4kx7fv7tQ7bqvpLVtQdae6Y9ey93bNYYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796418;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 Content-Type:Content-Disposition:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0R2prH9ESvl5e2u8wBHoTHh0GJhKaUJm6Mmbt3wbHRM=;
	b=V3H39P8tE1IBojCvPKYnrzeGr/41DRnDOsPesmPUNTStzd++qrq3hsdvKUvkYgrubv8Q
	 91y5zH2EDV5fFAbl+/Jouz4gquDU866Cnn3ZfjMB5meYDVrMhRINmEReSxcvGLR0EXZvD
	 DFesQ0gb1ETz93o5El78l97i/m+8gCrLcVNQeKL7xNrbqHTwm9IFnlLnA6CybulgnB+Fy
	 IzGk9DS8LIos4W+MEAcPpj6epDwdAFEMwi6E+x8Bu1K8i3wnulIY+cXcX7GSCLCUZTyvE
	 DqEiRBN5S2B5L5O0CPnLlwM+WpppP7ltft3wCRBgIqH6jvcnCZsQzNw0NXTmYr0engg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=c4mrNXNs;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=yIgh59a2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC2F606A31A;
	Sun, 20 Dec 2026 19:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AC2F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=c4mrNXNs;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=yIgh59a2
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BKHoq5r4188311;
	Sun, 20 Dec 2026 14:52:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=DKIM; bh=0R2prH9ESvl5e2u8wBHoTHh0GJhKa
	UJm6Mmbt3wbHRM=; b=c4mrNXNst1vC2BBXHmjU6bFGGhn55Gy5xJScnLHAK2/5A
	Wu/Dw7dekQGTNl5TryrFgJehONgKXH8ygbYEIVX8NxVYuwXmwANe/oeL2JWLP2KR
	8aIS2C3/5tF9vJ+2jm/PLmQKkeSoRhP5v5z7hIj1HGm5Ilt1k5YOy2u7yzkOKVql
	MxSX7Di0hwQzLwAVVFwYlIsIVLNDdtv812Yle83sjEnA2N4Xh/0U/Dp4fIkIzD+H
	JJGOq6eh/HHI4TOVrRaf2SPYE/QYPI35JM4zaYxb8oOSpNRLtONp5kyNhX3PcgWL
	6IjpYNsn3EGiWKfclo87fv0ZRL9Qo702gMLyLzvAA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=DKIM; bh=0R2prH9ESvl5e2u8wBHoTHh0GJhKa
	UJm6Mmbt3wbHRM=; b=yIgh59a24OjtWj26mbtqaybfosyltGKY0KV1MkTtzC1dA
	meZcqBEwjwMNpObeIVY0Jwr5gJJQhzIuULyoNuy7TRud1wL78wktH66HyVcf74pU
	y869sd0yKbi0OxqF24CZCD8p51D6WHhEaiGVKT+yr5N3fD6r2kFEnmrTUiXRu45l
	fKbftGnAf72a5EOqbUsQf8WN3tGcSp74NQ6/Sx4yd2A2eVsAKGXs7HsCvweVn+gT
	3+u12YvaVUprR+6eEJnAhNnthkDRgT6sNLoS+PnuVxO7+IpEVgx1kYEiCcrkFM6L
	sq+E+c10g+X4i12rcF4/31m9pE54ve2hTn4EZOBsQ==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010041.outbound.protection.outlook.com [52.101.201.41])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jp94j9w8t-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 14:52:42 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p0v/fha7PalxJV2y4pnRSfD1mtiZtl6LCTB7TEuRhEarLLuxxmroxj7yOxJKu/tPr3hILDvztA9bQQNRn6EhkOCTDYy4rufmEBXhDSYqEhzx9lUE+phguYBSlAp2VA/ozpoBYMStv+gR46LXvbPp3e4jkX6zfwyV0O76cC8HJ+CbKaMhJBJzBewDnc4P+4roHpskuLUVVJHuxcltRxQR8RiE8z8PMmX+OODxk+5Kh6vlVKObvHYxMEmBdqifiPvxOXZqm3Wf90ZkszBhpmjGivV9LLhRHgl/JfcX1T9AY+W0W1rIBbB5KbAXLR1d7X0MRIHPmqmPHDno+1yVca1pmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0R2prH9ESvl5e2u8wBHoTHh0GJhKaUJm6Mmbt3wbHRM=;
 b=rM7yBgcZMOI6UA5hCDnU+R2QyryR/ahaEhO/3q1S8td3EQQfNw46dXeLEoZoW3+J8MsWbFLvFF3v1lw5TGJai7eeZSF694OkyP1xMEgoY9MEYN0fxSs8dXaNxtWnt8E9mUcXOX2Quka9uaGaAaVNshkBx7rKenMbtob1XprFbuqBw2bKdYg9QwpPBb7gwT5k9Slfo+fnqNXFSZXhLE1l3HQ/85v4S+jL+uClv2J4DzWdRZSDxkalpoNyKtiw1x4pu4O9urvYHZgTXHWVpPjdSGEF9wFtQFzmaNVa+qpLJO9JY2PM3HSnaY7D37jHgtGahlb62cW2f6sCtbhjUHwQRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by DS4PR03MB8422.namprd03.prod.outlook.com (2603:10b6:8:325::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 20 Dec
 2026 19:52:39 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%6]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 19:52:39 +0000
Date: Sun, 20 Dec 2026 20:52:36 +0100
From: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>
To: Luyao Bai <bailuyao1997@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Guenter Roeck <linux@roeck-us.net>,
        Mohammad Rafi Shaik <quic_mohs@quicinc.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Alexey Klimov <alexey.klimov@linaro.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-hwmon@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: codecs: wsa883x: Disable vdd on all probe error
 paths
Message-ID: <aygxkxYo7yHzhtlZ@analog.com>
References: <20261220170019.3834498-1-bailuyao1997@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261220170019.3834498-1-bailuyao1997@gmail.com>
X-ClientProxiedBy: AS4P190CA0052.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:20b:656::24) To BN9PR03MB5977.namprd03.prod.outlook.com
 (2603:10b6:408:132::11)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN9PR03MB5977:EE_|DS4PR03MB8422:EE_
X-MS-Office365-Filtering-Correlation-Id: a7fca74d-03c0-4495-f24c-08df5ed2cd40
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|366016|376014|23010399003|1800799024|10067099003|261028144727099003|261021121427099003|261022105027099003|261009223027099003|261026140227099003|261026121527099003|261102123227099003|5023799004|11063799006|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	HKIbqQjUiWVIL/geAzYnlwM5LJOVSYVHF6N+6Rb7M8adiQdF0aZqhSoIjdeOildtquw6OrXm8v2Qz82MlhToNSpvsx0laMJnSeIQbv8Yj4fnHcp1YyfvWiUT+AakH8+cy2/eUc3dOrLYQHFAxX+vjz4s9UJnyiHbzKnE++cFCkOUMUjFKOTrqbYLqOnWjM57xXmIIaVDAhyfnEyvC+CufQmdbxgZHJwSVMZCo9aAOTVBBkJrUfvb7rpmScZrLiOYfE1YYQl8wFSlzTT83aqjg64WAw+CjDfoPtUislkVBYppM3zug+r7K2+QWWPyV2yCOK481d/3OuyPmsCT6Lp3LfKFxNmX3jn1Ad2+jSPjkCtlGMFWeSbteJfy01SYb4gu8oQlUOJ45SJfAhUGWkCqgd8CnKUI7OC+Zz9HAg6wx/NSTsdB7aaYhFWazG/IiE3kfRHvDq0CjD/fNd04AZQcncHwAYHWKkMlUeGKy02FJhU/VN6cTIfFXA/hDen+X5DGhtRjZd+ddvTk4hbPw9kLN+PJ7mrX86g6a/YmfsKxJGm7Cpi24hLn9d/gL7hdHoOteR25/DFJrIC9E2u74bL5LmLpCmxDdCEa1LrgXfKdu+/x7YpSEOYGmDMC5IWMJ/MG6JPrCFjQJK0bF70ULqmvWrkBo2kew14Q648GcFM5pY4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(366016)(376014)(23010399003)(1800799024)(10067099003)(261028144727099003)(261021121427099003)(261022105027099003)(261009223027099003)(261026140227099003)(261026121527099003)(261102123227099003)(5023799004)(11063799006)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T25mWjAzM2pSNmo2V3Zkbkt2Uk5kTWRaL2psL2pVNVFLNlV2VEZXUFNmcmRD?=
 =?utf-8?B?UGlTTUZHQitManNiTFZEMVZLc0ZJWm41TmQwZ1NmNVRXR1I2NWhVSWsrMGFk?=
 =?utf-8?B?aUkvMCs3RnBUUy92QzRUMU41cGtkc3c0bUxUSk1ySjRHRmtTT0Q5OUoyeGg3?=
 =?utf-8?B?NGhrcmVJMkQ1RkE0Q1ZvRWxiamhMYzFyWG4vd1U2NkdVS0pTNHV4V1JZWGx0?=
 =?utf-8?B?bnk5dWRxYXhjZmtrK3BzWlhQR3pRUGtWalFOVHl0Z0x0WVEwRnhoaHN2dG5i?=
 =?utf-8?B?RzFOV1NMdmcwM2V2RHN4ckxvZ3NQTUxJbG5yU0ZzNk5OeGNOWXF6Z3cyME11?=
 =?utf-8?B?cVpqV0tJYlFzTDVrYVpYdjVybURmVmMvV1MwQzJmOUp1bi9MTVNPY00zT3VT?=
 =?utf-8?B?L3lLWkRJWFBGTGNkQysrdEtaZit1MEwwcGRNQnc4M3hHdnF0bmJ6TW1Hcm1U?=
 =?utf-8?B?eFBkUjRKaUs2MXJieFdIdnh0MmNXdDgweGZmWVF5SXVTTmRYWnhNWm5DaklJ?=
 =?utf-8?B?ekN6aTJWRjMwWk5TcFo4bnRHMUhKQXBHcitiZlJEZ291RlVDZ3pBSEhBRGw5?=
 =?utf-8?B?SjR6ZS9KVC85ZVdMRE9KNk1BN0NjeEFMcGMvVGVQTWp5NzdmSGhpUU9SNDNR?=
 =?utf-8?B?UTgyWURIaC9nWU1ORGZvTkl0UFo0WEphSGJOblhxa0FaUVdCWTIwREJDQmxr?=
 =?utf-8?B?MVc3VnM1c3hEaXhKMlFvWnFxajkveU1wSTVOU01aUjRiT1RrRlN3RXMyc29n?=
 =?utf-8?B?MXNTZXQ3cDhOc290L2hUbk81OTZMS2lkT3JCd2NiZ0tVRlZaQm4yRXhZTlZm?=
 =?utf-8?B?THRBbGVKTUUyRlJVTDQ2R3AvejN6RHcxcExrMm55VGt4eWpPSVA2bXJiSEJR?=
 =?utf-8?B?QkI2YmZSbDdQUnM4L2c1WFppcW8xOVZYbVd3ZklrNW5kdEM0a1RsT05TWHcy?=
 =?utf-8?B?TlhkNlhKVFpobFc4S2dDbzRod0I4RmNSbUJyVEN0U210S3ZmVlN4aGw0UVBG?=
 =?utf-8?B?cVIzWGxMRkVrWTh0S0pEczNIZXhvcnpJaUdrMDdXa1hxUUVCVWNNYmpXWkxm?=
 =?utf-8?B?RStEL2Y2WG4zekZtSDEyKzNkSnlCbXFoQWtSMjYxR3JrR3hvcit1SEV4aWNP?=
 =?utf-8?B?Tnp6V0xVMDF1cTBBSW90ci9TS3VXWHlKUXFiMTV2N0FoVXNFYlBIZ1NVQVNl?=
 =?utf-8?B?QnNmS1RXV3RtM2RtNW5tbzR1SzdqWDJGVklDOHc3cEJGSWxLRXZtWmlkWDlF?=
 =?utf-8?B?K2xKOGNzY2lsQlZidXQxblJLRDQzNDF4UmpaYllSbEp2NUNxRmdOaytuOURW?=
 =?utf-8?B?NnJYeElzZytlRmZxTU1ZR3ZjR25KNXlzMzlyNytsNGg5bzlUNVdwMEZrNEtL?=
 =?utf-8?B?a2pUT0pnajRRdXh2d25YYWxTMGlMb0JHVms1VE9mZkU2WlhFSVlCc3FVK1ZW?=
 =?utf-8?B?bkVubHpsRHZjaEwvdE9laWRZZ0J4MDNYd1dSZmVkRjErSUxqWG5MWkllYzU2?=
 =?utf-8?B?VzdnbForc3BBK3E0Q1JxZ09JVjVINkZkV2t1UFhhaG5iczJQMnh1bWcrdTI0?=
 =?utf-8?B?MEkrb1cxZWhWUUVMUC9VSFArMVIwbFJTZ1h5V2tyVGRTR0N0VStOWGQyaS8w?=
 =?utf-8?B?SzZvU281UGYzZFlHNi9ETWh2TWtZMmVtTHdGVWlwWVlUeHI4aWdud21Pcy92?=
 =?utf-8?B?UmNqZXRCall6cHpWNW1NNnlodHF6aGQwOU1JMVB6UEdyWEtsQ1lKelJ0c0lK?=
 =?utf-8?B?ZG5GOHBucFNUWHE2Q3k0MngwNlU2S054YmoyMENGcEhlbEdKZzBZMVFJbWhH?=
 =?utf-8?B?TS9PUHl6Tzl0TnVtY1NqQVhsV3FrejVWR3FMdC9tVTVWc3BuQUY5NVF4T2JB?=
 =?utf-8?B?RVd3Nmc2N3dBeElRUDcxaGl3bWNxbHBwb1VGeElnZ1JZdmhYcmhSR1hSUDZF?=
 =?utf-8?B?TmhoQS9tUnFGWG03NlRXUlp0N1lmTjBUaWdKalkwaFhMS1VNYUlad1lpbFlC?=
 =?utf-8?B?ZmF0M0F1VS9kMXpJaFUwVktVRTRsU0tqK0t5eXdaYkJpODUzNGJGMDMzNGJm?=
 =?utf-8?B?aE5kUWFMb20rclNtck44aVJiaDE4ZXpBZUlyaFZZa1JZbHhYNlkxNlYzd0k5?=
 =?utf-8?B?b1Rac3dFSVk1ZUsxOXIySFRWUmdNSWo5YXVpZ3ZkM0VvLzJncWdMeVYwS2Vl?=
 =?utf-8?B?SHNsb2tYVXNuZUhLQlJYWkZVWTFwN05yeEZMR1I5cWRIVVk1ZDhMOUwvMkhp?=
 =?utf-8?B?TTlMNEpqcjJQcTZFTytNR1ZHYlJheG1HU1NQRWMvSzJ4cERGT0NKTUkxMGly?=
 =?utf-8?B?c2xtMEhiZUZsbUM2d045enY0UTE5UkpucFJreGhHRXdrR2JsTVhrUT09?=
X-Exchange-RoutingPolicyChecked:
	eKdom/oFt6k7ICuSv/HaxPI28i9W+sk1LSbae1vgjAKJJ0zaGKx19Z9wDKi+htH+GLpq/cRtr3QZ22clz2aM9AMY+EY2c6oZWzzn/wUV1bUsZlEv2202+Ak5K0AXqiynrt07efHxOQk4KfVLvPcIJZVsyaY2D/b1RDXuwTFm+xH09ptLLGarv12L7mCm3cEDRGZH1kbXojjx2Fgc85XW1teUO9xLQ6tqT5uj4WKCD94pfrXphpgV6eMj4GgiHBDte4kaMz1hjaOq2CZRxWv1GQvI4PUTmJFSp5oIPPIG2HlwotIpPp9XPGHCzk2o/QXYF/X2zCbexVgQiweWB2t/fg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a7fca74d-03c0-4495-f24c-08df5ed2cd40
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 19:52:39.3089
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Pvt/4KgHa19VpR4F7wQne0yjRWOMnkaievO17SYZapXpmWxIc50DkO439mvEB/3oZNjfzLanQ2+jwzIz9K0tNnWlUnrUCWNBrSvUDM+tJGc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR03MB8422
X-Proofpoint-GUID: diKfGKQMwD9GdRDP1gWQkNxcBJJZjiPi
X-Proofpoint-ORIG-GUID: diKfGKQMwD9GdRDP1gWQkNxcBJJZjiPi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA1NyBTYWx0ZWRfXzpBudmorh5cJ
 OqQCxv7eRLchrNkY2Zybq+cuR1m2Q9bjUYRUox/V7zUjwpglCwAIDth55HdJrE5uQgxCdNiGjPl
 CfScygONHPzEYAaGHOPmClZH5gnr+0OsFMV8DQatco99bQfMWDr+eNR2J2febrrURNGVAYPv5Co
 hpd+bIV6h4054fPO4fkVZP7Cl4HUdMnBFBWzQFvDq3wtoi4gStgqn420Jy1BZbcbuFLy644SLEl
 cfHpqBpicClTLPwkZtlsOz3rtRwX/J3sINhAEC/kBNQtk+PXVzCai8Vt/8hOsVd1ZS+eGBCVqp6
 JWIQzXwXR0iLM/wA9mEGUXX2AL0JDuliM67t4I8+PBcS11DAijPnUrCb2DMm/ddadPOREsu67xN
 fOUghVDSNXv9ehSAKSFvMTe1vNB/GymsBEZNg2Bwz0VS90Tw/mBPV0u7kItdlMoXctWXX2Oc6ts
 V03IM2FcYOXCPm8k6Qw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA1NyBTYWx0ZWRfX+o1CyLWw2O7g
 7bNf8xxZnxhPc2yru7PEtphebIYp1HF0ELIB48DbO6fngK2Woc+SfbXXqvWQBV4krIFv4k+PX34
 1n1l9qAHHX+y2/aYR4hvGxgpaMeoY8yOVrZmnzy+Mb6CQOAx2osX
X-Authority-Analysis: v=2.4 cv=JICuIMKb c=1 sm=1 tr=0 ts=6b28320a cx=c_pps
 a=xSIn1YjG+VojQN1dL9/zMw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22
 a=HpuvETnococoRqYrupYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 lowpriorityscore=0 impostorscore=0
 spamscore=0 phishscore=0 clxscore=1011 malwarescore=0 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612200057

On Sun, Dec 20, 2026 at 05:00:19PM +0000, Luyao Bai wrote:
> wsa883x_probe() enables the vdd regulator with regulator_enable() and
> undoes it only at the err label. The regulator itself comes from
> devm_regulator_get(), which only puts it, and the driver has no remove
> callback, so nothing else disables it.

Just use devm_regulator_get_enable() and convert gotos to return ret?
