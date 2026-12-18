Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797609214;
	b=ljZ0+bj7j2MnhEciPxY2Qpx2ogzOlgZ5I+BzDNmLt/Jc+W9ijsQmc/LpwpO94nutAlOe
	 ruiGwRPZ0mH5MmmHlH5toa7CG/DGVpCYnyOzJFwD1Lk+zXgS0RKH3UyrKzTwI/nLtMRNk
	 3Xvy05xN9wr5xZjPtLbnr29m182vU+goxYZcJCaLk672yIoQBcRknxRJuJq/1Rx0tJShm
	 jkaU68wg7Ns+3DcWV/8+NTXrJqZrxHMFrkkx4AhZ329ro0qTns+vSLsDZcXnej/+EzAYX
	 zcl1ZqXAdB03+V49ewM+7vgob9vKdC9nGY32xWeASgsBIbENOaV4dhS11BNHUSWPpdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609214;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=L0XtlZcEoK6Jwn9XGvStn4LHClxW7f/zy3r/SQChn6w=;
	b=LUmUjIvvLx5S4lIx6j7orI6fBalAM5efm5JWZT70gEVFuqAOFH+WokmOmvmf5MjZMcyQ
	 EYoNtlKMgN8FRA5k0E4MvZtqd8FKi+xKxFUxS/OBglm/k/5jDV+PBRNDoPqiXTWanOP4Z
	 Z4fbqVdEm9g36S+eplQxMGpf+2N6cjjy4UGnOf909w2UNAnF9PWQVf6PO5t4UiZqaev2T
	 s1naefZavd33NbEm6ShbEHpIpQMMOkMdyJDHUccPaZ7lOst7Sqb4JKeHCdU1TG7gH0WkM
	 UQH2Eb/j7ZM7tgGYlaL20IGNcLuDkO7zAdsk99LGSdGkL7ced53p2ooC0zyJotYtrsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Y0vgM7TY;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=EVMsYChy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9156606A32D
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 15:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9156606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Y0vgM7TY;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=EVMsYChy
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEeuhu1355999;
	Fri, 18 Dec 2026 10:52:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=L0XtlZcEoK6Jwn9XGvStn4LHClxW7f/zy3r/SQChn6w=; b=Y0vgM7T
	YFCFMRGgosdjLo/n6pdGZExN16gYhijAcT0FzCAztWTb5NK5plUCMeHNyRn+iqld
	UthWDg0Gq2FmWGss1GZXgR+9sMvbaNB2d0Vla6wRBhvILCaqngTQ5Ck5oYEj6YEk
	bIB2qOCtpxfYtT5cihjtUEBKeTuETMbuo7P2YUrqfj7IEUGNYykRR2tIumXo5Pmq
	csnNKl2CFmnaSQtEz+Qi2mKGoZENnbCn5f6AyPDg0zzb/2SnsMgRziqLSoJOjg5T
	+OaIbunNDF9dHd/VKFM3Xa63GcuvMmv6Nba5gW0wVFBfOmpEL4IL6+rsDHh2lLYV
	+3ASQRHDPVdEXbg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=L0Xtl
	ZcEoK6Jwn9XGvStn4LHClxW7f/zy3r/SQChn6w=; b=EVMsYChy0LbCyp+nNm+rO
	l3cxJfLKEeseQ9eD2YBBISehgRj+nIJv+7QGKmgCR5Xk4PRipB8bYodbXfi9BX6X
	lRHTk3sX6PiTnZQ4+gEBYeKj2TqK8pntDLeMlY1y0bPQiG+CKyILxXOwU1SEMZyn
	dwI5+jBPwDap47rEgvM6TuwKkwegjmssu4Qya2YQ1+XcuzwKLl8qXFLWbGSUTC2m
	Ej2GKOK+PVxE5rxX4LN5E8FBS0jUvj3eXeAbopjoWozPYPydsqR4mGc5TZ3RLuXV
	F208czusrANInLJNTEg03vSIhaGkYG4myTvq1FgEMOjVtl802jTsKCv+AjXBkJ42
	g==
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11012019.outbound.protection.outlook.com [52.101.43.19])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jm9amj58d-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 10:52:52 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wkxkNeF83syULRcrP6cuqsf/fYl7OKLIc00DyBF7gjEtKgP92FDipwNRdOTd2hDh02LH1y/LAuc8RFasViuFOKogLVU4OMtkZwy9f9FPZndy3jXc/d492MJ20BprvXKY0mUXmCfI+TmdTaN7mODiOuTf70P7aeJHK6iSiCyGGi2PF16+qwfvsXRsKrUfNrpSZQMsoHc0yTiFouiyBWjg1AqTJptpKrQcBZ7g309vLobL9IT7W3X3LH5E1kjw0d1SqirDX+y7+WNQ2sM9tmnc8GqZpqsr7DhOF8PHi5JEsdPJ4tVWCptUOypmWQy8lMTRXLSN+g/k0E626aBqz8ykPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L0XtlZcEoK6Jwn9XGvStn4LHClxW7f/zy3r/SQChn6w=;
 b=N3kgrPlAUJ11zqIX7/VirR5x1gE+DWssfwLLy5XHEL8b/DdWWYWX+sFNwvr2A2grPlOz3TnCaUvuSH+d+Ubf8FLwqYrbcY/7RrWUn14GBMbDUqq8I9esGU80O1XGksTayfnMapGDrCYywom+izNBWtHPiz3NA3L6pHnwOXKL8Pf6T1HncHBk7kP15QzSOOfI+TAUtzguzXOYAhGNsP44AT1IXplWPv4vTu/RJijwCNKZBOPuK8ZXOjCtfg5rBCK5YtVmjXHcfvY7uts4lRqqo8iiPMiExe8kTwue1A3TzNvhAv8PT3Al4jxjYkzDUsVFM3eo6hPXKm1uOpqkEuVnEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by DM4PR03MB6142.namprd03.prod.outlook.com (2603:10b6:5:395::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 15:52:50 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 15:52:49 +0000
Date: Fri, 18 Dec 2026 15:52:45 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: =?UTF-8?B?VXdlIEtsZWluZS1Lw7ZuaWc=?= <u.kleine-koenig@baylibre.com>
Cc: Guenter Roeck <linux@roeck-us.net>, linux-hwmon@vger.kernel.org
Subject: Re: [PATCH 10/20] hwmon: (adt7310) Drop unused assignment of spi_device_id driver data
Message-ID: <20261218155245.68776811392b002c@analog.com>
In-Reply-To: <2f3ddb11e29724a1467adf5b27fb855eba8b484c.1797606280.git.u.kleine-koenig@baylibre.com>
References: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
 <2f3ddb11e29724a1467adf5b27fb855eba8b484c.1797606280.git.u.kleine-koenig@baylibre.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA3P292CA0007.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:2c::13) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: c4960c3b-fbcc-4fe0-acb1-08df5d1ef768
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|56012099006|4143699003|11063799006|18002099003|22082099003|261026140227099003|261022075727099003|261022105027099003|261028144727099003|261102123227099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 O9dcw+fmAMQz55ddehByDGTfhHtI30p3AfrRk5jR/ph4jAs0Goy/TneTwzvdasSh/vFCg+ozn1h4YH/oTmVP/5yCn/SkWnoJVivtKjIkmSOClyDN6yqHzd1Mno5yNGXw/H6tIEj+cICOOID2G/wVyQ9vcK5yzHYWEbtovGcrT1k60HsW/mc+pLzJtTEmnJQJ742Vk2cQ7LJ656SXT9+2dU8IH16pb15GpjKHc1i6hTJIJ1tRpv96GCXiw2UO1S281/EChDOdLCS9F8W/dpWId1EB7SVKUTzruoOHda7haF1ij/YFyDjb1PvPYu/yttfjZq5x1CnLCx2ZHuJo1T6zZ2p4bB9Zw8MVEtwvTnpKAdy4fl0ZQVn5AL64kV5hSz6cx/Ut5vawBICFOplDs0HIwGWXahE1/gQNyXjtr1PHGOo7ZabhcSlwTwIg8sVchx3M9LdbOXMG7fUT+IM6PM9WuXugWT3FhHK//qOqOJj9WqxQW4Rn//agU2ez1oykeuy1dm2NIywTSVzpjXzMiai6DE1yZCJeOE8NyCsYzmTXLIHu1wFknCluX0cRMn9gAaDTe4x7bd/jC32j8QB627LIUl9++5FGrTEQxvC37tBY6XZK0HSh7aagwkMiE79oUT0Ufo1yhlzQFk0UFPMu1rva6ZFCYsKXiAMOOgFRpetZfQo=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(261026140227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261102123227099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?SHBHTGkyZDVac3RsbElGeDNuSS9iUkgveG10aWNtS3VvZVE2NE82dlpQeWNH?=
 =?utf-8?B?dkxsRXlQL1ZtN0VZT05IZzZaNWZ0NFZ4dVdjS05hZ1I5S0RwbzdlSktneVRZ?=
 =?utf-8?B?K24xZU0ybDZteWU1VDVCb25vOUJrQXBjRUVvc1FrU1FUK2N6MlhiWDNVeWND?=
 =?utf-8?B?NlNEMHo1Z2lxMnVOSlNvZW9uOUZCN2U1SDlIRUJVUXVUZnUzeXJYaGgrME1M?=
 =?utf-8?B?Sm0xemhkQXIxR2FMSzIwRkozelgxblNHS3dtaWgwd3JPTngwd0lmblVYOWF6?=
 =?utf-8?B?RURaY1BrVUQxUTR4TC9ma2l2ZnpkU0g4UGxhMnVsVjNHSmUxRmhrUUlZRlAy?=
 =?utf-8?B?d1FFRXlHd2N1MTVTZjlLNzFPSDFuT0g4b2V4cTRQZTV1VVpLMGNOS0t0OHdX?=
 =?utf-8?B?YVRIekRuOHZSbGw5Z0ZYZ1JjQU5XQSt6Z1hCRC9sMGtKOGZPTUdmN1pPVHFQ?=
 =?utf-8?B?MExHOEpRQU5hSC9uQU1nVTZHMGlCWDRKTHgxL3NiNVluRUxqcDY0eXZ5Sjdl?=
 =?utf-8?B?NWcrUzlyN3lDNk8zeWxienZpeG5Xdzc0Nit2ZkpLWU50TGFFbW1MVFFnL09H?=
 =?utf-8?B?TGJnSTdSZmkrenVPejJ2ZndGVUJPRVYveDhpdFhETUxwT09iaVUxdy9vWnhi?=
 =?utf-8?B?c1hnRlBGVmpYRVNydTRwUTNzTjdHd2hZaTcwLzZVZC9KeVlaS3pGNkordGV0?=
 =?utf-8?B?WWY4NWFwQzVRY0ZWV0t5ZlhtNTYwckN2YUVia3U5UHU5ODNIRXBvZVJYZi9O?=
 =?utf-8?B?eHVQN3NaN1Q2b05ab3pYSXRNSmhtSGRvbXYwSk5IWHpkZmVnSFJXZFNRaFhH?=
 =?utf-8?B?QmZLMmh0SVpNV0ZEU0RZQ0FrSkxmQ1JzcytaZDJlK1Iva1RLb1I0WEZneTVX?=
 =?utf-8?B?RnRTN3c0V2lSSm9LTW5UNHFpRzcybUJHTlU1SWxTYUkwN29oaGZNMTdUNVZO?=
 =?utf-8?B?SE5zVncrNkJ1Zm9yeDMzdXl6aldXYXVTSys4aHNxclRUcUtlZGZudENsWWFW?=
 =?utf-8?B?ZTh1NU93dDFaaU4xT0h1ZGFkUGtBNnYzVjgxbnFVZnhMeC9MamR6T21LajY1?=
 =?utf-8?B?cE9UQlNYcHJUbGJ3ZnNtdWd2VWZoajRQOTUzeVU1cEpFVnhjKzBVQkF5eElC?=
 =?utf-8?B?bHVyOWNhSVcxMmZOR09TTEFvUjBoSVE0ZGJLbFBINVFMQUxBVkhtN0x1UzAv?=
 =?utf-8?B?b05BWi85SGpYV3djWDQyM1VPQ2toNjRpZ21WbU90QWlVbFhadU1wbTVqNmRq?=
 =?utf-8?B?MVl3VTIzWlJzUGZBTGdJNE4yWjVvSlh0K2NHMU0xRklqMmxxdVE1d2p6bHk0?=
 =?utf-8?B?aVp4RzhwTWl1MnhCTm9ib3lWcXUyYmxUUmdHRmdZTld4Q0l3TDdMRXJQWjE3?=
 =?utf-8?B?RGNIVytWVUNLM1ZjZnNTNlFGOHBsQzRGa2xuZVR2Z3JYZmtwdjJGclBHRlcz?=
 =?utf-8?B?b0xPSCtIbEhXcERhQTJQbklsblo1dC9IKzdOUkQrZ2EwY2VVU1VnK05Xejd3?=
 =?utf-8?B?N1hQdmhqSllFcVZ2WHl4YzlWcjExa3J1WHk5RjlwQkp6QWVncWp3bEZKQ0R6?=
 =?utf-8?B?Q1pxdGVGUGdVQzZMdmM3NU9tall2c01UOGxQYURONU9EdFlRWjFCZ3RFNUlO?=
 =?utf-8?B?WFk0TTdZSFlndW9Ia1k5clgvc01Wb202NE55eU42UEQwZjZRaXllT2xzazU2?=
 =?utf-8?B?b2UyZTFybGlDelUxZmNsVHhpL2o1aERpcmFYMm1TNEVoN09aM3hZcEJoL0Z5?=
 =?utf-8?B?RFVNTmlHNlpSVGt6RU53WGc4VllMd2diNmJGSjE3NjZmSXZ1djVSWlRveTBo?=
 =?utf-8?B?bU41WHZnenh5eERzaGdYUWhnYmloQWhZalYzZVpMNkZ6UDJveVBVWktlMVBL?=
 =?utf-8?B?bVVYRkJEejFKM1FKaUNJZXZXWGZMd201dmRlekhDKzRuV0JMZUEzNmdXRm00?=
 =?utf-8?B?NUluN0NkbkhXVGRGRUROMmdTQlVsVSs4Z3lkMnpqUU8xUmUzajVmS3NWK1Ju?=
 =?utf-8?B?WGNaNUw0YWxLK21paW9Xb1cxZlBJMHFSQjVEMG1jY0hvWDZUdzZRYUtoM3ZC?=
 =?utf-8?B?RzkwSWtLZlBrdUV1VUFCSDBxM1NacmlZc1BYb2pZNUdvM3NRVFdncm1FbVcw?=
 =?utf-8?B?djRIdU9KRWY1OTNIQ3VpUmNlVGc1c3NycGluWDJjdGFETTdlQ3pBYWJQV3M3?=
 =?utf-8?B?VExqR25Tb1NnS3FUY0dycUcvR05qajcwcUhLSW56SzVTMXYxT1dmTUgrR3FQ?=
 =?utf-8?B?THZIZHIzNUx0YUxUKzVtcEVoVW4rMUg0clJRWUhKUHlJdHo4ZmxxaGt4cURk?=
 =?utf-8?B?amxZYWxwRVRpRTlBMkIwUHVNVGRVWDJrK1EwVTRMVXlBdkc0QmhOdz09?=
