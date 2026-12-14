Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797209427;
	b=lGDCjLpnuvoo6S2Zh8p1rC8bUh5aks8IJmIjaV3nWIvai7qq7sX7VEi9ue/40XbcXA0x
	 f4UtxDv32NYgMKJDpscnnvOE/8bl/hf6ZWLIk5Wvq8fVHloqbUdth+POTZAA8leME3xGT
	 +ZHVBsJOO66wohNez8UTRxx7Una6eJEPVq9ITKkiHIs4OtUT/68cYUCSqGGN5oNFumWe9
	 aVtEbylTSVwvRqsLZSC7Q8/NCoFAO4l9Vjvl0/GDhjF/cGvmZTy6UktfYJswE6vcFZaKI
	 482Qx7zrx276lKkSzc/fKaGoez0/JrwzxRTmS8d8cg2fHSM6E1qBJDw0TYaYt8ZhXEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209427;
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
	bh=rOZoin4/Mr/0xkML7+Xb+JFtbBAzNjrh3EaG6KDnzjs=;
	b=CXfKrCX1IHG9esAF3r0/Ee7LYMC4aCjQWc32odf7+zr1QlTDfMQIEw8LPJQj0ZOr12BZ
	 eiL834akkBlARnipNyfEjVlpx/OXFiBBfG7tvCFCBc1HWPtWygCGlkliPsox3GRwC6SB2
	 gkVEW1U5h/tgsLwhI2+n2qwxdPVeL5pjOBV6Otgs9vzgi8QLfZBh9V12RjpnGQ0Vx407T
	 Bj7hN9EA1Tt/uDmjByfUME9eym2iR/6ZYXN7VC4qeyf71WXspRwQJYgjdHnD6cHaGRSVm
	 mPhp/BzsEglEhAHPImAaxGhYkxFjv0LTsGxj/aRWP93Dcb/Wbqg2p/Optydw1oRvPhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Y+qVHo94;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.37
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azolkn19010037.outbound.protection.outlook.com [52.103.10.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA07A606A691;
	Mon, 14 Dec 2026 00:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA07A606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Y+qVHo94
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AnwX5A9m83cyz3GoWAjZzE3584oDmVmvBLGRqXaIXs3z3YhpgRc62KVfj4LCdBZfjqOr8RnESZv8q342imCq0ylK/APPwUVxUiQM3a+eOzihTpX8k4Oo4451C2A1cF9Ib9I7lXjmZkag6M3NikkT8hKr5Hh70E8SRsE4omn24IaQSFqhhEele/xHGbQA3myMoZeUSncRde0h0ETvSVEfhxMjDIpAzbAVO490w+FXyvLASJLjLroPqnhh2SBnjkQFOE8CfZlbiljRUd4Wwlw5+SnqcvVgB9KSzxOl3ac4McJD8C2ehNIlDqljLoTxtx8ppXVMerg+YYjaaw0DyUGCQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rOZoin4/Mr/0xkML7+Xb+JFtbBAzNjrh3EaG6KDnzjs=;
 b=EAexXhvVT1/CQkDVZYi4OKmS3zJcZj6q7KDawsILSVmBYAkrsWZkcWxLu4PWQ/8i7UNkWShow4iq7qTEpAsGrxEYMbWkFQYxzCaAZfyLIcr+GY90fLoixg1JhmZmJ3+VYwJngHQS3VC8a9p8VO1EhLiGgva6DTe+MP3RkFGO2ziWHEZm3Sle1IzTnThD/Pjg6FfgbzDUlTcUwnTCYy8G69UL9ep4avKGcs1H5LWSzyGtkSJaMQGWSCibIOkVsMk0Bd5sTSZ6m9q4GKKTEde2g5jvaTbzmKGw/EzYai1OSNCrPE3s39I6jdoo3VLdSs+nsA9ErtFBYdyrH3A1eYWu6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rOZoin4/Mr/0xkML7+Xb+JFtbBAzNjrh3EaG6KDnzjs=;
 b=Y+qVHo94eqFHs1cqdQHBAPeTDzuDN+e/K8+wBgVzhWqTJVA/6EzpSIs3KktqQipHwAny6xii9uuD5t/V7FviwkvARQcnLp8gCNctALn8Ot58Y3JKSgWMgWzR+6aeaC3+hMEHeSeAAJWP5cmMYk0PfEAVvXNW7UZACn30pTgVFSB+72l90Q1wHVZAhuEGj2sY2z0PzBnqeaiOcuj6JIsmjAez4JkVa35D0bdM6uB6NufsNdxytV5G3WlqxJvWcUcmaWOkGniavb/dGKoYhSWAUPASSKyjzypg8A1mPvmlbgwz1P2DeOr027zom0LrR5ncPJ9g8WP4Qqfk7PwSIasGrg==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by SN7PR12MB7251.namprd12.prod.outlook.com (2603:10b6:806:2ab::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 00:50:24 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 00:50:24 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>
Subject: [PATCH 7/7] hwmon: nct6683: use pm_sleep_ptr() and DEFINE_SIMPLE_DEV_PM_OPS
Date: Sun, 13 Dec 2026 18:50:03 -0600
Message-ID:
 <SN1PR12MB2528834CE4A1363FE7346ADBA5502@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <SN1PR12MB2528AE7ADF2DF0F438CBE64BA5502@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB2528AE7ADF2DF0F438CBE64BA5502@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR03CA0376.namprd03.prod.outlook.com
 (2603:10b6:610:119::23) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261214005007.512906-8-chernyakin.victor.j@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: 0ff42504-6611-4e55-326c-08df597c3cca
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|41001999006|24121999003|22091999003|15080799012|23021999003|24021099003|2604032031799003|19110799012|8060799015|4140399003|25010399006|260925184616899003|440099028|3412199025|26121999007|40105399003|52005399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?g+jxxitKBi+V6ByascMOJ7e6CKtOuI05jyCSMRHNoevdluFfX0SveQjeGNLD?=
 =?us-ascii?Q?dJ0QhzTjWm4QmSRzu7J9mNrmZTFvK4uxISXh7jcn+hQvocgxL+QKA3CS/rrD?=
 =?us-ascii?Q?gY8sNJVAFsk+P9nNew8B4IefQmY9TmUwqhoCAnwT27cHqw/lSWecZ3+GbqeL?=
 =?us-ascii?Q?/0uhiI10l1OC2vPZsabOhwcZVoGBaNy4Htpj1G16YSYQIneJpJm5zj6JuRnf?=
 =?us-ascii?Q?0Ogr8WWX/5lY3qJaswOdjuUAgMVYLJ/+PKgMBN+ZmWH+2chPZhrQV/mDSvTH?=
 =?us-ascii?Q?kOe/1P/Z/MmO7gCnSKDw44zIpfYv7O+i6SggYqXrgreI3n8vu3ZZjLFwgKIy?=
 =?us-ascii?Q?hQtoB710RXOl/GwB4VXNkkZVx5PRM+Jjf2H6suovbxaH6CNbyvCm9tnYl3OZ?=
 =?us-ascii?Q?qpD6ycqfTqPQHiVfHETto5Z7WwvpdmBN2VrawblngEgdK0BYMxMwwVT/OI+K?=
 =?us-ascii?Q?J2dLTsD0Yy8JvxxB7PTCCsCRjKqtC6W7Ak+3QkaBPKY3tYjXmPvQypu4TPZ+?=
 =?us-ascii?Q?OccHIsSH7tf/PCcETpWrF5HvPrwVO51ZGfqD3q9N0TuZhhA/y9tt/Zj4bwr7?=
 =?us-ascii?Q?PzPPAAsa8mSTMs7HmQcI4aLLL0/LOcVYkwKpenii6nCyqHjUNmKMKDrmjmHb?=
 =?us-ascii?Q?X8a9kAHpMiyewWGMsp1fCajnAN1lpQJHXwz6HTiUoIZTv9i9+4AVclcTEO0W?=
 =?us-ascii?Q?fn8ofuAb5t/9lTgCJcZW8GcZylRyuoaPYo/Sfe+6uNWCvFJYxuY7oAXmHbpR?=
 =?us-ascii?Q?2eg181aIi6WpsLLLoMg4mjf8AgwSzbEymXYr+R6CpxwU2+SflmMQFAvIWj0L?=
 =?us-ascii?Q?i1kuiHuYH/L2uaHxsd8OaUlQ2aHY9cu9ZW/NncDBzzPjFyG5in6EiVsRyl4C?=
 =?us-ascii?Q?ssfi5Bp3QqG6oSmoUtFMK8BIaoPjHoWzDGSVlxXG85Pr+NLNYsQnw8AnmPsS?=
 =?us-ascii?Q?2MXBb8R35gr0nxziDB3Ctq7zw/5hsA3oMOXv1KFTaa5lPpxzgdxOthhF6+5b?=
 =?us-ascii?Q?tlJNVLmJbD9TQ2m0jf6aH2odBppwddefN9KFJVJD9rgeG7IxuyDNEBDR1e0P?=
 =?us-ascii?Q?0deaQn3gGx5XUHDtk+mpQbw2hoDt7LNkEcbbFnwDKKtCUJtjb5gl9nF7dkxv?=
 =?us-ascii?Q?HDOkkj8ykXGw?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?TKMdTP2VxGvl2g39yubVla855O/4aTqx7q77El5qPb4NYKU3OxKxTC7qx9TT?=
 =?us-ascii?Q?tVKYVrTLsbkVDpo4OW73oxy5K5vo0BS8BZjm9un4uQD6f+FISoFZquTfQXM8?=
 =?us-ascii?Q?gpzA4qtQ7oVkrWv8rB3R9KrTwPIjxuYlh7CfQ2NwlVsFozR5u8G9Yslw3Lxw?=
 =?us-ascii?Q?PsZql8hb3hDae2INj0cHuUt/cM0R4OlCDFQmoonMTWKHWQ9cV0ukR6W6xsph?=
 =?us-ascii?Q?1sd1k/3BXtpYJDFQ0x/UTofb3M0TyNobIofD+IjLgc6jZfPXbwh7NJ+wRBgn?=
 =?us-ascii?Q?zJzJ9r63JJNXQcYeajIaN1v9up7eAVM+sQuCILMUWnZYebncKccoz6jOffHp?=
 =?us-ascii?Q?C3EpRG1VmYEuPh6xdLmg2Ubii6dmneqj8YwS++fyPGyNYSC3UaI1gowgkHO3?=
 =?us-ascii?Q?jeNOoOZwvFff1Yqzo90e+57sgq2M2jZWjYZts7+499QnZ2gzLjDpzXLYsKOx?=
 =?us-ascii?Q?fhOvXSOQpiCYk0E8K83W3zpgK5DZdY/IB4S5W1aRKXq72Er5bEsMyYNvoz/t?=
 =?us-ascii?Q?mUErdJMrELg5dkmBpzfU4AE+70Jymngr/0XdH/rNbel+kaqiT70u/V2pCoe/?=
 =?us-ascii?Q?StnxW0DEwTispdk116L+9rbuXBsmLE8CY8mMZj8107Tg14zwr0L3x2LG6TLj?=
 =?us-ascii?Q?JgZuYRuST29fFD2EK23oCj/bOxb8PdSVLzJxXpWW2SaJtDVFxndiu7z/Vn4K?=
 =?us-ascii?Q?LTUf15tcC+Pr5Ju9EQuV70Qy1LOCbAmfKTNjrv3kGNY8cvm33ieessjh6d+1?=
 =?us-ascii?Q?HUSeoHqXpDUP1zQyapcI2BcvTKsqMV6t565I8EsaWgc2DXus3NwErQkSx4F1?=
 =?us-ascii?Q?aIkU25dGAAJScA2c/3E4QrLN3R7g6+jziUjsMKtkGefSg+uQr4paxrK7Cl8V?=
 =?us-ascii?Q?tJ/VvjYyLa92guIZkaCR1oYYgoWoa+aq+i1BPbmTTgZAUEmOqfQAUsoQcUOU?=
 =?us-ascii?Q?eD8zL0vAJN1n2umSpuz16SYLARqvKKv+S7oFoMqhmEcrsdW7SNiROuxmGB+R?=
 =?us-ascii?Q?vXqMgfCw8MlUEai+QTpM6PRY1NbZ0Bt3ynFMUxk/onwQoWGegDWEMZLpR3ai?=
 =?us-ascii?Q?7YsmtZwysZGhpDd9rMl1G1UVLmqPVmUCyHyt/ZGQrOjVtDhKT4Ty2F3pfJ/z?=
 =?us-ascii?Q?fR1vQUdCJfc2kPc5bdTG9McKDUZ/VjPq0PUCbsjvfgNZEvhjouelfMEeTq9w?=
 =?us-ascii?Q?4hE9KsxzUo4Mv76jbuZbZYwjgSNYEB4Lf3IAKTLx4sO5uLGk99lCztnrnKX+?=
 =?us-ascii?Q?0Pbhxo55NySQVe/a7/musDRa+gQxVv1tiG9bskgTKbncXHFyJNtgp7JeSqNd?=
 =?us-ascii?Q?PfKW69K9zUbtYbWJF0qVd4Z5NagAzjP8+y/G3EKkr7It71Qsx7UAUkAZMZah?=
 =?us-ascii?Q?KFIzfoDn5dX6vRPG30uPBYyHeJ9Q4NDbMCOaaVnwUqNqqRcOqA=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ff42504-6611-4e55-326c-08df597c3cca
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 00:50:24.5422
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
 drivers/hwmon/nct6683.c | 17 ++---------------
 1 file changed, 2 insertions(+), 15 deletions(-)

diff --git a/drivers/hwmon/nct6683.c b/drivers/hwmon/nct6683.c
index e1c36c95affb..908f0b9151ac 100644
--- a/drivers/hwmon/nct6683.c
+++ b/drivers/hwmon/nct6683.c
@@ -344,10 +344,8 @@ struct nct6683_data {
 	u8 have_pwm;
 	u8 pwm[NCT6683_NUM_REG_PWM];
 
-#ifdef CONFIG_PM
 	/* Remember extra register values over suspend/resume */
 	u8 hwm_cfg;
-#endif
 };
 
 struct nct6683_sio_data {
@@ -1323,7 +1321,6 @@ static int nct6683_probe(struct platform_device *pdev)
 	return PTR_ERR_OR_ZERO(hwmon_dev);
 }
 
-#ifdef CONFIG_PM
 static int nct6683_suspend(struct device *dev)
 {
 	struct nct6683_data *data = nct6683_update_device(dev);
@@ -1350,22 +1347,12 @@ static int nct6683_resume(struct device *dev)
 	return 0;
 }
 
-static const struct dev_pm_ops nct6683_dev_pm_ops = {
-	.suspend = nct6683_suspend,
-	.resume = nct6683_resume,
-	.freeze = nct6683_suspend,
-	.restore = nct6683_resume,
-};
-
-#define NCT6683_DEV_PM_OPS	(&nct6683_dev_pm_ops)
-#else
-#define NCT6683_DEV_PM_OPS	NULL
-#endif /* CONFIG_PM */
+static DEFINE_SIMPLE_DEV_PM_OPS(nct6683_dev_pm_ops, nct6683_suspend, nct6683_resume);
 
 static struct platform_driver nct6683_driver = {
 	.driver = {
 		.name	= DRVNAME,
-		.pm	= NCT6683_DEV_PM_OPS,
+		.pm	= pm_sleep_ptr(&nct6683_dev_pm_ops),
 	},
 	.probe		= nct6683_probe,
 };
-- 
2.53.0

