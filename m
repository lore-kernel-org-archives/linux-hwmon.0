Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797586091;
	b=aBU0YNoPsFLAw7SBE8U5/69cZfqrk8wFqB0Nox52n6YaKWkj+RqYy2enHrZPhs5v/mXc
	 b5UU5gLgKjiYZOix9Nv9R0TCwOCSJ29S4YA/bclX0Ad/ToKfg2gshY8ITt83uV3mdky0R
	 DK40Bi00SV+cLD7BAGv06WeaoUrmm3WAwNBYHiCuJUGqy87LcTX4bZ6cn8j3TtX09y0CW
	 v6Y68k/gcWsxwhYVQ1SqvjtEZ81li/724s8UQhwgVckbLcaPrJKJOpXmzu6liX0ILXWqa
	 nee9um4GoNeC7sABPhYqJQPuPJhlB4qIGrZhUxezOuFKUwfhe8XnRwDrO7vdC7Ieb1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586091;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KnwzdDvt+bCKsBgE7z8Dt07xnOGSBLLY7OoyuRCjyNY=;
	b=tIeCCvD3cbQdIzR+RTA1A9YWxeWmznnz87OjyzgnikvrPY4aN3QWU5DL3D8Z6cAAyQJv
	 4KZEswlTO+5cmxEFOE+j36vUIfHDI8Z3qzNHs4iC27Zl4tk+h6LRWyNBiPBEToGziKa1w
	 bPkKYiZof2hV91ZTrB8L5CkrWIeHLtQ/P4LFwOXhjpN6WJUKLoAlJxGhfcIRjMBNjseku
	 1WdBHb1s8CQxHxv7y/6xrSUREVL+oa+6Cj5sNg7gxsj7ZIOlgHtGJ1bHki2lBQPJNTt00
	 hCUhOfD0CatdZ5By0atvZAo5IhaO/+9LZ6qYTz2+BXRhTlphF1e7vN199tFF6GOJTKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=E1od4zJt;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Sw3QS0mI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B2C606A32D;
	Fri, 18 Dec 2026 09:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58B2C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=E1od4zJt;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Sw3QS0mI
