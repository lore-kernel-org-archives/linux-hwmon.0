Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.12.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796844787;
	b=NDW0kUjIs0ADhTASMhrCC105V52Dbe87f9tOkIKzC4tdjAv4olrtrZySUdqk2DN0Z3ka
	 0UBluWQQjXbE94rn0jQU8l1RzGcwRFpwBSMhCXYSQDwS3yJ7BsY2tGk2jKe5LLRCAAwZS
	 rlX2NHPJ6znkbfcYzylRVFyfaQHzfcbrFKYQ/FIxlPtqW1DLTijSsaAKSPYhR2og+BQ6a
	 7faqcPDwCmEexvMH/TeQSOERwhsgHy4ZH3iFc91XwN5U4mWDRQqAQugdfbpnd2fw7Mtze
	 Dc+1+S70+OD/HaYNRMAl/LS97uSqK6SCho9H7K5CeWfXmZyKW68dW/SW7B5T7KTqsRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844787;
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
	bh=Iqcvte+MwbrQVnIS0KnG0F43GnhNSCJgDRrw9DfCT6I=;
	b=2xCG2MwhlVHDn5h+fKCZWQcjf0JgcJKBJtFWWEorTRiAkb0O1RsgRWi2zVWkKSK2ZC5A
	 nwZ0jNqOxC0M8rcnG2lxJzZlZkJDTY7DAYIFGGUlwdUxkWuJN8x/GLE+8x1EcYF4PhIQy
	 mhVhB3aw3NLkbNBi9PGvuFJOpeiBeah705rnBS/UO0hM2+IXiUjX9alEJWAeOTKOf+IAR
	 CfS6dYVsKPkKwz96fZJqnl2E3kxFTRqPARHIgexsYXrd/iV/6Xu8fTPssB/6QpUB5cCVA
	 41JFUPGGTzglESKcXntQ9JVnmAxNpBj4ExgEdIXXPQCWwZ2POe9i5zUJldvDPkqrBIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=n88Ae9Dc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.12.2
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azolkn19010002.outbound.protection.outlook.com [52.103.12.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A72FA606A31A
	for <linux-hwmon@vger.kernel.org>; Wed,  9 Dec 2026 19:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A72FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=n88Ae9Dc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jMrIBOB4VZNbsxh0pqzgTuMpCSA5XehIM0U9uBK+P0tWhB0S/foZh+x4dHblYLXKN0rluYpAEphsPWjrpo2flsFuYhVDTXGjjVTy6KbcAIj0Bw9GhewZMfJ4EFxmM0hZy8Ym35EXZT4IFm3/QjWbGTj8oZKLwqD4eeFOexcqPzhfvaYPxe6OiEl8Er+6VoaFvsRgbrJ0gu+0fLqmks75UcT32LqSgVNVmqTBO4pctz2RXG0jpybV4uAlw32BQBg80f11kBn+mVAav5MUzT70l0L7km8JS9fY7qIIoMCl5DG/aS51Mkb9GWXAwo2bqqkbEeDClwAdV2XOuQ9+niN8Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Iqcvte+MwbrQVnIS0KnG0F43GnhNSCJgDRrw9DfCT6I=;
 b=V6jDSXVdv+cfTCzJ+umTVbvhUvjH/KK14biiGGRS93Ne5Q4XGBmNolw+tdlrdLWj+5nSj8DFJWBSJV7q7fDcNrB2sJ2xnCO5bVZNFHKMicDYtpItYIH33zHQ6K7pjM8Qm2XqqpburgmX80P4Xrmy3h4RxiCzYJSZY60OPdptvoq8SuULpuA/4SLoOQXooYbREm7XNEI36H8F3Hy7WgapHyP/X0SnE0YAQVamVBCqNwDLSie70xLwuL1nZ9fADIuXqmeGgnvG+sr6vHei0csFG/KR5LXFnxsDXOYP+C452O70wfCwWTRVO/EGeg15FHdcUnLzzJzm/enAdLVdd6EtMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Iqcvte+MwbrQVnIS0KnG0F43GnhNSCJgDRrw9DfCT6I=;
 b=n88Ae9DcqEnyDDBlBcYCziJaxTJGXWGfwfeWaONQ7b2YjQ/AuJe4wtziqoqq7fqDmTLKi4JI1mJ7jvSAEtVonhR5A7z3E+KM/b609x+GEZqVJZeDJ1NwULTblp029WcV3z2iWsZH7AU8fH2tCTWpExhJwnar9WSDYz40+w6xq5t4641J41L65j/1mFuBw25ZojQXjYvSzZxpprxQgkfhqlIAJ32jMqLv64eCleLn8P1FZIJq7LkooHZfcjEW21hDHPXts5YGGtCwMZtQ4Rv3EX2oGF3Gak5+dmbcsS5XuaObQXr9TKlkO9zBqNOqeaDHuN4yDb98DFj0dkTIqvwsJQ==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by IA1PR12MB6484.namprd12.prod.outlook.com (2603:10b6:208:3a7::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 19:33:03 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 19:33:02 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: linux@roeck-us.net
Cc: bentiss@kernel.org,
	chernyakin.victor.j@outlook.com,
	jikos@kernel.org,
	linux-hwmon@vger.kernel.org,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v3] hwmon: Add Razer PWM PC Fan Controller driver
Date: Wed,  9 Dec 2026 13:32:52 -0600
Message-ID:
 <SN1PR12MB25287D77912BCCC50BB49423A5552@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <6633145c-56f5-421b-bb06-906ffed85673@roeck-us.net>
References: <6633145c-56f5-421b-bb06-906ffed85673@roeck-us.net>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH8P220CA0030.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:610:25d::19) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261209193252.262482-1-chernyakin.victor.j@outlook.com>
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
X-MS-TrafficTypeDiagnostic: SN1PR12MB2528:EE_|IA1PR12MB6484:EE_
X-MS-Office365-Filtering-Correlation-Id: d678f18b-0faa-4f94-ebc0-08df562b3c8a
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|8060799015|19110799012|13031999006|24121999003|4140399003|25010399006|51005399006|260925184616899003|24021099003|5072599009|15080799012|23021999003|22091999003|12091999003|1602099012|40105399003|10035399007|26121999007|4302099013|440099028|3412199025|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?Ax7GIPFhDC5bOpt0q8D6TU+y3ACUxZrPIu6WvLKEDyJf51kzo6222My5O/T4?=
 =?us-ascii?Q?DktPsfvc/oB1C5FgRUugQxng2Vhz0lYzkvHsBuHIdGwmIgURJ2VPZENuborP?=
 =?us-ascii?Q?rgkTFq1hQJumfBqvYkNRI2RidiVKCINSFGsI9kbwQyatxodoMQPosumy6R72?=
 =?us-ascii?Q?WMlSwX7LYC26tD+6JhikPjOQQ0z7bwXssXAJ4zrcUl61cCAS5jRixOysR0EI?=
 =?us-ascii?Q?gVWfV6CWMG6ymQbjQ4G1j7Lsdjloe1l43xCL0TVVT/e8vGoxXBioum29duLV?=
 =?us-ascii?Q?IhvXF0jDajCzRU9LaovR2104F+97sR7NBboco4GX1pkt8/EmOC1QJVQGS/CM?=
 =?us-ascii?Q?OI5ukO+Jtv/6HsO90XpPUhQ72LZBsNw6QzLAfnCMc6QvxhFxJ7FiUw5ymyRo?=
 =?us-ascii?Q?CIh2JHmCCThcNDZrnCRnfCk2KXonIK1/OGDsGKxV03iE/NdD1KJ56IU3YB3z?=
 =?us-ascii?Q?sY6AJARQd36cFo42cAFiwNlgTBjUS0lGbhswKEwJNsjnxZ06FAZW/P/gkdKU?=
 =?us-ascii?Q?Xxrmqr0lyn4KMiaXICFSVj7hbcttn7AAa6EvETVJBujdRyJ7Qxdl+R3fI1l3?=
 =?us-ascii?Q?Oo1BQsEW/gUhd+Y3nFqwNrtiV1mgRJTCsbkkOkJcSqlsS2C7rlL/5uDqkwE+?=
 =?us-ascii?Q?MOwQeC8VYwdn7PB3sYUB9mzFqIlDnEBMPsejFIIeRjD1qnI+vWBwS9lXVdIt?=
 =?us-ascii?Q?fwiAzp8NhqKqSylFgPWgt+8V7GS7YOzuNTSa7UrgdficpJvA8wzviSqL5o+i?=
 =?us-ascii?Q?GZ1PBltjfl+3+dopzYNFaQGiU14fXvHj7SyNkTgRz6c2XOiEBtBzPM6CSkTj?=
 =?us-ascii?Q?7zM15yZKt11jkSt8zcoLdU1K0z4TDjZZ4Z+z9oy8kpxEWxozrtm67SdNX35q?=
 =?us-ascii?Q?xeyH7Pgj/7UWi8R2cFJzi3NMozJew1Ma4djb8TMV50kFnhn27G+aJhvb3FV1?=
 =?us-ascii?Q?lVo17fpJXSvOfXt0Hweh9lgfm7O1q22V6/ujf7xS/vpcQYYgZ64GGJzVdvkn?=
 =?us-ascii?Q?BT5WvxHYgG4W9j2ZsAdl5+a6qIm5BPfLMs7dlq7PQ3zHMMcEXqeZ5mal7Tkv?=
 =?us-ascii?Q?nvuoip6QCFlL0lscm+I4njzIrcxZpPxVmOv3uiQovYJMHXLMik+ay1vbksGs?=
 =?us-ascii?Q?yEW7z/lhIz5HQd+RseHlajnd2k4UKlKiFQw88KBJJnQp+tYWahrVZX0=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hLS2yEXJRNwA/EfaOuggjMaDYBMdGvRu/3sgu/sXLEhNmqc/JvW77G7trYDZ?=
 =?us-ascii?Q?iLS/78NDoeNLbQA2Y4PlHCifGAvLaxqdIMap4VXYdLtOlyfkUIcTxu25Ow/7?=
 =?us-ascii?Q?/TVBpsF/LreFyyOgg9QX5LD2ZoW0z1sPTTWUovMNpfSHcs8IyRKa4YjwTW1R?=
 =?us-ascii?Q?QJnRkGa3BjAQBNvyV9lPYxs4/1mqqsCiuAvtKBRU46XCowhGPXf+nwHDFoin?=
 =?us-ascii?Q?kPJxSMrq1vM3gx219rI362y4Mp3r3YOBjdRwCmQLdoLxmm6XmD7HSw40MhOg?=
 =?us-ascii?Q?8qAsWicnbsPvByY2R+DlDB6Af2qJBiE+9UJ35P2O2Rg1oRVzA82ENbvYaTiQ?=
 =?us-ascii?Q?wCjEKMCA0jTiAElD0b32o/sTmy7RvwAGQgGDUmih4K6cwA6tS+ICz8mtZIR+?=
 =?us-ascii?Q?Vv8x8c4FPIvIJgz3qYNOA5cplrdS4c8nV5/oY8v3K/xr/pfBLTAjUYgHdJdR?=
 =?us-ascii?Q?7gmsnV94sPkMxw4N4mXxqdhppWQ38kSqsI+h/nOhvbrs0A9GHb64ws4fit73?=
 =?us-ascii?Q?2Ybzdj48HwD5j9xOk7hkodifcqz46JkdKWyRWvac9G3E+liEAki1IEueJW8K?=
 =?us-ascii?Q?X2WblbLW4hrq+PFdi62L09eMArGjBvJvx4ssVhFV9Tga6Zo7LCnZgxd2Ioa5?=
 =?us-ascii?Q?Ul/SiL2fqU7jyENzlCOctNvm1cxS/01arVLN7AZjF9XV2ZMXYU6wSp9wGejL?=
 =?us-ascii?Q?vs7jQoKZxjADR711C/rkeE4h7iQTOufCLnZvQCyai8/7NtWFRjYCnOh+z9m6?=
 =?us-ascii?Q?i+nWbCewhOjzMGnnHWOuJ5d23oO2bxD22HOIs6toFI72O3plFMPate917wk7?=
 =?us-ascii?Q?Oo71qh99YbN7/M6mFS3fooZmAuoFq4cFKD96hPzGSz1tVHwQG6Hx/8Nvs9iX?=
 =?us-ascii?Q?cTk4ZFSvBxY1CbI135ZviM0CB7T2+NCwfqEQNxpz58zRCBJISp544Rdlra1H?=
 =?us-ascii?Q?GHYT1xSZN+sl6t3DPvqY3cnN0EsD7xLdShemrwKDdcreWIbEJeuxy5pH6LKb?=
 =?us-ascii?Q?w7hVy/Vq1OlgtCYi1vc8A8KX2Ym6ZZTTIZzDsXitwh+bsuEyPUfiISW1RrCb?=
 =?us-ascii?Q?UrtJo3UijKmtHTj/bh3JQvz+LXnUG95OVna6LFIQ4FpQ8eRyIrAOSJ2HK2Pd?=
 =?us-ascii?Q?txSN6CZrCjFyXHfnNED9DAULXQYQco0Upkm1wbrm4vXztOfPGqupXrkXBFMj?=
 =?us-ascii?Q?6qmwdeJ4wDNEBPWJ09UtXGKXBEhE77imYL9yPKhHoUBaskOIlJaWvlzJKS15?=
 =?us-ascii?Q?ennUfZlyCDav5B+ctvAfuhhLIbr9aO1SK+8Xj6VDHJ52u+H/CUueuk4PPta2?=
 =?us-ascii?Q?4boSW2noD1eMd8kL33LEZgOZu7cPVhxWL7AoTmffM0PpDpM0HWLxUr8gFwqa?=
 =?us-ascii?Q?kar4GdP/Qwy3USt0wftHdzVh2qtBKd9C/YsiNZfxt8xHeVJbQw=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d678f18b-0faa-4f94-ebc0-08df562b3c8a
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:33:02.5897
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6484

