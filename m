Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797187837;
	b=Wg3kthGCVxWzCxtVQQPIcQdu6xZgKgvjgYKc0oxCDeMRd1ABK4ND1kI4AsQ7NnSz8AOE
	 jctPfG8Rnm1JveDzQHRRfpeJXpz2m2HRdVqq1quFKl5aWcE+c5RcvkCCrmnnv5BW9eVHY
	 5MGhECgNBl/aGiVUTvWVU3kPV/BWh8OcHM40s+KIMgQM1kM/tUaGr33GPwt8DHI/EyZfx
	 q+xuNlHLAP1xK7XY2ssJoiFKYYnObwiSlnfnTPVsxgicn3d07KlO1lM87r2JtMRdIQ6kX
	 nfKjug2KRQsRY2hcwyd5YJM0A3WuSWrxUZhzayAa2DGsFJ0l81Sh/LbhWmhZwDvNrmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187837;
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
	bh=yF+JhXZ6ZNJkqdmjsEcKgz+0CKpSlotD1bHEMtJ+SBE=;
	b=Ve/anTbv5wLa+OgxjEVwgSOvmGs1vDoKFNRiDy5QsWi+bHtNL5Nwanh/BcZ+I58ZRV7i
	 hWa6kEAhBVeiuPl0jEPme6JUaoOKbvz58i3ztIgBQFqReYACGQ3yQyGZbZhA/ao/Ohszp
	 3FwCXMmQ25NHlI/n0wCVFmPTeZE8TnfmKBUJT698uN0D7ixALB62kmQadS8bJKwK7iiOx
	 JwLMEmWfsZIRJ7IUYMorbhafusweCznA1nto0fKJMVC1yejFT3VOnPEjJnz848uVO5NBq
	 YCt74ThWvbTlfT0f8aaVLKdfM74mty9Pf4e1uF1dg/cMT2/Nj6qEvz7auWeq1/e57EQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=s46q8VfJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.3
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazolkn19010003.outbound.protection.outlook.com [52.103.2.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B052F606A31D;
	Sun, 13 Dec 2026 18:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B052F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=s46q8VfJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zPf6LErHIQ43zF8sUWZ8t5BYZXkwCVbc+8zOYgRH7PAy/xvBO80qL+tO/3pbjQylRkGyKKGFv8R7ycXPxP6SZWrwh2YK2gmJcNWs6RHrZOt6epOohtIPIYOCClzD0Ff3b3FDRjF+3I0HIES7skD08wofRKoc6U+9RGnZ4B5psBk5qa/HxrUbi9YULqwIUb7TU90p6kVP8A94otq2iGYVMNGgo5rG/ytZNyEyjFEiBoNp1rw0kpiJ/QuWv9X2iMq+h6LjBXnmlhv0GurdJC4WKgOL+U56VF1xo9TcAx5syoH1NWsqKTebR836fzK0bomJkRabTWrqwsVlux0eAUkfXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yF+JhXZ6ZNJkqdmjsEcKgz+0CKpSlotD1bHEMtJ+SBE=;
 b=f3FqVbFiPWhIJUejfdYFXD6Or3r48l86I4SXBFz3rAJrvDl4cfktfqwQ5ZZ2gt1Hdyh4y+DpyeCeyCdHIOWOC0jMQNmwnlWQ6RUS+ALyux+FR8BAgKfInXT0/V7q0AiN8RLZOklhKDsj3xHKLOELkYbeMvxKvb+U13oVCG3U35WQO6NEdbGON/NdwOoVWx+SseB4KwlrHO0DhbrVceF1wF2IJoJ2OmxKnwfP7Ev/6zQVZrTpZaiXQuhCbKEDBx3+QQKcplXV5BDo4KLVuNSdRs3TdCKHBDRcMMCyQhbUzVCxmJTfMU460nBLvzvn2xH5osBREDKiMvh2XisDM+8NOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yF+JhXZ6ZNJkqdmjsEcKgz+0CKpSlotD1bHEMtJ+SBE=;
 b=s46q8VfJS1VFK+IDwJp/12PGTKh5U+YR3/OdgfVzqWNPmvYlU6RW7qljXBrF7GyvHTb2PNyuWj/tj8rDkIjViUEucJy7bsN1umKBsFhda8rjXa836/grfA7qM2wiNIfIlUg66wD+0I62UbJYMOAR8ueMdKyfFaF2N6L8QR9xox+KRrtirpXbzGaeoFGfc+q7RkZACZDs8fRgdNz+SXQHQNtYy90t7UgMl4jBBJoFR/xAQrH8OLPy0v5W4pPKMeJ7LekWLnNc7wlX76uevueOTwrHWwfrUTghhTUUITa/t+JGr2HQbIga6B85IucX6yEkRlqLrFgPmioQuTkGGUuyPA==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by PH7PR12MB8014.namprd12.prod.outlook.com (2603:10b6:510:27c::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Sun, 13 Dec
 2026 18:50:33 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 18:50:33 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: linux@roeck-us.net
Cc: chernyakin.victor.j@outlook.com,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rdunlap@infradead.org,
	skhan@linuxfoundation.org
Subject: Re: [PATCH v7] hwmon: Add Razer PWM PC Fan Controller driver
Date: Sun, 13 Dec 2026 12:50:25 -0600
Message-ID:
 <SN1PR12MB2528872EF3302317E777FED1A5512@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <8d60d8fe-1390-4e5f-8e02-0ae7ff4c719a@roeck-us.net>
References: <8d60d8fe-1390-4e5f-8e02-0ae7ff4c719a@roeck-us.net>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH5PR05CA0008.namprd05.prod.outlook.com
 (2603:10b6:610:1f0::17) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261213185025.457445-1-chernyakin.victor.j@outlook.com>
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
X-MS-TrafficTypeDiagnostic: SN1PR12MB2528:EE_|PH7PR12MB8014:EE_
X-MS-Office365-Filtering-Correlation-Id: 3df5fda8-a7ce-4a95-51d0-08df5949f738
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|24121999003|22091999003|260925184616899003|41001999006|15080799012|5072599009|23021999003|4140399003|51005399006|25010399006|24021099003|8060799015|19110799012|26121999007|3412199025|440099028|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?t5gbJBYeMcp/PZdtCQ3/+FvurNKhgs+iFdaeRop14NHAPIw0yO0mg2+t3m53?=
 =?us-ascii?Q?dor/mp6niDqbkHJsC5Gox3jF5dOIqvH0JFn405zg11wQFcK55pwC9ANvoWVo?=
 =?us-ascii?Q?4z0ThJE0dV0BLKiAy1iOlPkoPBMBVw//A5INzGwzGyxko/3RmQ/+oq6WDa8h?=
 =?us-ascii?Q?dy6OPtBaUrx5EIdEtD54WjSiCyjJadsIwPh8G2mBJ48YJ+gnEh8szguUExkS?=
 =?us-ascii?Q?qGjflul5vk8ukM308TGh21CV7LeivjyVVUOd+2RAbSotXzCFUwqBqcLHv3dd?=
 =?us-ascii?Q?1XzKq2HU/xehfz/xJVlNLntpSnwGHNopQ2vqBYipOXvbZE6eONJpN05VjatL?=
 =?us-ascii?Q?0b4/c5Lp6uALGgON7xkiVmOYE74INL0vH8ROLqT/mdwD3Rt9g7MxrRfR+AME?=
 =?us-ascii?Q?lNKGiDBsZGorIzww4xQlqopw30p0vQ1i8tlE+hGyGW4ejsrX8deNPLPhroi8?=
 =?us-ascii?Q?4zKAKLXKQa6Hh15J2GaaAdx+R18/RjXzHOXaz+gOgNT34IUhATN/Z0rs+bBJ?=
 =?us-ascii?Q?cp+18kGeog9o9tQ+mhjeKAZvFS9tQJ2pakbP6/P1VoNQdOy+i3XcqHTKpvTZ?=
 =?us-ascii?Q?PXHLDJ1wZCsT1ksQ2sTEEd4cZexw9AeMDiW3q8vLZSm7H+lzHm0n7xwhdZAf?=
 =?us-ascii?Q?qmnBTZq6yGisSWf4UIT0h2OBcNNdimOjHC2L/Mt2gwh4EkKRYDfoLgG5qYng?=
 =?us-ascii?Q?XHUqQB8wU1ZQjpN3GREcW4VSS4vMiK3MTq5EujavdJlyM2TIZrrz6fYfRuSh?=
 =?us-ascii?Q?4Qs1oONpkkD+l2++pvPcQqWNPLVtKKOm4dwQunyqIcZ52zgylfvMt8eFIn11?=
 =?us-ascii?Q?vSVfAoKg9iAi4GBqkSjBEdr7/az6uunqre1/Xw0XwjS0CGmsqyY8sNTpYfMO?=
 =?us-ascii?Q?pM/rTm4u+IZSDgFjSmzXNRru7RD0ZfkCnKM53VNJbOSQrkeQaJ9VgR5dqPVG?=
 =?us-ascii?Q?IKQut2/lxAUmKJdjLHhRxSdRso+PF7ovuPerOECig1lyk4K252M+kPRWbJcb?=
 =?us-ascii?Q?SsKYTXmddEx2wWvarT2M3zR3zdNSgJNB4jixvILdO0wUS8rGexOwhBSb4J1T?=
 =?us-ascii?Q?uZ2orPI1LzruGDm6pN8nombOgiR4n7J5v3IcR/FCNsH7g+MPBDw=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?8EtqS4toTTvz7cnjOLmSYwKtmx1Dbic4LMIrLSshd870B75we2P7RbB5Twkp?=
 =?us-ascii?Q?MC/5Dn/LHWoHqG7/GxPCmFYX4VkgEPExiJVIRGk9wKkWy354t94H9X0108Q+?=
 =?us-ascii?Q?XdnWLLwSHH3WuyIiTgknX0w/VFbhh4djikWYv5EyzvpoZLmmigN0sN1kzRhz?=
 =?us-ascii?Q?NtUx1tot6uzm8YExT9qctYL/eEcsDTID4As5P10RKYR6WrpCGot7hjwG5r34?=
 =?us-ascii?Q?A8QQ5sMT5Ua8IlMAnzMf2H+7HloH4eZTKABGa4yatzUXWBjfZn3ofv3gF9UR?=
 =?us-ascii?Q?HMt6E2dgb5b7IBtb9YpOEYXH0/tknen13bDpLbvfQ4m3sZakIiP/RgBzBXJn?=
 =?us-ascii?Q?OPXfksy52YpVOiuNUUAIplPZ+o0jiI295Qj+kC4lBG2jn2hiQSj9BNS1r0bn?=
 =?us-ascii?Q?yZ3x/58m//+gm28odwA2Zkz4yw/gJXYaooU4RakWXtrUdOeQs1LWFnby5lCo?=
 =?us-ascii?Q?+ajAf258vBYR2kj8a3Ph8veVPTMzJ3o4ItfoP4desRGv2qHUocgLSXaG0L3I?=
 =?us-ascii?Q?zca5Oc6cgOk6XYNTZvbq2qLjt4AfFb81YX4IWvBOxF3wRGSMzpv2hNLg3oNy?=
 =?us-ascii?Q?NIVraWYES8r7Pq2MWnalXPzaqKyf+ZBOzgfpCPBuYYQN0UMkGiZYsZaP0OzD?=
 =?us-ascii?Q?+rpV/yr0TfqMYBnMmdVatLoq37L6DsknLTa+oBQDtDSvCMJrHrvcOTIRtWYQ?=
 =?us-ascii?Q?mr+sL4Re5gTny8v04R6YuWIgBwzgUI4EUTgTvTfmdYZntMZgl4+pFZGsWu2t?=
 =?us-ascii?Q?2jWvMHfufwKVK/od3/noblIdGiH78RIEleFMt17fi7eL9hi/P4cvHNDRNGqn?=
 =?us-ascii?Q?MU9+25MSsCO3YwbSFXL06DxpEzC0b5bvswahV2FLJZCt3nzx2ZyrvtbEWlMh?=
 =?us-ascii?Q?v9X7L56IY2ePKiZFUwzMVJsw90YhNqSmp8x7XtJ0+Tuph19vl1qHQxzlSRfF?=
 =?us-ascii?Q?5no7jrnxdKvDVW6/OYKZDxDA7oLaTN2l5EwXsPGt988HvSZo7w7yyOeGxc3g?=
 =?us-ascii?Q?kIAs4yfQpYwchDCV6/CS/vq5lksbj9xFkCraWB3oK5XffqFD7XXHjxrUkiud?=
 =?us-ascii?Q?1yJjCDcOX5a6G9/15Zq+roNgqrkU3G49b7OA/Ocg8T1W27GDd4eEzb6uM3G0?=
 =?us-ascii?Q?pkZ3snPKHWTPFe82BSMOoV8eBHBMYwzeIaDXMk8YvMBEo18O3ndOsdDK6dMn?=
 =?us-ascii?Q?wzFkbKeVlVbaLnIyWf03fvjD7MHwI7PP4RzksU//PWfTSvR1yKFYYn8sk8iA?=
 =?us-ascii?Q?+NAGDbHpv52EaBFGnFA+zH6dYPW5PPTQHRuPAdNgU5bh2NNYg6V7zwVjZq8p?=
 =?us-ascii?Q?p7GiLQheJLoelM0ut/D1hnUL9RRHSikCeV+aUCdcUdRzl7c+LsDUyFHDDhGa?=
 =?us-ascii?Q?9M351c8yjXtJrkyExvVMLoNDNUs/dgPSy8g2aHcW8tsp9gDZ2w=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3df5fda8-a7ce-4a95-51d0-08df5949f738
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 18:50:32.8365
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB8014

> AI round 2 below. Passed local Sashiko (again). Let's see what public Sashiko
> has to say.
> 
> diff --git a/drivers/hwmon/razer_pwm_pc_fan_controller.c b/drivers/hwmon/razer_pwm_pc_fan_controller.c
> index 502c3b9a3da8..0eca6948aa0c 100644
> --- a/drivers/hwmon/razer_pwm_pc_fan_controller.c
> +++ b/drivers/hwmon/razer_pwm_pc_fan_controller.c
> @@ -429,9 +429,16 @@ static void __razer_pwm_resume(struct razer_pwm_dev *d)
>  	}
>  }
>  
> -static int razer_pwm_resume(struct device *dev)
> +static int razer_pwm_resume(struct hid_device *hdev)
>  {
> -	struct razer_pwm_dev *d = dev_get_drvdata(dev);
> +	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
> +
> +	/*
> +	 * hid_hw_power() can trigger a resume before probe finishes
> +	 * registering hwmon_dev or while remove is tearing down the device.
> +	 */
> +	if (!d)
> +		return 0;
>  
>  	guard(hwmon_lock)(d->hwmon_dev);
>  
> @@ -440,11 +447,10 @@ static int razer_pwm_resume(struct device *dev)
>  	return 0;
>  }
>  
> -static DEFINE_SIMPLE_DEV_PM_OPS(razer_pwm_pm_ops, NULL, razer_pwm_resume);
> -
>  static int razer_pwm_probe(struct hid_device *hdev, const struct hid_device_id *id)
>  {
>  	struct usb_interface *intf;
> +	struct device *hwmon_dev;
>  	struct razer_pwm_dev *d;
>  	int ret;
>  
> @@ -455,12 +461,11 @@ static int razer_pwm_probe(struct hid_device *hdev, const struct hid_device_id *
>  	if (intf->cur_altsetting->desc.bInterfaceNumber != 0)
>  		return -ENODEV;
>  
> -	d = devm_kzalloc(&hdev->dev, sizeof(*d), GFP_KERNEL);
> +	d = devm_kzalloc_obj(&hdev->dev, *d);
>  	if (!d)
>  		return -ENOMEM;
>  
>  	d->hdev = hdev;
> -	hid_set_drvdata(hdev, d);
>  
>  	ret = hid_parse(hdev);
>  	if (ret)
> @@ -494,16 +499,19 @@ static int razer_pwm_probe(struct hid_device *hdev, const struct hid_device_id *
>  
>  	razer_pwm_debugfs_init(d);
>  
> -	d->hwmon_dev = hwmon_device_register_with_info(&hdev->dev,
> -						       "razer_pwm_pc_fan_controller",
> -						       d,
> -						       &razer_pwm_chip_info,
> -						       NULL);
> -	if (IS_ERR(d->hwmon_dev)) {
> -		ret = PTR_ERR(d->hwmon_dev);
> +	hwmon_dev = hwmon_device_register_with_info(&hdev->dev,
> +						    "razer_pwm_pc_fan_controller",
> +						    d,
> +						    &razer_pwm_chip_info,
> +						    NULL);
> +	if (IS_ERR(hwmon_dev)) {
> +		ret = PTR_ERR(hwmon_dev);
>  		goto err_remove_debugfs;
>  	}
>  
> +	d->hwmon_dev = hwmon_dev;
> +	hid_set_drvdata(hdev, d);
> +
>  	return 0;
>  
>  err_remove_debugfs:
> @@ -519,6 +527,7 @@ static void razer_pwm_remove(struct hid_device *hdev)
>  {
>  	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
>  
> +	hid_set_drvdata(hdev, NULL);
>  	hwmon_device_unregister(d->hwmon_dev);
>  	debugfs_remove_recursive(d->debugfs);
>  	hid_hw_stop(hdev);
> @@ -536,9 +545,8 @@ static struct hid_driver razer_pwm_driver = {
>  	.id_table = razer_pwm_table,
>  	.probe = razer_pwm_probe,
>  	.remove = razer_pwm_remove,
> -	.driver = {
> -		.pm = pm_sleep_ptr(&razer_pwm_pm_ops),
> -	},
> +	.resume = pm_ptr(razer_pwm_resume),
> +	.reset_resume = pm_ptr(razer_pwm_resume),
>  };
>  
>  static int __init razer_pwm_init(void)

Tested, seems to work, sent as v8 with one change: the separate hwmon_dev
variable in probe() should be unnecessary, because resume() only accesses
d->hwmon_dev after hid_set_drvdata has run, and we only call hid_set_drvdata
once d->hwmon_dev is valid.