Received: from pps.filterd (m0516786.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7OOjB3514260;
	Fri, 18 Dec 2026 04:27:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=KnwzdDvt+bCKsBgE7z8Dt07xnOGSBLLY7OoyuRCjyNY=; b=E1od4zJ
	tRT3L8cyGFXBXAo2D28H9IIQj7Rot3pBXQn6Eixg1XFqHZ8INgPVtuhcaLWJIfdr
	wSrBRIvZiS+g0oVv3qlCBwtjy6YIEmhbZM3/1m3frWrKc2xiY+expt5QRm2LdDRB
	vr4yg/8JDyAXLXCxuZXRpH9RhO8B+yn101QQvOWlWDuwuA9th6sHjeFni+yhBPLE
	vklKrVLkeFQKO2UD/G1ZPHRQZdDDNhYcnxtHXKzNb4YWp19B1H5/BLdGm6HWjC1z
	d///wqQKdln4PDTyJp6NBCDdza3a+wVp1MxvHpOiv3fCmVRSo7gWno6Q5HxJ/CGh
	slM1oRx3o6Atuug==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=Knwzd
	Dvt+bCKsBgE7z8Dt07xnOGSBLLY7OoyuRCjyNY=; b=Sw3QS0mIJ/S++zz/XXPFQ
	mI7X0iaoAmN6KriX+TEKb4+pK9uJHgm9IBINGkjEy1pX5xyNJLI2gF8ajPFpljiL
	/cJObUAYrPpKERe5E1AU9oKy5R+pATAx/D5pC5SG4NyVs9rTf0tNMajS1dbdytp4
	hYL+m5l6pROGP1nG7hpBJvBSPDW2IMqYw2qQmYhELfmBpy0aHLypdamzUJ9OvvP0
	c6hFuTuHd4VwrRDdqzrglBylC2taB/tvsmceFMx3Uott6l4kvVvEYA675MARqBCU
	YD6v0oP7cksgnuGn4YypS0QcsnN0O05Eiaj0iYeRohcdbBdrMwKNRqlALZWkGMhT
	g==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012041.outbound.protection.outlook.com [40.107.200.41])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jmdgn5u17-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 04:27:26 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TXdkxu8M7Z7Sj4v2vqOVWtsPjgvCjO9lSXqKcZde4aFJllEDnx+TxoVGDD3sIdu3I/p4H+4dQkPa8ALy3QuIpuLsC1xkoHqcSMe2ee7jm1aSB/tvezQHWHrk2ynI68DE8Qz3D3iQ6JQ5YfPxMKyR32BGVw0frpBen5A59Z2IJn3R5gT2EumtNRb5EIZvnh1hrRJsaNSp0+8DcHz5JExjvU2iCd2t8eHm9pnonSiYBBuZrvNoYnHM6UdehHjYJIdrP/cU8nDndv6fKqP4NK6YI62uAcpKHNVYm10+ai2GbscdR/0bRVJ476sIS9P629Lb0TNuWjHF+Oo0u/JeyU451A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KnwzdDvt+bCKsBgE7z8Dt07xnOGSBLLY7OoyuRCjyNY=;
 b=nBP2q9QaD1Mhs9wfECQhPrGyLRviVFKcS/Ztsq5JnxW2K7+kb1FQF3ciDdtJc6UVpb6O+fLa7FZd3FgVS7ULcQ3IcWVfVwtTL4+RED/YlIocdgo/pcpMXmOgkU/E4CDmgi6COFv9RFtFIazY2jPjGDJzj0aL4uMDhqvIb0Vz/gQ38giSZD7Qh9/smP+ABPm17iNGB8yZGpvNsf6SlvU/TtBsTXL+tTLz5wqAnNMOQu208/8pWDQNciHkS1JzFZr2D/l28sQTVDgUXKZaN+fIscHdGAYtvhaZcv0a9332K1HdjPZzgb7+rmvXy3OyN12CuKDk6n22mcCRNxtLmzVXPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by PH7PR03MB7323.namprd03.prod.outlook.com (2603:10b6:510:2f6::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 09:27:24 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 09:27:24 +0000
Date: Fri, 18 Dec 2026 09:27:11 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Arthur Korn <akorn@google.com>
Cc: Guenter Roeck <linux@roeck-us.net>, linux-hwmon@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] hwmon: (max20826) Mark pages as virtual in direct addressing mode
Message-ID: <20261218092711.59bb096076651655@analog.com>
In-Reply-To: <fbd3d48844a950cc4bc064212577a86b45c9962f.1797575971.git.akorn@google.com>
References: <cover.1797575971.git.akorn@google.com>
 <fbd3d48844a950cc4bc064212577a86b45c9962f.1797575971.git.akorn@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: ZR0P278CA0025.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:1c::12) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|PH7PR03MB7323:EE_
