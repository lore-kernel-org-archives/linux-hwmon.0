Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797209423;
	b=vYK5JLtd3WCHn6DyoWcFeFL2mEGy4eAEZLsU3+W5eKhxKUSfnRamCZZoeeDjjtHdUGNM
	 ai69xhqpdONbGuPP/352Nzi00s7ZNbHV+ttF+HLG7uCrOHKmhTkAQY9vCNgVxqyljC18I
	 cca398jvChJxiToo+Atc9zYvGOK9bRRGjhE976xlg7s4CcAmp1IG3xVbaNNrozOeMYedT
	 izZY6bFr2qmBbh5zTErBk5k3qPK2fmgLdNl9T2SU9y/rRuxcaAReRs6au6RWlXTyGKvwL
	 1pZp5o8R9ldqoUjNrTC1r0VT2XW/stnfn6LXttDPT7Fb6fvpW3WEpQWMEKwrBWXIhmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209423;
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
	bh=PC9bi3sTgAOA8G4zfnJkAuJwu3z36oVqdWv7fiDh/LA=;
	b=xSTgFm3LFem+4pdlhUDmfWrBnAu3XFNhVfkWt5smXlpaeyKomVf5JuT1UrgqskmH/8zX
	 TnCyLz55KNpMCrcj3KmsmHdR2P8a/zSSfA8Rt4GaB4eddGtUo0hXBuDwj7Ico2l/VhVZI
	 etNX5DJ25vHN/zE766kL87VDqgJbrMm7wJlCqZtrsOebkcTlGC0GYO3hxN8WaFm0/3d9z
	 oRfLquj4K7w6zKvBNwMgU7wKOVDt4Ddieymw8yhcl5FQpnOq/1E7x7i9RoPqNMsv0rsHi
	 fCdM8DJ5N5DFUO6shx59w8JjodvoMCVrGKk9qS+hfoLokOM2S1xvsvqw+kfAmk7bGKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=QnVPU3tr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.37
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azolkn19010037.outbound.protection.outlook.com [52.103.10.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BB8606A336;
	Mon, 14 Dec 2026 00:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1BB8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=QnVPU3tr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ex/X2yeOZHAw1kiKctFdZqcu3hjs7u5iU85W2o+uxoLB+r8xHh196yStZP8QvW85Sha0fUsYxugHzXrikWrMISrGlvfTgV+PX90yU1uXj/jjEWbSx8oJLYm9Qr1iAuR6vcX/nYAkoTn7LVF4aJf4djBzcfzkM73o2m2siuOp+KKjz9FqsydcanSLBQlQ7KCmL8cPlcI9X/1zFxNK38fCKQiodjF0Nf36SdIVG/3Q3FUxya775dD6RADoNFAfJ0DBEJUd4kGsbnIVECyuyma71K2ESs+4vzX8PJjItef/YeiwFJi/kCWwB/qwvllqDuwzFPYqKWkQmS1GKEXyIgm95w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PC9bi3sTgAOA8G4zfnJkAuJwu3z36oVqdWv7fiDh/LA=;
 b=OYsyhtCRs4yDnPM7NX9KY34Ah1jVUNI13RQYa00AjP7n9GHAuuVXM/+IBvQgNfMqKV7CNeVOg5KeMP25pmO2Eu6Y6HWEnYIQ6vJb6Cn8g7qLpwIJ2G7kYTBKaDxPJnInRKN22X9EAtH1OQahKAo1704KVMiwPJbIrr2LzeCSWyuf4vNUyXQw2S5GvzFrInvzME7sI5+k3zhsE9GrGInyBTcJqq32NxF//Jj42ZAOtEfrhKrB9q3tw4DwOigRzAkdJffEScT28VNsPXduIPuiZBrkmm/2+ss803L0eOUYPCwS/B3KJXMuWUPb14YU58aSfbaQzdWPcK/0IrQip+wI2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PC9bi3sTgAOA8G4zfnJkAuJwu3z36oVqdWv7fiDh/LA=;
 b=QnVPU3trZiHmf7xDlGZUXNK0cRwwuPA9y55pBtulgy7NL+V+5NydnS777SYK5mi10q7X56Gr6WCk709+jn6FL8tpjdlnLmcBurXwrAQ2Y/D7SOALCooxyqYsTor7HeII/HTCoxZRkQkHOqLV+PmKonk/P6CPcUAGld1ViggTiO0ln2rMC78FP5JsEW1ectAhPKiUerxx/FHgmewH4wl+i9xPIZN88r2Zc1f4TTIBuAGg1r7wwNeWZLtvRJE5kr3Ff4H0X07Hu6m9OFsy/lJ+FocNPg8XJ27tOHHNr/rkF0c9uOEdpGR210CliI9uV43WOyftBrN+HfrJg94oviKVWA==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by SN7PR12MB7251.namprd12.prod.outlook.com (2603:10b6:806:2ab::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 00:50:20 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 00:50:20 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>
Subject: [PATCH 2/7] hwmon: jc42: use pm_sleep_ptr() and DEFINE_SIMPLE_DEV_PM_OPS
Date: Sun, 13 Dec 2026 18:49:58 -0600
Message-ID:
 <SN1PR12MB2528772F0CC56E989C656A4CA5502@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <SN1PR12MB2528AE7ADF2DF0F438CBE64BA5502@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB2528AE7ADF2DF0F438CBE64BA5502@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR03CA0376.namprd03.prod.outlook.com
 (2603:10b6:610:119::23) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261214005007.512906-3-chernyakin.victor.j@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: df9e1332-c745-4628-98ce-08df597c3a70
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|41001999006|24121999003|22091999003|15080799012|23021999003|24021099003|19110799012|8060799015|4140399003|25010399006|260925184616899003|440099028|3412199025|26121999007|40105399003|52005399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?AOaWbypCTOA0908tu4os7QNXCTMF6OLvqx+RKURo+xshRYAvhzuphiHAr8ca?=
 =?us-ascii?Q?hu5t8EOLMa3jjlGhc40zCFRzjoWyMhPfmS15gTvFVkH7/fBh3p0HNapw6IVs?=
 =?us-ascii?Q?ZRY48Rgiv9b+NPNn22IZJiwSKKvQzC17gE8+eeRhTEtZmHjJSV25Uf3D+ZnK?=
 =?us-ascii?Q?FIU1pfeEsmWD64HiCNuEqKBZXwA+jAhRTqCiloyhkQjsjRXzFMXOt6W5Vanb?=
 =?us-ascii?Q?rQv5528dQeQbYXwyHcpwWQgCt9D/ejXiVaNi4ZVMi70C6VrR3pP7/JpLeyx/?=
 =?us-ascii?Q?wcbhDpLt6Bx7yDTmjhhLlQ0q1nhAXn/1WJFeFkn3UT/KmfLhLY1ReHfZQe9S?=
 =?us-ascii?Q?Y4SV91Xw9WRA3iNOv/d8OhOTJ5jLpfrCnVmRfXt2bSGnZ4G7sAO6vqLtKwMi?=
 =?us-ascii?Q?ZMUzhJ95vA9CZTHEaK5rCvYhN3yCyliJ6WrlalA6zEmIjTkUn6yGCHUxv3qF?=
 =?us-ascii?Q?AXmvRGgkRa/tdMOYqJmxrpIgum7qQe1dwb4+OH3MSm6/KC9X+AidtS1pfsMJ?=
 =?us-ascii?Q?yL8sRM9ra3RbPLHY9tA+tNIaLuY4uH/OufkZvkcOAHEDqwzozbp1R8RRpuvW?=
 =?us-ascii?Q?H2Up7h6XU4eP0vjFUxXj95Wkr5Xnf/YQrVgIiZn5KbVWBPoQv3vWRFExD5Bx?=
 =?us-ascii?Q?kru8NxXlKca6Suiyoj4KOAWPlqhSowM0pBoUmaAoJg0dKIUePPqVSuQAACpS?=
 =?us-ascii?Q?aNQv/S9XG8MXluqHowtKIbe2JmjUr7Yw4qFN38IGl3O3uns6DuyLaP3/y6Q8?=
 =?us-ascii?Q?4HCL3RNWDNItvVk5/ne24xL2KCoTEMtFkkC6xgmqEomIT1ZrBlBlcgW7Idvz?=
 =?us-ascii?Q?/F8sFm6iV9Kdqs//J3vwPpXF0VQnEd0DAhmUWD2Q0MPbjegBv2UvA8wgz9k/?=
 =?us-ascii?Q?70zSNIpK9F0EUfWsEHqkP2K81fbAjlbW3+HJnNwRhYTlHeBk5oDEMjG/Ls6G?=
 =?us-ascii?Q?NjlLtLZJLB5ABiFOOtygiiOk0wZHE9cdf3MfOhYzRstCEUywIyhRoiWAo2T7?=
 =?us-ascii?Q?tEO8AzaqQHA+cn+kpEZy8hHR7EwtKn3BqY8jLna8+fVCZAItFHNq5X27kOBl?=
 =?us-ascii?Q?raZfPLhPTvPs1M4NWiCstyF1I4KdCQ=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?CSmHUToAEO+uvU/ZXFsEuTeCLoGmVnZUPbeL2Gvlti4MstKikkAcZ6eq232W?=
 =?us-ascii?Q?RVJ7LyIpcRHMJGVo3XvDlndBgOz/IbS88uUeML/dG/Xa8g92QHrtuwkBPAGb?=
 =?us-ascii?Q?n9kDpSjNXRk2pPFTjSZgJPBraPFTb5mEpscs/1Fo/rhVBzG9DlOTitIL+btA?=
 =?us-ascii?Q?5WtIpjelKa9QoqbnaQ51y9PwYdW1oZTI4PKaV0rYw/7E2OXODjTC5GS4NKom?=
 =?us-ascii?Q?La65Dz0xSllbripMrNMTnOIKJlsAWuUAo/4lcFk++ixR87WMTMs26NhyaoYz?=
 =?us-ascii?Q?lzBGDj4i8ItceXrqf8/3VLwr83f/XZSKgn9dEur6QPaTTuLeBt1aCkBPD0I+?=
 =?us-ascii?Q?+FJ5mHwZyyzKFhZGw0WEB7lkT9vZrQQK5xdc/xaoXhDOUKddfEQECHtiMcRV?=
 =?us-ascii?Q?G20/D5NoAW19he78s+Hygz/D871ae5n5GhReAFGXM/mwpZ4zp1Z3+O6GAJ6h?=
 =?us-ascii?Q?ptDA4CBeopIxSExXRFToZP3hWkOd3b9zQa6zsccXWinNH1KrJXRC89508+xu?=
 =?us-ascii?Q?ibWh5VS4rc/mZ8MYJkTO52aD/6Lu3UMRmAWIUNSX6p40UDIiWDlBeUY3CaD2?=
 =?us-ascii?Q?Nk7f0g3RTraA00VqUOf8/Ki/sKH2CP6tIWs3j1qwEQP03JKbOurrPE4jUKhp?=
 =?us-ascii?Q?injj8c46V30UDXgnxA2wODmk6Cg0bSIBNeDsNQBCiJgs0y4D7jA2vL/eVQVh?=
 =?us-ascii?Q?4RJD61Mi9EIcuT6uE7qIEMYITRM7sW9LNIxFfEkIRPONAeRDA8YVGkFUuIcH?=
 =?us-ascii?Q?NLzIOuDZMPj++LAPISWjomGHPBfEVKyGPstyKdM5AtC1qHLh1uu87c5S+OM8?=
 =?us-ascii?Q?rmDqwPgAY0/aezn3qsCorMa8zd5/ZJsU6A5qNYS0xEVDavtt6GqU6TXB5UNh?=
 =?us-ascii?Q?OyZjKODCD4HVVxY2hJ3shmGT9v2Fim+ccTPCrSStwGSBGPMIaWQJiELQOxhH?=
 =?us-ascii?Q?wSRX8HPvEmsVWc4XDGXHnc9nLuEDnoZdrG9fO6uAacxqjEoKWjwkY+OK8F7t?=
 =?us-ascii?Q?C0sYSV/y3w/hr8TT//5Ldqtf/CCedGP4NRGH/vXNQEDh98QqgRSTTcxAkb9i?=
 =?us-ascii?Q?cQX+EXR8/OiWWujp70WHiUg7Q/ujPkBIR6SRAPJexiBVfJyOAI/pyB6tVhmD?=
 =?us-ascii?Q?l2E2cRJPHrJoDHj+8sDipwKPurQQt2GWxQi2akUyIz0hQcgZm8p7Kg9pAKpj?=
 =?us-ascii?Q?Z+AwCutN8qX4jpreQCW99LvQu5RSDjH87F3Zahsv2f9Aq2qB8fhSk6Pj7aOB?=
 =?us-ascii?Q?zBFdqIAY5+jWw3t/WpSyYJwkLLDci9/pU25OTtTd7B3HEbxlAcflzlkgQQqy?=
 =?us-ascii?Q?PlpAuYtUPgzAv5NS/TX3npHl9Zja6wDrRddGs+QCGKq0PpUBgut/ZarSeiAv?=
 =?us-ascii?Q?nqgg38+Bim4jcUyUkoSI3r6yFFQQG1AHhXjiYkOsYUFfdekWHQ=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: df9e1332-c745-4628-98ce-08df597c3a70
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 00:50:20.3808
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
 drivers/hwmon/jc42.c | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/drivers/hwmon/jc42.c b/drivers/hwmon/jc42.c
index f6cae24cca9e..ff7cabe7c900 100644
--- a/drivers/hwmon/jc42.c
+++ b/drivers/hwmon/jc42.c
@@ -539,8 +539,6 @@ static void jc42_remove(struct i2c_client *client)
 	}
 }
 
