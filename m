Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796833194;
	b=XsxOhsbmVAMlkbpRe3ffcjuOJkSeHOpa7iOKyiOmVDOuXrCJrN+r3eCBsV0m9FcPqBqi
	 2xJJ6YaPUOBfRfosGKR/bKyCNlkIay34Mg8zibx6Dd7SxD6hi7A04AShDCWVI2veo8gfP
	 w5Shbnwnfe8EnVdXmj5S+IgXyDae3MIBiLXIZrHUzGlURUuCTYlz5ShCfgbLheFV6DHiq
	 YMFAtLkJkDwBf2hye9+5bG/K+8oHteuvlKFzeCSBAP+d1BC1/z7S4SrSxGPThR6OkzpBB
	 p91K4vvxe5Z3A1rctSzG7agokcZFGGO9Ppiz0ZI9iYyqxW4VZK96nCxtAel1nFV2eJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833194;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=mUoPlqDZ/qIBGhFlXrM83+SFlKg5r/o8c46Kwwv4aZs=;
	b=xicaG8ZhJsalWpeloHME9xRF6P8h2sTMxALWeoFitqNkjXxZfMI/hB41SjnpR7mnavQq
	 ccVZraVKJ2tzZ+hsP5sS1ej3w3mqatJyW2nq+rAa8rpsjK2L6OulQWttv9pIpeRYMEqxg
	 hY+Q4hJ0PTgoxtCMSuJJSUpFX1/w3li4j8KmsNGIo/ILomZbLq9ojv3Pp62IH8Ujgvpa3
	 nAkCJbFhqnqrp5rBYceyoxC6JXRR0+3M3c3U5/azzKc5K3BF+KzTGlUwzx55LSz6drBra
	 UAT47evQ5aKoRpbKWBx/7nQbR0PQW8xz72MFSVKOSguI93T2mbie+wvvptpEOn/BfXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=XxIXc4uv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.72
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azolkn19011072.outbound.protection.outlook.com [52.103.23.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE183606A31D
	for <linux-hwmon@vger.kernel.org>; Wed,  9 Dec 2026 16:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE183606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=XxIXc4uv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NVDaq3IdEY+2buC8I/bobbpDR0LKe5cS9CilIPa2jzqVR1bTk0wfv/jZudtJPwFWT58ilt+SOaBFjDPIIhFn/uHcasBgXMN1/mzJLhXtVS5UArM8wRNQ7wIekyOJePBuZfOAFNWfsna67Em/xb71aQ1QBf8+3WOEPdpD5ficZYBEp6+IrBjGVV3MBIPivrOyTqszJJZxoA0kJ9BznZE5NVdzWwyEsEMASqeamNMLWvD3kSHQfMe16Uniyj7/R+2VY9UKuI6406IenL9IGy4wfMH10JXU8KQrHvFIJLhfTeghbLaTXmpxRq+vNegrUvMV2XHvkmlMwObEvyL6qbQdEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mUoPlqDZ/qIBGhFlXrM83+SFlKg5r/o8c46Kwwv4aZs=;
 b=GzGpjLpD1HH7ySDu7+GuZcFtkxueVbCLoMDr0Wbc6LfAjRGJdre/Pxv7s6m3Y77Blhe9Iu8dHL1+tkaty+S5j25i9UgT27jBpU7xuNdngCCegfkNyilf7cLaJf566yecUOGG6INbnDhUJ9esNw7jicnh3jvHO3XYTsKFpLUaEz762/S78AE2zwiRRQMTShlUAUO2B1eJllg5asfnLJUl620gvnWVa4HLmOQ5geaAw3lIkPtY+6Sx/I048ksbWzKelKgABYhskqEWP+30OwEyMdAcrz30XyDnqkRA9ERBlEfIJBq5+//aKPYAOlRx0i33wdiIMsRxEfs63vNn3z3BIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mUoPlqDZ/qIBGhFlXrM83+SFlKg5r/o8c46Kwwv4aZs=;
 b=XxIXc4uv2AMfoAaGELRyZlsxaNuK82O13l7kxcGqWutut5h8TZoIDOqizoyLYsQbftEJGGgzp2WUZaeM/lGPTKw7wpaal3/3FUSPeDU8LZJ4tJTB5wl2Hm4M1KBdhMG39BK+XuBweMUVCWlVlGSeEBo8cnZl3Qhhdsz260tGeYQmX4buPkWGAhwxNAectbBVdjDK+h7055z4nUAqSax6ak9iQOmrowoMlumkU98TJP8mYLJhDf4FUWlTDJRcDg8nGKqynsKVCQ9BhZ+hid7I0IwqHvKSmiXmW7lFbYg4K1NZY4HMn/sMzI1hooT9gASyRLLvfyx94Sv+0LJgUoiWnw==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by IA0PR12MB8255.namprd12.prod.outlook.com (2603:10b6:208:404::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 16:19:46 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 16:19:46 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: sashiko-bot@kernel.org
Cc: chernyakin.victor.j@outlook.com,
	linux-hwmon@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	linux@roeck-us.net,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Subject: Re: [PATCH v3] hwmon: Add Razer PWM PC Fan Controller driver
Date: Wed,  9 Dec 2026 10:19:22 -0600
Message-ID:
 <SN1PR12MB2528BD6208DA401917D08CF7A5552@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-259015@kernel.org>
References: <sashiko-outbox-259015@kernel.org>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: DS3P221CA0013.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:8:45e::12) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261209161922.252043-1-chernyakin.victor.j@outlook.com>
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
X-MS-TrafficTypeDiagnostic: SN1PR12MB2528:EE_|IA0PR12MB8255:EE_
X-MS-Office365-Filtering-Correlation-Id: cdb56fba-8439-40ed-9ef7-08df56103cf2
X-MS-Exchange-SLBlob-MailProps:
	Cq7lScuPrnrlC5lHdFGci+YUsdS3F/CInHJpQydwqKmDyL20R8hkgPzlLnfah4IF23APOWoQiWu0VkgT3sx22wv708CIx66+4cX7W+LORbSgmURMe+Hm+lIWiXsPnYpqZYDOyfdDnqul+A6L2f12LJhD2NTg4tIQySpoA7J6J/hCnlPQQiaLmsvOhInUJ7/C//AiJuO1eRvg+r1R051WHGfEBJRWleZhCafBes2shFE8l6O/SmGQdmSRTct25sfky0mYm6T1JvZv69er8FZq9kEMz6VkRAy3X5aTgT9RELpz8ZgzBXXtOHOmbLdWoONfI6WoV6V4KhRnbzHTmLyrO5vj1Wd39V1Hjp7LnvLxBNDS3p1/qboy2BpGIvLgxMMDjL4eVTL62ykJVl7Zm1ubrft061VQlBCzRLpfjJIwg58aAorfbd4Bk0JDX4tmq362xy70rnfizyw1yYkdeqOFvyKJJ8colPYUJT/BJd6VAeSn4Xzd73i8pqNA97tOkLU+awMrmTF3iHnF0pia5WxeT/y2nBym5cPO6GkynfXHBN/YCLXSEPmdSG6PW13m5bOs652YQIAZYFAnj5FAzOI/dBI17E7jCKLo9WOiGGS7u3lF7x9dkdO/XTP/xu+nm9PBcdNCAI1Y3+N1Fap52DtRUQsN3VlA+FEd1HaVtbCjctPNUB0wGJiisb5G9gwONI17w8PZO844Tn5ZXdE/qOrhDJ8CuBI5mDyu9XqZ3go26vregIbOFfbMm76ZIQUBiHvpffrpFFOcT/Q=
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|51005399006|24021099003|24121999003|23021999003|22091999003|15080799012|19110799012|8060799015|4140399003|25010399006|13031999006|260925184616899003|3412199025|440099028|12091999003|40105399003|26121999007|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?N3aPjsXPimz3QZw2dV8BkEAh6N0UN+obpFL8amfWclioJFiDa6gILdulGY8j?=
 =?us-ascii?Q?MK1au6I9FBkdlXxCEwujYGw18eOP7DhAxYPGXvr2jAqSnMXgIXpGGhSuW5Xm?=
 =?us-ascii?Q?XeosOlQ23VEh+VtJqeDhnBwEpYLDyuPX986n6RHwTDe8/e2x6Lrg4J7XY0tR?=
 =?us-ascii?Q?7jDJ+s8CEU2MuuOUNLMuokfetAImK/bDws1HSvWUKvYSAwQaRpiCXEEqTgTV?=
 =?us-ascii?Q?xlyDG3MPMXPVWCjkd+peO+IanV67xI1JQTJOvUnwFf6//i9joq7CFfQt679g?=
 =?us-ascii?Q?9+RIqHx+84J9DHoQTbV9pBofrbKy24zYanNji/vl5X8mgHEjqVs4gQbOtdnZ?=
 =?us-ascii?Q?4P6z8CDnNDbVu6VkYz7Ee6W+dd5USd1EF/JHMIfIx48cMvDW8prKjBdGv5LE?=
 =?us-ascii?Q?QTjXVRpSqQ7cSN/ls3yzk9IeFGoC6L+6CrN9zqJT3F/fS0yGqmv3z2sVuywl?=
 =?us-ascii?Q?GsEiGrdKrNZu7+5j/FRBE1pc3X61ka0RHP4cnwUg8ju+frtzb1yAMjSfZrcP?=
 =?us-ascii?Q?mGyHTelG5dI00oZwVkyfumW0fOC9IWy9/6NZ0fpBfJ6V/ji/78YVqLq9GlsU?=
 =?us-ascii?Q?gSNmywN8HYR3ja8CMvB8d1LSkvmJf3FEGX/T5t7QUD5Xz0nOJrc5Il9hI2rp?=
 =?us-ascii?Q?hHAudsbs79JMYHmcNtHLL6KIo1NDuUTA+qp1nvuh3VeWaKiV5UekMuxWw2oN?=
 =?us-ascii?Q?UAbh0gX97HizNcrFnZgHRb7COykN+YwYQjM+NUFPrgYSuKydRRaM2J5jYAMO?=
 =?us-ascii?Q?oWYb7wRFosNhYe/S6pEgu08BfI/BZRSkIMfWh8pjqgA22jLU1OABjelRkvbF?=
 =?us-ascii?Q?p1aO0F5aGYqMH3qcyPNrFSdlNvOjYGI+Ec3h8gvVTg7/LY4VElB+u0TuqqoK?=
 =?us-ascii?Q?bX1RbIj1PSjOuoEFU4Awx71kXHgES99PgPsV2NYPkkIvQxRDDnISdhABAXLY?=
 =?us-ascii?Q?xMOa4K6PzUQA1KE+wdCH5iG98bFKpEgo4KTRy2zMBGqdKVclgQTMKN3W6Aqb?=
 =?us-ascii?Q?wFc/ESjPxwZ1gSha9AY8cLTBKV1cuzMDpt28eBMdS6A2As7f3yvRCS/2jtzo?=
 =?us-ascii?Q?BtALIZDfKDEDQYrfa+dbN9GdemWs8nGZxG+7hC0sOJlvc+PLzLGSwyS7t2VJ?=
 =?us-ascii?Q?5YrJN5r6RYHP?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?t2uE4pxOG4hyua/RvwBZTwLHXj4LxChYuvb8JDArVqdQ7ESveiNBqpO7JG0f?=
 =?us-ascii?Q?uMJVIVLghI/qnXR9YABcsW34X+bQlu6HYzMe4bmOhqNfnAGV2bC0xZfsoR8M?=
 =?us-ascii?Q?YEq7S2gnWjled7ZqRLDmZ6VlTZJ8t9Y/h7hkm3CBY78bU9q5wiU3A1C5drB7?=
 =?us-ascii?Q?8VZ0+1L7G+PvUBTZnQ3AGaRtlZNTaXL14CMRB4UgWEnNneVbIX6VWmicw6Rf?=
 =?us-ascii?Q?QRhUvUoWBgnB9auMZzQ0/5Qns+B6WKWUWSkynVPlzmALCYwXHHbZJSM0NHSJ?=
 =?us-ascii?Q?mgn19PrJkIefqBsw3CTHdACdaetkmBSyxUmO9UjjhHn+CjprAfLjhlmu30G2?=
 =?us-ascii?Q?rpIWRNhT4x2MsNP6yQ7dPdHdS/xXoYmyUXA0C7v6ss3O2VLBGYZKEFjcwR1S?=
 =?us-ascii?Q?QB0IreH002A1dJpB3/Ih5WpXXEkBoJGAFH4oZ6W5tahN0TA49hKQ/yj/uSfP?=
 =?us-ascii?Q?Rqe2EfSLvHotBBvO6PpiVNY5BE27AQt3TpH3WgETZdN8zBqh7oPnSrLZP3oQ?=
 =?us-ascii?Q?7dgDzx65t9JLvGYjv/l+cJ/Ibt20jZRIxBiX1Tj6i1/9YOF9MChO5/Mq+K3N?=
 =?us-ascii?Q?wW8oLCP5cWi6WX1jZ3QOah4SUwprCF51jW0lT4DEvHkwq396p67WXu7Osbyv?=
 =?us-ascii?Q?D8RPcdcLWQMgLcrty6Bp19cHUaa91g5JVAw+AA6/3osWkHQSzJiG6Bi8VpfV?=
 =?us-ascii?Q?TBLPJSVsPDd8yuVSt0NfRSAEz2DwiYJ3SpJOrXJAAl+G926QXE13IU93URTo?=
 =?us-ascii?Q?/LYvv9MxutliSGBlDjXQPXvYvZRttOTHn0yO6OUXEOaFj+myxwUU2ij9ZjWR?=
 =?us-ascii?Q?pW2ayHEOoXn8eMgG61OGKd9emXVuaHJ7Nx8SHWKyS7voUJHwRH8s9p3DMZ3l?=
 =?us-ascii?Q?dzGBjf4o/lJgo1Ts84mKUN7GF2B954mb32/KEMcTmbZzsorprXNrqub66tfY?=
 =?us-ascii?Q?V0h9n+NksYq9XMkCODjQO8THLIg8KIrgBShSRr30HaAEMQLhux3hNs4hLuJj?=
 =?us-ascii?Q?MfqosNUhIgwcJpYIW+iFoT4AFAAZ2lP+5P0MGzWW2nR/5m1wu/OkdFRquZVZ?=
 =?us-ascii?Q?C2isOFzXIEJK65vufH4s2akl/ud7WgSIRzS+MVEUKtSKy63Lbu2aYoOHOxup?=
 =?us-ascii?Q?0LlFSqpWFXs8trxJVML8EtXGaVjffiQE5le5vdZeoKkgfiJ/dO3XStTjV3ey?=
 =?us-ascii?Q?9/Kfp2j2Lbx2nZg3emB5ac0MPR902070FIGibdCbY9Bbce6/1iJe0mBS6Pzs?=
 =?us-ascii?Q?Nxtu28wU0q3nKASLmTIuJVEBTLsuSIxcr0QoF1lqRjqxnzRl8LC++fgQkwy7?=
 =?us-ascii?Q?t/pPtuqRdy8/TbdaSOOD6+wgFQn916z4ZCqzXHwPSE4ZJ4h01SZOL1Q+V66o?=
 =?us-ascii?Q?WBlzHFOURS7782XLThJ7DQ27Nj/GUXhaQfHz1aYreZlzJIL9fw=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cdb56fba-8439-40ed-9ef7-08df56103cf2
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:19:46.3786
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8255

> > +static void razer_pwm_remove(struct hid_device *hdev)
> > +{
> > +	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
> > +
> > +	hwmon_device_unregister(d->hwmon_dev);
> > +	debugfs_remove_recursive(d->debugfs);
> > +	hid_hw_power(hdev, PM_HINT_NORMAL);
> > +	hid_hw_stop(hdev);
> > +}
> 
> [Severity: Medium]
> Can dropping PM_HINT_FULLON before hid_hw_stop() cause a use-after-free on
> usbhid's URBs?
> 
> During HID driver unbind or module unload with USB runtime autosuspend
> enabled, __device_release_driver() does not hold a runtime PM reference on
> the parent USB interface.  Calling hid_hw_power(hdev, PM_HINT_NORMAL) drops
> the interface usage count to zero and queues usb_runtime_suspend() on pm_wq.
> 
> CPU0                              kworker (pm_wq)
> razer_pwm_remove()
>   hid_hw_power(..., PM_HINT_NORMAL)
>     usb_autopm_put_interface()
>                                   usb_runtime_suspend()
>                                     ...
>                                     hid_suspend()
>   hid_hw_stop()
>     usbhid_stop()
>       usb_free_urb(usbhid->urbin)
>                                       hid_cease_io()
>                                         usb_kill_urb(usbhid->urbin)
>                                           <-- use-after-free
>       usbhid->urbin = NULL
> 
> hid_suspend() calls hid_cease_io() without taking usbhid->mutex or checking
> HID_STARTED, so usb_kill_urb() can access a struct urb that usbhid_stop() has
> already freed before clearing the pointer, risking memory corruption or a
> crash.
> 
> Calling hid_hw_stop(hdev) before hid_hw_power(hdev, PM_HINT_NORMAL) keeps the
> USB interface active until usbhid_stop() has freed and cleared the URB
> pointers.

This initially seems plausible, but then isn't it a problem for almost
all USB HID drivers that call hid_hw_power(..., PM_HINT_NORMAL)?
This driver calls hid_hw_power(..., PM_HINT_FULLON) in probe() and
hid_hw_power(..., PM_HINT_NORMAL) in remove(), but is this any different
from the many drivers that make the same calls at the start and end of their
"write" routines? (e.g. appletb_kbd_set_mode() in hid-appletb-kbd.c)
It seems like for those drivers, a write followed by a device unload would
cause the same issue. I would expect the USB HID core to prevent this.

Cc: Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>

