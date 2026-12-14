Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797209422;
	b=EHEjp/ozFm/mxeWHGZwcSPn9iPVqIRpUU5NpVoK+dveSPpjHB9/BUPBBGGyEGOrDf/92
	 a6wFuCH2DUamSu6fcIg5Bw3pNzm+O7M2p02EYuLIYVfxHAq+RAevFhonAsaYiuputMxDk
	 I2mV8O50kHYaUTXTVCmuHBThv9McFX2+vJsHIoFxZ6zavvOU0lRAbd6jT0lUJiVQXh4QD
	 ge/+whQC/rTxuIpTiphp2Ql8ohc3dL46fJyF8j2xfR+AU14EeTfmz0fF+q7wy34MH6b9o
	 NPC1PtvF891ReakLQM6hrT9PelRoOIYivwQ0n/Q18UmN67Io/Sol2tvt+2I3ZIzkM8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209422;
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
	bh=Zl+ND4YowYr5DGKkEQhu73qdtj8JwE4YCNZCq9qt0NQ=;
	b=U5Kt7sFWINvUvvr419KURiZnLC3NjQnjAmpvxA7nzWNlzgoskaTo9y+BgAIjC0HdL8/0
	 60Tr3O0ALwJ8YatJo/kQ2t9Ztufzq4y9fIlaIDdrtdiPA6GXvn98/hgmYIoMLnpZ/+w3G
	 KzaBvNeGaEDh7RGw8HsvShapFoyY3KfO4kSHhS4+p26XzGjnnv0TSpGYP5oN3dBvhjfrL
	 loC1KPxK1oNdbXzAO4aBfRpMp1C9fgQZke/iobG87HiyIIbTky8XfLiLEWO/W+nIRdfHi
	 2yawp8BEv2UbVxzJwhZpAW4aPyDeyZM2d3bqrnaz9op9+I+hoRy4ip/gg+1N6xCYtPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Lvwj8fh8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.37
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azolkn19010037.outbound.protection.outlook.com [52.103.10.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA6C606A32C;
	Mon, 14 Dec 2026 00:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FA6C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Lvwj8fh8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Tuy62QBxSL02I4RNp/sxierVI2Kuf32LdpMS0kcX76X9Lu+CAM+EnuzEMlcaQ2KQJtVbqWXslwGSmKbLzfpidHOUKluJNM/Zh/eOXNw/W9T8MKQLb0QAnAUlScEm2K+eZ996qKEI8aYYxjqgqyRpreWf8gf9qzu90m33Vd5nMz7MOIBugih7dSTLVZ9aPoO9RHQRh6LIlC9eX7g2oAthyt5zfKJ7hPFFTQgs06UcGNPmXG+LbXYt3kvpgY5Xr2xRlDM4gQOIWVwTdkIe90B13e+a8fhUThLjwYhK0APGDsTluTrr4PtEIaS4+SdESksVXnoMxCKl2W5eeI5JPeRcVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Zl+ND4YowYr5DGKkEQhu73qdtj8JwE4YCNZCq9qt0NQ=;
 b=y34dmsJg+DKyyKczb+ORHxH5fGDM/MA2vbCKJQcL8l0B189W19iih+jI0qws3CZ79ywZrStxx4YKLtz1KytSR2JIpQNtxmZZEcqXJdG+nxQVyjQM5Pk22/BnfzdMBB/ihs46IeF51xlzk99TW2aYWMvzvcBDl6mqDTzhBGyKFN2ajzlx+fCQckAK9Azoq3hSmGyLDZ5TwbBwSbk7CcN83GLuXZwduudxDtMFHZNlO4/n7VhxOPvZNUDcZX/WidHTdy0sX/9Pyz+/J4Yl5x0DUIlATNXkXVmCsu2iOhr5P/dmWjp9DAbakhAV1SPfsw8Ufz36iFCvF6hjA8KVaWBqEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Zl+ND4YowYr5DGKkEQhu73qdtj8JwE4YCNZCq9qt0NQ=;
 b=Lvwj8fh8mDUFticqzQf7Zwttw1w2ajSUfFCmcMo1yyqylD75baxznCmLZdxI0lJPuUbtYqrZXO4TZIuz67HSNee6r1ElMI1uSj14JhfHLQuc8qY4orJ9eOUfzsx+kH0l3y/CqRVC+e9AF3t4pbwxGRHUxa3VSy6JlSyUTkVcbd/UIWg9qgmDPiqIM5oReEV/RHFIEa/aVQuEg3fBrElpL8wrEsA8Md/z1DBDasXDjqVXx2RYM2+B1yZLIhhj77CoU3irFNILc/XU/glwxONZVsHRTD5y99EL09KcTRVC+RqkPwdgf/CrH9piy2GJNJP8KDmJlmVwGJ+c9g4TRHRXxw==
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
	Guenter Roeck <linux@roeck-us.net>,
	Jonas Malaco <jonas@protocubo.io>,
	Aleksa Savic <savicaleksa83@gmail.com>
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>
Subject: [PATCH 0/7] hwmon: use pm_ptr(), pm_sleep_ptr(), and DEFINE_SIMPLE_DEV_PM_OPS
Date: Sun, 13 Dec 2026 18:49:56 -0600
Message-ID:
 <SN1PR12MB2528AE7ADF2DF0F438CBE64BA5502@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR03CA0376.namprd03.prod.outlook.com
 (2603:10b6:610:119::23) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261214005007.512906-1-chernyakin.victor.j@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: 57fa13b0-d79a-4175-204f-08df597c3973
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|39105399006|24121999003|22091999003|15080799012|23021999003|24021099003|19110799012|8060799015|22121099003|4140399003|25010399006|260925184616899003|440099028|3412199025|12091999003|26121999007|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?Zws01vUqRTS0vsi0WOUzrhsSlMt9JW+xSHbVT/XcTALGDq/k4xSHTvPCwnCW?=
 =?us-ascii?Q?dBgtYmsyDho93Wrrq9ZZatI+LfeJxtuNTT9JxCEMfD468AW3SGeKKMq2pqM/?=
 =?us-ascii?Q?tWPNenI7zcKoRNxcVwugve3AQ4HKsq5/hyzO1c2mawNeoGJtbij7PFfhH510?=
 =?us-ascii?Q?jSmWRnNUUnFi2dTurUkYp60846jpcKbaJlfPhXQVu4NSkHsOQz71cLJNa6l9?=
 =?us-ascii?Q?YqSwmguxI6xbfxLH6v+kr3dqWPoBUeo7rJHuM2pfWwFQMUq84nzQMrAuf8ru?=
 =?us-ascii?Q?cVqcm3qKrW77tb35zt1G8st2ATbzimM/N5e0nQN1q/B9vrOdNVYkY+1rRxw1?=
 =?us-ascii?Q?pneah0skBBqhqDUCQJZBaB9oUPQ+qJk03eAuYnrF6OPi4zf/+iicRAbXxmsT?=
 =?us-ascii?Q?d4P0J3em05IVyXFf0/4TpF/rNDy55oKYXgwXfiBxV1GaZVg+ZStAbZjET4g3?=
 =?us-ascii?Q?7BNp4yhgZg6cSKuxAFG72HDqieh6qPTbidwL4GipiVMQUbWsAu42ig1gUMgX?=
 =?us-ascii?Q?Cn6OcIAv/gqHynLYHsd6zOzRAEoGT/6O8WfwUl+Wwz6SkU8qMJeO1uxusTrl?=
 =?us-ascii?Q?xML2ocqobAXk1z/S8fPRVg5oO9nlcT99bveysAjKmTkTIY3jfExcPyosz8zo?=
 =?us-ascii?Q?fN6WJ2IBKq3+/elKONJGLDLHAh/Jml504DgOPHiY77bcx/aoEWlMdra3fPqE?=
 =?us-ascii?Q?5C99fcV2wxt2KXzrqbFVF3wOKkgHyfilo25sXhz/bym4DGEvQS5/83FsncMG?=
 =?us-ascii?Q?5kIfnGLauJnp7FQpvSA5/TXRGX/qt+NWaVOXAY1SMkyfsQsqfFjIpp9aa+W2?=
 =?us-ascii?Q?c6Ng/mUYFEPPIOzQrXioecQP8vCSE/T8cs2o0gJl2L/j7I3ExgrI/uz81HcX?=
 =?us-ascii?Q?bbLBbIjxx7AnUExLXpt7dWIZRGjaxI9CyD29gNAI7BX4TFhf6RkryWeRcTV1?=
 =?us-ascii?Q?yPlY7rRBGdB88mO7wFBwU2Tt6v6rcGsPnaSDnh98zi2GdJWmeFsdY5nuhdyL?=
 =?us-ascii?Q?vcClQXRyG+C2wJjpZQaKakw9zqG8cmxOBUhgQcWmqX3sBgfs3Dw3x4S39UBM?=
 =?us-ascii?Q?jDSQ7Qr4/B3Qfl074xyQqMRY5ZW2G6sh3/Hql8oGaFUQLYHW/t/GtniY8RAB?=
 =?us-ascii?Q?VckDqZDrBJrD?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?JsFe162hy7xbs3riahhR4w58sw0/5fIhJVA+Y6DUYlv2ed5ekVr7sewuSG3F?=
 =?us-ascii?Q?LqO5J5hpD0/QEYcc+3vXspy27S4mSlJ+WX3NWs96TPKletu7y36YC248AtNP?=
 =?us-ascii?Q?mQsXMvikAV97QZ4D5Vq7NCopafpyfIamQLyTcdcwTRPsmdTqg2344G6dp1Ga?=
 =?us-ascii?Q?FdyJkclJRXKmK/Q1UWkreXjbSxwc1gbentkjvoKFUFXp9NykHFP0nuHLFHRM?=
 =?us-ascii?Q?uxMGrTXyFBWvRRM5QCf+LYOrM9IdY6M2pijwoy6ig1OfMe0qcJ/atu1PQ+Va?=
 =?us-ascii?Q?DMofn5JH0r/KP7iz+PGLQT/jqZNbn6tqJkDLrLZuJlLUkHAIsrxh3KXPNlUV?=
 =?us-ascii?Q?JzhI4Rfgs1AG7m63qWQRotcyw4pV8p9QHZP+IoDr3Km5ruQJQV7CGjFkyMra?=
 =?us-ascii?Q?rd1rXBnbJ4RCmAyNcn5AtqQNzvkEV0bre/PqlqLbCL36LJduYuih45TUQLrE?=
 =?us-ascii?Q?Z4pkRrhz4kEjFeKdi8odYgGRc65eqE/ZvbCLBvSPhjlpyrA87u+73mjTvvNJ?=
 =?us-ascii?Q?5vZod6EBsX2ukAseP5qDsid31MmvYjiwD/jKSYPuXcriWUcftjoRVGUB/bcn?=
 =?us-ascii?Q?CA+xjJ3B3v/CZbfo0vDBu+8W5LzQnFwBpiL4jIH6IlxMFUa6Psv4l0hPfeXe?=
 =?us-ascii?Q?wgngdTipkr93LJLLdx9q5wtWW3t6JZKRICYrAKOtsYIM+vUilN4um9ug8VuO?=
 =?us-ascii?Q?agv8jFJYT2mwBIzP0az30hnklW81FPy3dr0bVPuLFUqU44qu/8aTY8z6v/8F?=
 =?us-ascii?Q?ZwCm3R7qfTlD40BZFShIbjU0Y37AGaZ6NKQM4ceKbUsv/WZ/3qYChzAGeRHg?=
 =?us-ascii?Q?Ta6irijSl8pZ3F/RsVoLT0Vu6KAGkCFdw4CZ6+FTKA/sELkE0Wfq4C8crX7u?=
 =?us-ascii?Q?sCwyOI2rJkhs8J4M65jDvT6RI4zBUve2ZeeOPGcGgy/yn5X9CPCp5IhP6QYu?=
 =?us-ascii?Q?L8fvsYFdytm8OTIWoH2KjQVneI+nKQkZN8npL31srT+jhbtfKB2Mnzw0bLAO?=
 =?us-ascii?Q?KqVihF1I0ETufRCbLOUx1MEftCVMllM6fcm9nsZxjW9vV5qWv3ECHtNhzk+v?=
 =?us-ascii?Q?NWDR8U5/tG+0/PyadzY44r9EsgnHQYZOlKPbifuPK7NvUIEHEkeNLl7AEE9V?=
 =?us-ascii?Q?oR7Pv3RgX9WRPsL4zQmg0mr1rtDzKFtaLyHRy1Rrg6mH4O+HHEYZZFSmt6OC?=
 =?us-ascii?Q?RN382W0vI55D3eSGTSbPjFXTIGdxXgqpNLYRd8ZJzGcv2Q6DPbH9BXXFB9VF?=
 =?us-ascii?Q?fOCv/saT+0v3AsoCFKWJ9l1oSO0zbki40z7F8X3NfPwQWeagnqQTWXAEK8kR?=
 =?us-ascii?Q?XCfMrW78imoOLM3UJ4pIFb0M/KNvm4IGxtXpXvjCmf2HfYGcOxhHZrYG6R4H?=
 =?us-ascii?Q?HE2kKhH9azJcVhxpGMa46aa5agQha9W/v8AJxTnswtrtt7A4KQ=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 57fa13b0-d79a-4175-204f-08df597c3973
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 00:50:18.9995
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7251

This series ports hwmon drivers that use #ifdef CONFIG_PM or manually
fill out dev_pm_ops to these PM helpers.

Switching to DEFINE_SIMPLE_DEV_PM_OPS is strictly speaking a functional
change (drivers that previously didn't set, say, .freeze now do), but
that's a desirable change AFAIU. Correct me if I'm wrong on that.

A couple drivers #ifdef'ed out struct members to save space
when CONFIG_PM=n, which isn't compatible with pm_ptr. But seeing as these
struct members are just a few bytes, I just made them unconditional.

Tested by compiling.

Victor Chernyakin (7):
  hwmon: corsair-psu: use pm_ptr() instead of #ifdef CONFIG_PM
  hwmon: jc42: use pm_sleep_ptr() and DEFINE_SIMPLE_DEV_PM_OPS
  hwmon: lm75: use pm_sleep_ptr() and DEFINE_SIMPLE_DEV_PM_OPS
  hwmon: nzxt-kraken3: use pm_ptr() instead of #ifdef CONFIG_PM
  hwmon: nzxt-smart2: use pm_ptr() instead of #ifdef CONFIG_PM
  hwmon: w83627hf: use pm_sleep_ptr() and DEFINE_SIMPLE_DEV_PM_OPS
  hwmon: nct6683: use pm_sleep_ptr() and DEFINE_SIMPLE_DEV_PM_OPS

 drivers/hwmon/corsair-psu.c  |  8 ++------
 drivers/hwmon/jc42.c         | 14 ++------------
 drivers/hwmon/lm75.c         | 12 ++----------
 drivers/hwmon/nct6683.c      | 17 ++---------------
 drivers/hwmon/nzxt-kraken3.c |  6 ++----
 drivers/hwmon/nzxt-smart2.c  |  6 ++----
 drivers/hwmon/w83627hf.c     | 15 ++-------------
 7 files changed, 14 insertions(+), 64 deletions(-)

-- 
2.53.0