X-Exchange-RoutingPolicyChecked:
	NPgK3FHa1Ta91WTh9WBtU4xSK2YrlBrCB/Ut4cJQZhrWuUOfgl3Sx/cHIB7XDmevCbYQ0bd+WDuN7+l5EAHIJfqi7R+KZlw+glsd1Hn8ZXeo9ptkyocjY7FHf8TUrSXQPxgHqqLM5bu6dd6aMCcRRrTuwW1KePEjpN/15oWYGmNpz0Zjnchlhuop2uxJhvHcGXaYHSQbQu59LYEPIrHha8XVH2JT63ZKzz5tooLpP8B0u4bQdYFzi3+aURM320SdRE1+xOoFnoFVu4MnFm3A/pnfTUCWJqeEDpWDgW9qUiqOUWIgScEwJIjdvVzffoDpuJ6vYmQxvfwkmz5aBhepxg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c4960c3b-fbcc-4fe0-acb1-08df5d1ef768
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:52:49.2760
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yuOAObcyfu4pnRIf8BuIuveqq1HH9igAJyGpc3t0+Qf6D2jfnuanyxzqHIMdicLp/lhnCPwqaYhRUNAWqeZ3gA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR03MB6142
X-Authority-Analysis: v=2.4 cv=c5k+0h9l c=1 sm=1 tr=0 ts=6b2556d4 cx=c_pps
 a=/2P0sUepIMZl1V3lWabuzw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=uXIjobp8t2wMuQ0fPvqm:22
 a=IpJZQVW2AAAA:8 a=gAnH3GRIAAAA:8 a=FTNPYDh2e7G5AcWEktEA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MyBTYWx0ZWRfXx0Qz4PpDHxGy
 UwAdB+oLnkhuXeG9I7HNTsPXgriOAKr4xr72ze0mZHGwxhM2E9Vc/IJ9jGpHgpuWuWfdL2B3KS5
 uiw0bAJrI1DTjIzB/1EkrGxgQJGPSz5x4Ib6ocgLrQi1W/DoSx+3
