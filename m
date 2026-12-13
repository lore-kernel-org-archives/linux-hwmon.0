Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.13.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797134259;
	b=OV0ic6+agmVBkR8MSHy9d74X22aOHJEgXnqy+DJ3UQ3M9ZsI3HFz09B0M+7wViitPcyU
	 cXZk/fOsVihvhlZorlxPAEH/1mdtbOV02ZuSO29/pa7GrfWVFIu8zo1kn9raWz06htr+z
	 YVnT+70hDVl8YzimVtoyexoLTp0CY85CXooOx3s53UI5psB6M9SMesDj3rpz/QC/G+t41
	 hWq9C9NQuwgmsH0bqWLTa/7TBO12Sri0tRa9zw1QkqRfLxe3ahfED18yULuKkcNRQZpfg
	 xFkUp14Pwy8y4X8nzGkBUju28dH004p+NJLuRBKi2Np4yka92F2ZuwpjRPcva/K3Upw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797134259;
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
	bh=pYCKa7mI0fExrwd9Co77xBZ6rYlkNoTBtVieNF3+S4A=;
	b=aK2pooTC9Gl6xn2nGuzHV0V1sEAMTEfWx9+aR1tWOVw5kQgB2bp6Gp+Jr+0CPxT8UpXD
	 BoSpo3FutAk0pMUs1BYWKKexLMWm8FHZvdT5eqMoHhYHxrkZf1DY6SGouVbHYY9F3p9Hh
	 9DumFVsQvop5LxxipoK5i9GGHp/D7rHkAcRFy6uWp3Wi5KIP35jQPo70cGxHKrfTJJBER
	 laCl0iVckNFnIl/n/DTiEl3zhFUCCrSNV4V1di5s9lJKJEriVxN6vDi7Bb/ec+JfHiilQ
	 ensqSy8tE21q5Ku/Awps8qKxwFWZ/iPkuK449FDkN+7QqnT1bdsX/vUZTaAb+kGTSKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=STemuYWA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.13.19
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazolkn19010019.outbound.protection.outlook.com [52.103.13.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C27D606A329
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 03:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C27D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=STemuYWA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=knGycUbW5u0bMCoq9Zma71ihGBsKBZebrmdZtajUdpWX3XAMoKK5sjkQH3RLyPFT+zYg7A9GarIYfL31QDcbbmOkC7FuWnParserf7QaxBAIeW6yn55rV4YGw3CrE7/ejlt6h/Smj7w3QnGvSO9K9TLP/niKdmRJPmjbCO1I02Y9se4/jN9MOdto8Wgi+SeyuQ2kUwPBDWmFElXCtdnEA0Nafdlbd0/Pnv/USJmH+qkZ3oyTCwRq4TXBf0XSIAl3DhKJ3Jo5UIsTKAvH4JTjs/T3Ok43TdhpK6Ws0gzbuwEYNk38K2Kgv0ttZgmln1rBRjVRwPvfnWabNiuFrCKV9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pYCKa7mI0fExrwd9Co77xBZ6rYlkNoTBtVieNF3+S4A=;
 b=WRi9YzAkhhPE/ZktqPKcpwFkJE5OXXNJP3+ve14KhA1J+eOt3eFfFOyM4+C0R/UvFZ2erixbYYmndPoaSrAsDPerpsZ4XcqKUAZYOudQu+f4lrvTL43R7uZkpCztPJkhvyXjlFg63mSt1zBjDaFM5APLBq3nr5v4OzKLhUU+FRyVyNfNWOrv2imk7JYxVvRUiv2esoWWmw5SS6cKXo4NpjyPgs+r6SvS+3NaCb8sWJ1EReWnp1d9opqE69Ennwv2UkWqZ0ySMmJ0cSNU7eLz7ZZsE4PevhxcXR+W53yzlm5YvNbwyMmic+Z85krBN7+nYlKTKjDAm1ch/m91SOq3Cw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pYCKa7mI0fExrwd9Co77xBZ6rYlkNoTBtVieNF3+S4A=;
 b=STemuYWAJ4MRnx/ApXxR1cMv7FTA2rXkLRJksJrEvkoZ46Nh72rg3cZX9eGeD+aP2IIKEPJt52OofqZeqs+B4nbFgCoi+zBLU9Hh2pk23ix+e+q8vQ7XjCMahJ6sPnGznpPsRoloa34wUq+Nl44gfeooHQf1kpSlvd++Z9cnecsjCS47EtDH2FC/bOdAclmmfGrA4+XtFVMBCx6F9l8inr1+kbxIlLHmEmVG8VPtwicjK3NZcSA+0rzsA4vKPFYSAYbmzJG3U/+3iduC+I94KCsDryzrFPxGDChIV2GHAzRWicSzqQetnchtDP93t5Phw01Q1Sy5ki4YIUWGjnyqbg==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by LV2PR12MB5918.namprd12.prod.outlook.com (2603:10b6:408:174::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Sun, 13 Dec
 2026 03:57:36 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 03:57:36 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: linux@roeck-us.net
Cc: chernyakin.victor.j@outlook.com,
	linux-hwmon@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v5] hwmon: Add Razer PWM PC Fan Controller driver
Date: Sat, 12 Dec 2026 21:57:26 -0600
Message-ID:
 <SN1PR12MB25288BFD12739FAAAB874D24A5512@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <70bd4d8f-0d1b-4b5c-8303-3a5114ac673d@roeck-us.net>
References: <70bd4d8f-0d1b-4b5c-8303-3a5114ac673d@roeck-us.net>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH5P221CA0013.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:610:1f2::10) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261213035726.408206-1-chernyakin.victor.j@outlook.com>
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
X-MS-TrafficTypeDiagnostic: SN1PR12MB2528:EE_|LV2PR12MB5918:EE_
X-MS-Office365-Filtering-Correlation-Id: 9ade6e23-c63d-4fa2-07d0-08df58cd37dc
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|41001999006|23021999003|260925184616899003|15080799012|22091999003|24121999003|51005399006|25010399006|4140399003|8060799015|19110799012|24021099003|26121999007|3412199025|440099028|12091999003|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?QPSChxUTgAFawJrljdac5r2i/n2XZ+D3bFipaAAJIu57YDMHpAKdYC0gvF8v?=
 =?us-ascii?Q?WwRuNjH7f39ARAZy+tDiirsNkNmzetzzd4PzYuxvVXsKabruTDPVz+HJIEJK?=
 =?us-ascii?Q?4zSvKJRe6A0PgP7icE3MyDadEP2ymBbOt4DaMAVYxtSQRZqY5KJMJVtVA6pc?=
 =?us-ascii?Q?zkO+b1Q2CsGIZ4PanPgSsH/cJrgzyGwrPyl2mD3mctTO9BDWDXGAqZYxIKow?=
 =?us-ascii?Q?kHckQ1+NHtIwDk5iyKsaky7lvSQ3s4hOZpw2n85uCz06jeKKBwTQgVCm1e3j?=
 =?us-ascii?Q?pf+TjZthVrVgPgkLzwI1nfcLdr6NghsfD3I5rGnjure4E+U8FZ3f80K3DQXM?=
 =?us-ascii?Q?vdPJLG9Y+qPYBRwzUejhAgD22E6XXtVlUJZMUO2dVY2eWHQPcWxDw9yKsgGm?=
 =?us-ascii?Q?KPGXSAPBuiU+M4YDEYCdTNlvKBp38Bo1S6BgW4LN95TsgVhrX/WJQ+WfOv/g?=
 =?us-ascii?Q?/I37HduOprenOvV4oXfIygTAo6Cs0p8iqGuU/Y/0RK01cEbbEgUgNE3INZRq?=
 =?us-ascii?Q?CsRaysYmp+PMb9pjuOUuhRwFdt6vQdzwiZLfSZggGkz5jDnLGlN8jR+BezYN?=
 =?us-ascii?Q?eyox0uEYbfkQ2yXGsPOqlJgEWE+g/p2BVojd7e4u5DUFskGyBhvpWlUvCz/1?=
 =?us-ascii?Q?5+KccvlvsQRHeu4hn/hCTdqE6q1b2iaIRorAxchr4JucE5SBrw/9SsnUxYV5?=
 =?us-ascii?Q?psrcO9KYTz+5bU2iEtj3VHlEQiVTb4lhQ/fvkooczFfUcnlOfaNxXpxXYBz4?=
 =?us-ascii?Q?CJShTCj4RrG7XKFyn5MCWMY2cb+1oCE5JJDGFwnutQ1Gx6N2M+hGzfnMaiZ+?=
 =?us-ascii?Q?iuMm9dhN04CzohTUAXXsWV//ovWebZ8HTxKCFYVYS3sqC7Ew2Xq/LQRwzar0?=
 =?us-ascii?Q?QLgmtSPcTrxkxdAU5qzPM71rFye8eBb8Z1nC+YSllhqG41sQZNAoN/0jG9yo?=
 =?us-ascii?Q?D1Ymhg7dxGx49DdpkqWJ05yYH3e7Wq5zCfS5CXTXYIUtL/2g0po4SBMGNib6?=
 =?us-ascii?Q?jQ+R4Au0QOPDR0a8t9zbt/en+PHgpDJ4/yYWpxbG7QmfHN/roIudas09W/Aw?=
 =?us-ascii?Q?l32asMoVyMsVVvg/i28b6Hthrjqn7aLFm5uCK7SxaK9wRihSqOQwtrGKT5tD?=
 =?us-ascii?Q?Pye2exNStCOr?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?6/vK9Hqa1b9ZXL1jUm8fH7aVPdr4r6c8e0vzOAHLzK18Krqt1RvssmlVJPeb?=
 =?us-ascii?Q?cTbHVNMxx1IArueTltmyJ4ToLbB7cAtJlQ8tT4D1Ja0X09M3jRlY3BaUH4LD?=
 =?us-ascii?Q?wdey/DjN1PGWOnor6FVWsaN34t+CcyMWlkSLvWjhPmU1LRv1mPjJ1H93Md8W?=
 =?us-ascii?Q?Sl/9XXKJc2ySbTQ7sw6Ew5jDne8obixu8xQQvPmOeiveNxOnBlMGrAgQ+7Mk?=
 =?us-ascii?Q?z8MpD2MoC8pyHgL23KGnBdTRVMhyIA8l8o/YyezqUFdVXZFSVJ9ilr+P3ZmU?=
 =?us-ascii?Q?JQ+6jJPy4j5oHYA89gMeT+WVbeAPYfMmxyf8yYgYocz7zHDhLCyR95dHbYzD?=
 =?us-ascii?Q?sEAdJAn0INjYoKScgwuSBPNd0ZhUwL/IUC1eUMPvQ/iQDI1mYwl2QGni/r4J?=
 =?us-ascii?Q?DN4ROaZh5njX4YBbB7H8sfosDH6CjzhmsBxE65Ej/F0DzkUc7qb279jba2HI?=
 =?us-ascii?Q?VNQZ9K4gcAxUB7CTveiayPIs0kTGUEtpS7Wa2UXECAWIxt8L3JQPtzsOOEgb?=
 =?us-ascii?Q?MUvKGC7wQoiJizM7XfaPNUGUUfhwoRSqkyr41UlMHnRq8Gry2jOuiFrkZXa7?=
 =?us-ascii?Q?bIY675WL+IHNv2DpWoEh0yLU2LtK/J7RM4NLnu8t5dl1Jgn8FDKEUbPjRyH7?=
 =?us-ascii?Q?qeuBWJgoHul/Hj5QCxdejgauoGqMCgrVSLyyGxBdXiUHWypdteNXHzsLiHYJ?=
 =?us-ascii?Q?FsDtPv1MN6fUAdoszW8twwPai/QxuCFItz6w3fmajMdBwdzTeaLWoBPovDBx?=
 =?us-ascii?Q?4HTeeZwSATlpGh7ekEwtO/cHNV2wb1220Z0tfjPpCSs6jQY4kOC7C7egyUbY?=
 =?us-ascii?Q?DBZnkqJosa5Wd0EmUtvHtPNl2atzAeFJBdIJez+EJcS01hh0PDnqQ2jsdcHa?=
 =?us-ascii?Q?HmRatxAHhSd0MAMEr7tWCyTR+yeCiGCxBfBFnkU3aOhyqlDKVDOpuqDSjWvD?=
 =?us-ascii?Q?JuJjCgVQ2tux4DThX6rKZQoZRMlhKp83Mjv7DScWbMlQoVcix+K28ein/TCR?=
 =?us-ascii?Q?FHWIx6DE5FHV2w3LQQi/fRpImSlFY1g9tgUnq2ZqaOryk0FTXCCYMtC45tcz?=
 =?us-ascii?Q?4EceOX9S7UcHUfI8x4SPUg2nARX6XxD0d/Ij+3w0h5+Tp26hplFKNdQ4JWd9?=
 =?us-ascii?Q?7fUI0fg4bEQUTDdr2D8g+/bD7PKlJON8b+sdhPzRnPKw/tRU5GnaKfSjdmwB?=
 =?us-ascii?Q?SNLDwVRfP0lJ0HxDn5VDzGRxHCaBl45UkfjEDWhfPOVWYTS0ejip2EX9gN4k?=
 =?us-ascii?Q?ZFAe9ptkNs3pOUgvY6vZF0p+/MZ+7xHaCOb5uq2cC2euE/IN1yz5n7QmFqek?=
 =?us-ascii?Q?wLXO4p9qtMhPhDVyZeJupYptu54B/TLrfhk0j+9BLpUD4W4m2me7XFKnbIEH?=
 =?us-ascii?Q?WRqE3WPYMUrwTEEcbUNgLGpamuaeSu35Nro4h7XrSU2BfrYqgA=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ade6e23-c63d-4fa2-07d0-08df58cd37dc
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 03:57:35.9646
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5918

