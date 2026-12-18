Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797587173;
	b=gthCqyWwtV0rJBZAc2feIiBN46IPlu5CEkrexeJ5H6V0ay6deAWe+AkRhrxfTnd1pMxz
	 j3Q3yRO0h2PwGDGVVa3aOtfQa9Pv3rMGm3lXph1H6Gcs9ul2ALgecKk4W6bs+VtcUl/my
	 sBw+2L3pSKpmvQt7f3ZSWuo3MSQzxgsB6g+L1/SFgz13pxDwV/8jYW5ueceo9Ar/Z8UWD
	 guPjlxRm+nxqIK5ej8LIfDz7kK71n5yFqZCkzNXbtcDeQZbSLgTVWhoINe8Vtc2r/pPFJ
	 MUatb9gvVul3E5zCTKBJ1W3Ruq3CSk2BK4Z5y+BUQkN8EkfR0FHavTdO8DI4p8LdcKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587173;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=edK6WLsHKg96MuZzJDtGG01yFoZ9OQgEPpJkat/Uico=;
	b=Zx09NEjmXZfSODUb5F48iXMC0guGFo51nRUFlYC0jKqzv3TvviCyAfdsHfRe3KmSBAsQ
	 QE/PHylpPK6DGR4J0UcfuJklrkqUu46wMG2/btJKEKPjl6UDFk6bhXJCDir0eAag3YbjP
	 VcZfNac1Ku1N7DmpDbYm22Hf1SHAZNmpp0xpcml+evzgx8zYm90HW/mrFaBFjjsN7o7FD
	 /6PPmJUW6bHvHNzKMc33YuaMBd6slAXbOW8Pdxb2h+l1Zbr2vrqdi8IDzJPK4VVNKEzV1
	 TZjS5W9O7HuyS2x9Iw+Z9iCKuOCWPC0vA2X4Dj8HrlL7TpjzyXxNmjVhZ4TZBArraMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=tCSWyfKR;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=OrpUV7rI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D871606A32D;
	Fri, 18 Dec 2026 09:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D871606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=tCSWyfKR;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=OrpUV7rI