X-Proofpoint-ORIG-GUID: 5ZndwihN-lnA6aU6m4hHkEYpfk20DvK-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MyBTYWx0ZWRfXwHfDALjEazRa
 kH01ZkZPq1opvd21KyvfhtwZ7o7t4+8hqOFnjQFEdJi3v/zB2u/+D/yY7b0QMSQixPrFnBv9VPI
 QWrFQ6nkU0ciLOPg1UdQ3cHRUsLpqswYfpdNeG6w+gXJ3twY9YUPWGsXGyrQ/ugUeAGAr8AxFoD
 xvdt9LTPueLQ0teuhg2tdv8Lq0ejT91XN4j/I/MrqUGCMaj/aKU8N19kjTzJqC7vdR6WBsSgqZf
 +GqJ81KNeiUSJNbAQ6yCjltgChGtXXZh0cWBYzDqqkMRPksU/RixFrj8fWO3r7fwvhK9Yk2LevG
 5myvaaIW+pbFPWuJs1HAfbYQ6Lq/Imc8nlg7C7zXcy3D20BO6j8TjzhOcGlsGWn2EQwi0u/JeDs
 mWCXUv3aKSaeGRkx3U0he83QyYG4un3tEpj5Q4prByB66djvvflDgn0v0EGCPujV+iic2E1EiUO
 RQ9R3DvkbA/74RnYlXw==
X-Proofpoint-GUID: 5ZndwihN-lnA6aU6m4hHkEYpfk20DvK-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180063

On Fri, 18 Dec 2026 16:28:06 +0100, Uwe Kleine-König wrote:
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

>  drivers/hwmon/adt7310.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/hwmon/adt7310.c b/drivers/hwmon/adt7310.c
> index 6a834a37bc65..cdcbe935d606 100644
> --- a/drivers/hwmon/adt7310.c
> +++ b/drivers/hwmon/adt7310.c
> @@ -143,8 +143,8 @@ static int adt7310_spi_probe(struct spi_device *spi)
>  }
>  
>  static const struct spi_device_id adt7310_id[] = {
> -	{ "adt7310", 0 },
> -	{ "adt7320", 0 },
> +	{ .name = "adt7310" },
> +	{ .name = "adt7320" },
>  	{}
>  };
>  MODULE_DEVICE_TABLE(spi, adt7310_id);
> -- 
> 2.53.0

