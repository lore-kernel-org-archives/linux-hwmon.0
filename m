Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797209426;
	b=3WHaNVg2RMomXubQeZNHuY1leI7RvPDILXLuolPmj93gSDRC0zh9N1i0WStECidKqrkf
	 lVviMlvW4anThmuVFkqTUFH6avmYbrzwpPBt1gxz59Z3GtqkxxP+Fk84oIeahD+NYDot4
	 Bm+ZYFy23Ad5W5PXwVMrmufVLXBUlJ9UfMS2BB/MEDoZqUyiu6iYWYzjENSDbK8adxYkQ
	 xiGXMREsWyzbvWb30tDOcb5sGMtNCMqhZ+XIBp/bFoQiBbTm3KOS01UMKchzbzVZs8yzk
	 xXrUDsBNBDrnFCPjsf7eH82cWZIL3ufH46tWle/ZJcPf8AjjBzi/nhHLfnjJPVtvHAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209426;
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
	bh=GMTaluojZdDRemciJf/pCCEXBc70YdyG0ePy6uH5RJw=;
	b=ZkLB2dD4vWpytwe5GrSfcNCpjcx3LixYN6nrikxGRvKssiKhPMFEltg2z9USh1ZgkobD
	 bYBTpONbhN+2Wujm5XXOhbZzoJ9UtTrSExQToIMMjPFZN3S55qxtsswOO95/BPgP2Manm
	 NzapMlRUeaqk6qkKEwmaek/ZWf5tU0NHOJSeLMt25pZfV9RM1ArukPcXKmpCkH1ysgH13
	 JTdta/gCa7YmLvG7wqNI9Qzo4AicyVboZpGimf89UTe3sCTqM4VROqgKxrBVHJN4rRp3N
	 JYYl+2iVCRXnfXlNWZKRD0dI+8yNQQbYNeKOwS4J+1cOT3dHosNmYL8dG+WZ6+3QbHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=gD2WeBGo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.37
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azolkn19010037.outbound.protection.outlook.com [52.103.10.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18722606A33A;
	Mon, 14 Dec 2026 00:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18722606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=gD2WeBGo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sq6PnlbCUxrZzLjm+YzLZyBp5DwdTaQRh+kPxxEYLYQdqEqFtSOsb2oAP8IrZeXNYbCsw7m/nsmAoMB4EY8/UQhqJKJD5CHnwV+H7XbVCdATDXssAiUmi0YlY4/IEj6aa9wvN/NkJocqR79DgFjWHmiH4iM6a1WAhKGOg3XYTjI4iMlR60Abgp+85QIzkQW8GU0u5HabatdWkZd8F/XEMTNLAKrVVXP9kMjvHfl8wqZhWCljrByjIw4dQrt1UyHgqq4BGcxXNRhn18xJ82ZXwh5ZHxxPX6LcR1yep5yIBR2svfCniBqzypwQLOLwqC4u4pyeafg10j5FPT/1mMbd8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GMTaluojZdDRemciJf/pCCEXBc70YdyG0ePy6uH5RJw=;
 b=d1gteDxF1sef6XYdzQuRkvmlZJBlP/snRgTv1lDvIYcED6blKEkFsU7NBeGZukVxKLrpChiDmJalU9+yw4HjHi9PUKWegkl7zuQaTRuJiMcnU08RyjsqZ7E0daJd+Nucz4BA9U+Mwo7i2OuNMTLHTXiFqBZ08IRz6NtTfXojpRrI5tZa+xgv5cVX2xjNuSnwgBbMG/ow3WlMUCkmprhRh/YIvfcB8MpF7c4yX4A6I/gu4ziv4XFgCpYC3cqa9/25JBO6APBVH0pg1mFCEMoDcIJwLdrLNvqiSsg4OrF0ltbueLtM8Hw5LXR65RFQIg2clgJJJekj04BWn3QoopJ7hQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GMTaluojZdDRemciJf/pCCEXBc70YdyG0ePy6uH5RJw=;
 b=gD2WeBGo7tHKd/6gATGgMf3ZDp1vyjg5R3FFdAOVvxJO0pjCi4DJwsqmDrrt3EXRAGp/P+5XKYJ6mlO2UuaocAM0/SPRjnm1rKZLp8OOzja3LFDCcq6WPT5qk/cRLAMAsGFIYi7WpSf0/lTkfc7mGvyqF2UCaXIVNSkaphzY5Du+PqYwUOwIoAtLMPNIBQTIn4/CfesggD3CLFgiQdnBhOiHiVRFZ81BxNzNuGIUax+7WVQIF1NwGR0U3i+XAPT1K5qdduwaGcS3TJ6emQ4t6wTAjQnsN00V0NqBrnzX6XDmKSNhoU8Rrvt/Wxjl/KUdBWU9z4x/cgnYa/z54ppNuA==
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
Subject: [PATCH 6/7] hwmon: w83627hf: use pm_sleep_ptr() and DEFINE_SIMPLE_DEV_PM_OPS
Date: Sun, 13 Dec 2026 18:50:02 -0600
Message-ID:
 <SN1PR12MB25286C520A760BDBE2C991C8A5502@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <SN1PR12MB2528AE7ADF2DF0F438CBE64BA5502@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB2528AE7ADF2DF0F438CBE64BA5502@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR03CA0376.namprd03.prod.outlook.com
 (2603:10b6:610:119::23) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261214005007.512906-7-chernyakin.victor.j@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: 6cbcc24e-71d2-4789-34f7-08df597c3c2c
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|41001999006|24121999003|22091999003|15080799012|23021999003|24021099003|19110799012|8060799015|4140399003|25010399006|260925184616899003|440099028|3412199025|26121999007|40105399003|52005399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?eEe75L6o9QwENbrPDiPNId8UZ35TjKygKlFXsOL/6SwUM/0BN7TrO64Lzgfs?=
 =?us-ascii?Q?q6hJxtd6vM3sTg+MPD5h1U6AG7OA/Y35z5ysyrM/jnz0WmCWl4UxVryT0EDQ?=
 =?us-ascii?Q?LS1sc/KwVaLzGgUqHFGEfIQR6GY7iHpV2NTmM/537Qr6VYYOzSwqMYggvX/F?=
 =?us-ascii?Q?E3xGJPxAFqNp9w3InH6G0+H6lUuin3XWkMRdtVZ22wBZRJwcAcL8Tv5efVi5?=
 =?us-ascii?Q?XqrySSXqSyqsindo8KXM1yWZkV/OB8kpKjTpC5S2q7OrbRSUxvU766vPQnMp?=
 =?us-ascii?Q?rmjHQ+paZKfUuJM2ImMmr2YOKFyNM21B9MKm84XlQ+RTXK3veQ9b7SMrUQPs?=
 =?us-ascii?Q?Z3Owk0Mgd5h7qJ2V1DmZEhUw1HoB6S2Evb3JPnt2HsPMzq+0GCWLBIRlw6yG?=
 =?us-ascii?Q?64nXtPzc3ouYFZVLWE6knGbavcfewWY19HUn4BvfxvmLOPy2VVncWl9x9ftW?=
 =?us-ascii?Q?hagm8jt4oqby43SSlYCn063CBBv+SjQN6A2dwDaAYs6n20+o7OX/Ux0Y6lX0?=
 =?us-ascii?Q?g98sxSvmOBcrYyMjDuLOdP+VZqpy3YoWFL29elRj2q0DrNbaI4IVkWhMB2mM?=
 =?us-ascii?Q?bAMD/gXKM1HXCoeDoq52vcwU2ABmqFGmljdrxZr48JE9wqAKN9Hc/lUtNnoT?=
 =?us-ascii?Q?Ze/VwJb9ejxg1cIBGqF0O6nblmGxR9rTqQWPbJXIj3+W/4LU07VbzBstgAkK?=
 =?us-ascii?Q?H8TpRILm3NjofJlRH2e+c+Jeob/qkPnesGfJ4DQBcAWBIxL80bB0ByVDeQnl?=
 =?us-ascii?Q?oa9FzoJy/td63iFRZAOAbBr871+cRzAM2alNMSPRbn2E3XldBV2E56MFvciw?=
 =?us-ascii?Q?aKynKlOd3TM5jwRsgUxQNlAJfja9SrpcXu/SzFQ/ijBW8ii5+t4+exY4HNfo?=
 =?us-ascii?Q?aIPzpU/iTZbK65+YOrCCoTCVzEcyX1iK15Dfh7EEHXyF29WRjDCXTxOY5Ran?=
 =?us-ascii?Q?d+OLCIBY3SFpL9CvT0Jdz5Wu1cVBhMn6RDrphRIA16SIaIro4/mJS6y57xDj?=
 =?us-ascii?Q?RwKb2DN/74G6hY3WOlpxMROagEFUdwv4ignq0HScwVFnhZRRueNUEvz3ayMO?=
 =?us-ascii?Q?hjUzsQapW9/ZG0BeaS8HErzoUZbqFA=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?simgL/AaUMiuvE8F/EH7NZikyaknFqtdSzhd1L8pph4iOA1KYXE+wA4x1Ykv?=
 =?us-ascii?Q?fsi66F2XHajTTuxMHB7jx1qfAaPiDF1dQJlm8KU/GDpnvdQauES8ts2bBe66?=
 =?us-ascii?Q?7z3gaBPFqnydw3/ROPkOwDuKrAIWe8ThwNuqQ1FWtqZJcA5HfwJfVQSm9Y3l?=
 =?us-ascii?Q?F8D/Zeyj1Onpq1HCejTpRGYFjYo1O4j1WWKQgdZxm9zC4hxXw2m2BtarDaTT?=
 =?us-ascii?Q?WzT9ZVQfhOVi0zDMdWIlKnid3iC1DBiNcY6kRtHMjAb5jPFjleu6C/kAvGq4?=
 =?us-ascii?Q?Br6fROaNLZVXTa1syHBoUBZxTaXoP3dghJHWluZZgMOXXsAphzSsp3NGqcvK?=
 =?us-ascii?Q?eLe1mVBBbwdzKpNamAuUewSZOv04PvMGJIzicR68zRLTSbqAdekiQKaWcbKM?=
 =?us-ascii?Q?NDAXhdl3NkgFNN136bgWz4TUuAqHUikj1ShDNYsb46OymMuE/41WskLw13AG?=
 =?us-ascii?Q?iCrEaty6Ob/UAyPxPJ4svp7ohF9Z1YCRlYQNFX2r6uodEuFw7SFMj9X7O9hB?=
 =?us-ascii?Q?r+FpMizsKqCdaSy7xrCUqVGXlERR5bTLZIDsgB1rSWTZQOefjeWeYP+WoyEL?=
 =?us-ascii?Q?/XZKRW3I2Xu/zMAGZsS0KGJpyAlsq8kd2q9eTkfgv5jxoq5BUtYk+DwkaY00?=
 =?us-ascii?Q?TMZvc1ig32vQjrQ6xE9eboIRWO/9NP8vhEectDVlfqsgIpmALKgxI/+UmM6G?=
 =?us-ascii?Q?FlZyzWPQ2prZke+bgbmICTOjmIB2+ROIypY814Iy1MNrHxzXXwzROo9MSNmm?=
 =?us-ascii?Q?fE4FbCC0S1ccsqotdFoOPJJIS2Zsdt2ELHyWxsmmFzXZ+pni0aYclgdf/dan?=
 =?us-ascii?Q?P9qJ+EUBCA2ao56Bd5czNP+qxbQk8LKwyt9p16PHUlvjLMwT87HCyxK3ztDr?=
 =?us-ascii?Q?L637Hp0d3IP6RAV1OsZJ8pnTNV+7org2jGO66gsYb00vGaXogHrtO2Ut7FT9?=
 =?us-ascii?Q?UGJMsGwd6Tj7N/yndluEa9bWNAmht0UxHfPmoQnuY5Ar/iL30GP2J1NiRMPS?=
 =?us-ascii?Q?fS+ox8gaV98Y6y/x/DJr/F+egBhxKmTBwGlm1tcVuxunTYkHkTqxbvhdlo+8?=
 =?us-ascii?Q?aUlZx4R9FIAeK9MDXEfFojTXy/Gjf3obUb5xKpT/ebyOcbtFsmgXrC0/ON7t?=
 =?us-ascii?Q?7pXpjh897T4UevaDucUq4I0563hnhtGrGr+YX4zwnR4auc0dr3zYj9PoM/Kf?=
 =?us-ascii?Q?bcY+ewf/Dp2nRhwCBtV+hphqU685k4v5HJw4oJ8+RxQN3CeqY2Dh6r50mqc8?=
 =?us-ascii?Q?aPwTZS7ZdX/lVxSYgT4wzh4z5xezOAUSo9Yv3+o8piFyeRnjl92k6uQ8prYW?=
 =?us-ascii?Q?+aRjRRXuk3+bG18r2zw/7NMQUZCO49+G0lGlHLsbvs4ZmBSGZnbLiij/G3tq?=
 =?us-ascii?Q?I1bkSzF+wb0x9TjN78Ar+hsu0JK5cmY05XW3AjOJpD/MXjlOKQ=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6cbcc24e-71d2-4789-34f7-08df597c3c2c
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 00:50:23.6655
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7251

pm_sleep_ptr() is the modern alternative to #ifdefs: it allows
PM functions to be compiled and typechecked even when CONFIG_PM=n,
and makes the code a bit shorter.

Signed-off-by: Victor Chernyakin <chernyakin.victor.j@outlook.com>
---
 drivers/hwmon/w83627hf.c | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/drivers/hwmon/w83627hf.c b/drivers/hwmon/w83627hf.c
index bb993bb09f40..c63c85cde9a7 100644
--- a/drivers/hwmon/w83627hf.c
+++ b/drivers/hwmon/w83627hf.c
@@ -382,11 +382,9 @@ struct w83627hf_data {
 	u8 vrm;
 	u8 vrm_ovt;		/* Register value, 627THF/637HF/687THF only */
 
-#ifdef CONFIG_PM
 	/* Remember extra register values over suspend/resume */
 	u8 scfg1;
 	u8 scfg2;
-#endif
 };
 
 /* Registers 0x50-0x5f are banked */
@@ -568,7 +566,6 @@ static struct w83627hf_data *w83627hf_update_device(struct device *dev)
 	return data;
 }
 