X-MS-Office365-Filtering-Correlation-Id: 797651a0-7379-4428-d97a-08df5ce91fa1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|56012099006|11063799006|4143699003|22082099003|18002099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261009223027099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	tkF6BXHfKAgJxavMOn7P09AIo6bfO+pet3z8q07TXf4CfbhyGygFHFdfm4l3H2WOy0vFBOp5SFgxLk4K1HLftLZJyWmTzmq/Oxc5ov7n2YQ7GGqt6Ogm9IECAd5FGdtupd++OPWqM+80sIjNXHlWj7W2LpAkxRpXhel6X4+HdvNvPAm1K1vQuDd6e3u3mCuqkPlQViQXaiMZFpvM8I2bvWZMyB8uBvnB3QpS2Zrbnc6c+ME0TfOePIZwaAYyeRAyzKN9u47OxTLwvRF2W0251gU+nVmq3twmDuuPsBD/7g4FQyID+Ak3UZfdKhmznJADHpudUead3zbBqt9BmpT5/K7pt7d8tBfhlaJfMtbaSbLPXQD5n6ae5LYsjlm8DYtONoeeQu1YANa7rysCiMSvjOFE3n6jPo708ft38fUZiBMI9NyOSQUd2b8ZHXXX6/PL1lbw/EuGEq9bRMkM/qQgow7dM/d8ksAHJblROlC/pLVCcfIq3yWs+I9oYZD24Cnmu/cDw8FVGPO4pzPerxZc/IhuP8d02iXWioZHFFLSyy+a/8dZk/wzHyQggyaNPx2Y3ghGNtAs0jU3S/OI3duUv8rgOBArbI5ozFpau4FC27boQYGbvU0CNoMdlnJ1Wn3a70u9X54dpmPbZeN5kL4/NAU3Ik5ZtBH9FHUvp3PoObA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(56012099006)(11063799006)(4143699003)(22082099003)(18002099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261009223027099003)(261102123227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eDB3eTIvTlRhTHMzMlVaYVZCL0pWWXVmWXQvSjNZK0E2WVI4VnNqS0JyY2RF?=
 =?utf-8?B?TCtOSkZDNmVvZFd3ejVOSGxJdmxzNkVaUjBQU1dTT1Uzb2xPOVM4UWpUWDRE?=
 =?utf-8?B?aktUOWM4enI0ZUdYSCtyUHVXK3JuTVFMaGVvT2hnN2FMd0c2NTQ4UGdnMmpB?=
 =?utf-8?B?aDdqdjJ6YlU0N2tPdkQrejd0S1hWS2k1b2VRM21GZlVkb1dnUnRLdXBZaW5t?=
 =?utf-8?B?Z2IvVi92MHZ3RXNheVlTcThuSUFsYTUvTjF1NWZSVGxhRnhYb3F6NGNjZUd4?=
 =?utf-8?B?TXJBZGJiY3pMbmUvV2JpVGJhZy8wdUJGQ3VuMGFCZDU2NVMxYjdBM2Y0WFdV?=
 =?utf-8?B?djVvalFGQjNvNFZsVVhJQXRtMG9WQVBjdGNlakF1UU5aTmhzVjE1MGszS09Q?=
 =?utf-8?B?eURzNy9CZFhjRTNSTjVKYmRVTjFVaUlsRGtuTFlBek4xaVZmVVlBWDBNR1FP?=
 =?utf-8?B?TTI1SXVyTG9lZWsyd2ZvdGh5eWozcStjK0VsTjJrTDNyZENQUFRScnV5blUr?=
 =?utf-8?B?b2hoQWdiTDBqcld4MWJRUjZHblJycDRLZEF5ZFY0NWJNU0ZSenVseVh0WDZ2?=
 =?utf-8?B?VTJNWjhxN1lmL1UrY04yN3RoL2NteXNHRzRXKzI3VXV1OEZWeFJISHNjOGxv?=
 =?utf-8?B?ajJnV043MHV1bTd1NC8wbkIzcXZVUHpqL0pGOEdRaUdxZmd4ZG43c1oyc201?=
 =?utf-8?B?YkVRSElMNllQR0E1c2lyVlY5WXQxc0tqQXlTaDM3U296TVhKTCtLbzZXaVBt?=
 =?utf-8?B?TWZHS3Qyc3VOQ3lWeG9tWmZXVytDS0VRS1ZmRWE4U3VTdHRKNTA2WTRrTSt2?=
 =?utf-8?B?MlBJMmRxcHpxZDQvU1MrRWxqdkpxK2ZXWWFpK0I0cW5CbXZYamIwTGFNZUxO?=
 =?utf-8?B?YUNnZkFTRHZkeEZBYjAzU09rdDNVUWxvbUxWNnVyNldUWVVUVU9XcitSRjg4?=
 =?utf-8?B?ZE5LeVpCUGhtOWxnL2U4YUYvendEVmM5ajNzSzVjZVBvMnZTbk55TXJMTE1I?=
 =?utf-8?B?YnR6OVVGdU5ETmNsTzArejJONi9tQUg0cEI0SlZybHM1QWgxaFI2dFdFSytx?=
 =?utf-8?B?czQ5d1ZlakZPdmFFL3NDbFgvSHJhSlBYakYwZ2VuQUhyQXNNNE1KSzFjNnNl?=
 =?utf-8?B?WVpReFJyRnlMcXhwbHAvaG9yT1ZycENPTnpqcHZCZUNIQndERXpTSEFzZmNE?=
 =?utf-8?B?Y2FFM1c4cjFGOTB5K2s2RlRtbExsWnZlK0E1Ymt0WXphVmI5eTBDdDRyQmhG?=
 =?utf-8?B?endWYUdUdkRWYWdSdEtQSWM4TUNTMUFmL1BRaytCZlJnYXhGZkV0WUk2Z2Fw?=
 =?utf-8?B?b1VXSWFXZ2JkK2VWY3FVeklZVkdnZGsrdFZ2UkRPeGhVM3RZR0xnSzNFWEs4?=
 =?utf-8?B?bVIxT2VBNEN1ZkdBOGtLNTd6d3VBbDZlcXMrbVBSUHoxa0RKaUVhQlFXWWdF?=
 =?utf-8?B?Y21IdWhsOFNydDdHT1hwRXIwTmZUZ0dvbHJRUjdseXNPaEZJWllqVTVBOCs3?=
 =?utf-8?B?eFlIOU1VMUZJbS9sYTJIQmZIcEJqVmptTFlPNnEyRGJHM1J2MFZjejA5VzVv?=
 =?utf-8?B?ZlhpdTd5UzBHaFpUZkQwOFlpWTMySTdLd3ZNZ2krUHpwWlRZM05DUGFPUFJW?=
 =?utf-8?B?YUZqTzh2eXBqbWdGSk9tUzFTSjIyRE1pdlhtbnBaVDhMY2VtUk1hQUxoMDdM?=
 =?utf-8?B?NXhHRzFrYTdINzVweWp4TFA0c2xNT2kyckRteXZxb2RUNGhjNkpIekZqRHU1?=
 =?utf-8?B?K3Z3TXRZSUlvemVZV2Rmbm8wZWhKbU0rMkxienBtUmcwM3RzSXJpOGkya0Zq?=
 =?utf-8?B?RmlJQUZUanZ5U1Fic2VEb2Y5OHJPWC9hbjBKeklTRHpkb0F5MVo3VnhFQVY5?=
 =?utf-8?B?U0NNSzJHdk5OQ05NL3VPYm9OMXVxZFpJSk1sS2U0V3A4K0xBNHlEdE16MlRF?=
 =?utf-8?B?M3l1L0UyY1ZCL0tZYTV0RytyeUFIeEZzMzNBNEd4U0dESER0WDRqaUxwZFNP?=
 =?utf-8?B?R1dLTENiQlZ6WjJvWklOb254bWQzVE5BMG8vVU5JTmxOLzE0dEdzZzAyYitT?=
 =?utf-8?B?dWFyR2N6NjlWSU5KWWJaNU1hREhpMVdlVWx3OUNBNmVMMUFQZ0JjdndUd1E4?=
 =?utf-8?B?NGl3STRBR21yaTBRWXVpTXZSVUxkUFljcVBnNzdMdGhlQjF6WGtOenVjS1BW?=
 =?utf-8?B?WE84akVRaWVKdWVXQlRWU1pXY0ZJbjVqNFB4VmoraDI4NGNuMVAyME1kVFNG?=
 =?utf-8?B?cGlTbGdRMEdJN0crVnVwVTRtZ2xIa0NuKzNIODlkYVFaWEdpWFd5T290bm5Y?=
 =?utf-8?B?WTRCb3JORzE1NWZsMUtMUHBSWFdzTDZVaGtlV3lrRkQ2YkNCUHpWdz09?=
X-Exchange-RoutingPolicyChecked:
	d5NNjn7gxtlkX4y5SEkmIprPs4T1cJKhUxd+Uesi5qzIjhcCH0mkbZhxHYURFIf7ZAiQvMiCG3qw4mLIQJAaqDchDJhous7/tFDHlnyiuJMQ94RBAxaj3JmEErNLaAQm82wl4tjbMMPFgcTQ4kBD/yqxGGV0OiqlFCEEV5k5qop367E85EhA2LxibSzO5y5e5mMFsOVvlgoDNtz82Sav3IFIwfFNpUznUlffHa8m2aFVigDZ9CXUatESwRYa21xEi+o5gnBLb3ffn4cu/Tp3DN7l4cqLompnnTzCY2HS2bTEx/e04ApxtADdhw741gUXxZMn7MPNMov+c80zCfqOXA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 797651a0-7379-4428-d97a-08df5ce91fa1
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 09:27:24.0447
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Xbb/euAL9nLupHCS4V8sWBShhAttDD7XdW7ydDtEH9MC8CpmtMhHyHgSpzhWMmrlpPq8mY7ru8UnUSuDsrLS2Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR03MB7323
X-Proofpoint-ORIG-GUID: pB6AquWgzLzYhFOiFAP5a4asMBpsKX0B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfX7+kgXQaLqTG4
 jVG+gfsxmGhSKVzqHs/Ua671vBReJy8J7Bo7T2nH1FFwKEev96Ph60RDOtUDWKX07/R9iybV74p
 JdfNQdq+RRz8AlGM0zTLxJNHNSDW7NMRdfWktw6JT4sXJWUyoXTw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfX8mrKnmqOwW+E
 pV6CozGJdfTjWK3JHpH5kXWrKyMNS6qe35bOr28sGr+hBh/d3LnEdkpJrNR2vvXDV4jJo3RQsuN
 Gp3Pddnx3dQyhf1YpZ79/4sZ5yqoKm5KUrx/ub/exRVUGMKJZZzCSK7Z1W0mInx7zdzHac5l5NT
 UL1DQ1+CineJLC3U9R5xyoBmuijhGi4WwGsmvMEtOsqEgGVfzvYsm1ovmLhtfuWYZ4klrEuEUFI
 LXgjwUstIEKH7ekGqj+XasPQyUgqtXlMdzI3HnQVO2KrMaWafZ6ZCTvCAw5HLwKhUby+dYTqTtI
 VktMu6WwA9xS7OTL+X2HOxMnn6H8MUxDXHp2FDByLw4FOvaeck2eRzcLlO4IMiQwcCHNjFSSdCq
 Da6UBKV4teMh/r5epnQCPLCwYo+YzoJ1zyypkV4tjnYODKKpIHH9XoK8Y85Mjd7zlStEGg6lCnx
 IiNcd+DeLnm7rdEPFgA==
X-Authority-Analysis: v=2.4 cv=YMwKWhGx c=1 sm=1 tr=0 ts=6b24fc7e cx=c_pps
 a=kwEYnkRUmkAH8qI+i8sEWA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ZQxX5BWu6Z8IJBb2zLX7:22
 a=1XWaLZrsAAAA:8 a=gAnH3GRIAAAA:8 a=x7dfCtDFadGJi-6Y_E0A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: pB6AquWgzLzYhFOiFAP5a4asMBpsKX0B
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 bulkscore=0 suspectscore=0 adultscore=0
 impostorscore=0 priorityscore=1501 clxscore=1011 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180037

On Fri, 18 Dec 2026 07:01:47 +0000, Arthur Korn wrote:
> In direct addressing mode (when st->client_b is populated), max20826
> addresses Rail B via a separate I2C client and does not use PMBUS_PAGE.
> However, max20826_setup() sets info->pages to 2 without marking the
> pages with PMBUS_PAGE_VIRTUAL, relying on its own I2C callbacks to
> avoid pmbus_set_page().
>
> Mark the configured pages with PMBUS_PAGE_VIRTUAL when st->client_b is
> set so direct calls to pmbus_set_page() from pmbus_core do not issue
> unsupported PMBUS_PAGE writes in direct mode.
>
> This patch and commit message were drafted with assistance from Gemini.
>
> Signed-off-by: Arthur Korn <akorn@google.com>
> ---

Not 100% sure it would be a problem for direct mode. But still correct:

Reviewed-by: Nuno Sá <nuno.sa@analog.com>

>  drivers/hwmon/pmbus/max20826.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/drivers/hwmon/pmbus/max20826.c b/drivers/hwmon/pmbus/max20826.c
> index 47ec2be2f..780685646 100644
> --- a/drivers/hwmon/pmbus/max20826.c
> +++ b/drivers/hwmon/pmbus/max20826.c
> @@ -784,6 +784,9 @@ static int max20826_setup(struct max20826 *st)
>  	if (ret < 0)
>  		return ret;
>  
> +	if (st->client_b)
> +		info->func[RAIL_A] |= PMBUS_PAGE_VIRTUAL;
> +
>  	ret = max20826_set_vout_interface(st, st->client, RAIL_A);
>  	if (ret < 0)
>  		return ret;
> @@ -835,6 +838,9 @@ static int max20826_setup(struct max20826 *st)
>  				     PMBUS_HAVE_STATUS_INPUT | PMBUS_HAVE_PIN | PMBUS_HAVE_POUT |
>  				     PMBUS_PHASE_VIRTUAL;
>  
> +		if (st->client_b)
> +			info->func[RAIL_B] |= PMBUS_PAGE_VIRTUAL;
> +
>  		if (IS_ENABLED(CONFIG_SENSORS_MAX20826_REGULATOR))
>  			info->num_regulators = 2;
>  
> -- 
> 2.98.0.rc1.299.g237ac43ce3-goog