Received: from pps.filterd (m0375854.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Qs492157545;
	Fri, 18 Dec 2026 04:45:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=edK6WLsHKg96MuZzJDtGG01yFoZ9OQgEPpJkat/Uico=; b=tCSWyfK
	R74GYKoaZoiyR/WbtKV5hFGTJilLsKCuA+SbCLSs46M40K7phG8TQWi8fq7n3i5I
	nUGOisLL3dUTUTCp3/mHZPuLSLrooiBakFBo9tbZAtGDBo+pm6KW2EQxavo040ug
	cnUbw4wb76SwY2Bsvkz4nieIQPYlYpt3DS3LcRXE7S2GL5+aoup2cQWSS1IyL0ic
	yyVWKR5ZDhAwYt0Pmb+PSIEQF6kVoov982wDC5IdNazsowzJz9KVNDSy1gZRZcjV
	5mk1EhCVjY4F3OKSWOmoWPOSmLUw6I+qsy/0velfv5PUbHNVPyH9y3Jtn9KJXHZb
	iSUZqoD0ciwMogQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=edK6W
	LsHKg96MuZzJDtGG01yFoZ9OQgEPpJkat/Uico=; b=OrpUV7rIW9j03c6PHFUXT
	IDOQ1fD4E+GAUgQArGde2TJkZvgV6HIh4bKEUd+PXWStPj6z08KHSVnVwcAnBO6v
	1bD2P7D0ZXcm6BCSonex7J4DkSZ+0nWkcSqpO9GBJ2rJ7yb69jyyzmE/K11sP5CU
	2BUYUh25WrRYVaOgBhyA9Ng67+bkrYU58ERliITLkOSKQVjVi2SLxbcEuJ5LW1lG
	IfSYwaMws2g5naOWwa7NnPusIq31MzHGUv+xvhpZvzpSmCqUl9KEFL96Lr1q4JXt
	338h90c5IC62jew77UrGdEhMHQif3VqVXBGEmqa9/x/NbxjWJAxvD5iIvlbaybL+
	g==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011010.outbound.protection.outlook.com [52.101.57.10])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jmfqs51s0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 04:45:28 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=esaK4qgQYzIG/0fSpF+mHeupsw5sw7MtjzcJwWSb33mkG+WskYn5X1Bm5tB+WZko5wHYipaX059QbnOYvBrfToRsHoA8iqE8Mg8lxeJZNWiLUzriyw04Csw+GYzAtlULQ2Nxu2Wg7Lnr5Z/g1K+3V6i0lcI6YCnm7JDI4v32ryZukcaKAojwV3SG3lW7vnMdWKEaBQtIUfTy0dsl5O515H/mzxVIQ8zbhSEV69NaSvDodQY40C/K6ymINM2NLaH11BX+zzsnWeLBdndBKOeFLMVOd2BI3u5xP9CxJXbApAWMTRnXYXyD2mplicNeIscYRbU3gMx3/Jpkm0AOf1//cQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=edK6WLsHKg96MuZzJDtGG01yFoZ9OQgEPpJkat/Uico=;
 b=LE0RixlvfoblifVGLve2292rbXIPKFyFN6EQWm51DOHqF9WvqD0dWb/bO6EUoWGNyvvfCtFJjRIpVQnuKOeWETKb7BaAihUxHw35L0aOL1osSwl6lKxvewlU35XB5qi5VTWrW06SHoOwgUkip2LYODxMFycUeqC/5HenwQ+1G+dCNlhqPjy0ORTFFU0O7rYXW38hK8obzONbsT8hSQvjelP9VLKZ3k9nZbDz64P7+kgIbmOam4TTn8BeYfkIsdcnADpVKcUdZ/pNK49nXpgfRDeTeSDot4LQs0cBZt1x+Q+Go/24fs7jEzxT9Un17SVdokV8UF0ZXWdWkCTlB2mLSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by MN2PR03MB5101.namprd03.prod.outlook.com (2603:10b6:208:1b0::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 09:45:27 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 09:45:26 +0000
Date: Fri, 18 Dec 2026 09:45:19 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Arthur Korn <akorn@google.com>
Cc: Guenter Roeck <linux@roeck-us.net>, linux-hwmon@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/3] hwmon: (pmbus/core) Select page 0 before reading registers on probe
Message-ID: <20261218094519.55dfb2eeabf4649a@analog.com>
In-Reply-To: <a91e0e585c3162306a1f745c61643505100b8609.1797575972.git.akorn@google.com>
References: <cover.1797575971.git.akorn@google.com>
 <a91e0e585c3162306a1f745c61643505100b8609.1797575972.git.akorn@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1PEPF0000EF53.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:508:1::759) To SJ0PR03MB5469.namprd03.prod.outlook.com
 (2603:10b6:a03:28a::17)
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|MN2PR03MB5101:EE_
X-MS-Office365-Filtering-Correlation-Id: 3f0872df-5a35-4c9f-e144-08df5ceba521
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|10067099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261009223027099003|261026121527099003|261102123227099003|261026140227099003|261028144727099003|6133799003|56012099006|11063799006|5023799004|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	W52pYYqfWuyU41N51F6P9DqxA8evK0GJADi9NekEVwbfCMHd8wHBaiboTac/EdSwRGcDNLRCLwsu1G4r5Igw7IGnCHgt2VsG8lenNXhbxTdfwryB+e3HqqP/E/Pv5qzZ4uzJX9XRmnxgSd0bqXb9Jcmvo6aHYQmEXx5ETrcW0Rv2V2oqj4iofVqB0Qk4lfBeSs0R7zI7XxAn/35TW5JdfKI8e0NtD1zsnXOI2so9GSdgQz7H2n9x5aDQwq+2fC9WgThInCmztZoQRe2K5R9n8CTwFSeTTBpihLbgnyF8soXeyuYmc0ML+H+3VFWtSMSe/PzldhscbcAX+r+B3tFFW048/7KB5sJ2iZJjuf6oQafGwmaIhFfU+F3huNQuPbND0jV+rHs7V7ro0vQ1Of+vGMOgTpToQ8EGW65FZTtANn40HAmHAX7EW/1h2687re2G2F3xWhLaOVU7itlqDBcvSzFeOBa9NWUwcvaZooZceNI19NGEE6LGOljVXuDh1dRW8/k2ucDaEK1Cja62JFl5wQrhbOlRriRT11y68bmu85HzGqczGDkafxShTs/Mah9VG+lrrJeygV1tSjsHUo1UDfe2ph+2JKNU06IK4hxtsvrA48mcWl37FxPi49EUuptyHPrFB8jZaN7RiDo+lVuBOEGMmCoVWI4jYpXMWXyWZc8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003)(261026121527099003)(261102123227099003)(261026140227099003)(261028144727099003)(6133799003)(56012099006)(11063799006)(5023799004)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?c2pSMDFvREFOR1E0aHZ2QnZIV01FajRUUTZHdVVka2lDQWZ2MDNQdXJzTGhL?=
 =?utf-8?B?TzhqV1VUa0pCelpLNGZrdmN1RzkwU2NJV0xKaXJWd2Nla0QxUWhFM3JWQ0lE?=
 =?utf-8?B?a3FkQ0NaRUlYWklSdkNud25QQ2ZXd04zTjc5L0tlcE1jTTV4UEdqRmdxUVQw?=
 =?utf-8?B?NHZKWm1tbTluMVBVd2t3dk5pNkZXWHNqa1J2dG1nUDdDdmI1Z0c5cjBDQ3Qw?=
 =?utf-8?B?cTlhTWhnM2pBN1k0OUdoUUFJekFmemRRTWEvT2dFQlBqL0tDMGdWQkJ1MTdD?=
 =?utf-8?B?OGRQZ2p1MmlIVGU4MDM4TkdELzY3Rm53dEpnazdCYWp5OHpEMHpmclRUanhz?=
 =?utf-8?B?YTRGSmIranpNbG96SzRMeGppS3VBTSsrRkFMNGhrM04wTW9qeDVBU3NFSlRW?=
 =?utf-8?B?NFM3MlZZV3dRMi9iSU41YlFIZTlsS1dJcDliT1lWSFZZMzdYYXRnMW1kV2lQ?=
 =?utf-8?B?TEJYRW1oV1VSanE4WG9TZFBzNm40dGFqdndHeUtoRjdEU0kxYlNtWWtONlpX?=
 =?utf-8?B?SExPTGIwSjZmQStaM05DYnpLT01Kd3NaczVLREhMTVpCbzNiVENGRWVweXJL?=
 =?utf-8?B?K1BnOEl2K3VvdXArVG5vbmlIQnN5Z2d2bHh4SUNWczhQa1FQK2VkN1p4eDJY?=
 =?utf-8?B?bE5wTTZhTzBuUURMSWh5ZmlsTERvZWc1SkJmUWFwQWlPNU5ISXJhZytIL3kz?=
 =?utf-8?B?aDY3N0pUVTlRT1l3eFQzVC9ETEhjbkE3Mm52emhtK040TkRhdmlQNmN6eXFK?=
 =?utf-8?B?QmVmWHZNakhONENjTjZ0Ykh4OU9pUjkxa3JqVDBVVWo1WURpcHpJOEVFekhm?=
 =?utf-8?B?MmN5dlRHVVcvK0RTYmhLMldSRGltNDZXak9kVlQxYWM0WFNGVE5zbSt0Z0NL?=
 =?utf-8?B?YmVCSHdoSk45M2pDZ0NwVEd2Qi8rZy9qbVJEMTl0c0tFMEErOGRTNFNzK1lG?=
 =?utf-8?B?R29vZzFlQW5BT2lGcTI0TzQ1b2tkZUVuT3FWQldBdXh5MEZDL3h3VktNVFlZ?=
 =?utf-8?B?L3orU1BuSVpISm9GSjVGUEdPWFk4MEVRSkMrL0piQW1MSjVmWFpGR3dvZVZ2?=
 =?utf-8?B?dEsrOWdES3IrUmJIa2JsSjkvUHYycWZaOWZ6K281dmpGRFhPQ1VaMGhmemZP?=
 =?utf-8?B?NGF0T3gwaStab3A1VXZ5OVlSZ1lJZkFXVDZodlNUREtiOTROQ2x0NDBDMURz?=
 =?utf-8?B?aExMYXp1bENKMEo5bkk2dVlsNm1oUG1TTGtsWVJOL1k1bHR4ZnMzOVYyL3lE?=
 =?utf-8?B?c2JhVTJtbmhtTm0yYmJRa0FUVzR0bzNRKzVSOXBXeXFHWE1OUE52SExGbkVO?=
 =?utf-8?B?ZU1zUWFiMkF4SmtrMjBJK0VrSVFReGFTbWhTaXlkTmJlNUpoSnUrLzA1eFNI?=
 =?utf-8?B?MFg4Tjd3YTMxWjRRQmJRTmJEV1A3bzlON0ZKdkErR0hGSEZMdVhRYmYraGZN?=
 =?utf-8?B?U1ErMjNRTWlnai8rZnpTZzFlYXFSSWZnRmQvQ3YxMEM4TmEyTUJUR1g5dkwr?=
 =?utf-8?B?OTlZVVgvQzliMHl1SnVEdFdhS085V2k4aG9EKzJBTk1IZGs4RktUYWkzRHN6?=
 =?utf-8?B?U3NIeUcxcHhGUVBoOUp4OUZkR05KUXEzYWNVZkRlMEdhc0NZTHU2WFA2N3Z3?=
 =?utf-8?B?dzZqMHlwSUorY0E1UXJLRWRGbmJndm92eFRidG1Vc040cHZDSGxoRVp3YlJM?=
 =?utf-8?B?K2w2WW5XUlVsM1gyblRXV3VDdno0QVhiYUVXaEVqWkd2WnNBQzhMcFVWcVF3?=
 =?utf-8?B?dlRZbXlJS2FQZEtlcitvRGVqU3hSSGZ3QTBTeFFCOXJ1cWNUTDRIRGJUa3BO?=
 =?utf-8?B?bFdqZTVYWm1CM1pMTlBsRE81eTlPRUJydHVBVFlzZGs0TnprMU4yTllZeTNh?=
 =?utf-8?B?djV6b1N2TGNMRE9hN0plMFZidEU2YjN6Sy85bEFZMlZxSUllbm1rek1RSVE5?=
 =?utf-8?B?RGk4Y3hyZi9JS1RyRXU0U3NaM0Z0aU1qbmFMSWE1ZElGd0ZnbXl2c1FXVnMz?=
 =?utf-8?B?aEZucUN5cXErK0cwTFZxajJNU3hlVHIwcmU1enJkRzErY0plMlBuMEhJQ21x?=
 =?utf-8?B?S0JCTGlldFN1WklSV2FWUTc2S1RyYXZJa2ErVlJrcVRseGRnb21NYkNXM28y?=
 =?utf-8?B?SXpVY2FYYVZZRHNpTjhJYzlSV1doY1JXZkV3OUcxQ3BuN1FNVG5rSTBxR1RP?=
 =?utf-8?B?bXZyN1pRUXJZeExIcE8yaXdpaG8wMTdrNGtGcTNPTXZFa25haXJOV3d4aXA3?=
 =?utf-8?B?Y293WnF0NlUxZUxxR0tVZE9UK1BwVzlEV1lGMXhDaGRDdGJybXRtNG9hdDFP?=
 =?utf-8?B?Z291MDJzeElhM2htQ0k4WkV0ZlplWG1md0NaL1hIckkwN2gwRERUZz09?=
