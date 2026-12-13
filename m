Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.1.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797194959;
	b=EC1UYQl88Omh5yi0BYP/R3kvRawIDtCH1gjhZR117CT1bTWzVYhvt1dPTEwWAag/S4yq
	 iru02J2VXl0SuQXsspBmGTSxMchkE/4Wa8uZn5BNnXgCgZWpjCl5+z0eOnIlLug80zeHV
	 HH1dhHsQxXntKHarDewPMQl7pm1yLdXVKB4W+dQnapragVy2rHSht4WrlmGd2IUqLnpVN
	 yEEdusE50+vfJ+cpLDhvzxVmkC8GH2sjMTyFOie7V4Pj49v+51Acif5uKKqESzsMIerWe
	 6P+KYJP3SgSFTYqw4x1FsK7myUjnuHv93fvoPA9FoG+0zQJR3bkDhzIWYDn6Nb/6Weg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194959;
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
	bh=X5Q3AZJ1g8MssDOI46GYKIGO4gG0XvbATHSg+39G5kE=;
	b=HfTMHvAxGtO/+lo/ZX5IWJcB/jI6HY3PrZSpYBsuGQUmOYDZdKaYWUD/+IbGqj47kMBM
	 00zMLiAzsaZWGB1XpZ91ljgMViIco7CJYH9I+Z5ku0q8nRan2B7RZn9uWprrAlNZhjd4N
	 x6y8AenS83UT/5Tm1jWQ26lQLJ6VKds3LMrRDK+L8BeGJqFAWj6MErh949TigN4uTHF8d
	 7erLPf0joswOVX4PP2a+/afcQDpTZ9DDQpfSiaAJwxS085yoGyFe+Oi3PLPpi1q4/AwY9
	 NVAhMgy87cc3XeOZ9Azo97+PGUeuV03rwT/ROBrgpirTDP8+cNqP1RlPGbg8unSFSqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Q4Uixyeu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.1.9
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazolkn19011009.outbound.protection.outlook.com [52.103.1.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ABAA606A31D
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 20:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ABAA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Q4Uixyeu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hG8gAK/5d6bZ4nN5OyZDtyUSqgFDxBnz9ft5OZZap+ZPJJ7YJSWno6XPrCaZ4QrRPJVtWQaGQdtZ3EUj4kyh5YpD+/JAbIPskASMR8CbIqtmiPMVatd7gzYl3uQL3BnUjBlU7jvTFr9Lr9UxWj3xl9kOI/uOh0AXv2TrPxAgMXWYMq1o/PuI+5o9QAv9xG2n1KruSoSe1rPQR9ebEFYhX/287kJPYjSEyrwUikEfCItUgOpHd+h+fVJUIP4jMV+4C0KormRFiqaujRW41TTFzWLo80Akr0hsyhEZiaNPS2rRrWrPvSjS7XOlbax84Yhg4+2wK0ZXUORoeUeJjLpNwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X5Q3AZJ1g8MssDOI46GYKIGO4gG0XvbATHSg+39G5kE=;
 b=Ct9mGI7FpzwjcCxmGOr7LwbmnSope3yOm/Byg2iDRcCCOdhfQkwT8ihb3S8sWWwQkWQSfLF9y/vaREQisVzT5zW7MngAauXMFKx+wcavMjW1LmSM5oUrs+srHMbu5vv23OINCHdgOLnaZHgyPe1AxaUx2+RJkG6bquunf6QaoDKxslWkWDwTDtxYExV2gwuCfhY7oY7maj9kSZqbe/PT032tf7ptSYMKd9ZLK4R9BQHThGdqLQvDIV07FCSnHz371FwREr1AUF9/Uudn4/nUk6zYnkj+u+KFak+GSjiEPjKE9EGcqP2SiSLH9Yz8qCyr7UlX20XDdfzelan11KghyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X5Q3AZJ1g8MssDOI46GYKIGO4gG0XvbATHSg+39G5kE=;
 b=Q4Uixyeu8ZeGaMub5oMfctvvHU3XccCO2vc7QbLgkFoqmYJwXlr0czilTbC6+c6Qa1AO8Gp9Ev3XV5rU/b6lwwyaLlBDJBNX2B7ue9SojD3yQHvCd0Zxg9zqwLZArbiob3gORHE4bCQey6J0j3sdecP0KXXnWjVQG0+fGHp5J4mhjj1PnGulnwBI/KRGegpUOdcV0Jqvf72igKqO5DqTc3w1oO08iRNJjaBg6lEiyDxbPlXHaUaLs20hCw6nSEcYxrQR7wlcn9T3uOc38E/bsUTr3Z3HmwIvnsz6K44bskIRA6vcCEg6be0O4zLpjx0Vn1A71Osb4he94z+SiBE7yw==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by DS2PR12MB9640.namprd12.prod.outlook.com (2603:10b6:8:27d::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Sun, 13 Dec
 2026 20:49:17 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 20:49:17 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: linux@roeck-us.net
Cc: chernyakin.victor.j@outlook.com,
	linux-hwmon@vger.kernel.org,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v8] hwmon: Add Razer PWM PC Fan Controller driver
Date: Sun, 13 Dec 2026 14:49:09 -0600
Message-ID:
 <SN1PR12MB2528E72DBFFEBF49A74B57BCA5512@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <fbc79a9b-3542-40ff-b47d-e00a04fa6cfc@roeck-us.net>
References: <fbc79a9b-3542-40ff-b47d-e00a04fa6cfc@roeck-us.net>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR08CA0015.namprd08.prod.outlook.com
 (2603:10b6:610:33::20) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261213204909.471267-1-chernyakin.victor.j@outlook.com>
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
X-MS-TrafficTypeDiagnostic: SN1PR12MB2528:EE_|DS2PR12MB9640:EE_
X-MS-Office365-Filtering-Correlation-Id: abfffbdd-7e58-4fc9-d47b-08df595a8d94
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|24121999003|22091999003|260925184616899003|5072599009|23021999003|15080799012|24021099003|4140399003|25010399006|51005399006|19110799012|8060799015|3412199025|440099028|4302099013|1602099012|40105399003|10035399007|26121999007|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?Xp0SGYkM67tYsWuC4BiEwyDuWyuGJUN7DQx8Oc/Wyc/nT5XpIQwlDmOGflVH?=
 =?us-ascii?Q?QAvKcVSztPJ8xxg+wE3dkOPg+BBts0yS5Fx2e6JCuHlguUA9EBXRZvORUgSX?=
 =?us-ascii?Q?7hPZzroC11fCqtmR68mj2z0KF7vmSW2QhGPgP5AnNRjSBiaPezCNDHPA+fF2?=
 =?us-ascii?Q?9skEzqvHRoCIgEeUg9bEys3icX7CpJF/p+bHo1quD/EWasnOWjKxfcACR39u?=
 =?us-ascii?Q?vRF4CN138nK8DKigwxj2LlYQZn14xZ1nFgZJWOJ8nWoaiwSXAzBbuvjeDcWh?=
 =?us-ascii?Q?noxWG0zMwWZghGx7kQpnXwO8VrPTROKA/63LevIvK13B4j/eiidWThKDumcX?=
 =?us-ascii?Q?KiosN5awQMgZ6x2oJWDvLfMWuyh+k0ctkNS3w2fCXMbHm4zE2uVeARg7P8B4?=
 =?us-ascii?Q?KuMYhaMFIV7CLyjYU0jtGvqSOPuMkGAjmEGxBzvQu2X3OPVNXMcmHpSN98gv?=
 =?us-ascii?Q?G5dp19AGTd2mCh2xoPXXwTZLr4zwaFLFU2tW/Cgn/68T0p5NnFTjghT02AQ4?=
 =?us-ascii?Q?svOgSYBoqktyufvk6mtCmj8/9L4KKP6IUbSMaAevgNE1M1aOscUkZpxq8yX1?=
 =?us-ascii?Q?EblLxFNgkPT+77hGt3dXQF8q+G6KVtfzhBh9w8bksuSxMq1LE8WQwkjIz83T?=
 =?us-ascii?Q?yU9Qr6SWwvfDg4ILNYkwEdgdxT9iNuCtXsHELxAOW97q5zE2yevxOGTZjGwZ?=
 =?us-ascii?Q?ICvTpNwY6ml/fxbJGD7NkH0a/ByEJUz61jz5SgF+S4f19ZjsmSJfb+Lxr7Zc?=
 =?us-ascii?Q?qA+MSstLXRiP7qDQ2lgB/UD+QUFZBPy+Rl2bv1St+5qE+HlibHAf3RJptWer?=
 =?us-ascii?Q?/cqEIM3krjQv87RjMYjZoP8PDe+eN7tQWbAE652aJFY8i4Xulm8eIBHWfCNI?=
 =?us-ascii?Q?D9EXUgsel+CyfVx+r4ew8CCjRjN442Vvw3OXOJFDiF8mVsyJI3SesUV1GICD?=
 =?us-ascii?Q?lXWE3UWfggYzlMYVBJlDLZjN+r+Pa+Lwd4kzHg5A2YuZUc/kbZKtfp18DXLx?=
 =?us-ascii?Q?kNSozG4vhu/eNqz7mWsXgzNAxfrnUF1hxGPA5jV9bSDUCD6MxwEZXmlJx3dA?=
 =?us-ascii?Q?KwO+cAThTJDz6s+GitJ5HkduGckxvXSvGwc40NXdb8tUlhGC+Og=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?m1HtlsIqtSzQVqqZxnIlUri7Jg5VohMhSngIH8Tij6hCZBj+5/q/+HRIE1Sv?=
 =?us-ascii?Q?PNgVkqNA5+8oP/FkDiGiG/iIlJHaitzDSxHY/O4IF4lZb5Msc8ugDCvIzXBK?=
 =?us-ascii?Q?4SoEEPt7DnG5iroZ5AcRn2UwVBIxQRyKmIppbvqQwpX7OFrBVNDk5tl8TuUt?=
 =?us-ascii?Q?4JTVtmUs9noZjYqwGOTGo0VEaKSFyjXkYtXne7sFgjwlCaTUV2P51N81m5T1?=
 =?us-ascii?Q?yBQbhoSpCIseyJklEKYWxAcXWAFOjMuAOoBI2qK0Q85ed6oOQangd3ppI6wW?=
 =?us-ascii?Q?obPZb1paq5QhxH1sw7BsEoethrVr+T39iQ+pfNYEJdzSzVr0+gxvKgly1ltV?=
 =?us-ascii?Q?rqNigwyE4QNo5DVtndmVLrE9BCYAswv2lNTFw0FaGZ8E34pC8PUa7diA5ke9?=
 =?us-ascii?Q?l8MWEc7KDl//U3VT7uXUaqOzhUmoHkgeELvyj49MEv4AEymCDKWgS6n4aF7C?=
 =?us-ascii?Q?2unp7dWW3CObVqQUznLTIuN17iF47JxnIL4Au52hNSunopsfaHm7qqI+7Tzj?=
 =?us-ascii?Q?BTke5Tj/9Z3CZ3cnf692nkZeKmxQEcgS9nODZF6S6LR1Od5daxGpqNPKU66h?=
 =?us-ascii?Q?YLArjM9fsWUc6xCfsUbWPsitjovuEiy0netBdnN4Ju6K/06mLmSDvSYOKYfB?=
 =?us-ascii?Q?z2sTVBi98P9nPmEaInisTy6U3TbOg/A6qC3+98wvjWN6YMr23RkzuvNIk6BK?=
 =?us-ascii?Q?vOqhRgOn/X+OJ/xavMVtHcSVT4VKTC7bpC7fwO9fnTHStv0NQop6rwIxrJtJ?=
 =?us-ascii?Q?5BFI3UvGnIEov+ZsHWN62Piqxl42PBNZXiOKIUVFa+cWxoLsu9np9M4W0tUQ?=
 =?us-ascii?Q?bK8enYCqgzojN/jgdC3L5igTH/ZYy10c6WTMDkUpXRKVLE+pUHn6quNzppuR?=
 =?us-ascii?Q?8QY5WyYX14u4wKUg/sq+qjSYRf+W0prrFHSN6wUbRzBvOf5A7qomDRUpGo/i?=
 =?us-ascii?Q?XKLaqQlDFkmDukO12C2WVPUP6BL5x+ZT01iz6AdigDVfsK4aT/bPJu06bEOi?=
 =?us-ascii?Q?6cmKMTuHIQKaRxWwWI3GiltpHFIKG3vUO1Y41JMX76V8sNRp8WwPODgIple1?=
 =?us-ascii?Q?26X1gp3yoDKuHFM/oQB+xsQkfhpkNbqNAlGLUDSzc9eKYu77h8HUptbfp7Fm?=
 =?us-ascii?Q?pbfIte5XIwRtityGDXLciPtsT2956FfX393bpheBE4va2EmEXfo3NiIsWFiZ?=
 =?us-ascii?Q?iED/CuNEKoxISJtGOdBza+5MRbX4heNuMjDz2NGhcwpEOigehS7P1VgZcHVF?=
 =?us-ascii?Q?noMpBezYQ/BzYJaxB/NBUcCPc5olYFcNJAB6LJwHauUJTHaQYFzAPpcj1+45?=
 =?us-ascii?Q?BkLhTeNiBE1uO9t0KuSs++qr2RMi8U7KH1Nr/bLFTKXV/Dogj6m47sf0rq3j?=
 =?us-ascii?Q?N+tYeSN4p6RWhygkehrGkkOkWwXwUAWikVOuounhx8yanLYrwA=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: abfffbdd-7e58-4fc9-d47b-08df595a8d94
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 20:49:17.0419
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB9640

> > > Because hwmon_lock() takes no reference on d->hwmon_dev,
> > > hwmon_device_unregister() frees the hwmon_device while hwdev->lock is still
> > > held, and devres_release_group() frees d while __razer_pwm_resume() is still
> > > using it and issuing HID requests after hid_hw_stop().
> > 
> > This is a repeat of a problem reported on v5, see my response there [1].
> > I don't think this is something a driver should be responsible for handling.
> > 
> > [1] https://lore.kernel.org/linux-hwmon/SN1PR12MB25288BFD12739FAAAB874D24A5512@SN1PR12MB2528.namprd12.prod.outlook.com/
> 
> Possibly, but it is what it is. Gemini suggests that we'll need another
> lock to protect against the problem. Here is what it said:

I want to elaborate my argument a bit:

Even if we can, at great pain, handle this problem on the driver side,
I don't think we should. If we genuinely care about it, we should fix it
on the HID side, once and for all, for all the existing drivers and all
the future ones.

In hwmon alone, it seems to be a problem with corsair-psu.c,
arctic_fan_controller.c, nzxt-kraken3.c, and nzxt-smart2.c. I also see
several drivers under hid/ with it. Even if we handle it in *this* driver,
what about all of those existing ones? Surely we don't want to go and add
this complicated "static mutex + hid_drvdata" dance to all of them?
If everyone is using the interface wrong, it's a problem with the interface,
not with the users.

It may feel like we're knowingly merging buggy code, but I think that's the
wrong way to think about it. The bug is in the HID core, it's already there.
We're not adding any problems.

I'm open to changing my mind about any of this, but that's my current stance.

> Thanks, and sorry that this is dragging along so much.

No worries! I want to do a good job, and if it takes a while, so be it :)

