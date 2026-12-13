Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797139358;
	b=EU71BBCjTG2F31EGteOH8nDYZ1G6UtWyQECNDG9SqS7+FRh4B74/icgvr3xvREmRiGLx
	 ONys3nywFGqCmqjpF2d8HLAwuVVcrzUS8Whgx30CL9ES0Gk43g6I627GuzOuE4Mchs+a+
	 RGgivs/8XM43k6xqLrF5xBwwiQW9q/6psTV3nFIOmx1raTdW6/o8kRP5O6kZI7L/vLJNu
	 Bdv7jGDq9KUz4aam+6nBn9p2u6Dx4ZIcFq/evyXpw5SwJkQxU1Y4TT6Pa0KLMQWgm0u3e
	 iIoxk50ahjZXX2r3le4a1DneUH6ITWh4n1tdD2G0tUHM0QlMxBl5kS9770zmQ9f1T4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797139358;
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
	bh=JrhLNR7pMLgv1lYYgQthvcFD/CgTEqpqVtrSsobyoTw=;
	b=yv/XkabfvNGflZtax3lrOnmwU9BBFWXOHcsYiDGVK4O1CXDAfWE/LWDVv/SBvnKGWqyq
	 C3hLj9AqhRaijQ+8kydh27//tLBo5R0InfRYlf4GOmAzURtXCidvkzRfnXtbGEncwW1PY
	 4Z6Y9yqsf9YXFDdjpMjPaC/Qa/dPUPX+B9bQz3nGPhh5L5cl+cCAbQXAh4DZaindrGFW+
	 lPTKwtttYXikbBV0a1ylJzua5U43wi010ur4IJ3xKRD7E/R7VYRU4ehaXUpfgBV5qZozu
	 RzPpS5FWcuFf5c8Jh/djO9s0ii4qIGDa0QbRYFMjF+6nToRrPOfI8dxy3YLMxj7BeMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=D1+hxupS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.9
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazolkn19012009.outbound.protection.outlook.com [52.103.14.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8CFF606A31D
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 05:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8CFF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=D1+hxupS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Du6kpB6My6nm8SRXIAKjxLng1J9N6a+ZA9dYZFwQ4cKYvR0MUal9VSoNBRQXwdbJ/gJJzWqEOwNdKzfsuBTGUgpLD2IFTLUyY6cSN1kv6nQvuebqXj524UV30HfmfzyH9Sn0TfsSI8wLfMXjj0xOT6gliaKELVi/4e5v5y+RcmQls0YnsD/KD299Js0CLeoq1qIHtgWxYQDA88vsn/gT6BMIaLJ4ukBjxAtxiZW6jmSfvTshUcTOctQ8vn9XD5oTEvv5gBRIymu5ZGiRHjZbHukvZzQFJvmrpVNFF+eM/YXPP1g7OJ9qSM9UXu1TL/mQt0NzGassvX7Km/x8EwGkeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JrhLNR7pMLgv1lYYgQthvcFD/CgTEqpqVtrSsobyoTw=;
 b=x+BtQXOd7Qt7Im4D7uFfrXk99T1iBmjACuwR840Yn5DVQipxun5ZzDkYObY88fM9YL0j6AM6yNuex6c+XIojv722Hvx49kIwrRKyXFttXFE8y+rlJ/MWV/vMVCdfa5HWI2vfN6bdefVuEez0qH5t6uKIoQEpGL/9hTCUyxbWkCmiA514rYfeXLVmZoD/RXeQp+1fYJEtrcoO+MS3LoTqXz7bEOWAMUdapv3+vc0XHpndJXWS4aiHmsceEpJZjtqC3xuu6stULHxznFcXqReNTSbILmmxYMjUd120Mo7aUYotQmZPlQrHGSanmComGytv0oi6qseod3lUcZhkpqzAYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JrhLNR7pMLgv1lYYgQthvcFD/CgTEqpqVtrSsobyoTw=;
 b=D1+hxupSkPSnCf06cFEa3t4HyeCgeTvCLAc265BflPejL+VYegAD5QUBd7zDRHaxnKqKJMZtTVD27kPUdyMot6aEi+b6OTWXX0sz8fcqEjncvoLjoMO8b2pBvqvFXr0exAfIM5Nl8sbrdXO+csV6ZvQh9dNJurMdoSiikKdXIliBYdNZOqqpJedSJqyVkliEqOpwJN1aXSFDVyh77uM/xhWuUTQoAot0++NE9tKCpZ0v7HNjYXn3oBBodtr/yy877IqiiMNkPxt1smZ530Fq6GL3H3oNSlGe7ntPg+UP0DM1ulgqShA+cNbn+kiGyN2Aw5VBwB6k3Ccy32baXt7RuA==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by DM6PR12MB4338.namprd12.prod.outlook.com (2603:10b6:5:2a2::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Sun, 13 Dec
 2026 05:22:30 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 05:22:30 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: linux@roeck-us.net
Cc: chernyakin.victor.j@outlook.com,
	linux-hwmon@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v5] hwmon: Add Razer PWM PC Fan Controller driver
Date: Sat, 12 Dec 2026 23:22:19 -0600
Message-ID:
 <SN1PR12MB252807AA350D1E2D729CB98DA5512@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <6794b92e-f805-4f91-b6eb-cd3c76ffbc41@roeck-us.net>
References: <6794b92e-f805-4f91-b6eb-cd3c76ffbc41@roeck-us.net>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH2PR14CA0028.namprd14.prod.outlook.com
 (2603:10b6:610:60::38) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261213052219.417280-1-chernyakin.victor.j@outlook.com>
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
X-MS-TrafficTypeDiagnostic: SN1PR12MB2528:EE_|DM6PR12MB4338:EE_
X-MS-Office365-Filtering-Correlation-Id: 4f73e1f5-ce33-4e3f-5ff1-08df58d913f3
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|22091999003|24121999003|19110799012|23021999003|8060799015|25010399006|4140399003|15080799012|41001999006|51005399006|5072599009|24021099003|260925184616899003|56899033|3412199025|440099028|40105399003|26121999007|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?twltoBgsrxTGTAxdRFG3gUm6SpNsdF63+Th1Nmje6ER6oQ8vYuBvn7+rL6lO?=
 =?us-ascii?Q?UGiafdRxgknEW4u2UJYprscY2Tq1+HPYy/awVlnYnx0cj/OKlNzQssPRfux+?=
 =?us-ascii?Q?qO1x1LQcoJMkOrWH1BbZjaWNv0oFJBJC5YwWD3wOzpXYXzGa2ju0iOYQNwbX?=
 =?us-ascii?Q?t4f5Fwyop7V8W1RC1P4SqbekZ+OsdogCe5DFSop3c2UfK1LTE2lUUTKcjuHP?=
 =?us-ascii?Q?SNTkz9QuZxlXB/APKKk9SOxM5TFYXPGBuRQAxMF47iBK8WlNsyaHpP5GDtz+?=
 =?us-ascii?Q?wtMtP5Z3oTP6ZzwHzhF2Vd+8re03PAg+cPKB+3AGpuTMZpgutcb4QefoVnsX?=
 =?us-ascii?Q?K7JLMnBk1nQ75KjkcvnNlecYhtb88xMPSqzVCfqSvioo68us9M2RhXQKj1DJ?=
 =?us-ascii?Q?kyVjMpE/irHsqtVNr8ud8FaMsygLT/tN7r80fS8j1U3s0Z8eqpbOXq8isLT3?=
 =?us-ascii?Q?/goxYPTFRwPJs7lAZw6ysycGGUX+Muma/QmVQAWRhYH9nGEI/ZrjAmxGllH3?=
 =?us-ascii?Q?4SujHClv9La5/OSbsHQhK0rFrpCOKXcoNnnjAyYWRUiUid7tSIpaoVHhjiU2?=
 =?us-ascii?Q?JHvIbrJElMrEUDdxAJ7zCB/15p7d+uzvkZbpDpV/ye1T3pyClVSSfxl5e5nJ?=
 =?us-ascii?Q?pUMmkmlBKRLuzzq3kc/5UAYLRNE7PS5y05PjeWQh/qZpbQ2eHRx3aQJl4sL4?=
 =?us-ascii?Q?aGJPMX/6mLGqeB1YRfbGuDlGHvVzX18v+mvvpwFBTkRUFxVqIevInXV87tk4?=
 =?us-ascii?Q?IiRBX6Ax1OZT76A4w9MMPSvKA+n6a1VCLneCNZV6i/kZ7hFMnB7/XBukg5BW?=
 =?us-ascii?Q?GleXxWdx11Mdsptv1tzxa5CNeG+QhbTMNXRw4ISBb66fR2BjSLOuFTA2My8q?=
 =?us-ascii?Q?/CTkYNuqeff5XCcCEe+Di5EJbHxlK4nPCGTGDnrfld0MInpAHrXp3B78l1Ca?=
 =?us-ascii?Q?OP/NYTm1FvFur/sSOTF+sgKodFl5sKF+ZAUp6CpfC0mFE30CrpkDivBC+/jh?=
 =?us-ascii?Q?DLNrBD0IPdu3MSu5sQDde6hhm40DBThlohnlUHLwxnA/o2aQhW9a0TDqAaZB?=
 =?us-ascii?Q?Tn/+hOnT4uzOpwRks5tzTCbS3QYGN6YToqe6whsil1OuAVN8KyI=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?LejEJ+nLgtCP8AKEhlClJLccAvoblMGf2TnZVMU5MFhXm2lTJF6N6h8xK/Tu?=
 =?us-ascii?Q?H5QhuJhhA5ZfNvqu1yRp0wCzFHX5d+zukhHCPDfX5/CTyWx1fILmsZWLMXb1?=
 =?us-ascii?Q?Uqbe/dolr0jlb+lPSuqOemOmOC8rgcO2ZPMyZUJZbVWnzFGyCdFwT8lvwNvg?=
 =?us-ascii?Q?1Lo1yQS0I3Ec7ObnJp1UOGBQjcRkwnKtob4vICe4ISR9MfEbFuvuNZqO3TBo?=
 =?us-ascii?Q?zi55n7aWHx4+y2CBqg/x3S3gA6OskioG8myCZ/ErPc+TdbqidyQvD+2v5LVC?=
 =?us-ascii?Q?dJj1m22hXoO2kPpBF02UvyoZc8BJui5nsYMofK5vGGgdq8Uxb+9T+PfASZ72?=
 =?us-ascii?Q?xJQec8RaqP+6uCHBPTYRQyUcdmatf8sj2svDrTQYEbfkgrMfN94hmYBGDT4F?=
 =?us-ascii?Q?Ye/tfdiBgGYfiIxr1bRmXR+WkVEKQGO7YZoLeSr4nh6PTMhi3Jvzog7KcWUN?=
 =?us-ascii?Q?HepsRKVfr+4BhZ3HVXbUqV6p4onnyRVT9pWyjofGDwzx43C1He0rPJp6GvrU?=
 =?us-ascii?Q?+CyTt13dznhdy/hNURoZDLdfMS/Yq9s9MSbwtD5w6wQtId7cXNUp5TgQ+aHY?=
 =?us-ascii?Q?oXfpRDLFsfTsP6NO1Oxfikv/DaByg9Y/urgTvVY/6W8QObchax1Gy8XcwEZ0?=
 =?us-ascii?Q?5oBMgFDRuNBvG6JYOLw635eCJnSqdJZfdiCggeyq5z2kbr/Z22NhUtqo9Gyw?=
 =?us-ascii?Q?lVqQ4mmnoeALecGGZq0r64tfxuKWnav4tr9W6JFzUND7naAO1xbTENRqzO27?=
 =?us-ascii?Q?o1K0v7Itext2oJa81ASYTCVN9CFGLYdqSxvz3I8Z6sLLoa1Gq07c9vwPv/b7?=
 =?us-ascii?Q?NBX+jUyvdgXdYL9vQt7rqcYjWke4297DnrrSs/ex+qW3f//bl4OH3FQRq5ct?=
 =?us-ascii?Q?Ayl72K+7OjCCVTMJrQ6sDTlhrT7rVfkRVrQ9+APFvfsSG6axE/S8KrcqT2Fo?=
 =?us-ascii?Q?QJ9grQaVshVMV3Y37xqImZHi/PbzxY/3kTONJFuNha8KgPR9KoBR2rtEFKzc?=
 =?us-ascii?Q?hw4hsRBfsFtyYvFCx008DJnlHeU2IChTyKQiAoDLr0lGIQLFzN4UoOszAAaR?=
 =?us-ascii?Q?lFEKhtbbL2y7T6RpAh9uUtaq7M8QS7ICYFnmjxwOXPyvGgOoHyPSQrS4NNmJ?=
 =?us-ascii?Q?xaQcA5hGGJEHL/5pcaW8pO3br3W9/gBbueSvfpwKeFEizlHk6dMyvmFHE86r?=
 =?us-ascii?Q?6im6OCQ0jLjXQZ54PDlU0xLwnKCVyh4nuW0T+b4Be8AnnFTb6Z7UWtvaKEO2?=
 =?us-ascii?Q?uK9GSGrtgYfzrzurDDtoNpLwfrYoGUMOyyPsHPCJzU4oC56zT3XsOuZLNrR/?=
 =?us-ascii?Q?1798EH110/tFOFzPqf9I2bqq06EnXAv/VmGNaR734jdZ6v6TEFgXySd5j9dR?=
 =?us-ascii?Q?ui+zU7/1oK0yk+Y/k2sq1cRpdr4IdaLizjrpUNDDSrzFupNVFQ=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f73e1f5-ce33-4e3f-5ff1-08df58d913f3
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 05:22:30.3858
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4338

> >>> +static int razer_pwm_resume(struct hid_device *hdev)
> >>> +{
> >>> +	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
> >>> +
> >>> +	guard(hwmon_lock)(d->hwmon_dev);
> >>> +
> >>> +	__razer_pwm_resume(d);
> >>> +
> >>> +	return 0;
> >>> +}
> >>> +
> >>> +static int razer_pwm_probe(struct hid_device *hdev, const struct hid_device_id *id)
> >>> +{
> >>
> >> [ ... ]
> >>
> >>> +	ret = hid_hw_power(hdev, PM_HINT_FULLON);
> >>> +	if (ret)
> >>> +		return ret;
> >>
> >> [ ... ]
> >>
> >>> +	d->hwmon_dev = hwmon_device_register_with_info(&hdev->dev,
> >>> +						       "razer_pwm_pc_fan_controller",
> >>> +						       d,
> >>> +						       &razer_pwm_chip_info,
> >>> +						       NULL);
> >>> +	if (IS_ERR(d->hwmon_dev)) {
> >>> +		ret = PTR_ERR(d->hwmon_dev);
> >>> +		goto err_remove_debugfs;
> >>> +	}
> >>
> >> [Severity: High]
> >> Can razer_pwm_resume() dereference a NULL or ERR_PTR d->hwmon_dev during
> >> probe?
> >>
> >> __hid_device_probe() assigns hdev->driver before calling razer_pwm_probe().
> >> When hid_hw_power(hdev, PM_HINT_FULLON) runs before
> >> hwmon_device_register_with_info(), it calls usbhid_power() ->
> >> usb_autopm_get_interface().  If the USB interface is runtime-suspended at
> >> probe time, that synchronously invokes hid_resume() -> hid_driver_resume() ->
> >> razer_pwm_resume(), which passes the still-NULL d->hwmon_dev to hwmon_lock()
> >> and crashes in mutex_lock(&hwdev->lock).
> >>
> >> Because hid_bus_type does not set .need_parent_lock and hid_driver_resume()
> >> is not serialized against probe, a concurrent USB resume or reset_resume can
> >> also call razer_pwm_resume() while d is NULL before hid_set_drvdata(), while
> >> d->hwmon_dev is NULL, or while d->hwmon_dev holds an ERR_PTR on the probe
> >> error path.
> >>
> >> Additionally, hid_hw_power(hdev, PM_HINT_NORMAL)
> >> runs after hwmon_device_unregister(d->hwmon_dev); if the
> >> resulting runtime suspend fails on another interface and usb_suspend_both()
> >> rolls back, it synchronously calls hid_resume() -> razer_pwm_resume() with
> >> the already-freed d->hwmon_dev.
> > 
> > hid_hw_power() calls *our* suspend() and resume()? That's not at all what I
> > intended, I thought it simply powered on and off the USB device.
> > I guess I'll go and and change the hid_hw_power() calls into
> > pm_runtime_{resume_and_get,put_autosuspend} calls on the usb_device of
> > the controller then. I don't like it, but it should be the behaviour
> > I intended.
> > 
> 
> Honestly, I was never able to figure out how power management in the Linux kernel
> actually works. Nowadays I pass the output of Sashiko back into Gemini and let
> the two sort out the details. Let me know if you want me to do that with v6
> (or v5) of your driver (Sashiko still isn't happy with it); it would either find
> a solution while using the hwmon subsystem lock, of introduce a local lock if
> that doesn't work. I could also do it with both v5 and v6, and we could then
> decide which solution we like more. Let me know.

I just read the Sashiko comment under v6: turns out that PM-resuming
a usb_device also PM-resumes all its interfaces, so v6 is still broken
in exactly the same way as v5. >_<

At this point I don't even know what a working solution looks like, so if
you could try and get the bots to come up with one, that would be great :)
(since v5 and v6 have the same problems, probably doesn't matter which
one you base it on.) Thank you for offering! I feel like I'm just walking
around in circles here...