X-Exchange-RoutingPolicyChecked:
	NdR2bBlehRw+Nwgp5PcUVdC0lcp8PxFtfSU6XjJhV3fY217n5HTwwweeDBRbgfsOlIy61RMblwj7aJLT85reBhpjLtSkAMxn1Lu3ja+7XO95v0v+KKoHcGXkeGUF1MFMWJ78MFvcqJqtobBHx2la5DqPgDb6n6PBNqmjw2ooRaY1FZYgo9hrwoek+3fjFk3P2vVssdKAIs+y2XpvkrrX/bR6eX/JuWre4Dlw7+m8OhSBdMhgfoxjJ7cwfCy+77uZ75eubiXFLznZzS4OUAc6umss6vEaW9wqka9Dl4hNqA53ztrtE/ppccPyALAJCMhC9WFmg/qvJbkqnNU2uGsPIw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f0872df-5a35-4c9f-e144-08df5ceba521
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 09:45:26.8438
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ym9v1faKnYRWOMwXqPX0aOprw5kgdqc5r02l2SkiWaDOSfwPPGcnYlrMLAxeHPDDOFchAlWeFImmHyKTEboVsg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR03MB5101
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOCBTYWx0ZWRfX+2piugkvZtY8
 rw+E9bKquLAO8WIydVc6yVCpNiFYtKs6PRG0uQPrDBX/cQ3UCl4lUvp+a2bw3R18I+YOJsJz6eb
 AUTdyGP6nQGEoW1CKIxFztu//JSTlI3Us/Z5lgnCvWBKBZsMGriC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOCBTYWx0ZWRfXyfidnXr7SQun
 c4IoLIwun/CW0qInv6kvtbwRrHu3dcQg6zK55OY2wlXA64maqtWgqDanhXgOWerugCsiNyxMRkT
 aVwT40xIrYglWMaby8nSxq7ZuoFj9COhjvcTp9RSTxZvTp6iRxoSjHZCil2BlKbpTXuHgbDhb9E
 3pKz9KmFCbT2abdrdH4qPi7AXYT+Tgdjq9bzmfVFKCcn3TViK2YePDkOQgLE0EKEv/IjKrhrHRs
 jNKYodzL3cR9IPgAbXlPbB3paKamns/vNgZdhIabpZOV4Q3dYpH3hrSt13INUxavl2QcOFgFTxE
 SlyHaAY6doX6os//HoqydAh4KKx4NmSNPH4ut6Rj1QFK+dQgTgBqh55GLyukDniB0RL1BxRcThY
 KihXqECyDawE8wL6oEM3XfPBUoBcTNAA6fT9q/SjvsKilo+tMNiwPVus0vD0ggnaO+IUrix/wpF
 X14iHPAMx2p8IgbaCcw==