-#ifdef CONFIG_PM
 static int w83627hf_suspend(struct device *dev)
 {
 	struct w83627hf_data *data = w83627hf_update_device(dev);
@@ -624,15 +621,7 @@ static int w83627hf_resume(struct device *dev)
 	return 0;
 }
 
-static const struct dev_pm_ops w83627hf_dev_pm_ops = {
-	.suspend = w83627hf_suspend,
-	.resume = w83627hf_resume,
-};
-
-#define W83627HF_DEV_PM_OPS	(&w83627hf_dev_pm_ops)
-#else
-#define W83627HF_DEV_PM_OPS	NULL
-#endif /* CONFIG_PM */
+static DEFINE_SIMPLE_DEV_PM_OPS(w83627hf_dev_pm_ops, w83627hf_suspend, w83627hf_resume);
 
 static int w83627thf_read_gpio5(struct platform_device *pdev)
 {
@@ -1845,7 +1834,7 @@ static void w83627hf_remove(struct platform_device *pdev)
 static struct platform_driver w83627hf_driver = {
 	.driver = {
 		.name	= DRVNAME,
-		.pm	= W83627HF_DEV_PM_OPS,
+		.pm	= pm_sleep_ptr(&w83627hf_dev_pm_ops),
 	},
 	.probe		= w83627hf_probe,
 	.remove		= w83627hf_remove,
-- 
2.53.0

