Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797209424;
	b=SJBcaTCUNDfnSy17itzNXdHxhLT+2KH6v+hhqI6jsWWrbbLnxVz2Q9pN8zEXNG5lfYGI
	 Rt078fr2jTsXQy6TgpyiOF6AT4qRBT+BQR+noFwaFub4KbZw68pgyTxXVtW5cHMpe7f8q
	 t64geRv7Zr/4f8F/oPrJIaLxz3ApgJ5XZn2vMEtlEUOdrOxHz+QyctR2JTFRB5nRhVHTW
	 vwhl069UM/2C4x6zcyF05NxQyZ3myLa+LzptmCtc8bSFmRDe/mjN2IwnVcrRSOboz6Vv9
	 3zqImhZHPwYfn8UDVB5Rc1NCnDchU5Kz9bL+LsJsKOsEpYUjAvqIZmTBLM7vuoDFJ6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209424;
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
	bh=bv3ICpx/TdYOicmBHGRcVZFqSi7skHuybzpbu8Fiazc=;
	b=3yudxUQ2Y7gptgnO/1pFOD/YO0VShlAlD+Rfna4xfjZtvrzC1hQs75vIMHW+kY6o69bp
	 yjAbugySzBSuegqxjh9VeNcaPqhNX5Z2LMGs5jJOLYmMSpaEXcP27gELQfo70hpckN7Dy
	 fgABLSCw7t38lrjFfPwpMFds1rFK8Hd6xFIJkuBQOmed7jSxYwuYaYp9jApBskxdV5ul7
	 f6a2p2pPeREZ4b3GyT0IIlkbOlse41IjzmAYFqD8Nn7By6Mse+5xZlKEeY10dZspF3HhZ
	 Qu9AwUkSJRGKqUtWOh42c0Ctw11CILF0t13xBBiRte7fs4WXOO1GYq6n1Z6tjHH80Cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=GrCVGxAP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.37
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azolkn19010037.outbound.protection.outlook.com [52.103.10.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7B8606A330;
	Mon, 14 Dec 2026 00:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B7B8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=GrCVGxAP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zH/QebtI/zm4riEKXp7lVBESPWHuuXPNk15c/W98fSth+4v8fAc7ENugKbKsyGlwbG140KVrjcRBG5yU2cxrU+SvmFxRoWGuj7unp0pPDS9DZlmngO2hQLtZtFRG8ecrn9VFfssX0u4rZxoKBqYCHMwQeKQ2yl5yRa0nF52c5DJT6aQUmPunpZMbvPwJS0qGtYDl8TTfMOrbpu9yDPcAEDZZFtE4URNb6TFo2AP0qt6yA/qitYzKIhHzQZuFw4oKHRSDlETf03uvioTK2JmlkfyJ3KHYfaq/i12zACcirSSoAGrQJZuAaANTvG3yjXO98ke/50HDn5rMEc3vp08zFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bv3ICpx/TdYOicmBHGRcVZFqSi7skHuybzpbu8Fiazc=;
 b=IG9WNmlCRVR57o+dssOlK9tbTkzrwZLQGk/lgVEBL4wFp0wX5Jw3SBg3XXcNTtDQ2aNQnq5TXjYSFdXxo9uipDlCKvHaf29pUIoNAV3sgdoUG4I4m60IpFh6Y43osnaEfuehBcUwSmYXqPRq92e2SeKNDuYPEnP+32QihZGpfB9u/hKnU3f44Of2c30V9EaMpkUUzuCZD9EoSthDUDhDGXVKQBSyqlceWGy74XAMrfC5am4ZcAQq738/B8itWfY22S1aXTjiypuOEehmGnX3tyOq1B70Fr/YNAiR8bx8pRsBVpF0S3bxxlbcWSPlX9yuyOaXGm0y3gAg+KBYGB2/qg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bv3ICpx/TdYOicmBHGRcVZFqSi7skHuybzpbu8Fiazc=;
 b=GrCVGxAPrbPcYSQKmurf8+Y6FmxAH0Nl8iUJ2UmjZgjevJadf2hk6rxI9hqlVNDLLU9gMhH37vwTgsmtgRGIghLqBene0o9ExqarSRmrH0YFwyIEReSBQTvP/eV+Alr6qM9sh1PCXt/Wyt/ht5YcslwWWpLkKaAA5BPTylraJoC9/EeyPnOlM/ekPg1nh7kcHBZNrZF25rAb4BO4kNsTBY3vgPHsxUQMQTOjFpiF66tN82DEkDELsLtt1z5KE7EdtDJH5Ha0tF4kp98AU/+NKd9Zw3BwaYwvi/NfxFongEF8xFGZ8cdGlaH/Hcmjf894Q1WnHlZgPVHrQilSsdHY2g==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by SN7PR12MB7251.namprd12.prod.outlook.com (2603:10b6:806:2ab::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 00:50:22 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 00:50:22 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: Jonas Malaco <jonas@protocubo.io>,
	Aleksa Savic <savicaleksa83@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>
Subject: [PATCH 4/7] hwmon: nzxt-kraken3: use pm_ptr() instead of #ifdef CONFIG_PM
Date: Sun, 13 Dec 2026 18:50:00 -0600
Message-ID:
 <SN1PR12MB2528AC2EB1B30EEF4F38E881A5502@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <SN1PR12MB2528AE7ADF2DF0F438CBE64BA5502@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB2528AE7ADF2DF0F438CBE64BA5502@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR03CA0376.namprd03.prod.outlook.com
 (2603:10b6:610:119::23) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261214005007.512906-5-chernyakin.victor.j@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: 68f78928-8352-4089-5c4c-08df597c3b59
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|41001999006|24121999003|22091999003|15080799012|23021999003|24021099003|19110799012|8060799015|4140399003|25010399006|260925184616899003|440099028|3412199025|26121999007|40105399003|52005399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?VwGNoBQF58TCwxk+LmAJ2fPu3glfJ3CN4HMkQU/YWT84nOZYanEL6EX5yqcq?=
 =?us-ascii?Q?tlwCidIdyqyBksiOsI0xwtNLFGZbmr0hs3Cpk1eOyadywN1+/uyH4/TjlZp+?=
 =?us-ascii?Q?VYgd8wmIJ6j+ROSUW7r6htWYwp9HOnqEgc+RItTjENuis3OyEkr5DRnJ56OB?=
 =?us-ascii?Q?sfF2CS0fqbKbg3A9nexjYcZN3ME9dJOthgPPMMx1VeOYbuwmOGtudUgKMc6V?=
 =?us-ascii?Q?J7mkn1F2k5VYO6S9mo2YtrLRPQUomrAP7ZCMM5HNe8Cv0pDNkAPg6xjvyNSe?=
 =?us-ascii?Q?TLA8X07TpOtOYoXJ+KXU1y46bS+nHd5f2sGmvPhbWzIDkjj0NAwvnxCPGrU3?=
 =?us-ascii?Q?9YqCqQ7dS0edGiuLdKdHXpKHaL+JrCoDMfOaLHxwtbkqWQJ9qgDb+fVuIagj?=
 =?us-ascii?Q?Rzuv1SYPpRoufXBaliDTqZCj8+XQjCiGHQqPKyhOpBmM+CSNx19MMMJi6v4y?=
 =?us-ascii?Q?Xoj825l4TTJEYyeYHI1/T3a+d0T8S1+wGVZNIaggoXKLxnsED/1XW5XfL1hI?=
 =?us-ascii?Q?1D4Wf7U9aCXyBUlMIm6RKC2SdZNXxpUAtTQ/4QxXDfL55llKAvTytZwt58CU?=
 =?us-ascii?Q?qaITQOAcONN2/i2pbn3V9zRbQGtyfpRs/CNMAs6AbnKr9oRIF6/FMm6Xx9Oy?=
 =?us-ascii?Q?HldNVIwIQ8fwNmvaUxnCQed8+vm7f5dm0/NgbVmBMffK/OIkqQIDtPArPLwG?=
 =?us-ascii?Q?K4BWlMRtlOpxvilmWnxkgr214yPYcJ//GrqgImpoctQtQm+BdiDOhmfP21Be?=
 =?us-ascii?Q?FD+hirfg5FXUisYcYIE8FDIZu/UgUI0vc/MWavmBeLsIitAo0tdZIeQgknT3?=
 =?us-ascii?Q?xByK2Vulr9T02/ZOh9kOJN2IrftlRu6lklolyDTW2vP+I0sA7ktiDm5dk3aA?=
 =?us-ascii?Q?tIxBbJ/Vck8xOf7Gi0EPfSzqgTWpSoB/8L5sTZpl6TwW1helFW5lv9MRk9CD?=
 =?us-ascii?Q?yeSqWAAVvP+qgV5sH7nt3Mjcp41nSTTFoW1dppNmCVH3/cDrceIGW3CjLh3k?=
 =?us-ascii?Q?zPOdrrO2GZDrCnhxs92lQ1m3EoMe2LvC/IXDg93Ueu5mXwJpOp3qV54NWdy2?=
 =?us-ascii?Q?X1CWTm0bzLOQqRwzyIXYxIm3avahTw=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4asFv17onKDf94pxuFYvX1WrNydGG+EMT/0G0EoKINj+p8kyP3nEpsAVGg7W?=
 =?us-ascii?Q?lN1mwUSpU3Kr/wdPGqAlmUgS7BBYWRIQuvM7W6ZLkhDpRqDXRe6eqRbAKNMX?=
 =?us-ascii?Q?FjWXKHeXVfgsW8Marm1BjHnhBIsk6LC7x8jnwCaGpcxtDG8ANN9hOaQf5wrc?=
 =?us-ascii?Q?ZfZNU9Ep0ozbeTGPA3KpYNrcnIuxdnIlwcvUad2detAsR2zDyMcXE3lMeroN?=
 =?us-ascii?Q?17Ob9r8ulbkxyOiORSg43b3uCVqxOBfY/PoVxENiVeXK+QuxRxygDg504Mbb?=
 =?us-ascii?Q?BU6aZuooYl13NxhO6qrBypW75XejuuWTZdK+oBjinCrpfcHRE0wNr4GEicse?=
 =?us-ascii?Q?st8qgueIWMEWjN2TiOG1UbLM1J1G6X/YBlFn/xuYLrjeEJnrMQS0XXDloIfN?=
 =?us-ascii?Q?ZGZSlHDIPlfKhLGt4xYXBlkd0yDRF3jyAALdgsMtU87wZfwzDp84pvi3y405?=
 =?us-ascii?Q?iSx/10dSp8zq3PgfV+8QZadmMBlUdDZufd2vG+huFZx8RbrqQDM8RqiPxtgh?=
 =?us-ascii?Q?H58oej+X14pFyUBNiOagY9Q7dDBJ/HjhSSffKkye9KPR3qDLW+0UPzsULPOq?=
 =?us-ascii?Q?1/QxbA2um4Q7dAI0bQUu0ewTnHP/i+APQ7S99gPoEdqDuCn2mI1lYxmnQKvD?=
 =?us-ascii?Q?H99BbdL+95zdOSBCiBp48edzUCgRzyI58zfsY1lp2Uc8n3f6NfDdXUTDn0HN?=
 =?us-ascii?Q?ATvFBlKhTu1H+bKfouRke7eAnry8wyLAp1J3jGbpZHYX2OoSPKqEzR66K4HI?=
 =?us-ascii?Q?QZG8vFDSAAZsafx4cNuiU0wgdCrc1YdtuJ9vaWGv7cdmtG0TkcHAjTewCS6u?=
 =?us-ascii?Q?GssYB5sdU49DHWOIVAswl0V6MBLpAakmlVIoJ972X+d9pGpx+1xsgt8e8JcE?=
 =?us-ascii?Q?06KheBNM3B2ehHncHfR8nrean7qxFpgnYorzI0/F7Q9OSc03dhIhE9QHWPDk?=
 =?us-ascii?Q?1CatqDsrOhcGkGZTxyhJjMZFU7CsXWVK3BqDnRGurtuCj2SYLfbQellkq5RQ?=
 =?us-ascii?Q?SPlckvygrqWOhR7yf9ZY3rNDXeJpE0pgXjrzp29XsXb3Je7zlPNRn0gsGlH7?=
 =?us-ascii?Q?oXQ08oOQwHOZp+5ZB3Z9J29O9LrpE3FgvaLu/Gp0kPfAIRhS3WlaqMlT7b5X?=
 =?us-ascii?Q?CZ/mjRdUb19ZN9MyXR2P/LdKEc9HA3jlhRZgLUqCpDVP5VK0Y/vluNJhKSNw?=
 =?us-ascii?Q?YrMgbnukDpDeoZKrgEK1/TKaET86mAvuU965gYCnAn4/P07SwLyRboOqjk4g?=
 =?us-ascii?Q?sVAIjTGQLW6xePJzvalbb++qsDMVapd8KUe1xSsPOhz2+956nR7kpFtb2kFD?=
 =?us-ascii?Q?m7WenICrdUwNf4T7r+U0RLdaIPhzxqFrFM2JbnEhoSbpyS8nxhhKY3N60kwG?=
 =?us-ascii?Q?HLnAQBoDpieoFIs8iR72YJO7aYbEXqi+BYH1LET+Xbn6ODYoig=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 68f78928-8352-4089-5c4c-08df597c3b59
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 00:50:21.9219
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
 drivers/hwmon/nzxt-kraken3.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/hwmon/nzxt-kraken3.c b/drivers/hwmon/nzxt-kraken3.c
index a185e8b27532..7560684b4085 100644
--- a/drivers/hwmon/nzxt-kraken3.c
+++ b/drivers/hwmon/nzxt-kraken3.c
@@ -836,7 +836,7 @@ static int kraken3_get_fw_ver(struct hid_device *hdev)
 	return 0;
 }
 
-static int __maybe_unused kraken3_reset_resume(struct hid_device *hdev)
+static int kraken3_reset_resume(struct hid_device *hdev)
 {
 	int ret;
 
@@ -1012,9 +1012,7 @@ static struct hid_driver kraken3_driver = {
 	.probe = kraken3_probe,
 	.remove = kraken3_remove,
 	.raw_event = kraken3_raw_event,
-#ifdef CONFIG_PM
-	.reset_resume = kraken3_reset_resume,
-#endif
+	.reset_resume = pm_ptr(kraken3_reset_resume),
 };
 
 static int __init kraken3_init(void)
-- 
2.53.0