X-Proofpoint-ORIG-GUID: hdGUzeCZMktVno9wdrj7Ov4A53D0qJb1
X-Proofpoint-GUID: hdGUzeCZMktVno9wdrj7Ov4A53D0qJb1
X-Authority-Analysis: v=2.4 cv=IfkSymqa c=1 sm=1 tr=0 ts=6b2500b8 cx=c_pps
 a=0NfeuCspy0HP0/thZ1bhnQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=iZSIUCweCk2Oy3QsdGPA:22
 a=1XWaLZrsAAAA:8 a=nujtSYP0kN8EtcI0qZUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180038

On Fri, 18 Dec 2026 07:01:49 +0000, Arthur Korn wrote:
> pmbus_do_probe() initializes data->currpage to -1 and calls
> pmbus_init_common(), which reads PMBUS_CAPABILITY, PMBUS_STATUS_WORD (or
> PMBUS_STATUS_BYTE), PMBUS_WRITE_PROTECT, and PMBUS_REVISION directly
> before pmbus_set_page() is ever invoked.
>
> Per PMBus Part II section 11.10, each page may offer the full range of
> PMBus commands, and manufacturers may also use additional pages for
> vendor-specific registers. If firmware or a previous driver leaves a
> device on a non-zero or vendor-specific page (for example 0x80), those
> initial probe reads can fail (causing probe to return -ENODEV) or latch
> PMBUS_WRITE_PROTECTED chip-wide from an unexpected page. Several chip
> drivers (such as bel-pfe and pxe1610) already work around this by
> writing PMBUS_PAGE = 0 before calling pmbus_do_probe().
>
> Extract PMBUS_CAPABILITY / PEC detection into pmbus_init_pec() (also
> ignoring 0xff, which is invalid per PMBus Part II Table 7 and matches
> the PMBUS_REVISION check) and call pmbus_set_page(client, 0, 0xff) when
> info->pages is non-zero right after it, before reading status, write
> protect, or revision registers. Running after PEC detection ensures
> chips that require PEC on SMBus writes do not reject PMBUS_PAGE with a
> packet error (which pmbus_clear_cml_fault() does not clear). If a bogus
> non-0xff byte on the prior page falsely enabled I2C_CLIENT_PEC and
> pmbus_set_page() fails with -EBADMSG on readback, clear I2C_CLIENT_PEC
> and retry pmbus_set_page(). Once pmbus_set_page() actually selects
> page 0 (data->currpage == 0), re-run pmbus_init_pec() if I2C_CLIENT_PEC
> is still clear and PMBUS_NO_CAPABILITY is unset, in case
> PMBUS_CAPABILITY was unavailable or returned a bogus byte on the prior
> page.
>
> Using pmbus_set_page() ensures that:
> - single-page devices without PMBUS_FORCE_PAGE_CHANGE are not issued a
>   PMBUS_PAGE write (avoiding NACK or STATUS_CML invalid-command faults),
> - devices with PMBUS_PAGE_VIRTUAL on page 0 are left untouched, and
> - drivers that discover info->pages later in ->identify() (such as
>   generic pmbus, which enters with info->pages == 0) are unaffected.
>
> Other errors from this initial pmbus_set_page() call are ignored so that
> devices with WRITE_PROTECT set to PB_WP_ALL (0x80, which disables all
> writes except WRITE_PROTECT per PMBus Part II section 11.1) can still
> reach pmbus_init_wp(); data->currpage remains -1 on failure, and an
> unresponsive device still fails the status register check below.
>
> This patch and commit message were drafted with assistance from Gemini.
>
> Signed-off-by: Arthur Korn <akorn@google.com>
> ---
>  drivers/hwmon/pmbus/pmbus_core.c | 42 ++++++++++++++++++++++++++------
>  1 file changed, 35 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/hwmon/pmbus/pmbus_core.c b/drivers/hwmon/pmbus/pmbus_core.c
> index b7f2f0183..4289f21cc 100644
> --- a/drivers/hwmon/pmbus/pmbus_core.c
> +++ b/drivers/hwmon/pmbus/pmbus_core.c
> @@ -3033,6 +3033,19 @@ static void pmbus_init_wp(struct i2c_client *client, struct pmbus_data *data)
>  	}
>  }
>  
> +static void pmbus_init_pec(struct i2c_client *client)
> +{
> +	int ret;
> +
> +	pmbus_wait(client);
> +	ret = i2c_smbus_read_byte_data(client, PMBUS_CAPABILITY);
> +	pmbus_update_ts(client, 0);
> +
> +	if (ret >= 0 && ret != 0xff && (ret & PB_CAPABILITY_ERROR_CHECK) &&
> +	    i2c_check_functionality(client->adapter, I2C_FUNC_SMBUS_PEC))
> +		client->flags |= I2C_CLIENT_PEC;
> +}
> +
>  static int pmbus_init_common(struct i2c_client *client, struct pmbus_data *data,
>  			     struct pmbus_driver_info *info)
>  {
> @@ -3046,15 +3059,30 @@ static int pmbus_init_common(struct i2c_client *client, struct pmbus_data *data,
>  	client->flags &= ~I2C_CLIENT_PEC;
>  
>  	/* Enable PEC if the controller and bus supports it */
> -	if (!(data->flags & PMBUS_NO_CAPABILITY)) {
> -		pmbus_wait(client);
> -		ret = i2c_smbus_read_byte_data(client, PMBUS_CAPABILITY);
> -		pmbus_update_ts(client, 0);
> +	if (!(data->flags & PMBUS_NO_CAPABILITY))
> +		pmbus_init_pec(client);
>  
> -		if (ret >= 0 && (ret & PB_CAPABILITY_ERROR_CHECK)) {
> -			if (i2c_check_functionality(client->adapter, I2C_FUNC_SMBUS_PEC))
> -				client->flags |= I2C_CLIENT_PEC;
> +	/*
> +	 * Select page 0 before reading status, write protect, or revision
> +	 * registers, as a device may be left on a non-zero or vendor-specific
> +	 * page prior to probe. Do this after PEC detection so chips that
> +	 * enforce PEC on writes do not reject PMBUS_PAGE with a packet error.
> +	 * If a bogus non-0xff byte on the prior page falsely enabled PEC,
> +	 * clear it on -EBADMSG and retry. Ignore other errors here (for
> +	 * example if PB_WP_ALL is set before pmbus_init_wp() runs);
> +	 * data->currpage remains -1 and an unresponsive device will still
> +	 * fail the status register check below.
> +	 */
> +	if (info->pages) {
> +		ret = pmbus_set_page(client, 0, 0xff);
> +		if (ret == -EBADMSG && (client->flags & I2C_CLIENT_PEC)) {
> +			client->flags &= ~I2C_CLIENT_PEC;
> +			pmbus_set_page(client, 0, 0xff);
>  		}
> +		if (!(data->flags & PMBUS_NO_CAPABILITY) &&
> +		    !(client->flags & I2C_CLIENT_PEC) &&
> +		    data->currpage == 0)
> +			pmbus_init_pec(client);

I wonder if the above retry could just be inside the error condition
where we already know PEC was enabled. I may be missing something but it
just seems we're duplicating checking the same conditions.

As for sashiko claim, seems sensible to me.

- Nuno Sá

>  	}
>  
>  	/*
> -- 
> 2.98.0.rc1.299.g237ac43ce3-goog

