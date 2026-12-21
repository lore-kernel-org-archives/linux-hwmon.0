Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.11.74
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797858243;
	b=QZvRA12ZnU4CX3mnbs0vNICrx9KhY0PGyHRF29LW/Ibyo31FOt8spiLHGtY0rsChhatR
	 fXwBKt7NjBmzV6tglPcyXBHvaYqyz4yQKD0t8oRhPK1N1K4yQaYe7vis3fh5OE0nbhyxO
	 4kDfaA+oaoLe84T1GeT+2oUp5pU/fW5jZv3DJAZevwvG4d8pTdsSCdjjw+G5fg/FQIIFs
	 B6kcTnB/oj8iUiqzbHVFoYe+2fWUDbnQta75Bpqx2AcmskBYmTG+V55Cl8ZXNiiph0Tfs
	 e6KeLOCh5Ae2f0E5N8w/sZXavabDo78aAq+2drvDTwOJvFEKqTmy6qOJ4tLevakB+Qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858243;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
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
	bh=pPkZvAD1Z1N+8XyrTWdLHxXTmhs4AZ4/z2FCTXQ1p1Y=;
	b=NErcT6VVJ4evuY4mtKTimFt6g6sxv9hl3T16rJbU5AiminfI4YIGwAMh7kL8pmPW2nvE
	 8nVMrW9pJn+Vfm3SVMC/g6ULbjNLPpEXa9DUPT/VzDPDHhz+Zn7thb8Nk1xWZGz7buKMZ
	 W4PE2B1O+iPhXiCPzPtse6Ypce31vHeOM28opFkML7co93QOdhpLO7MlFuU4sWka6FJJa
	 Oa1et+t35AIr9FOKJtCl2bNzsWJC+ARcK7ZeMHQSn9uRKOQpgY6nRNH7fBhNleEYOPgIz
	 GrHzqG/I1fYEyPtRnw/ERso2+FwZQgyCEB9oss/Kjn+Ebe69X3QYcPRXYxAVNfX1ihA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=vNJbhLm2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.11.74
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazolkn19012074.outbound.protection.outlook.com [52.103.11.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A7D3606A333;
	Mon, 21 Dec 2026 13:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A7D3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=vNJbhLm2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=me8NvuWzzGsI3hST1a9ISkb87XT1k4E1LmnwyCqUpIU9gduGq32l5ZKlRnymbCHiaziI5O1j7eSY4SJmJVYHlMqABUO6QgUHXXasNjtWZWxQuy/v2AHTRD1rFtFc4OCREvXoYgOjS44JDRuYHIfzz+blLmdvRSthUwNvYBroYHeBfrmWnGIka3jIgIntlrqhniWf2doEFPt7n2EBfZgqs/HLmJjC/l+MXEch9c0JNEeMJ+sbog59i64cGCMomG2CAkhV2X/ZOt+QREFML4jZP3oXw3Rl919ZHl3n+5YQ1vErWoFgrw0VzFfbWhFNFuLPOMd9br3ugRw1DoRwv1pdlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pPkZvAD1Z1N+8XyrTWdLHxXTmhs4AZ4/z2FCTXQ1p1Y=;
 b=DnKZhDeUl1zpVo7anVJn1/9lEvqFSLtESBJOPGtLjXkehEJPgwR0Xp3GZMEh3V7Nec0fiws3wH74bdceShiLkAFKGPr5/PF/RFhhUg6Jfb9+dLcSdPgz5Ep2fqtBFkfcVKSxf+0ww5ZxLH4fFA775ClZ06yuu4GDhhn3jTxkSHZzQMfeIVk/yDYeNM3LmFm7H0A32yuoQP9m35P8TLJ+yG9Zg4LY38SgqJAlTpzdht53LNNZT1I9/cTRPOpFRg2NoRnpTh886AaPVp8FiDvGbEzO/tFvpXww5vAVIfG1tCulWcNEW+fNCedsw08TY9N0huXd7/LF21sFWKUPlea+VQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pPkZvAD1Z1N+8XyrTWdLHxXTmhs4AZ4/z2FCTXQ1p1Y=;
 b=vNJbhLm2ewtIQur6uSoFndP93hgZE+zlZk4H7XdaQ/6OsUa1/ar9EURxEkv3f6EE7LR+7GJYHqQpdftKR7oAs+cY+6rXZsGQBVC9Hn0dCUW7ydpxv9BZpLJqbm0jXSMMrrZflLulB+TLB7DO6XUOcTXwFCWcK7oK9zgAQ2s+N0ZoeD7gapD8n8K484sIw6LMvieSK++xKx1Uem6xDfyr19Vz4CMOx3lvkVWfCjZ1YQvGRRvi54xTqiFZ5yeHJwqSwSxyAGQkvI9iSZT5dgzhUxK2rJpOAhWScjK6trXepuL9Fb6KUrEYvD/k8oawVXFvFrdwcGxTtKjuu6htMLhIYQ==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by SA6PR12MB999200.namprd12.prod.outlook.com (2603:10b6:806:450::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Mon, 21 Dec
 2026 13:04:01 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 13:04:01 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>
Subject: [PATCH 0/2] hwmon: remove __maybe_unused from OF match tables
Date: Mon, 21 Dec 2026 07:03:46 -0600
Message-ID:
 <SN1PR12MB25281AFFF52F34DFB602BC02A5592@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0P221CA0029.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:610:11d::7) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261221130350.193029-1-chernyakin.victor.j@outlook.com>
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
X-MS-TrafficTypeDiagnostic: SN1PR12MB2528:EE_|SA6PR12MB999200:EE_
X-MS-Office365-Filtering-Correlation-Id: 34f649a9-76b9-4313-ed2d-08df5f62e131
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|260925184616899003|24021099003|24121999003|15080799012|22091999003|23021999003|5072599009|25010399006|19110799012|8060799015|8022599003|26121999007|440099028|3412199025|3071699003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?rzE4++tW6n171T0I1+Jy2x0zBWopBYpS6cCU+EaHGXZM8sxC4CVIJ2lBu/5s?=
 =?us-ascii?Q?HAoyE0Cz879677WygESIdRpm9wskNl9GoJZ6X4vwsw0gaJ5XNmPfsMLk9tHx?=
 =?us-ascii?Q?sAyoA8HeJyj7SUrTx+Z0dp/7FyB4ULPDqgAmZuoRphihQwMzpARI0Fr2Zcug?=
 =?us-ascii?Q?VKmiFJhLuMFM9QCfOFgGRSsprGRv700EpI7ZUbTuLbtphQIBlzel5lKWPwKP?=
 =?us-ascii?Q?2LcmZZm2Fq8T66oFhLRb0wqEr6fXO9t9JWkcQkdUvT3YG0Aot6WOz3oVcHnj?=
 =?us-ascii?Q?FasCTOU0QYvf8Z7wJydbfWsiNEWOTxj1WLb1kgyj0alYFuxvu4xRBz8cy138?=
 =?us-ascii?Q?Nu2djFbYtafC3kVbXBVAukPL4iVNx7T3Z4IUpxwpq+YLn155PEBKEbTQQxBb?=
 =?us-ascii?Q?0Ccyo2Go62LJh2mN8g8moVfWnPZmZlxD/G1oYxh38FJGT9pTf1eVMfamAfh0?=
 =?us-ascii?Q?qNBG/AXbGPLNG4XeXPygglklKYG2VXvu8nwdv6MxomjbYIHUHeZDs5D+KiiD?=
 =?us-ascii?Q?9zsJJwBnxLbNcCSWDpCdfraVMGFtbzLAHZFHOX0tosxRMTQh8OXWpp1iDTfZ?=
 =?us-ascii?Q?3jsS80GVF9Q2HyNsO+QRwY9hYGAi3jaA/vaKgHpko72BE6PYZL+QmD3/N9CC?=
 =?us-ascii?Q?ALDWobB1SReHjctEGNVUM9KIdqxcYn4tPSw+wZV3dpVTGPfKwmz/BKUTpwzP?=
 =?us-ascii?Q?oeSh1jAxisWmBXXi3B/urBPEboFhUk11CczoKpH/W3FIR3axaROWUmVc826C?=
 =?us-ascii?Q?AQuWK58lXVazIGRlFmxlB0o8Fk5auVy6Iyql0orfMQI67Aujzb+IDnFYPIKC?=
 =?us-ascii?Q?HiftEtoue/DDkZrPzjx/ic3VvzYrRx0Wv49GoA22cFt4k5qc7iRfw4shcxnn?=
 =?us-ascii?Q?Ad73muF7hCglOBzcsga9I3WP99a0jqub6WNb2GTOJ5ypfYPfqwruL36ZDoJI?=
 =?us-ascii?Q?OSqL2jgVoYKRtkMdopxNVS9PhkPWWcaPqaPLK8o57BzwMdzEE5f2IEHEAn+I?=
 =?us-ascii?Q?K0bdaS7z3HDO0cP8wdHxuAikH5czGqpVkld7c7rzuYHEoau+D7WE2cq2E0Zz?=
 =?us-ascii?Q?GqG5cOVw?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?AYHee06HFrXAK2ZC7E+/npTbjHh8/g9aVlVRURKwR0D4Q8qeqQwqHFa9UFxX?=
 =?us-ascii?Q?EF3KN/0AkHZA4ooHfKZe8OAQXoDm/gvK8ECECvJ7iMH30OOOZQNGJpiz9twt?=
 =?us-ascii?Q?z29t2g1Ol+W0uCxORFQRTZOqcrmr9ZS8oBstU97brdsQo3YBfF7DVIqlT0Aw?=
 =?us-ascii?Q?CteHYk9Z1JkVVWjT4HQXZdmnHfVOdfMwwg7p+zKW/5zIgEdJj7Iw5EePI1Nx?=
 =?us-ascii?Q?w1M7bK2295py/2PMuKTJjZ+KGbsVqgnagcSSfSNfvFuHx1l6eVnEOCmy5vl8?=
 =?us-ascii?Q?DeBfSmmcKeiuMfhuYSo7wFjs+fZiZ13ppwwKel2u5pMELqwHrmOhsmLozuEV?=
 =?us-ascii?Q?v5LKm6Qr5B/PXYuAuXY4YsaALUIqzZThds3XfsicZlzpLMz+M+976a2pRDtL?=
 =?us-ascii?Q?GEuAHV45km2+GIxHxfVDfCwFw2QaC/Isd/Yaz7M9B3e7ySqZFt4ZgejX0y80?=
 =?us-ascii?Q?InIOJvDdsJ/GnBlfwAXMZ6o57hrhX6BMDUUN5HBbwnHpEE5ChkQmoMFN/qWJ?=
 =?us-ascii?Q?M46Ey09PoQT0n/6bRE+dzsfCDSJOHwusMQxsyorrMshtsOJH/r8737zjdewh?=
 =?us-ascii?Q?qgH60lY9/JO/wy+IZ0SaNl6+2VEBfvBbGWX/Y39uioRkAYvGJOac1s5lmOoL?=
 =?us-ascii?Q?zlKtGl3+E0jgsdpK9A55RI+o14qRyP2vQN3Z58oyvaPux5k6l+SdXFx/yoy/?=
 =?us-ascii?Q?+J4CMfpaj1+D/+0gt8Q/DSsZmXUKLcNM5WrvH5LzhCSbL5rMM/3++O/KJXYX?=
 =?us-ascii?Q?CK6dDKtigOqGobdtL0p9q7jaVu8IAhMFmpEOdn+GhiXSD3KobI7VptFVJokP?=
 =?us-ascii?Q?tWkjiE1XyNq4rhjUAXMWKldh/87F2j/zM1lH9sx03qymgYRgbUKW6CfQ6Jqp?=
 =?us-ascii?Q?2niX0ZmN7cQNzE4Wo2rVyPXwurbRCtKCEdEHXuwW6I0gNi2eVPEbbtpW3pux?=
 =?us-ascii?Q?yCQXM9UAytVMgDGfGc2Vwl8wZndG5JoHbHxzSEfPDVrISLgtdxYeUr4YXYoG?=
 =?us-ascii?Q?qtt+lbNBNEkk4uoFAdUMttYJvNrJKR9GrdInBxO84jelmNhKZFlIFUzz2mzL?=
 =?us-ascii?Q?5mQzgBWuMSn08sCilMa3IZ1sHsJ1XVh+A94JiRSCqPE7/WDVMmfAqmxJhLFy?=
 =?us-ascii?Q?OO9H1jxIzDOT7knYtK7ykV8+xirsgfgE+5ncpCjpZGZTddSY9KVasJDeuNMa?=
 =?us-ascii?Q?rsB3JzdX8LVEK3GIz+rs5NXpa3GqfgIVV+oevMDY1p+VDYZHudeXHb5z+0DY?=
 =?us-ascii?Q?oibneu7InOSD/feeaZM/L/aav0ZpIc6jisYsa/Z/EE+/q+oN8vgLq+5Yyt3Q?=
 =?us-ascii?Q?Dpjm9Ph2jlLLoucsXxovuP8A5EC5oRvR4ECzDnnNBK6BjNXShbYmWyDrTqaB?=
 =?us-ascii?Q?G2K6xH8e9Cry/6d2Jc3bHAjQI+C4v+XDGlhckS8TzHFBplW44g=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 34f649a9-76b9-4313-ed2d-08df5f62e131
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 13:04:01.2069
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA6PR12MB999200

This patch drops __maybe_unused on OF match tables, as
simply passing the tables to MODULE_DEVICE_TABLE now always counts
as a use and prevents the warning.

This of course only works when there actually is a MODULE_DEVICE_TABLE,
and a few drivers are missing it, so patch 1 first goes and adds those.

Victor Chernyakin (2):
  hwmon: add missing MODULE_DEVICE_TABLE(of, ...)
  hwmon: remove __maybe_unused from OF match tables

 drivers/hwmon/ad7414.c                  | 2 +-
 drivers/hwmon/adc128d818.c              | 2 +-
 drivers/hwmon/ads7828.c                 | 2 +-
 drivers/hwmon/amc6821.c                 | 2 +-
 drivers/hwmon/hih6130.c                 | 2 +-
 drivers/hwmon/ina209.c                  | 2 +-
 drivers/hwmon/ina238.c                  | 2 +-
 drivers/hwmon/ina2xx.c                  | 2 +-
 drivers/hwmon/isl28022.c                | 2 +-
 drivers/hwmon/lm63.c                    | 2 +-
 drivers/hwmon/lm85.c                    | 2 +-
 drivers/hwmon/lm95245.c                 | 2 +-
 drivers/hwmon/ltc2945.c                 | 2 +-
 drivers/hwmon/ltc4151.c                 | 2 +-
 drivers/hwmon/max31730.c                | 2 +-
 drivers/hwmon/max6621.c                 | 2 +-
 drivers/hwmon/max6650.c                 | 2 +-
 drivers/hwmon/max6697.c                 | 2 +-
 drivers/hwmon/mc34vr500.c               | 2 +-
 drivers/hwmon/nct6775-i2c.c             | 2 +-
 drivers/hwmon/pmbus/aps-379.c           | 2 +-
 drivers/hwmon/pmbus/bpa-rs600.c         | 2 +-
 drivers/hwmon/pmbus/delta-ahe50dc-fan.c | 2 +-
 drivers/hwmon/pmbus/dps920ab.c          | 2 +-
 drivers/hwmon/pmbus/ina233.c            | 2 +-
 drivers/hwmon/pmbus/ir36021.c           | 2 +-
 drivers/hwmon/pmbus/ir38064.c           | 2 +-
 drivers/hwmon/pmbus/lm25066.c           | 2 +-
 drivers/hwmon/pmbus/lt3074.c            | 2 +-
 drivers/hwmon/pmbus/lt7182s.c           | 3 ++-
 drivers/hwmon/pmbus/mp2856.c            | 2 +-
 drivers/hwmon/pmbus/mp2888.c            | 2 +-
 drivers/hwmon/pmbus/mp2891.c            | 2 +-
 drivers/hwmon/pmbus/mp2925.c            | 2 +-
 drivers/hwmon/pmbus/mp29502.c           | 2 +-
 drivers/hwmon/pmbus/mp2985.c            | 2 +-
 drivers/hwmon/pmbus/mp2993.c            | 2 +-
 drivers/hwmon/pmbus/mp5023.c            | 2 +-
 drivers/hwmon/pmbus/mp9941.c            | 2 +-
 drivers/hwmon/pmbus/mp9945.c            | 2 +-
 drivers/hwmon/pmbus/mpq82d00.c          | 2 +-
 drivers/hwmon/pmbus/mpq8646.c           | 2 +-
 drivers/hwmon/pmbus/mpq8785.c           | 2 +-
 drivers/hwmon/pmbus/pm6764tr.c          | 3 ++-
 drivers/hwmon/pmbus/stef48h28.c         | 3 ++-
 drivers/hwmon/pmbus/tda38640.c          | 2 +-
 drivers/hwmon/pmbus/tps53679.c          | 2 +-
 drivers/hwmon/pmbus/tps546d24.c         | 2 +-
 drivers/hwmon/pmbus/ucd9000.c           | 2 +-
 drivers/hwmon/pmbus/ucd9200.c           | 2 +-
 drivers/hwmon/pmbus/xdpe12284.c         | 2 +-
 drivers/hwmon/pmbus/xdpe152c4.c         | 2 +-
 drivers/hwmon/pmbus/xdpe1a2g7b.c        | 2 +-
 drivers/hwmon/pt5161l.c                 | 2 +-
 drivers/hwmon/stts751.c                 | 2 +-
 drivers/hwmon/tmp103.c                  | 2 +-
 drivers/hwmon/tmp401.c                  | 2 +-
 drivers/hwmon/tmp421.c                  | 2 +-
 drivers/hwmon/tmp464.c                  | 2 +-
 drivers/hwmon/tps23861.c                | 2 +-
 drivers/hwmon/tsc1641.c                 | 2 +-
 drivers/hwmon/w83773g.c                 | 2 +-
 62 files changed, 65 insertions(+), 62 deletions(-)

-- 
2.53.0

