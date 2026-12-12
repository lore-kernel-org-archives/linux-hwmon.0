Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797109277;
	b=0gkNZLDfCDv0QmoBBXQ+uTWNRXaHVWW6XL+8g1b1Wx+Dg/tlYBcsUHE/rHYqgnCEowhE
	 foRxfyF9HC1cIo3sApY9/MMMAPyETWgK0Xk/Rfkaov3soyP1CBmscf27I0SdGm87IY4YJ
	 DcnO163iBNrsFiSmoCL/pBGmOP/pEWJkwZ/0qDjQ2ogXRh9DUBgxETE8QOy164S72CiPR
	 +nCTlF+g+1xfF8tz4dLx3XfUxryrsUCUkOubTmM1XTudrRfXmQpN6jJXY78vqdgKPlcH0
	 BujoT6EgJP10xZcEwtMKr2dOeTxP3g7KCbHrlbqHKBkDrP0zTJcDU09TSCPsAXW2k0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109277;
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
	bh=HR7CpS3n3PL7IDwg6FVp/kdU4ovKU17a9SFBWk1gahM=;
	b=dSesEhrd0x6o8tvWAMv7dNuNjScen4y7+T28iEUNZ8QiJUgNtDQShN8YebQWQSmdIE2H
	 KEupyak+d2qTLDLvl47ORMQLwr12T6/MhOs4Vqr6bN2inaBBzIMlm9BQBMKDBVrJZpgzs
	 J2PyRDT92dORBLH9Js5ZJsJfadpOOvPVTDyzxX3AbDHZiIQ0UZKSfPjdSPxjrFDbfb9lj
	 SBGhutoxAFR+m3bIZWWpoUTl+t8cEYwD1V9l9VAp5Rk+vEhm9H55Cl+iQP8GNrEDSt6TY
	 wj3wHeTw+SxzAPja51g1zpeWaNiDAhJCOoo9SnQ1AgSC1Rl8kGfGEYaNW0YOo8wtFtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=aSYCkXhm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.49
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazolkn19012049.outbound.protection.outlook.com [52.103.2.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BA4606A327
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 21:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1BA4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=aSYCkXhm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HW+w5SsNzFCqpMDd6pGg/PTTopHMBnfSVK3p8eOOTNmBuNhfzkpj6zHMi1hfqmoD8FxBhfXvq+GfZwu/h6oaajOBQ9MUC0736zWOEKYVSsPWGnvIacOaR6awiGBKlT0JjRqyEju15VCTJVTf5f9lzjZ91seNtPyo9VaROvtZ9gZJsOVZN+yWUOLE2YORDUOZ9SK7bzZIK+T+/CqngqgvoNUEHzKMF+SSeKj+UXlOxb6bZMmnRcQX0yFtWU5Q3pAMWGvM5uwQyQSUO6cZoUwNr+nI1sqZcn+M9S1qczbxu4Y+6N7awMDxPDzUzmi//MWmMFDOSFjeF0jvAnqJ5WzNKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HR7CpS3n3PL7IDwg6FVp/kdU4ovKU17a9SFBWk1gahM=;
 b=gBAglrw1usg4ymlVYBIkzNyjAfuak9F0lUz6HvM/yvRmw3tQ9oR95mh61OUtp9XfmilKZ+kabklBnouQ8VKSFx1eGoPruVwjuDlE3RHKYpYMq1aBVB6wfjOeL0IQ+o4bxhmAghEdowKnWFzPkYhOI0/pZyiCX0PCl9r55frUFPKNt2ogvLYSNUWoYlTW1CgckKRegsKv+vX7w7iNcdlNS6bxDfaOMSTDOiIbf6ZIybw+5zIEzoqFa3ebLpa7WYtu3m+3SdL7n+WmdQcZ7p6JdxlvgYiw/a0fXsaZOsWhJEnzWvcXvk2cSO60uMLW1ySPeHihEQVrjei5OlCbyaOULA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HR7CpS3n3PL7IDwg6FVp/kdU4ovKU17a9SFBWk1gahM=;
 b=aSYCkXhmBwQOcKnWqSebh62lLfS5Cc5Rp9oWy5icdKuMp1mFVy3riJ44C8mC1aGaA70gVt+bew94YxrT9yIXWo70tzTSQKp3xEkdktvKj8EqRh3U5MKvY+Pyj8mPKNWrUaSDcPAPPJmdGG9NO40s2X0MMe/3Iz3gH9iVnnqxJyWD8drE19hmU1B0r7JljjpQQn/TJSkKMY3a+y1mU/00cUGiVvYyQTembuzFi/0CtQcipFCZaEoCCGq9VF8SYKegTr0w0bDpVw0hJbwOjBdoOBJPWqKdXtZUfnEEbWtvhokjZOILy8cYAQ+omPRC9ZPA1+UZH7G2PzXJUJfD4GMKug==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by DS4PR12MB733313.namprd12.prod.outlook.com (2603:10b6:8:50e::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Sat, 12 Dec
 2026 21:01:15 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.013; Sat, 12 Dec 2026
 21:01:15 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: linux@roeck-us.net
Cc: chernyakin.victor.j@outlook.com,
	linux-hwmon@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v4] hwmon: Add Razer PWM PC Fan Controller driver
Date: Sat, 12 Dec 2026 15:01:07 -0600
Message-ID:
 <SN1PR12MB252855E5EB328E7B712F309AA5522@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2a4eff64-01b5-4291-8434-32a94f07386a@roeck-us.net>
References: <2a4eff64-01b5-4291-8434-32a94f07386a@roeck-us.net>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH2PR17CA0030.namprd17.prod.outlook.com
 (2603:10b6:610:53::40) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261212210107.376125-1-chernyakin.victor.j@outlook.com>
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
X-MS-TrafficTypeDiagnostic: SN1PR12MB2528:EE_|DS4PR12MB733313:EE_
X-MS-Office365-Filtering-Correlation-Id: 89158004-17ff-4598-d509-08df58930f2f
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|15080799012|41001999006|260925184616899003|23021999003|5072599009|22091999003|24121999003|25010399006|24021099003|51005399006|4140399003|19110799012|8060799015|13031999006|3412199025|440099028|40105399003|26121999007|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?gaCjylmGtnmZpX9kMiu571oz+2IL+exnMOw0OwHlK8+qNWxgMaFro7OxP4Rr?=
 =?us-ascii?Q?icimBqC08I9RJ7hRAGVgui6jgV5qe6NkdpzZoyRfjvRDWYl3CDzdWTWB1xJ1?=
 =?us-ascii?Q?/U7mppFNae2ANQqSmNq8KPySndUVMZamkhYUbLmv2e6WeqSetOT7vGCz72Y6?=
 =?us-ascii?Q?0N6b/0bi/U1jTZ7xvx6vxFHzFqEA+Vzrc+xpSBxwQ7hSMvHo6PySjd2HPaw8?=
 =?us-ascii?Q?OFQ1sjqCwPnFiQkfgllNDb1rrDh8dI5audC67oPR7Zhcr9U+yDqLCKR5Di4f?=
 =?us-ascii?Q?9mnjEwqtdSQzvUXpLY1BljcmDHB6bjLjmJrgSA32Dh/ma4Q1uAAPzw77SJye?=
 =?us-ascii?Q?zvYImZd0xZRfoqiB5/aiekA4CSKwkjLVJydDO0fEsHjNnNPTbM+y6CE2Cx+3?=
 =?us-ascii?Q?Rnf5MdjDDEG7tVO7K2Xd0hkBnVU5vNX4krBNPGP7JoK+a2dFyBEY59rQ1fs4?=
 =?us-ascii?Q?3C9Fy+gd30rGYj6dAuNJbKf1vDTEC6dt4DBUGjTsSP9yRimpFtOYH0GNhFFb?=
 =?us-ascii?Q?sJo1acILGK/qqLEzTFf2rMVTxfLPQ2fSBGqtpFDzvYIxSRSiTskySo3zLQHi?=
 =?us-ascii?Q?DHufjpe1pZ4sPeUBRpYT1tLA3tiHJNvdCUb7Tqw4zQbpRnJqyW2dQbZ58Uht?=
 =?us-ascii?Q?FBa7Yp/RlNqoSuLc4GK6JF5hlH75karIAsS4qmhJco7yCfuSgaBtORMw5+9N?=
 =?us-ascii?Q?WtgO6+PoOUxHv6lVCZbOmquO7NMzLYHszl2fpWM99ZaLgbgSpPHfK9KxmxgS?=
 =?us-ascii?Q?kI71oFkFsKAs7HwKoNNQInAB9eYkbLAGrCXWt58DVMxlrPu0idnx0z30Bx7W?=
 =?us-ascii?Q?jscq7GvOh8jsJd8RCxuSrDTPci4+L791ebu3gCtcNXVpehecIT8cP3a7Ujc/?=
 =?us-ascii?Q?zaVM40DCUnKYvZX5B7kieMClmd5115GoxvsSSQNQtwh2TK1h5YEYXhtwmz7b?=
 =?us-ascii?Q?xaVrUu8iLUdMya9kzpWfyPd9d+Ah6qKpIrgmayDWGK58zuhaocSBwONpREgy?=
 =?us-ascii?Q?+FcyOsGwYwXKCXLu/KA7pbhGTjQdf6/VxmHEzJSRRfCDz3Xabdk9EFygSPKU?=
 =?us-ascii?Q?vjKwbl9jHrqridGa0YPPc5eEA4jE/o43UUSPT89ZwZOgz9B1AMOYrCI88H7f?=
 =?us-ascii?Q?0IOv8kGse/cw?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?so9mo+bS4zM99J4Kksucn6ViyoiwNpH6nA7T63BYjLvDg6l+Nyga8hPFmDjY?=
 =?us-ascii?Q?k5Ng/YSDeGNWDJYC/blQhCWyw2DP/pM2oWnljeTVVhAYG9LXC/7L6qNVw4Wu?=
 =?us-ascii?Q?5obNMJnhjbT+B3LXnZjhrh00mEFFmUtgIbD8DF4z++q9IDrub7WfpJL8HOH0?=
 =?us-ascii?Q?xfKza1ndGBEXEBBlKlZZ/eHnb4zFj8r3MoCVR56PKZXi7t7Mf7C4cYnrfM1N?=
 =?us-ascii?Q?qqhSvWaFP2XSf1+raXkhOWI6YlFUOR7/0zbHKiJsXDNAYsQCDOEY6Jb8n7uu?=
 =?us-ascii?Q?ojowGwuF4p1Ih0j70276e34TYyP+uqHe6sB9DnCOQkcVUDyTcHKi+cziYuKu?=
 =?us-ascii?Q?GX9XIzvuFnJT873eXX5ATyCutAUxFVo79bCPKkUPZelkTbrbv4XprkaHEizs?=
 =?us-ascii?Q?IKMtpFjT7NCdIlU9n7qs5VPBN5aKW/KF4yZKrcEs0wjXioNtvI5EIxDhKen5?=
 =?us-ascii?Q?4PGrLtgr9UrKmT/+gF/UUTwwGhMphctAqvAoR3dGmgI8fG6vi6fV935F4vVl?=
 =?us-ascii?Q?dmlohXSF8vCvMWMJFKTpqFv+lpxf82rJI+RyEFmur4LuDWQ3PI59cG02b18B?=
 =?us-ascii?Q?KlGj1x0dz5zQGI6PQ7dG20KE5k4he4Yxp1hkNlb7Va1AitEmbckZKycUplm6?=
 =?us-ascii?Q?xnoll/2HKeV8B78w2B+aoXOVDAtFxzlcbhN9/o10QK4/nB1YXqAL6USD+gzV?=
 =?us-ascii?Q?UH9P8ZGurLxtPiGL3cyJGCqpQVudiCFBsFna4MvWvfLVWxEuDF6SOv9P7Cwn?=
 =?us-ascii?Q?MgqMQUseEdAvEJ1Pg8OByOLJa9yblaw2pFsqXkuau2ms4HTlXMYUCyP4m/gt?=
 =?us-ascii?Q?qFyovoAvun2OwS3g2HM++l8uLvoXVDrlnTvTq07LJKCzOgmwVrQKmJfSbIM7?=
 =?us-ascii?Q?R3YzQ2mHXoslIdyK/agvqAfbVbd/bCeEhBcg1cCDqNqN/Vqozd0n8KNPQRGS?=
 =?us-ascii?Q?4cLRh8qSipWjzNDBOYxMrBmbH6J5MEAT0GQptgGVj2J7FVYqfG1qfk/aV8Y3?=
 =?us-ascii?Q?YbP/IHg4cxn2Vy1WLLiHrFpWG7RHanjSU3iSqpVi9lms9yAIaxd1cnazvFL5?=
 =?us-ascii?Q?LA8CAshZXC/lBLW5Y+ljgLRwXNseDR+AMhPwFh/XnbobtgGV2YmPjBh0NhMj?=
 =?us-ascii?Q?XjJLFheCp4aBcliOlZTszUTxwOPvRebNGkevamioXNJQrBBs9jHWeSQ8UxcO?=
 =?us-ascii?Q?1jgu2XUmcwdS92lCNu4daRvd9njGTB5SEgrWAPfl5MkeanIlDklJT/bjxI8L?=
 =?us-ascii?Q?kh5SmyQcEpK6pd+g6cXI5fLvhwTmdit825YoEKIzSs07D8SHkb4/He72ahdf?=
 =?us-ascii?Q?ajVM372RCcqJ+XFD0sPIoX6k+xdVswFlfln2pHakiuqIxQylBO8aVIldZ5ew?=
 =?us-ascii?Q?jBAlB2+pSR2WFj2CbWmb9/dhWIaE5HHPTLKehJQED/7zoT8p2w=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 89158004-17ff-4598-d509-08df58930f2f
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 21:01:15.0011
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB733313

> >> +static int razer_pwm_resume(struct hid_device *hdev)
> >> +{
> >> +	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
> >> +
> >> +	for (int channel = 0; channel < RAZER_PWM_CHANNEL_COUNT; channel++) {
> >> +		if (d->fan_type[channel] == RAZER_PWM_FAN_TYPE_4WIRE)
> >> +			(void)razer_pwm_set_pwm(d, channel, d->cached_pwm[channel]);
> >> +	}
> >> +
> >> +	return 0;
> >> +}
> > 
> > [Severity: Medium]
> > Can razer_pwm_resume() race with hwmon sysfs callbacks on d->report and
> > d->current_sequence_number?
> > 
> > hwmon_attr_show() and hwmon_attr_store() serialize sysfs callbacks under
> > hwdev->lock, but razer_pwm_resume() calls razer_pwm_set_pwm() without
> > acquiring hwmon_lock(d->hwmon_dev).  When CONFIG_SUSPEND_FREEZER is
> > disabled, userspace tasks remain unfrozen during dpm_resume_end(), so a
> > fan[1-8]_input read can run concurrently with resume:
> > 
> > CPU0 (resume)                     CPU1 (sysfs read)
> > razer_pwm_resume()
> >    razer_pwm_set_pwm()
> >      razer_pwm_send_report()
> >        hid_hw_raw_request(...)
> >                                    hwmon_attr_show()
> >                                      mutex_lock(&hwdev->lock)
> >                                      razer_pwm_hwmon_read()
> >                                        d->report = ...  <-- DMA buffer race
> >                                        razer_pwm_send_report()
> > 
> > Because hid_hw_raw_request() passes &d->report directly to usb_control_msg()
> > without copying, concurrent writes mutate a buffer actively DMA-mapped by
> > the USB host controller, causing DMA data corruption or interleaved control
> > transfers with sequence-number mismatches and spurious -ETIMEDOUT errors.
> > 
> > Factoring out an unlocked helper for razer_pwm_probe() (which runs before
> > d->hwmon_dev is registered) and taking guard(hwmon_lock)(d->hwmon_dev) in
> > razer_pwm_resume() would serialize these accesses.
> > 
> 
> Sashiko has a point. Please fix.

Done in v5
