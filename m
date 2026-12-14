Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797209425;
	b=2vyKZ98DWGJaEqqIMlk0bLz2wCD2V89dXGScC4XI/6Bv5h/RIv0qTFauMAcCXiWUWMW3
	 vd3bosUNP9+AZRBfU82vU/D5bzLM9YflccP9UPbOvP4wv7GG56l8cQF+khlStjrKaxIdu
	 3JfhMOxj+XZ0Wa/U6RHN7X5aRwOMehXfyHx+930ANeR7nhj2+mP43KeOHoYrn3hHvqkF8
	 P8xC+0oNKIBggH/y8c7TpZU5Hj+3BfvKGbv6YGznR/IA/eVEvPnCqG7Zu+s+WJFHy1210
	 Ws6MNUAJ7aaGUnuiYPwygLGvRNeYViAIcWakV8YO4YeiLRMng3KTUCf7jdiPJlv2xAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209425;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=4Arhsm0eXLMz2NQCYveolUh2Oa7zRdYsVNImwwmCffU=;
	b=UfPaKT44X3ePCC//edfi8pLgQcRAfA+3Hlc7iIx9ctHSMCkUWyZK+Jc1mKVuc7TUVlQE
	 8E8mkH3Wyrc8De6OeCo0VEjXSp/LxPBS7oxMUyvC7A1yt5238f+rSFHqvMkhW8sDghFQa
	 TAGPCsCQb4ynbrRlHnM1GCMILIXMWKmSEyh9+kKn1YDyObSU8xUyRYMaVze390z4b9Sah
	 03oGrbmkAYsWnoSXRNtCSKshJZ11tp5Nfb8Fs0aqshB0TevrnUSBUSukZcrpe1gFJxwbm
	 LE7djYybYfq1vBHaHRFiHyGEEZxXZwOP+H3XZPG8nyHGc2zbMkeohAtO2JZH6xqNHvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=NEF0x8LF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.37
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azolkn19010037.outbound.protection.outlook.com [52.103.10.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB89A606A32F;
	Mon, 14 Dec 2026 00:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB89A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=NEF0x8LF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MUK6NYz+AG0qtkChEdeX5skD2oSOpH849IcHEWfZGcqoCVjHlCz48W1B2L6YWrHEIei3h4SwYDrjYLhic4RcjzijHIDx+Jc318Ezm7W2cjeeGK/nkxb+rxLCscb6APuGvtLlhWQtYfSG3/jLnWtwy2sKJTDW11zVemWGY52JLO6P/qKd4gD8UowC3Z1dhmNuIGUKhI7y+Fn2ITjmbL54JALn4wWLogwZz+smruQdmoEaDk/+2dHqp21voztF96g7Thsx9s7ETqiF6YnbMauOl2ifumO72U2QLU9c5eDSGaD1CxIVJGMRedUDCwW9qSASdqAgJh/UIqSwey3NNDo2CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4Arhsm0eXLMz2NQCYveolUh2Oa7zRdYsVNImwwmCffU=;
 b=Yvq639GrbCM9Ekhm7ULu2igmbjKuM/UlXtHUg8ZuadVuSz5KmbWXAdniqvSSwFoEZ7d1CiekVn7/+1yFbuj0Yj52J1rbQEUVUjn8SsI+UZ7DEQgWK4QvndAHl6gh3OP9cQRFEFvw2nxFLDPALtaEnafC1sYXA9U7/8vJxiAvq2F4eWpxxpRfCD6xOIY260A6eisBKpaEzDxiytYAFykxhq6NS5a2BalckZa3YFii1bnlTQDt/SXOFalgEChKj81PnpI2e3u1DerelWsM/223kT+QjMIeVARirFoXIlYO2lce4OUt5HVmX3Fyu+Xu0eyNVo7xEFFryH5XLEaw6NRjlQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4Arhsm0eXLMz2NQCYveolUh2Oa7zRdYsVNImwwmCffU=;
 b=NEF0x8LFxaQt8cmpnXPkMhMqiHro86DPL+OMRSGySYIFoQBwjo30MC9N1BsgWlTrIdq6bRPAiJvbEVnPN11mROcg1CSh1ovQupDIYeyCj0fMmiyKNT6sU9aqSAmQed6tMiddlCw7zny3097QivBbXyBnpbLVEBvv11bocFDZt1e1RuWDCJSBf+ANbLjJF/36ZkoRYEP/LYfYiA9JSlomelmzTLCH5oDxnH8ACLfjepqWTlnjfQ5aqe87vFqfIokNJgmSg5TD/SrsZCOgvcyycqtF87IO5tfAQisfqTpZAnOXAAy/X+pvGLOacU1U9fSW3ADC/MmO60JzC6HRwQKpIA==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by SN7PR12MB7251.namprd12.prod.outlook.com (2603:10b6:806:2ab::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 00:50:23 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 00:50:23 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>
Subject: [PATCH 5/7] hwmon: nzxt-smart2: use pm_ptr() instead of #ifdef CONFIG_PM
Date: Sun, 13 Dec 2026 18:50:01 -0600
Message-ID:
 <SN1PR12MB2528999476C8BD5B685AE559A5502@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <SN1PR12MB2528AE7ADF2DF0F438CBE64BA5502@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB2528AE7ADF2DF0F438CBE64BA5502@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR03CA0376.namprd03.prod.outlook.com
 (2603:10b6:610:119::23) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261214005007.512906-6-chernyakin.victor.j@outlook.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN1PR12MB2528:EE_|SN7PR12MB7251:EE_
X-MS-Office365-Filtering-Correlation-Id: c40f5728-34a0-428b-018c-08df597c3bbf
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|41001999006|24121999003|22091999003|15080799012|23021999003|24021099003|19110799012|8060799015|4140399003|25010399006|260925184616899003|440099028|3412199025|26121999007|40105399003|52005399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?coTqvSCyPSEZLylNWn9ySioCDBE2KJ8svVJznFYfyLhSzozkRSw0XuNxTXeP?=
 =?us-ascii?Q?V/1tUwYKiRSnlNo8OLXztcU9hOyGiQYpBMhCVAIdRhkqUSKNJTgA4SrUQfS4?=
 =?us-ascii?Q?HiZFS+mgQUHXak+a1Eqpmxid4d7dMKzgkq/eJbLxuSGs/JfIXE2LhsTpnvQY?=
 =?us-ascii?Q?zfRprUq5MkBhscC52TFYXbxknd7d2dHmQy8a7M+LjH4AlutZib0ehygShJ9B?=
 =?us-ascii?Q?nm0jwUUvFClnJuoWbM4PKNrFNbe6aZWQbFPkGTcDnQeBYruXvnM7qRJfvGRP?=
 =?us-ascii?Q?B6wlhzv4BVEhEMYXCM97hfIcZOamsosIdOBNHK9JKgCVG5/J78kK1IEIz7LT?=
 =?us-ascii?Q?DVGmj13faUPOuC149e+dNUjJB6UXM8C6Bn9ZGxc5Qd3yQrz0Nu97war1QGJp?=
 =?us-ascii?Q?uBKsyZVR0li6artaWPKx9IK3hmuDwx7Wt2kjm/8fwYFImnpPJ52D4iyuJFaM?=
 =?us-ascii?Q?QjChZnnp4yb92oQHGk6xCnBhwv8seINOWt3F9u5AJ6U3yX5kSCTvZTwaELoJ?=
 =?us-ascii?Q?wyELIx1h7Hv+XHd0MVmgVwBjFup/7xR5Sx14sCZdL0/iGR1hLYptr8jJji0j?=
 =?us-ascii?Q?36kgpVJe/+NqsZzuQeI39mkK7nTJ3eLVbtJcSP6ngIz089MGtTW/ji+Dnc9H?=
 =?us-ascii?Q?LHYEDpTrl0XgutzBeKnx2bpJqEcW+PUhnRqNO+XA+imHCZunWSo2QTBiXq05?=
 =?us-ascii?Q?MuyuIMo5jkGt/IRD9ds0qS+wV8ZBQoouynEoN7nto12BWB4J6Phdf109ereV?=
 =?us-ascii?Q?n7HdEeGCgN8HrqWwPDsCnJ43Blga1uJ/bHcehSUqvkoWbBHMb1jHlpEOAAxj?=
 =?us-ascii?Q?BUOwhpVRe0pBLyVUU4AaBzT9t2+UGeUBuLcDbkbm0AtLzUYQW+6gL/LV65j3?=
 =?us-ascii?Q?I5jUD1yPpe1TBf3fPRZ4Qq9xQes2CFJFHeUrSxYuz+30gst5Hn7EBx/I9Qt5?=
 =?us-ascii?Q?5YeYDf6fGT6f3rq3UT6AKJb4/QRULYzJw/qRVavcLSZNbsx1e4saRPkGiI5x?=
 =?us-ascii?Q?J18ytWuKtjbU29gche3/zLOctBb4haldK9hxJ+rXAv17I1BW52qL5BptIk7Z?=
 =?us-ascii?Q?bOqpifEIggAnj0W/9Ysxz2E4sC29Nw=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Zp+mSGCYOg0xIW4aZzuU7uHEJb1Rehi+GPw0+9GGp9Bc/6LOxEyKDklaquH6?=
 =?us-ascii?Q?H6XUJlwRBaoFnFnSFYIBBAiQcEslcs07odDTjhDFr0R6kRk8fvlO/0sJsZfX?=
 =?us-ascii?Q?cRPrStZjhk/ig/UT1YfAKVllHK4X+d/2YUhwg01DEIUc3pbPgkHsgIJL4dyd?=
 =?us-ascii?Q?B6IexDuTdWTtBCCiWCCRNzRZnROwqkVOPgs+9AyXw4Fj84IWpNnEQFLU1sJG?=
 =?us-ascii?Q?AUtxp50IEl3g6kM/toNRfuf+29+gZXrpi1aRvb1gcJbwSdYsP/tpSGUjRXfa?=
 =?us-ascii?Q?drFIOH8gprVVqYetSCz5pdE/92jsI2UzXgf5tAEqYrNb1S6MaUXDsTA2jUgR?=
 =?us-ascii?Q?VGVI537EX0QzFMKSPrt0cPxef65SCZ0ZJWqNps92i3kqZ+ITgZDhaLqx+/wr?=
 =?us-ascii?Q?5knMUkb9tMNO1BVCA2yobUxQ17xjTO6tQht9MJvWYreMam6uJCCS2AA2Sdn8?=
 =?us-ascii?Q?XjR+Y0yJdpByBsdshpl9QKN/H8KkPorHUBKRuJDV3oe8dHveYrlGnGEMWHLG?=
 =?us-ascii?Q?TBwhwDAWo7uUFSntMYqkyjuMVYG7a6NgLiNYX1I1X9MlFVImgK5AuKO7i6Fo?=
 =?us-ascii?Q?loYA2GZMdBfVQHAwIFZOvR6ii91gcocOGEdg3bEdnVEXi/U5dn4zvHnap5hK?=
 =?us-ascii?Q?rj9EBUwM/cNU/ohIW5XAa9682n+cQYyYkK4hVeCKWL+9eTHKZGTeXeMX6c5K?=
 =?us-ascii?Q?fuV+49K0BtH2jJVZHxsHoDqocsyakaZSjhGtHnZJcA7X9ODiY2VEcmfWS3oR?=
 =?us-ascii?Q?jMarixm1kCgAMevq7a7oSSF5Mc2Ioqa5XeomIz8svZVH6rgICEq3jbK7kj9B?=
 =?us-ascii?Q?tnqwshZkxk9nQRmMnbSDhgQ4bx3h7EuYi6FvuJRGs7y+OLIf/2N8qIHRuig9?=
 =?us-ascii?Q?2zU6Nl/SiM2z5UFSwGoTl0CPT8T6g+E18DkUWgHMasnSA9TJl41R6+haYpGo?=
 =?us-ascii?Q?U2cPVpZaYFY0ISl0R2xLWk2+JxwPgbHpB9zh/AIYxB3nNWDVvu+9sLjfLDkm?=
 =?us-ascii?Q?aN9mSHxk4/WJLRDe4ghIK8MZJg68XXJ+S9YlCoGP/ZcTXSKwdiTjRpuKgHs+?=
 =?us-ascii?Q?iRqn0xvG7bS1r95nM9R9UJcRMf2TfjPfLHsUsXrhphAJSgpoojGrEmDxyDDp?=
 =?us-ascii?Q?UcAUYStIgKur7+0wlD+aUPUPt1noggoUxT+KTXREBUbsDa1X1aGhasWvmMZw?=
 =?us-ascii?Q?mmShNJaSIfz6byztLMH6/AmIFUZZ9NuL64fkIOKLg49/3GWJ6Y3kSVUV6WJe?=
 =?us-ascii?Q?VR8Mlx4FOyMEoT8Th3Ir+NZcXvuuEmDnUa6lkrWRJqDgoBhSwQ8zpoUcbdb5?=
 =?us-ascii?Q?8ojGmJecRafa1B8ycvzdI99PTLnhCpjffOCYdlttYS2iyUEpqC1K+KRbSUJP?=
 =?us-ascii?Q?Ga9LYi2YWv0GAdeN4H7wWNhplP6JdxrgB3RRGwdE3HILGaK93w=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c40f5728-34a0-428b-018c-08df597c3bbf
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 00:50:22.6415
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7251

pm_ptr() is the modern alternative to #ifdefs: it allows
PM functions to be compiled and typechecked even when CONFIG_PM=n,
and makes the code a bit shorter.

Signed-off-by: Victor Chernyakin <chernyakin.victor.j@outlook.com>
---
 drivers/hwmon/nzxt-smart2.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/hwmon/nzxt-smart2.c b/drivers/hwmon/nzxt-smart2.c
index efc78a8f58c8..bfc5fc85c729 100644
--- a/drivers/hwmon/nzxt-smart2.c
+++ b/drivers/hwmon/nzxt-smart2.c
@@ -704,7 +704,7 @@ static int nzxt_smart2_hid_raw_event(struct hid_device *hdev,
 	return 0;
 }
 
-static int __maybe_unused nzxt_smart2_hid_reset_resume(struct hid_device *hdev)
+static int nzxt_smart2_hid_reset_resume(struct hid_device *hdev)
 {
 	struct drvdata *drvdata = hid_get_drvdata(hdev);
 
@@ -807,9 +807,7 @@ static struct hid_driver nzxt_smart2_hid_driver = {
 	.probe = nzxt_smart2_hid_probe,
 	.remove = nzxt_smart2_hid_remove,
 	.raw_event = nzxt_smart2_hid_raw_event,
-#ifdef CONFIG_PM
-	.reset_resume = nzxt_smart2_hid_reset_resume,
-#endif
+	.reset_resume = pm_ptr(nzxt_smart2_hid_reset_resume),
 };
 
 static int __init nzxt_smart2_init(void)
-- 
2.53.0

