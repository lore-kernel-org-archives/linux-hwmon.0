Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797209424;
	b=erCXrPZCs/xIt0Z3qi5CstPdHtSlM9lHnw6R1J1H1v6LM9lSmgzCR0oqQhUhidcJmNa2
	 K50txCfEHDbJdfqahK/6tdLM0cug1L2FqYyV90B/P49zfSyD5mxRNCupp7Q9gvgTBzxwb
	 ic45oRLu0b0qPsc7tUNqn0y3FI16xXIBZ3B8iC9QSf7SflOJN2bKiImrwluYiQwDwDbgZ
	 RFP7Ppfc13WIPiHTi+6eNlLYpMQIrTLkzVL8sd+QA1qPWwuAWC5d0NxPIAM5ytyhQ8FJv
	 zCFKGvaaKktq/+xfrh+oBBbW7iUNOTtowYeurVnxzxQ8gdX+3TXIO9XpAJsSBx1RaqQ==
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
	bh=P65j9k/n2rucYXdZ89c+CMrCsi7i7t/e7+e/1fRtrdI=;
	b=RRV2rWN/4yhjHJTFJQXD7XaridIrIJMsi4xy446wBHyPtPrJXqApiXvKrvZvEWovCvjH
	 Gs03mlqDlTyn9FMC1tVUE79SN9NMlX2atWWJBNSESls+ZS7EPD6ViInui/P4XOXxAwSEC
	 gQrovq7p60KDJRJxSHzSKP9go4sSbnxXKbqJk8FA8SlmF2v4ZrFdROrV+B5YTaKty6Wsc
	 9PkNOXflEyfnp90WT5Pq/4dGcb73T3Yqwzwa04SvZakbaPYUysYWhbalgNpYcPd8e9dQ4
	 hCLT3rwGTYOfnJ0aSWgg+EA8ty/KLau+PVQL+fKZqgEzZjTu9UlEssKHbzkval4zFvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=fwrHHhtD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.37
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azolkn19010037.outbound.protection.outlook.com [52.103.10.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F11B606A680;
	Mon, 14 Dec 2026 00:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F11B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=fwrHHhtD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v93LFwFcwHwG02Nxy7ZuzOKSySDWwQoThCOI3B8L6DSAloDYIbCoQeG2Pp8haMZCrUmia6GBaeJPWPNcEZoY/cdjIAHdd1RBcrISaC4gk5OwrZWCD6PlT4qO0RNHYtiurIqhIGth6mf80uCTLQldjAF9oV2Q1s8FdrqOkGmRFhJZs/QFXuLcaMiHvyPHjty3W/Xd2KjwSn7VLeOE+1rIkk+RthM1CZIFxg122s5BhO0//vOxzw/qb5nisGyCIPmL28/7q8mzG5HbwGAd6nnIJPWrB4sj3YExDR1EbKZmJD7jOE8xVWTANG5k3nXaUX9zBaig92pfhsZG9dDuYk2M4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P65j9k/n2rucYXdZ89c+CMrCsi7i7t/e7+e/1fRtrdI=;
 b=tW8DkPAN4rj0dEFFYoj8mxviI5NxseAwQTj/weRWSx1n/66H/UlGW/2qFNFvnUSxpu/484hwBita54GC3wHpGMLcOebuUei33nYZIfJjwuo0jSkbBV9DTffz20gUrsrvdl8rLuOiuF3eRJFBPT5cLKNDdKbM2Uu2en5v2Tw7FL3/ji4kx0vNp6nOQzI4AVlQU6Cr2k2LWjlgB+4nY7CqQe0fgbLQjQLTidQFn83mV8Qx0HWg1c2bR+eevtM5dYy1ratVPf0LsgXb4U71fm2LzeNtpxFcQtuayGRf6OF5pNYczjx+JntYOdyN/urbFmGuLP/NtNZtiF4F+9oSQ+yv3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P65j9k/n2rucYXdZ89c+CMrCsi7i7t/e7+e/1fRtrdI=;
 b=fwrHHhtDMsbfT/PdD6VkivRwMzPjRhvr3q1UD9WVekEU4OvdKawO/ZGL2hRhOkzTfWmM7UYRDa2u/d1xqhYy3kA5EAKdhiH4Ybo8L1SYIIHFK6H7qkxvY2TVNjGH/nLM6DgA/tG7FxyKso3DzEEglJhB8ftuLweR193akaE/QMwgmNUcqDNDd9MpDChwxfgvXYq4wjGuEScwynaEtxYeJqZbMcoaG4Uen1XuwuL+4i9/Z2QxQ6kS1I7fGbt8/z2v1tWBGe6a1q9lkvn29BXpu9eQBeWCh5ipIkdeEINfcxECwp80G82+DErZYIrTJj1W0bFkxFer8zjPj7fDfUADiQ==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by SN7PR12MB7251.namprd12.prod.outlook.com (2603:10b6:806:2ab::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 00:50:21 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 00:50:21 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>
Subject: [PATCH 3/7] hwmon: lm75: use pm_sleep_ptr() and DEFINE_SIMPLE_DEV_PM_OPS
Date: Sun, 13 Dec 2026 18:49:59 -0600
Message-ID:
 <SN1PR12MB25282B45E6F9C54B7F814850A5502@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <SN1PR12MB2528AE7ADF2DF0F438CBE64BA5502@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB2528AE7ADF2DF0F438CBE64BA5502@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR03CA0376.namprd03.prod.outlook.com
 (2603:10b6:610:119::23) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261214005007.512906-4-chernyakin.victor.j@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: 82126611-83f2-495c-3d8a-08df597c3ade
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|41001999006|24121999003|22091999003|15080799012|23021999003|24021099003|19110799012|8060799015|4140399003|25010399006|260925184616899003|440099028|3412199025|26121999007|40105399003|52005399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?kb3nOJg5ljB1FSl80LFR0pJ9nS1o9CycDR9+cwsYzAxGF2lFrxuqGJGUqzZd?=
 =?us-ascii?Q?lfOd4LPTQBL8YgeezFq0uJhoObpI3d0IoKTXM/NvKLRgMvNvtp8zbCSxALLs?=
 =?us-ascii?Q?UI7YRVuyqP9hvIv17Ax2zZDhARtL4K99HEbZ3xPJJq74Oxm9AC4qJvZAF9rg?=
 =?us-ascii?Q?eMEO1aHRxuM7s+ALu0F9PrbF4AOxjEcpPxQ2K2oegQ2UrNCYghNI0ddAJXT0?=
 =?us-ascii?Q?sXRgmdNcF2/iJ/6f8XCHzbaK902Y4T5COpxwXT95vezHCYcT4bU9SrNhJxyN?=
 =?us-ascii?Q?O5iilV9p9FnRyEPZVGeMRIVhatZwInP4DS5KSD0ZdjaHFo7dSQHpBpmylN4a?=
 =?us-ascii?Q?W7AmVEmDdoVpaVqyaWlIN5YMDyLPZx5Z57zOkwove65R4jHbmpR39XO/rZDi?=
 =?us-ascii?Q?T1vAEgXHByfzxsANQVTYCBIIxBXjdRreJI5SR3vpDI7OzPwzGzZy893gNL+v?=
 =?us-ascii?Q?yC/dmvwB+iWK0pKxipxluRPphiiEI/y7ESt1lv4a4VE5N4NEMcagL5uNSDkE?=
 =?us-ascii?Q?ikHRpe+IkKeJWGcs3YEo7/TG88GM+UZ+bSFRzKC4Eyqh11P8A9ICpxO0jqqo?=
 =?us-ascii?Q?GFsJNC43lD1cFAolo16aL2VdgfmiPJwoSMqpCLFgZ44x8ZpUFZTiYEH3isf2?=
 =?us-ascii?Q?MCFEkwmpZS62XsTsn6amtVbjUOvTqYOdq9G96KBrvD/f+W6FRAGFRcKYsOpZ?=
 =?us-ascii?Q?8rrB6ZcAyNHg86c201WSpDw2AFG6p5C0AVIiWgk413odj7gvKti7ndrMF2xR?=
 =?us-ascii?Q?kLb8nfWKkIu+vmPr6e+0pYTGsFkA5zx6MXJa2rOh1/s5+7qq5waTtI+cYK5X?=
 =?us-ascii?Q?An49w8kJWCJ16JCXNuUbe0OG0dXvlksApeT/58Af3tqWQmkDNRzG1RKyxkpz?=
 =?us-ascii?Q?JkYlc1rg5gLMSI+HE1s6qoTD/zZuVUyz+P8SKbLxiH9Zf7LFYolUnskYQ57P?=
 =?us-ascii?Q?yHOto/VfmK1Q4oQ8wPSG/XyrE+fQ2kGfYiPl+xX+1Xq6nmrd2ihnwK76m9nM?=
 =?us-ascii?Q?ukwFw2T2ZySIqqsCTFO+S4+BHwL5oF6OcJmVeBapana8oROL6uBWP3B1qkKp?=
 =?us-ascii?Q?Jp3iDdB50wr0GlLgrmmDJ6P1hPVm6w=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/jqSPhoowSFL3R/xdE2V7YiJwrhlK60cxGfgSsl5N4Esawqv7G1kcX5sRBbY?=
 =?us-ascii?Q?Rl6vE92MtpThCe9EYOzYP2VkY4oDk9mcBD5VePph5kIqg45ulclXRqWHJxp4?=
 =?us-ascii?Q?Sh4qovzN7F8mNChqUat3YQNRnf09T7+Whdx9uit6fistmmqbxA85hlH2sre4?=
 =?us-ascii?Q?xeodWDV/JAYVRRjhWQZQANS9+D6bgdvq/xVTeyWHvbJ8XxR/F9AIgXyO3Fnu?=
 =?us-ascii?Q?guxkg3NQYRYiIu92YQbCm9WR0rl7Odt04N/wc6wJgHPIbTqy7CFps6Jvet5F?=
 =?us-ascii?Q?zZ3PUVSlvpISEB7K6uorRXCkBg8k3OwPlKDt6HXuMRDqL1exixeL7v1DyRg/?=
 =?us-ascii?Q?sR7tTDZhL9Jnp4poSwLrgI33tiWGoR8WYa+ZmgtOw1BiZFmM95n0pDcJIENI?=
 =?us-ascii?Q?OCY5/vbfP1QPbo1pYFMvQ0GwsPtjnFWV/RVNnvw/BLdX5DdXo6JfbalTUPh7?=
 =?us-ascii?Q?YokqpcR0mOQMI8LS8btwuL1L1u/2sNCD/2+9OJ0SSCDOPDfZpz9Bik0qrbQU?=
 =?us-ascii?Q?qSO5JhzHqDOIHwtYsTFmkIeyXJPNhb3MmSfDQgcH0fuRmFJcIlHUdbLb31k4?=
 =?us-ascii?Q?1XRwNac8j6DYejK0Fek+55lxXy/xzUfaTyQc2Z5qmVBYf12Cd9belZoWI6NX?=
 =?us-ascii?Q?ZYEdMU3H0Q03YpdOwt1XcZAOmsvyRn4eeKs1qpkAiHwa0THL40pPjV4kCZ72?=
 =?us-ascii?Q?fe+YYCkmc1uaU6InQGh9at9e1eAjktz/la9VBn2kErdfLgeAWGaWpxqJ8tnL?=
 =?us-ascii?Q?qXRO+qO5F38UHMGhT2fOGigZhRah0vrOV20oKwvRs7m/NgPCFrq/O1jdlase?=
 =?us-ascii?Q?oha2rU6ySZ1yBIw+hmVti5DyphEgeauRd2BjDUjjYwNhm5z0Z4cXYrAveqER?=
 =?us-ascii?Q?AdWu7+54/VkUZHHBctR8hyA+ZoUGlAwmxKzLJlPtq2ChtCkAb9SaYlCMC3cA?=
 =?us-ascii?Q?jc7RoNiC1OFyhGuBKi1GUrtO4/5Du9sUH0lnMdUkaIGRsb+OLalOnFSMDCQz?=
 =?us-ascii?Q?P3zFVlXiIzQ2cs3S6EOiyUGYCyhPK+hiS0FX0bJ6STTeL0TwObhpSUUohNnV?=
 =?us-ascii?Q?7o6/iVH+g2X9KHLleLhB6hD3VHl6vEcTfdm208m1h8ycQwMvcfa1wQMFdF5Q?=
 =?us-ascii?Q?w8adifgmNBRNDZpy8+pQaBL9tzykqZvYV2zDGNeu6cmcr3xHXhQRMDKUtwGn?=
 =?us-ascii?Q?oznkdzXoTv03MhyEQpx7M8RtsGh6646XzJ3itplvHGgSEir1d/P257GVp2CS?=
 =?us-ascii?Q?keFELAHMlycQr0HwAFpELKNSbqtNMs50xSGGZ2QiHtMLSFrMkM9wdWb3x+Ss?=
 =?us-ascii?Q?WUG46qZUfdnnvgzuwLC7DqAAHx7kxb0X4PH3YGbzXmioem5fCKBAN7DXaV3D?=
 =?us-ascii?Q?5BMjjiP4c/o2CUY0ZbPZ6vjvSUy1RYE0t/xjaBodn0SAv1nTHA=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 82126611-83f2-495c-3d8a-08df597c3ade
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 00:50:21.0062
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
 drivers/hwmon/lm75.c | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/drivers/hwmon/lm75.c b/drivers/hwmon/lm75.c
index 2d2d752aeac9..a4737a0845aa 100644
--- a/drivers/hwmon/lm75.c
+++ b/drivers/hwmon/lm75.c
@@ -1124,7 +1124,6 @@ static int lm75_detect(struct i2c_client *new_client,
 	return 0;
 }
 
-#ifdef CONFIG_PM
 static int lm75_suspend(struct device *dev)
 {
 	struct lm75_data *data = dev_get_drvdata(dev);
@@ -1139,21 +1138,14 @@ static int lm75_resume(struct device *dev)
 	return regmap_update_bits(data->regmap, LM75_REG_CONF, LM75_SHUTDOWN, 0);
 }
 
-static const struct dev_pm_ops lm75_dev_pm_ops = {
-	.suspend	= lm75_suspend,
-	.resume		= lm75_resume,
-};
-#define LM75_DEV_PM_OPS (&lm75_dev_pm_ops)
-#else
-#define LM75_DEV_PM_OPS NULL
-#endif /* CONFIG_PM */
+static DEFINE_SIMPLE_DEV_PM_OPS(lm75_dev_pm_ops, lm75_suspend, lm75_resume);
 
 static struct i2c_driver lm75_i2c_driver = {
 	.class		= I2C_CLASS_HWMON,
 	.driver = {
 		.name	= "lm75",
 		.of_match_table = lm75_of_match,
-		.pm	= LM75_DEV_PM_OPS,
+		.pm	= pm_sleep_ptr(&lm75_dev_pm_ops),
 	},
 	.probe		= lm75_i2c_probe,
 	.id_table	= lm75_i2c_ids,
-- 
2.53.0

