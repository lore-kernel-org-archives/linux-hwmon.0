Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797609158;
	b=joXTWgw5Hg5g3LAfpy5CPjE7oUVt2eF1GnxvMP0dvQGy9I1aGxa6sg6AdMzJMAqL+0+S
	 86i0G+7JCRc293DFsL6OeD3lIh/Lc5RCVYIYQlIPnNxUKfpDJBto7+5oWIJIGf5LggVPD
	 V4PF3iovtaMdLcpGl02yDoGK0LDldKpVikvr4ruTNSCfU3DxxZZmlESefQnOs84ar6+pp
	 o/FiSo0b1y76B+NMExKV352Qufcs80u0KsmhD+8xc6LY0dzm3jcQgYh6O8bwCMQ4+0sdK
	 24HFzRGYVPJI7sorBdjcgq6Afvjy92bS+PFnpfuc9r2wN3hWPWJwqYknEzmRgsjpWGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609158;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oWXobZd6ww+6Di4hY2OCqk5OQwkQr3kI6RSKxqRmJAw=;
	b=ORPo/rwqk8Z9aaSHMCuQ7YHzcvfgLim2SQ/c+c8KwL/1ipQc6AoxlPh86Q1MI/+RGzOj
	 pOVoOmurhqJPTblJUh73unZBueDwfbacIwPF02pH9GHdbbNfLbd0aOpnD1DOliae+UP/q
	 nk3PD0K67LUrRT411t2iAQp/DoeYEBebI6kNezcQryvZ7YP8eIWu3ibFFwmVblCH4gWFB
	 QUEulwLQqDfwfJDixTuOuh5CQvmDIl9wLwQGGrVIlfjqxBZdzYlH3KGVOfSfRbF602zfx
	 dB/NIlyn/4q0E+DziGDgFG6HSV8G5ILGnTNWZZ9GSk1VT7r22rw5hFp8h9neurVi0qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=KVAjMvJ9;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b="xp2GR/na";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C57606A33D
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 15:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5C57606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=KVAjMvJ9;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=xp2GR/na
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEfBHA1374926;
	Fri, 18 Dec 2026 10:51:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=oWXobZd6ww+6Di4hY2OCqk5OQwkQr3kI6RSKxqRmJAw=; b=KVAjMvJ
	9UT6gyE6ERq2v3ApA1diu8Kc0PfwNdlJ1w5HPKXtiUeyDM990gjoN7z/ivRYUg1N
	bzHouX4tmYoX1wJ1aI+v/K+9ys2q4PTtuE+CqOo/hsQJPxG3nwKCYi6vL24ZxA7M
	rWQPzGYF6GuXmkein2ylpLEShBtfObfYomOn34DwMcA6wODlFzTj7aun7TEshAC1
	FgmyGJ03V1XSDMFuD3uqKO6LpSmq9FbsWG1F5u+QEe9dSDga1guQwa0Ys1U8tYc7
	AUteMRcpxdEOV8l4gQf6cYUpVC+ilDrgj/f21UlQP8qbc+pGEy61E5MLmzPYTANP
	xh2RYCf+FgPweaQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=oWXob
	Zd6ww+6Di4hY2OCqk5OQwkQr3kI6RSKxqRmJAw=; b=xp2GR/naJp+t2T01qLPKg
	6edBTXMyuNS5ckQ1S/cougDkDpXm7iatKP3RlU9htLSaqEdoh56l/UojUebQS3Ba
	XMotDBIQIWYmOlkBRKfErEYwIZtFxnvf3HCyZ/5vmsoeLuckkjskgDn8D4WlwENo
	C/9GPE6A0WLxGkXZ0FxhTSAFrc1q+cmjkRgZCmSghVVH+fJvTI94mXWodk8HC+8j
	b1T1K4pgZvukR8ZeZt5YXtL72xC7fxO9hqBZpQdZIUnmQqCsb2tJYkIUmza9RXhU
	iGW1TwL1m6RGyjptC7UbPA2+WCbY07oa+XYof7eGb+WUAKRTrw+bd3KNuJ7rudeX
	Q==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11012035.outbound.protection.outlook.com [40.107.209.35])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jmetcyv9r-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 10:51:56 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sRCJiDbMqzWAwnMhbnYN2o/cSlZ5VjaJK1dPTap7MpVPqE0saJl9nH+wu/I7xMKwBUohSL1vtp+/ghlJQMjMzB9KmM0oLkTxqSow1nFVhhCk0cXaeTB6vZutmSrk6LZ9wbtCzyjiMYNNZg52wutWFabstOqQZ9R8ATcBaLMDbSWlRLJERPTwU7VwEHyvwko/Wrt9g39oGb6bm+Tb2VvQtAYpwnOJPELc/Uy0pUVFnr/o94fn/wRFLPALknB3b9EtCHOV08c9aNqgUrwyduDpSm+mhrIuaXMDvISbuSQZyFRJJ8knHGY0beyS65I8TMJ0/5WEJF/HkNsL6mgUnutAyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oWXobZd6ww+6Di4hY2OCqk5OQwkQr3kI6RSKxqRmJAw=;
 b=xCe/YC/Bd213Zuil6N0HatWeysZECZIp02Sky231Mk5sGOAnVrOH+Yz0H4h8j0BB7900B9LJ/z23ScpMD/t4zktdl+zh9Q9ZWNbRROiijNZXe01RjbKb5PU7UPB/L6neg9KQ1jIlpmUVT/auBLGZTuIYqss8sVXFfJyumSDZU17n4Lwt72dB+XRDdyLAh5zDJTKZL24nSi5Lnp6arSokfHG9cnO+vkMKxSG67Z+UBJqRyo5Ta+EblTlB7t0abqOf9BewFYyfYdGcB/piooUtYCF70l2/8iFV17aRAtEPzh7B44PIbpb9eJVCOmg5H7cCKCsHSwD2lAOJFp9UTWRzWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by DM4PR03MB6142.namprd03.prod.outlook.com (2603:10b6:5:395::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 15:51:53 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 15:51:53 +0000
Date: Fri, 18 Dec 2026 15:51:49 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: =?UTF-8?B?VXdlIEtsZWluZS1Lw7ZuaWc=?= <u.kleine-koenig@baylibre.com>
Cc: Guenter Roeck <linux@roeck-us.net>, linux-hwmon@vger.kernel.org
Subject: Re: [PATCH 11/20] hwmon: (ltc2947) Drop unused assignment of spi_device_id driver data
Message-ID: <20261218155149.63caef2878e53f08@analog.com>
In-Reply-To: <a56a7ea1a79940c6c90c8a29e80692588f02c43e.1797606280.git.u.kleine-koenig@baylibre.com>
References: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
 <a56a7ea1a79940c6c90c8a29e80692588f02c43e.1797606280.git.u.kleine-koenig@baylibre.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MAD0EPF000008E7.ESPP292.PROD.OUTLOOK.COM
 (2603:10b6:140::308) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|DM4PR03MB6142:EE_
X-MS-Office365-Filtering-Correlation-Id: 04048c24-aede-41cc-7a07-08df5d1ed625
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|56012099006|4143699003|11063799006|18002099003|22082099003|261026140227099003|261022075727099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 Uig7eKVPU9wnoKOX/xZdUFJ1Zf2G75Ho+peS6ftyUHZJsEPj3J+gvXPwgOkXTQSVIZcxvgKmLSdwNFhIYw2xGL1aGJERJZqyGYgtqzVnVia9WxyhpDSz+V1I+VFwen4q+8epu3/oDEzv7nrhmDWkDb19UBbrzYYjx27mhQ7AeJaCcAeNh/f/BPhW9OwlqpEdOW47h5weVHtLPU6t8fRx/lakgsLFDY0tVhb9n3QD3VMI6MEFAcdf+gzDwu32q/Re5m5TIpRYmI5oEbYgS4EMDQlpZysFckh+Iru6YDOqWzwCnePXrXUwkElXo5F50LLva/2TRhUW0jsPrHXVB3jP2fGgpI3w/XuUYkPcREIbfgsAC39WJMzo7N1Wp9r5S+ecXdwUpF9Xn89+bL0Vf2kIVoXQyn2/DsrJX/ZWjSJ6hc3i7yfmnHRewxaW1CmZFJ/YcsxzvsN9XKoVZX0TuNjF6xjsYnnECS1/gFW7GPrdVO5in0bvNz5IGdD0xwrSbTZ4uvGGv4ypPTjsESD4mhjsCmaBb4Afl0c6/scwjNxk1qdfyWnbt8FDBI7suu+bl7pfcT/4W+Tk0Mcdr5jrcE7KSz8bvO5OxL8fqYaPQGxcp63ZltHeaTNb2AnPKhDjGvaTWo510v8RNpYY4zTmcKaTieMbXpHb4tXLs/MefzHLbh4=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(261026140227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?b2tHZHN1MVhDZTFVMGhuVm5CT1RUdVhsUkJucVdiWXlyQ2RzSFUxU3N1MVJx?=
 =?utf-8?B?NHBTU0Y2L0xBMWVpS0lmUTJRUURoc1NBWkg2NXVVb2IvcHptSkNpSXBUZ3Zy?=
 =?utf-8?B?d2FJUmxQSi9qaXpDYldKdmxBVnFiNWw5RGFqVUx3cjNpNlZDam93a2syUUpN?=
 =?utf-8?B?UVdlUDJ0MUtDTklyRDVJMmhRSGVUc0hWTk1CS214ZmVvOHVwQjVkdEtsSGVr?=
 =?utf-8?B?S01lZklhbXJlcHZUeWNNYU1KZFdMK0hLZGVadHp0QWh1RG04Umk1cVVMV1JZ?=
 =?utf-8?B?V3hLSHBJRHR3dlRvTERIM1N2bEpiV2RBQVZLVVdQYVR4YjMwL1h0SnpUTkpk?=
 =?utf-8?B?NUNpSUZYSy9DZnVvZlJZRjB2SmNnUEI4VHphOXFCWExiUWZUYTNmSW5Xd1Jw?=
 =?utf-8?B?MDhvcjhDcVdkNDJ6bys1MU5mdGEydHZLYjd1MWpKTFdCSW5kT3dERS9mdnpG?=
 =?utf-8?B?djBOQWpvSXBpVzlLMGhCeTJtRlZjcytPVGxBZEJYK3NobllNRWdzbFFLWW1i?=
 =?utf-8?B?TWM4N2JWaGV5dURQNFNCSElGWWQ5RmdYNTgrMmJYOWdTTU12RjhSNzRrZ0VG?=
 =?utf-8?B?Y0Z2Mlg1VnR4QW5zcEdiR01JL2xnT05IcmJ3UXI2RDAvNkVOQmh1T2tuaTFw?=
 =?utf-8?B?UlZBTkM4ZWljMUxOYmg0TkhSd1VjSlhmZHllTmlLdk84aHByQ1NuZjZnSlow?=
 =?utf-8?B?QmRMYnRZTXdrL1NZWEJtVzFlQzQrUG9jVkZudzJRWXJXVFdmVEpZYlNTRVFX?=
 =?utf-8?B?UEliUXpMTmhaM1VTWHk0VmdLajRVMTRuNjl2bzhkcCswRk14QUk1ODBrMVdE?=
 =?utf-8?B?V3FDSmV1ZXJPMVhlbDhtbXVjVFBqc3FTbW1HR3VORitUVzNUaTRiMjYxSTlL?=
 =?utf-8?B?UFJFUHRWdzgwRk5Gbm5oNUdXUjdONTdhMTZzYVRvSWgzWjI2RXlEWXJsd2Qz?=
 =?utf-8?B?aFgyWTFWOHlFRm1abmtJRU5wR3VDd0RvMDM0bFJGUTdzamo2NFRCcEJVTWlp?=
 =?utf-8?B?UXdZam52Z0Riankwd1pQL0RYMGgvL1JyWDAzMjFkKy9TdDM0QUdZaXQ0bW84?=
 =?utf-8?B?Wk1PbElmRlRzKzFXVjlXZktvWE8yOG0wbTdadXdEeHp1cWg1MVV4VEFLZ3d3?=
 =?utf-8?B?ZWZPOEZNbDBJNlkvY1RxSmdxbFpicUhreGtCZW8rMzlRYXFOMklpZlZjRTBz?=
 =?utf-8?B?MnB2dE5BU3pmZGdpYzhya2JMcEh2UXdZTXdiQURVbEhEdWFBNnk5Ymh0ekRw?=
 =?utf-8?B?dVJQekhkY1F5eGJOTGp2UEpia2NrRDkxcmJSbEpXSEc4dEpnVFgvS3BLZVN4?=
 =?utf-8?B?Wnl6VVR6Wm5sNjBKTkhKSmVDN1VRZ0UxcWVWUEtHd0RpTTQvSklFVHhlM04v?=
 =?utf-8?B?SVJPaHRSRXFjSFdoNTNZaTF1VU40R3JCdHV5OVF0TnJXUFRvS3ZSeDUzdjVo?=
 =?utf-8?B?a045ZU4rdkRrdlQybU5Kd0h2YUdvTUZrL0czNnJSUExPMk1tbWowWi9xMmlT?=
 =?utf-8?B?T0cyVFR2RmRBcENIY1h2SlRWSXo3c1psZzd5OXNlU2poazlXNVNiVXhSNzgx?=
 =?utf-8?B?QU1vcW51aGtHWm0wZVVGdHdENy92dm14Skt2akY2akxCem1TMStTTzBkR3ZR?=
 =?utf-8?B?VG81N2xTUWJZanJXNGE2QmxRakJXNGNDWnZLTUJpS1ZvalpMNG92ZEJJTWlz?=
 =?utf-8?B?enZ2aUJYSWZLMlNwY1BBKzF5bU5JK3Fzc1pSRlF5QURoWEV4aHZRaW56OTZX?=
 =?utf-8?B?dUVOL1Vzc0pMZG1kMy9jZWhsdVRmcWI4b1VDNFcraEFKNGViVFN0NmVWaVRl?=
 =?utf-8?B?aHVnbzhFUklSQzkvQitVNDhnREhSVzFuY1JYeFpMV2EvSzNNY1ZKQmNPWnRD?=
 =?utf-8?B?cDljdFN1bnlUcDBlM0syYUZpZ3FXT0pMTVBtR3BUUzJVYVAxYmpHNytGOE1E?=
 =?utf-8?B?cTF1UmtqQUFQMG51NC84blFjK1A2b2YyYTc0MnVXNlo1NlFFVnMyNU56MGhr?=
 =?utf-8?B?OW9SSGJUOXEyOStLSkMyR3pYbEc0ZzZvS3ZqdjFWR3loenJjZi92RUl6Snll?=
 =?utf-8?B?YVQ5V2w2alo3a1Jlc3F0VzAyZXcyZk93MHY3RnlOYy9JNDhWc1dIK2xRdUZI?=
 =?utf-8?B?eGprUHRJbHpsTmJ0alpTbVFJclVpMFZWVzZqRExHbXJCVUp4MWtza1BJWnA4?=
 =?utf-8?B?Z28wcnBhdnRCbGYwOFFvV1dNU0F1N3ljL09qMXFIZ0RwK0lWL2crTmREaWtY?=
 =?utf-8?B?bWtPbisxdnF6dzVYOWhiUHVHVmNVRmdncTh0c2E1YlhINjJKNDNZb3ZPeTIw?=
 =?utf-8?B?Y1owZW1BVWdBWFFZVDdZbWpLT0RGUy8xajVKMmtiV1AxQ25ES0h6UT09?=
X-Exchange-RoutingPolicyChecked:
	AUdpPkymbl82nBbcnYFwOtnCcDnk64+wlTe14Gh33nILGPm2vL/yR7FfP0dPcUajrRMN3M8bttSJJz2BBO5usbP4C6StcUAFF9EEgpCp+6SaR4BzVgas91wlmSvhlJ9kF3Ol9DsOVgH5Ygmeoq3rLc8b9wryIbmUN2zYQ3XukqzqhilgIMc+EwT6O1PaeBo3UmznqugD6ntTvLizxoLzLaLFoAvvQ6G95cdh822oQEnV6+y2C6n4iTXF8RcQSYGQ9eYBSzGX4N6x1GBCZ8TgqmVTtT1XbkWvblpDBTBSkUweOHAgx4YHgC/l/dBlnQSi879f9K0sXtzV86pR48+ydg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 04048c24-aede-41cc-7a07-08df5d1ed625
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:51:53.5882
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hcSeg1MUsZix/XSYVN6WNEB8W6xqqcZvW8pPNQ0PHPXT/GmnLsNYaT3ZpAtGNVAplv8149t9qxqfT/JE+GPd0Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR03MB6142
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MyBTYWx0ZWRfX47wFfTKc47e+
 07RiO8LoEZMHnAmw5TNWyZzyHbGd6gAsrm9JpK4EbGsPVXu4gnnWMfhmtpIJMr1DyzMfsPNBQMD
 tRdyL/ng2tNeSOHQb/OrQjC6VL33g6pG3INJlTEjKXlWCd9slG7A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MyBTYWx0ZWRfX9mSlSU7HoeLx
 88X6SuhUu3ugcmf0Yxy7LbTWT5xMZGZFvdk0yGS8CiQCRwXBD7dRXrZDRNQXdAdaB4vNfKsAQsb
 PNGV3ZxLlc/Gxi0BgoGxeJZeNqGrTwugtSV994K70ne9pJHasmkY76ZYKbGeMkx88cXsUqRh8HM
 RCt4shD0BCuFuG/n3jmUhDOzhu/euvNete5rHPr3r0iQLRzcJgbMzRwnQaGuq3JAUzwl1SWtMV8
 kJ3BsK7ks4RNo5LHuMTfbPSdrNsiRNZWZ2ZD1kANVDYUtRvPeoT6wMhwtMCrO4iUxoeGw49qAeg
 ew6MnAedCBp/ATqlcaokGNtGfaI+j16rVKM72o0ZEXsJoG12MO3G9EMfqbaeRFdddVIXm6aAMbf
 tpJUyzYnHHB4qjbW6tX21qFk18fFDJRpStFwIk5yqTCcd7R5Npkh3pVnNMzZ5RUT2Bk4p1kCQi8
 fQZrHK7i24qshx3QvUQ==
X-Authority-Analysis: v=2.4 cv=JJOuIMKb c=1 sm=1 tr=0 ts=6b25569c cx=c_pps
 a=4lv8HNOczMnyBuWqIb70LQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22
 a=IpJZQVW2AAAA:8 a=gAnH3GRIAAAA:8 a=VQZ2zbW_Y1XP8gij2O4A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-ORIG-GUID: T9BGlpDKW47wxEhD6dfzb5juJCool4Ch
X-Proofpoint-GUID: T9BGlpDKW47wxEhD6dfzb5juJCool4Ch
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 impostorscore=0
 bulkscore=0 clxscore=1015 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180063

On Fri, 18 Dec 2026 16:28:07 +0100, Uwe Kleine-König wrote:
> The driver explicitly sets the .driver_data member of struct
> spi_device_id to zero without relying on that value. Drop this unused
> assignment.
>
> While touching this array, assign the remaining struct member using a
> designated initializer.
>
> Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
> ---

Reviewed-by: Nuno Sá <nuno.sa@analog.com>

>  drivers/hwmon/ltc2947-spi.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/hwmon/ltc2947-spi.c b/drivers/hwmon/ltc2947-spi.c
> index a33be110098c..537fdc6d1aff 100644
> --- a/drivers/hwmon/ltc2947-spi.c
> +++ b/drivers/hwmon/ltc2947-spi.c
> @@ -29,8 +29,8 @@ static int ltc2947_probe(struct spi_device *spi)
>  }
>  
>  static const struct spi_device_id ltc2947_id[] = {
> -	{"ltc2947", 0},
> -	{}
> +	{ .name = "ltc2947" },
> +	{ }
>  };
>  MODULE_DEVICE_TABLE(spi, ltc2947_id);
>  
> -- 
> 2.53.0