> >>> +static void razer_pwm_remove(struct hid_device *hdev)
> >>> +{
> >>> +	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
> >>> +
> >>> +	hwmon_device_unregister(d->hwmon_dev);
> >>> +	debugfs_remove_recursive(d->debugfs);
> >>> +	hid_hw_power(hdev, PM_HINT_NORMAL);
> >>> +	hid_hw_stop(hdev);
> >>> +}
> >>
> >> [Severity: Medium]
> >> Can dropping PM_HINT_FULLON before hid_hw_stop() cause a use-after-free on
> >> usbhid's URBs?
> >>
> >> During HID driver unbind or module unload with USB runtime autosuspend
> >> enabled, __device_release_driver() does not hold a runtime PM reference on
> >> the parent USB interface.  Calling hid_hw_power(hdev, PM_HINT_NORMAL) drops
> >> the interface usage count to zero and queues usb_runtime_suspend() on pm_wq.
> >>
> >> CPU0                              kworker (pm_wq)
> >> razer_pwm_remove()
> >>    hid_hw_power(..., PM_HINT_NORMAL)
> >>      usb_autopm_put_interface()
> >>                                    usb_runtime_suspend()
> >>                                      ...
> >>                                      hid_suspend()
> >>    hid_hw_stop()
> >>      usbhid_stop()
> >>        usb_free_urb(usbhid->urbin)
> >>                                        hid_cease_io()
> >>                                          usb_kill_urb(usbhid->urbin)
> >>                                            <-- use-after-free
> >>        usbhid->urbin = NULL
> >>
> >> hid_suspend() calls hid_cease_io() without taking usbhid->mutex or checking
> >> HID_STARTED, so usb_kill_urb() can access a struct urb that usbhid_stop() has
> >> already freed before clearing the pointer, risking memory corruption or a
> >> crash.
> >>
> >> Calling hid_hw_stop(hdev) before hid_hw_power(hdev, PM_HINT_NORMAL) keeps the
> >> USB interface active until usbhid_stop() has freed and cleared the URB
> >> pointers.
> > 
> > This initially seems plausible, but then isn't it a problem for almost
> > all USB HID drivers that call hid_hw_power(..., PM_HINT_NORMAL)?
> > This driver calls hid_hw_power(..., PM_HINT_FULLON) in probe() and
> > hid_hw_power(..., PM_HINT_NORMAL) in remove(), but is this any different
> > from the many drivers that make the same calls at the start and end of their
> > "write" routines? (e.g. appletb_kbd_set_mode() in hid-appletb-kbd.c)
> > It seems like for those drivers, a write followed by a device unload would
> > cause the same issue. I would expect the USB HID core to prevent this.
> > 
> 
> Other similar drivers in drivers/hwmon/ don't implement calls to
> hid_hw_power(); they call hid_hw_open() and hid_hw_close() instead,
> which handles the hid_hw_power() calls. Would that be another option ?

That takes us back to v2 of the patch and its races surrounding runtime PM:

https://lore.kernel.org/all/SN1PR12MB2528EBD01B6FF61D035BB5D2A5552@SN1PR12MB2528.namprd12.prod.outlook.com/

