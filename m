Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797209422;
	b=iRDqS78VW4V5DAPxGjFIIPPUA0PYrmts3dcJXUjriEQCig+5FPOCGqt0fp4xT6W9Orqq
	 qZQHdJDuLPZJAyYY6PTxCJSl3JCORe9n6JNfHr41wkP7l9QT3nAvmWszv/QeoLyq2abpW
	 HhxzKX/4/dhpGI0XvJbzH4XAWwZ094tJw1SEOBJojuieodCWmNmsErKDfUCwXtKHpO+GI
	 cRCdylyiXyXPvSpOXov1LNvrN1fIBdxUMpFsoHC1eHhrP8cTR3DPQZWpzk4dnCggy0Io3
	 STgqlwbpKCWpihUXpKQuHbT+T5ZL5ADf8MT57WlywlmozabMsSsKDuKde32KIWue1Pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209422;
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
	bh=qHiwJ4usA81S4n0UggVXSRFevDGgaG+iOSY95hOlkXY=;
	b=2U6IGDSZkuek8EG1M3vYVt0LF6SCYaD2tpsPhXxw3Z5eoSlX9MWo8PAWUhK/k2nFZVaB
	 oJ0lY8wMMeKdxuU79D/KJ1qUN3DUjYXe5dUPSc1H69U8wRfqwIcLtAMohhn0oq3n+Uy6l
	 /HDYYtK+LVSBBkM+5VibpQWjJKqPKfUSfTjtyxe1bigPkhZ+uWxALPSFU9+2+We3xnGHW
	 nJj8XFFsttJHd9SND7AeNHIS9RpkA7nCW3iATlhhnyZ7MoVL82ZyXKH3m6/kOsfHgwvP9
	 rM8Lh2U5J/2SX62Wh7LZUsYWa/hip+6vZ8h8UfVvL+YnzbkIS5L1ZflTTMhlmq4SlxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=UrobQHQz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.37
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azolkn19010037.outbound.protection.outlook.com [52.103.10.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62EE1606A32D;
	Mon, 14 Dec 2026 00:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62EE1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=UrobQHQz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PVRxqAKTh6QUziVg26H40e8y+G1BC+Xp+i0hDO8pUfxe4Nrs3gMkfxdoUkEaOU0Y8KCNCbBP8sW88jqiLqqJBlg4hPxJVdYgubGRS+Qc2m35p9fPo4xDZ4Mo9rguVHtH2bLX+c2xJSQUdCz6eSyKTaEdWq5v4VvHeu34shVndk4PbjbNs/Wtc6ELpxK9YC8sRF3RjaeYfNRiSPjLoEdBrU2CA4KxnrEoWX3Rn2bbgaw2WwsUceeR195qdpeAR/ljE5vRmkOyDOLRdSB+hLxc03HpeF4CNh6dkHjfwCBuwaypvroJLF7NiQS/h3W4W4iW2oW7AWLmX1Q4Ajl47Ufs0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qHiwJ4usA81S4n0UggVXSRFevDGgaG+iOSY95hOlkXY=;
 b=gCRID3JbIeCHNY3NUuYxDppQQDJo2m8fTmok06g9OA8AlDyn0E+v6RVJD9AhVneWo00aMYUvGzFHwn47umQbByhKzSgQ+SuYMNeUMGMkK0L/KTcfAouXoKuqR6ZWazNahb8dCUuOqz/VPE9UBgXGQ4oHESxH2/Jlp5AZj9sx7dr7FnpHkp3nLf6+UAOS6VgCeLcjDcLDKF0LA/vZL8tyGB3doNTVuSUzJzQzQqgUkcPXqaO/1fQk75mgI8v8+Sj4bM9hPCsBMBU3OxdbsqK19/LW4zoDLpFC/i9ddRFNp0Uh4rwsYXafW8YMxMwEnf93Rdh+Ji/iTFp7SgC9KQzu6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qHiwJ4usA81S4n0UggVXSRFevDGgaG+iOSY95hOlkXY=;
 b=UrobQHQzXTiwp5RiMTil1GwbycqiPimrZNh7ZuLRAZiO4ZLuMUELBVTIcF18GRorxNGcXW5tNItnkTQ0b7WsJu9clNt65iWkk0z4NNzoNkfsrBo+6axgJgRd4sFlA0xZTTT7K59EgQO+gcqg/v08+YgZCh8i67Oz3jE5v3b47M+ifD5WKJp8f3swKrY6XZn5j1NG0wE3RV6yLgZ6xJsWEMetvGR4XsA9cxY5lWTatPrXLLEetZcAuAO+P54EEW16NyiGBb+8fwLY63N8ysD8McwWyaOgdV9vmsgDnJRDv6g2HO7gsFXSQXfj4PICeVlINsIMfCaTGY4T5s/+/cOHjg==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by SN7PR12MB7251.namprd12.prod.outlook.com (2603:10b6:806:2ab::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 00:50:19 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 00:50:19 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: Wilken Gottwalt <wilken.gottwalt@posteo.net>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>
Subject: [PATCH 1/7] hwmon: corsair-psu: use pm_ptr() instead of #ifdef CONFIG_PM
Date: Sun, 13 Dec 2026 18:49:57 -0600
Message-ID:
 <SN1PR12MB2528FA52E0C64B11F12EB09FA5502@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <SN1PR12MB2528AE7ADF2DF0F438CBE64BA5502@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB2528AE7ADF2DF0F438CBE64BA5502@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR03CA0376.namprd03.prod.outlook.com
 (2603:10b6:610:119::23) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261214005007.512906-2-chernyakin.victor.j@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: 4d1c4306-1479-401d-a9dd-08df597c3a09
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|41001999006|24121999003|22091999003|15080799012|23021999003|24021099003|19110799012|8060799015|16041099003|4140399003|25010399006|260925184616899003|440099028|3412199025|26121999007|40105399003|53005399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?0yZ1RUFs6yoBpxvC9fS8v3l5k7jY/X6PIEsrKfWKc423Y3Upl6oNibzqBRcM?=
 =?us-ascii?Q?UCtxjp9kTAbOud8pGAb5H3liDYKC/e2UOWVYVQPyYF2e3q9cqG5MrqkMfKLX?=
 =?us-ascii?Q?1caQLu01s3cYrqghvEQppqhbLhYanL3nZINDwMhDm0yjvHpmRJ9VejXbZmOE?=
 =?us-ascii?Q?eIBguTXXuafSP361ZWTc6I3U7bKOARnxBfHyNQMiiNEDVWcMaMFjB57WeuTJ?=
 =?us-ascii?Q?I/ePlt+DcJISMhdQ5wT0RVg0dkiyA2TQylms2Ubult7oO41gV6itXHwNVlUk?=
 =?us-ascii?Q?Hpe5N6strUrPsRsJzLGv3yNT49lIBMfldZ92Ag23L3fQoJcp1620dk3xeiL8?=
 =?us-ascii?Q?5tDwE3CNhzL1LyWZBHAL4H80la+69fF8WBdRMzY19nUd3Z8DL3e9wNPZP8Rz?=
 =?us-ascii?Q?znwZobYXhlBZ4LKQwzicAfRhTVPS2+urbtFSh49scBCojii/mLwKfa+fx52p?=
 =?us-ascii?Q?a3wSBjDUqsghegMbfxrqBgOjO6/wMeuvJDV34klLxjW8K+UjDeT5FpXn7hnF?=
 =?us-ascii?Q?9mkxe0U1/DGhH7wxOlMhv5z7WW8wgTdRPhM1DUHlgFSumEwoaCmSyVbC2jw5?=
 =?us-ascii?Q?Kk/LBUI0gQh5MALWE9Tb3SAdjWRHQHL2hqJau9vGEi1NLl6RrPMH5MXcQzoz?=
 =?us-ascii?Q?9LfBbk+/mWr8Cx1hDuttQw7zdhG6zRGJZIwSwe+k8SOJNwLb7Ul2/Nt0BTyP?=
 =?us-ascii?Q?TqmVX7X6D9Fl1XeL1jQFiZLLOQkpets0P1Z0f0PD6N+xCvTmRVvnjSnF9RWH?=
 =?us-ascii?Q?e8zEf+oi4sgDES6x72dM6A7AMvRcEwSETFWFvpTIHx0iU9JG0eWJ3a54feT6?=
 =?us-ascii?Q?88C6WfSUiD8wIZCz8Yyf2bazXI4K/KK/zB87HgsI63CXxyBoYAozv82bkSGa?=
 =?us-ascii?Q?GywxiENQokCsyw+jKX7imKVMfYWKgISJoEn6VtFJB2GuIf59GOK/nNZkVAKf?=
 =?us-ascii?Q?OajlXGlZEn7H6qva+Et08DCjgMhyiQUcER9hH4Leozx0ro/QYOTIwADb7Sar?=
 =?us-ascii?Q?vtyNxI5kk9RgIMbEoKG33qhobrFK/jUz2mFBJL1SJnh6k3Ksnnio8M8e1Kbu?=
 =?us-ascii?Q?LekyyITBCX7lNgZ2B+RWAkzeof9v+E1wtPU9/P3TtvaXjDahaZwRWvRqr/hp?=
 =?us-ascii?Q?47yrN9nr0pkB?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Y4L57MYar27f30luKyVCZ8akGon7JT2G6agbwm91kAumRRNrLPCEmY+q8J6s?=
 =?us-ascii?Q?p5Ru/ImsFv+4thleSMYUnWtsKjHmi8D3Pt+SlM7iLQEFHo+YrwUABy2HuK7S?=
 =?us-ascii?Q?aPSVa9rcOtiUBdY22UZuFC26wsBkqw6oT+C+GSgB9ohgbjtcEMpQSsquAajY?=
 =?us-ascii?Q?GojB6lypehZIb/VV7l34LJkPwTHU2aXo+/zT/e+G9QqSLKRiqy4c3AEMC6Oc?=
 =?us-ascii?Q?le6qtZqT386vrs/2mCf3JglXWX9ZHvBejMaPz+C16/5gBHK8zmCoxsSEtBPC?=
 =?us-ascii?Q?4ph3z5QcBvx9szwDIlvulKxhlKPcwBHf7bcXuepJLQRdV/tNVnWSSq0XYwYN?=
 =?us-ascii?Q?b7bSWkBwqBDov/gQnMU49kCzHq5iXitq+DYhOozg1Eu/BJMRrMysr18fdnnb?=
 =?us-ascii?Q?FuLBCiDOW6l16BrWhRanu3WvY4l9JZm6dlSnhn3FhDJwBP+WrwJBHV87LLx2?=
 =?us-ascii?Q?nnxzvVMphDf/Zd6vHTYuui4XPNKKreviLQKKnWvcPyLSi1Un3j4P8xkV3lgH?=
 =?us-ascii?Q?Iy8k1pgZuoZqxexjM0bM2QJp5wcAaK0qhwCLM7IXXH/fTYvYcg7oPqyv+nkJ?=
 =?us-ascii?Q?qSpgF21/rhw8ftsAgMTY70lQ8YnHjcpQjAQN72zhXdQ3Ikr33Ppz7vYvy7/d?=
 =?us-ascii?Q?eSo4AIgcJHfH07f7XzlsdEKE93YzRL2oVR6jPSiN7SufoKaSIPF68ZfblgO6?=
 =?us-ascii?Q?ew9IGNVHbc7V/RkrzBilEsw9oPVti2UdsKL7uKpWC85SJ5xRuGEAsN4aZPTa?=
 =?us-ascii?Q?rKE7z0SNI8f608qmzzBI+Hp1vHdtesjEZLI/4t2fBH+92Y+uk86pxsNLHzPs?=
 =?us-ascii?Q?A8aNBXZYLXSyibXx2OlQv6+uf38g30KybO9w0DPCnca7Edxo0uh01singcbf?=
 =?us-ascii?Q?UY3Hjs49+pFREFhhyRPXyLH4A8ElCVDI9h/KEqNph+K/HeDG8nccbAIeT4e4?=
 =?us-ascii?Q?PKvvxMQ485Q2BOfTx1lj8/Rhr7zSjPEy0+4Exnm66qQTHJ9uk5Sk6Sld3bth?=
 =?us-ascii?Q?i2GC0ZqZvC6OWNEKCh1zuG0pqz6jIsKed2jH6Hnmcq/rnm8QYVgZnZGA1HIS?=
 =?us-ascii?Q?1jpLRD0KAGYhUqV5bD2cNWhMwG+s94GN+w1iXDVBvA3kx0XXm9pDRax3fid5?=
 =?us-ascii?Q?1M64N0xnTiGlNLYV4ObPewkYQ9Nlc1EMNy8RZT5deUNt7wVVwCtKmLpBNWWa?=
 =?us-ascii?Q?A3ylKCNe5WbkhDkr0ii+uDc41wYfHkv1zK0RTmhavLwxuTvaIee7FR+CO6cq?=
 =?us-ascii?Q?HSre3LPxdGELR9YUwMP9lugxyO7u9+F71xUJgNfPl2mAJXJ1eW0EFGVt+rwz?=
 =?us-ascii?Q?prWyaCxtACyTi00UcSEZArNOEnDW0F5yqb5+62dzxRWmO6jf53VhWoepgn73?=
 =?us-ascii?Q?FEGu6c9gcZLAoJSJL++TIOnFs+uSXBtCmKG1h32gfNZkH5LzCw=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4d1c4306-1479-401d-a9dd-08df597c3a09
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 00:50:19.7211
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7251

pm_ptr() is the modern alternative to #ifdefs: it allows PM functions
to be compiled and typechecked even when CONFIG_PM=n, and makes
the code a bit shorter.

Signed-off-by: Victor Chernyakin <chernyakin.victor.j@outlook.com>
---
 drivers/hwmon/corsair-psu.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/hwmon/corsair-psu.c b/drivers/hwmon/corsair-psu.c
index b545461d4ced..2d8c07131821 100644
--- a/drivers/hwmon/corsair-psu.c
+++ b/drivers/hwmon/corsair-psu.c
@@ -861,7 +861,6 @@ static int corsairpsu_raw_event(struct hid_device *hdev, struct hid_report *repo
 	return 0;
 }
 
-#ifdef CONFIG_PM
 static int corsairpsu_resume(struct hid_device *hdev)
 {
 	struct corsairpsu_data *priv = hid_get_drvdata(hdev);
@@ -869,7 +868,6 @@ static int corsairpsu_resume(struct hid_device *hdev)
 	/* some PSUs turn off the microcontroller during standby, so a reinit is required */
 	return corsairpsu_init(priv);
 }
-#endif
 
 static const struct hid_device_id corsairpsu_idtable[] = {
 	{ HID_USB_DEVICE(0x1b1c, 0x1c03) }, /* Corsair HX550i */
@@ -897,10 +895,8 @@ static struct hid_driver corsairpsu_driver = {
 	.probe		= corsairpsu_probe,
 	.remove		= corsairpsu_remove,
 	.raw_event	= corsairpsu_raw_event,
-#ifdef CONFIG_PM
-	.resume		= corsairpsu_resume,
-	.reset_resume	= corsairpsu_resume,
-#endif
+	.resume		= pm_ptr(corsairpsu_resume),
+	.reset_resume	= pm_ptr(corsairpsu_resume),
 };
 
 static int __init corsair_init(void)
-- 
2.53.0