-#ifdef CONFIG_PM
-
 static int jc42_suspend(struct device *dev)
 {
 	struct jc42_data *data = dev_get_drvdata(dev);
@@ -567,15 +565,7 @@ static int jc42_resume(struct device *dev)
 	return regcache_sync(data->regmap);
 }
 
-static const struct dev_pm_ops jc42_dev_pm_ops = {
-	.suspend = jc42_suspend,
-	.resume = jc42_resume,
-};
-
-#define JC42_DEV_PM_OPS (&jc42_dev_pm_ops)
-#else
-#define JC42_DEV_PM_OPS NULL
-#endif /* CONFIG_PM */
+static DEFINE_SIMPLE_DEV_PM_OPS(jc42_dev_pm_ops, jc42_suspend, jc42_resume);
 
 static const struct i2c_device_id jc42_id[] = {
 	{ .name = "jc42" },
@@ -593,7 +583,7 @@ static struct i2c_driver jc42_driver = {
 	.class		= I2C_CLASS_HWMON,
 	.driver = {
 		.name	= "jc42",
-		.pm = JC42_DEV_PM_OPS,
+		.pm = pm_sleep_ptr(&jc42_dev_pm_ops),
 		.of_match_table = jc42_of_ids,
 	},
 	.probe		= jc42_probe,
-- 
2.53.0