> > +static int razer_pwm_resume(struct hid_device *hdev)
> > +{
> > +	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
> > +
> > +	guard(hwmon_lock)(d->hwmon_dev);
> > +
> > +	__razer_pwm_resume(d);
> > +
> > +	return 0;
> > +}
> > +
> > +static int razer_pwm_probe(struct hid_device *hdev, const struct hid_device_id *id)
> > +{
> 
> [ ... ]
> 
> > +	ret = hid_hw_power(hdev, PM_HINT_FULLON);
> > +	if (ret)
> > +		return ret;
> 
> [ ... ]
> 
> > +	d->hwmon_dev = hwmon_device_register_with_info(&hdev->dev,
> > +						       "razer_pwm_pc_fan_controller",
> > +						       d,
> > +						       &razer_pwm_chip_info,
> > +						       NULL);
> > +	if (IS_ERR(d->hwmon_dev)) {
> > +		ret = PTR_ERR(d->hwmon_dev);
> > +		goto err_remove_debugfs;
> > +	}
> 
> [Severity: High]
> Can razer_pwm_resume() dereference a NULL or ERR_PTR d->hwmon_dev during
> probe?
> 
> __hid_device_probe() assigns hdev->driver before calling razer_pwm_probe().
> When hid_hw_power(hdev, PM_HINT_FULLON) runs before
> hwmon_device_register_with_info(), it calls usbhid_power() ->
> usb_autopm_get_interface().  If the USB interface is runtime-suspended at
> probe time, that synchronously invokes hid_resume() -> hid_driver_resume() ->
> razer_pwm_resume(), which passes the still-NULL d->hwmon_dev to hwmon_lock()
> and crashes in mutex_lock(&hwdev->lock).
> 
> Because hid_bus_type does not set .need_parent_lock and hid_driver_resume()
> is not serialized against probe, a concurrent USB resume or reset_resume can
> also call razer_pwm_resume() while d is NULL before hid_set_drvdata(), while
> d->hwmon_dev is NULL, or while d->hwmon_dev holds an ERR_PTR on the probe
> error path.
> 
> Additionally, hid_hw_power(hdev, PM_HINT_NORMAL)
> runs after hwmon_device_unregister(d->hwmon_dev); if the
> resulting runtime suspend fails on another interface and usb_suspend_both()
> rolls back, it synchronously calls hid_resume() -> razer_pwm_resume() with
> the already-freed d->hwmon_dev.

hid_hw_power() calls *our* suspend() and resume()? That's not at all what I
intended, I thought it simply powered on and off the USB device. 
I guess I'll go and and change the hid_hw_power() calls into
pm_runtime_{resume_and_get,put_autosuspend} calls on the usb_device of
the controller then. I don't like it, but it should be the behaviour 
I intended.

> Guess that explains why using the hwmon subsystem lock is at least difficult.
> I don't have an immediate idea how to resolve this. Feel free to
> use a local lock after all, but add a comment explaining the reason.

I think with these direct pm_runtime_* calls, we can make the single
hwmon lock work. Who knows though, maybe Sashiko will find some problem
with that too...


> [Severity: High]
> Can razer_pwm_resume() access d->hwmon_dev and d after they are freed during
> device removal?
> 
> hid_device_remove() keeps hdev->driver set across razer_pwm_remove() and
> devres_release_group(), and hid_driver_resume() is not serialized with
> removal because hid_bus_type does not set .need_parent_lock.  hwmon_lock()
> also takes no reference on d->hwmon_dev:
> 
> CPU0                                CPU1
> hid_driver_resume()
>   razer_pwm_resume()
>     hwmon_lock(d->hwmon_dev)
>     razer_pwm_send_report()
>                                     hid_device_remove()
>                                       razer_pwm_remove()
>                                         hwmon_device_unregister(...)
>                                       devres_release_group() (frees d)
>     d->report = ...  <-- use-after-free
>     hwmon_unlock()   <-- use-after-free
> 
> This causes use-after-free accesses on both struct razer_pwm_dev and the
> freed struct hwmon_device mutex.

I refuse to believe this is a problem with the driver and not with
HID itself. I mean come on, remove() can come in and *wipe out the whole
device* while resume() is executing? Is this not a problem for every
HID driver that implements resume()? How would you even guard against this?
Add pm_runtime_barrier() at the start of remove()?
