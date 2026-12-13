Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797190021;
	b=d1ko4YEOVDguLIYFcNXKsO5ilO4TytEiIaylJmYYFams8WHoMA1P5fLdGAa8daSUp2OY
	 1b6/uaA3j6QQkF2qPabc+W51jurLDiZfkI027BgxWOw4OlUOXffFWb91eHBHOunbicAaf
	 9XTETnWs0l1FOY4VmaI3eFC3DMylsFXcvOQTbH4BNL8qms6omoNw2UXAbDuPEv44DN3ox
	 3MnOOOrTQxjqn4pweq4J9jdYLNO1eT0Kh8uDkAqpvtr1CQiAHdJZL4vaRueEv7C2iBO/W
	 pWoOhwNh7JEK2pkGZ/z26KQPIeAsksjI0ZQGskZV9E+WIk2vezgZ+b/cV/T1TrutPmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190021;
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
	bh=NdVm9Xp1CoWKQpYNLkicS88JoRJfYg1/kHBXFBfScF0=;
	b=mhhGecfW1e9IfJufSgwmKvFRc0YipgLhSC7ci6ez9/TdgBtlmHEFvlk4ya8/2mAjoEzA
	 5oTp4FURz0ozFgwgcgIKo0P0Hqo6R2XVvZXlqlt+rlW3fMpVtMF++XGuutclgc4s9ZTKy
	 bJz11uY25ckMCn2HK20T/gAj6XjHgsLpd/VyrJFRhVjWwrCv1Opx3ULkthuxsTQ8n/05K
	 S0nOXW7W9u5CJ90BfU8TpVLSRqpZ77oqdL2ySZgb8W9emsE2KD6v6gWuGlxS9aZWMVGvz
	 X8Ca/rcgvR2CQicXf71+mtrKZ/UGW2i+134ee+ahKvo9gn+V6SjuiPApR55L6yLXmVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=CT7704A8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.82
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazolkn19013082.outbound.protection.outlook.com [52.103.14.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B45606A31D
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 19:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7B45606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=CT7704A8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NPJKpeN3P3aU78DAJpWc1eVqQYfsd9sGFBQE4sBJIehX8YMsdxaPWlP/qhuxV2bD2JtMDcMTfB+j8JbTWsNA/nI4/C0D+COE2n6AM2pI/SsZxyzPM8guSQ7IKFO4yvibZnlJ+KkwYEKBZjQcammr9WaX84NswOoXjLCiyKm/tPosz6rQnU5Fw91VbQuVgqCN6oLpkuUQtfz1WTlVbMLMF5J2EINvp6QWBoidOOM8mj5d7Pama0Z9tsAQiLlflnLrxhRoeTzTPcAx/R2wcom1cG92jIGDdolh8u/PVDzVTLe5xQ85A8JYijEvg9PLM3fJ87xozCURFlxxAG+Mp+CEJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NdVm9Xp1CoWKQpYNLkicS88JoRJfYg1/kHBXFBfScF0=;
 b=MonjuZDaauU55rEoWwCGS09TcLk7Sc1X2ot6JR91kjOKo08RFqHTnXK8fvveoephGCjU+QqB/8mZ1ZIOxBjHZrTa5qhz9kYNLCNqO1phujabCyC1hmswYtng5g3KAuAWRzoT9+uTdu5R2Cqq/CxauJeL2O/nCU61HwlkOWRq5tM3JolJ9anqZF0J849RuodqOXK3X3uIztwXPqeiT/O226ePRGC0IdhKVgLNVcv9Dso2FrrohhbbV8B5v1PvEn7SnmA/Fv03lzCHgfhdkXcCyOFL3tck3waQmZR7tWatYpQ0Nj1I1vF5Wkr4urAeaQaDKC3B/667tCJP7VecbBf7oQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NdVm9Xp1CoWKQpYNLkicS88JoRJfYg1/kHBXFBfScF0=;
 b=CT7704A89A/IzlhMQqrPCV/EO2V8k/26rP5pDw7jZqEbL5JyYlgHudKZb0iZtF7a4FqN3QVIsD7WguFEgZhLjFj1rXLKzK16iePdma74JuqPMw0kMdwoMVApmpeoJeN42NYZluRouSUXCJwvc9wZi0z4GEr0Q+JUgqSaDBa6Mb9i04xM5PlCTQIwvKZurH9g2+iLTNm0GZPGfzN/5QC77aMsMUpYKH7M/i4v3DmxcyEiFI0pLMBYVWKAuzYfw/t5tM19AJgpmL1uFuYxRuejmIWHJuiZpTHda6NpGclCd+MeFz16vh2DrlJ3IuYB3tnb93dshfTnNDfo3UDcsRvEEw==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by SA3PR12MB9092.namprd12.prod.outlook.com (2603:10b6:806:37f::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 13 Dec
 2026 19:26:58 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 19:26:58 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: sashiko-bot@kernel.org
Cc: chernyakin.victor.j@outlook.com,
	linux-hwmon@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	linux@roeck-us.net
Subject: Re: [PATCH v8] hwmon: Add Razer PWM PC Fan Controller driver
Date: Sun, 13 Dec 2026 13:26:50 -0600
Message-ID:
 <SN1PR12MB25283B9E1DA1DFCDA3465901A5512@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-267163@kernel.org>
References: <sashiko-outbox-267163@kernel.org>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH3P220CA0020.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:610:1e8::9) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261213192650.460793-1-chernyakin.victor.j@outlook.com>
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
X-MS-TrafficTypeDiagnostic: SN1PR12MB2528:EE_|SA3PR12MB9092:EE_
X-MS-Office365-Filtering-Correlation-Id: b6155fe7-6cf8-426a-1009-08df594f0d7a
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|260925184616899003|15080799012|24021099003|23021999003|24121999003|41001999006|22091999003|19110799012|8060799015|51005399006|4140399003|25010399006|4302099013|440099028|3412199025|1602099012|10035399007|40105399003|12091999003|26121999007|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?Dzb899aDb/0P/06lEr/ezGUtyP4bkfpku4LtVd5F/fY1pXGKKbtsnPl45ilL?=
 =?us-ascii?Q?/pccyB0SYFVkMiqu5ITVq2aR7QEuvrUoV+6AvuQSwFlP94zRqjGDX+vZn9qh?=
 =?us-ascii?Q?GB23XpAljqa8zcjUdUduo5UhFwSQBGuJ1tzQTjvmj+1qDJ+WDO5h+yk4Lx8Z?=
 =?us-ascii?Q?/7eKlCTBp9iaVWTK/5MXRsBoxigF88eMNoU6KcMnAiX53osJa6pdOAyh0rPq?=
 =?us-ascii?Q?2nm+1B3pO22RkXW0ZuDuYL7taW3FuaneZSnF+Agg2Zkd/jSwt67oB/b2lp/U?=
 =?us-ascii?Q?TDP4dFE1bHuuVX9jwuEWdmTwD6RYX4ctR9OenSCaU3Q5fV77ihuqDrVsaAa5?=
 =?us-ascii?Q?lRBjBrnJoZL8SWgh23kq93CUAdcs0CkcyqoJy73jts2c7GxW2pTX/TAWH6NJ?=
 =?us-ascii?Q?8XJ3EpAODDXi0COtfqmISMjhkNW0GMKl/JG3VQA8H0cxMW9oVIV8glqf3cbE?=
 =?us-ascii?Q?owgk3E0I0lRsoQoT6Ry5rbdCCEA3POTvEmrfoYG/9DJcU9TsVp/FPEehmyJC?=
 =?us-ascii?Q?GROmDmiq6y6Is1RvevO8nB/9mVGx6hxKGlu9Gd3MtgLNrLuveqdbzanlsMmo?=
 =?us-ascii?Q?/kqt2TGDuMATpfkBUv/alNnXn5ocHE7wrVX008RXhuKj4mqGcCL3WD68ECwl?=
 =?us-ascii?Q?Pj9/kzXtxQc1ETYzsT/qkXAD1eeG42iYNUN90W8LbXk3a/jcKcsK/G3t2BkJ?=
 =?us-ascii?Q?uuqTp63sKaOjlnBpGKx9HWXdurKCRQqcJTFvflJTRB2Ye/kubO//5SkVBzAu?=
 =?us-ascii?Q?ALjXx1Gr/w7spIhqxEkXARP72Qpc5Jj7U6blME3CfnglG05q2WnnceB5CiMs?=
 =?us-ascii?Q?P7asoTKk4AbEql++ELC5pt1FGGjXwlhRA//MfKrmR07wKinOXGlGu0WOSHfO?=
 =?us-ascii?Q?HhKiCNSe1xgKA2sT7FEriWEjw2t3bPkciK7hWpgJfndtZRfoDHey1jNxjlHd?=
 =?us-ascii?Q?ujQsGLiH7RZURFDJBESEAAQ9ocJY7i0ZRIrNN8YCqvuoAPOzuCZtnOIMvoUE?=
 =?us-ascii?Q?rVrFEutjzg6dr39TYTwbn9Y1oYYQjERO+ozuZFqgZjyZXX+CZxr7Agr3/D8c?=
 =?us-ascii?Q?/FquXOWGH+wAB0IKYc74DxJuvB98X+8a4sO+nbyQ+ygIbaPlgSOUZWm1kAtw?=
 =?us-ascii?Q?wULtsnjj8i/evRkI/A2De9SXkgn4R37qIevG9po+gRhyXTEVhtNY5h4=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?jZ5q/m3HiwFlmSo4SIFGdq3H+Mf9EVfMFUMKLVztv4Ep6VU0R47EgmQALToJ?=
 =?us-ascii?Q?hm8rUYGoCjPEIcIMxIb67BcDLcPwe3uUS8xb/6Za/GDFXCnjzNHT6YItsA7V?=
 =?us-ascii?Q?lMFA5H2GC3IhtZqDccDN2Q262PX9SQHQ/UCF4CAN1RqZYo4xiq5lsfuRbQrs?=
 =?us-ascii?Q?2ii2CoKTxv0ljutmVOYYDxAJtqTfp+pDfD7y7Xj3cR10XLH2QHRPZQsUKcfT?=
 =?us-ascii?Q?izzePCfTaFZiXTpy3Gtj9tydeulHhldoQCtYfol3k2TQq01hxmqAHAOj3aUq?=
 =?us-ascii?Q?1nZE7YCm6y6iMrbsU5qjLVSwdl0Fw1U2+4kMsnK0uprTEOHBv8QxYJdwBaey?=
 =?us-ascii?Q?dRF7digGTWmJ33Z6akZNKaKYo7wFnQ1dQBNHb/xzau7ymBPEfxCWfpGjN1Oe?=
 =?us-ascii?Q?hhuE4/+u/OLqy0hH9zFVXE5CcAcAY2ahpVavN/u/kQjLBRrQ93rNX+Rt4hn9?=
 =?us-ascii?Q?eY09Bm6uau1w56J+i/kZTKl62S+1fZLwvH6obDoo6i82WKjNT6NseO6oYr2+?=
 =?us-ascii?Q?JmzFEGwbKxZDGGfC4Yx6e0SRpdsRko3DOM/JEzYudYH5IWdRBCbwrSm+MMdC?=
 =?us-ascii?Q?8gL5zQgCyCXYHXPLIUEUzJrqEuqKosFZlDMRZj66G+gxoaIVZkCa65WhCzcb?=
 =?us-ascii?Q?5dU/v3t5t3VD67YfFxvTcj3k1k/xpiHHkIiLpl0Ktq8v1QpjJUekvx5milWM?=
 =?us-ascii?Q?Bft5jAPsZc3xOGmTiWLsEuXihlEOBa95cA6klvuSn3iN7A3P8cfBjVcui77L?=
 =?us-ascii?Q?IGo3lzRTZXoT1J5jOUZjvQyh0JWby1jlqRDAemXkAZmjZpXNbHlbyx0/QO+K?=
 =?us-ascii?Q?Lg189Wlp7hCHpnFe+EOuZDA9buCb3rg2ykLPl0rsNyYUlLJlHVAh83YsZOgY?=
 =?us-ascii?Q?dsndMxof+10aVfrCU3s5iIlECD5W68S3IS/KNO2GnaNoMg6fAe6HwMD8beM2?=
 =?us-ascii?Q?8a+nYr343a+EzUPeSWjqj1Gh0sWMRV+imyABMWF9XB4Xh+QGxI5Lt9jLtCce?=
 =?us-ascii?Q?7z87In595gPxgblrq0jIKRThMPn94xn4jds09u9ChnsesNQ+iCNCuMe663oD?=
 =?us-ascii?Q?kCtsqk9VWBdpmJp2sQos7cBUuw0hKsca420aNv8200+myPm3eWPJTOKJKBsL?=
 =?us-ascii?Q?ohlx7vOiRnf8sZfXDUa+EPbASf8orfxjMumOYKqZZ2BJIZq3awqpkqHzXub3?=
 =?us-ascii?Q?TyqEMYxnWCS/rtCQUrMiQho98RfhqFXFvUs/ptxbhSXePN0YLBe135gHeCue?=
 =?us-ascii?Q?ikCwZSMGG+n5tm+DKAyaOGR4xZH+q8D6RjztAxXm7JUjoOobaNpSO1nhgaN3?=
 =?us-ascii?Q?TKkeK66r26hqKYu9g6iNL2Lx/AHwgUXIPGiBZniRKhFTGhzMu5GkQg4RBzq4?=
 =?us-ascii?Q?Nj8cjQsyb82zZ+FcbICOACLLyriUel2y2BJy1Iz/NDGYLpMoaw=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b6155fe7-6cf8-426a-1009-08df594f0d7a
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 19:26:57.6685
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB9092

> > +static int razer_pwm_resume(struct hid_device *hdev)
> > +{
> > +	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
> > +
> > +	/*
> > +	 * hid_hw_power() can trigger a resume before probe finishes
> > +	 * registering hwmon_dev or while remove is tearing down the device.
> > +	 */
> > +	if (!d)
> > +		return 0;
> > +
> > +	guard(hwmon_lock)(d->hwmon_dev);
> > +
> > +	__razer_pwm_resume(d);
> > +
> > +	return 0;
> > +}
> 
> [ ... ]
> 
> > +static void razer_pwm_remove(struct hid_device *hdev)
> > +{
> > +	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
> > +
> > +	hid_set_drvdata(hdev, NULL);
> > +	hwmon_device_unregister(d->hwmon_dev);
> > +	debugfs_remove_recursive(d->debugfs);
> > +	hid_hw_stop(hdev);
> > +	hid_hw_power(hdev, PM_HINT_NORMAL);
> > +}
> 
> [Severity: Medium]
> Can razer_pwm_resume() race with razer_pwm_remove() and trigger a
> use-after-free on d and d->hwmon_dev?
> 
> Clearing drvdata in razer_pwm_remove() does not wait for an in-flight
> razer_pwm_resume(), and the two paths share no lock.  System resume holds
> device_lock(&udev->dev), while hid_device_remove() skips parent locking
> (hdev->dev.type is NULL) and only holds hdev's device and input locks.
> 
> Even with CONFIG_SUSPEND_FREEZER enabled, releasing a pinned HID-BPF link
> runs on the unfreezable system_wq via hid_bpf_reconnect() ->
> device_reprobe(&hdev->dev) -> hid_device_remove() concurrently with
> dpm_resume():
> 
> CPU0 (dpm_resume)                  CPU1 (system_wq)
> usb_resume_both()
>   hid_driver_resume()
>     razer_pwm_resume()
>       d = hid_get_drvdata(hdev)
>       hwmon_lock(d->hwmon_dev)
>       __razer_pwm_resume(d)
>         /* sleeps in fsleep() */
>                                    hid_bpf_reconnect()
>                                      device_reprobe(&hdev->dev)
>                                        hid_device_remove()
>                                          razer_pwm_remove()
>                                            hid_set_drvdata(hdev, NULL)
>                                            hwmon_device_unregister(...)
>                                            /* frees hwmon_dev */
>                                          devres_release_group(...)
>                                          /* frees d */
>       d->cached_pwm[...]           <-- use-after-free
>       hwmon_unlock(d->hwmon_dev)   <-- use-after-free
> 
> Because hwmon_lock() takes no reference on d->hwmon_dev,
> hwmon_device_unregister() frees the hwmon_device while hwdev->lock is still
> held, and devres_release_group() frees d while __razer_pwm_resume() is still
> using it and issuing HID requests after hid_hw_stop().

This is a repeat of a problem reported on v5, see my response there [1].
I don't think this is something a driver should be responsible for handling.

[1] https://lore.kernel.org/linux-hwmon/SN1PR12MB25288BFD12739FAAAB874D24A5512@SN1PR12MB2528.namprd12.prod.outlook.com/

