Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.12.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797203818;
	b=roThUsRemA+sn74V74hbwltri8s+IWDw9/kmr0/WWxgzEQb6anjJ4g4SsFdNZzK2jSWC
	 f7roydNASAqMSO4kDvWVmABkEFSiN4zNl5+vr4AR6b4/G2U8wyhv+MVvyfLaqfQHmomv3
	 JE6jg7Tb2GoNsPeH+tBu1VGF/JxkgzBaDaMUTFOL9FIMX3TCqgD9iKBXWBTky5NZ9qULG
	 A3QRa01YSlh0Fu8x+Wburf2uwZ7T8Ns6CS6/aA85kVnCeNpqS9kEIs0lCeKUMCD5tpum0
	 7HBWJPPMGDykbLkt2E/828yNafK84nkoJFB29KfIePsy13QRUYVSzacWDhTwQcl0tww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203818;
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
	bh=3fjBCTtaX9h1m17Z6i4elhWX9FiHKZntGLuERCTFa2s=;
	b=laUMzWaMZYWHDcgoMnv87Foa79R+YRfh4tbkRFrUfEplg+lDltEMQP68bGENQKwj+wMa
	 fTYfIelvEKDwf/TdaDXD+J8JhaQrS9+Gyxvb/0LT1iZoo/ivRmi1Znrp9SsggJTmJb1QK
	 uv0+ytK1COrPlYTiroOJLRgd8ZQoYPrmxXNzJ//1l8q2YeK0LN8Wh0E14C0imU4AufgVg
	 xB/FiKhfFzL6NOWc/z6c3ygYekWBpcPbsb9azVU/Ji1FGcDOK+U3L4C5lnHORGxbc7LX4
	 TNglsTAAH1kBQkfaNVNvyvYWX0OJBqR0tLAiGThwc6cIygON1Y/l96GoyH5U87TjwhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=PURmgLn1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.12.35
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azolkn19011035.outbound.protection.outlook.com [52.103.12.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B1FC606A31D
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 23:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B1FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=PURmgLn1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xRqRYrdH5Qltpmxf1esCRIkz7VejboMg5NDfLNHr5MsNqTmysPGM40rns7lQlLg0HGbD1iGi/YjErEG5BV0YDt43kWu2tshpDX8fxG1LZSSY1YDsuYZwMvgfVnMyElqFVtcMrpC2CaVaIBoJmUVuPF8s/KXGbffmqX5AQmOpP6PbvICNNrJmRiuNU1BA1BNVu6wJW5dEx01LEKRSrNwBrjYwOZg84zYHCbJCLfxtBeYzkuDYKxutAE8apWdUAhQ5FoCRR8ZIOFwpyjAQQ0gLkpI6TPy17QH5A19pdw7hmzLILJsZysHtrVFPwpRsDcuzG3tma3jAIe6Sgu1wN+yziQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3fjBCTtaX9h1m17Z6i4elhWX9FiHKZntGLuERCTFa2s=;
 b=Xp4V25hYWIGHkZqIIzWaSEoAFqT4+RO3Y/oHKpTaNykfMuMcccc8JcpmxSqDsMEqD4CMu85+yquQue81drR1pjNudgrlrfEBfthdL6EvoIE+DWZK9/IOnHi0yskx7WCmbXLkH8p/c3x43q/bmQg7uIGLmv/TWJcsgYRxJ6yYaK01oa2oYQT9dwbKuml+9WinHCnEtzEDSVXvrlT8SRwnvexFnLW5IuP3B2IyLQn696579FeCwVZKeSZV7hV3dRWmuHx4Fuu9vPEbB/ag8LTyGl9DHMwGD3xKztFQ+kk3Qrp4GddpBcaS6rbq5LMcrP+fofr6/ehx9g+ZJkb94Uv6pg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3fjBCTtaX9h1m17Z6i4elhWX9FiHKZntGLuERCTFa2s=;
 b=PURmgLn1sDwmck/1/VMSDYYAye95Oqbu0/i1bp2gYs69QFyAaqG0ZPmRAyyENBYsiEhyr8uM8/zUpCyzLoEwCF6wJsVKMhE67xOWwIOB92CGa5971bjuv+HqTN+5M0Hrsq2qm9/KPrnDxH7BbmMMMcNOFgKoUwW+huBvj4qnB30qahIOMix91dSEUb/xQnyEN85C1gNP29A5SMQ5EVWq7ydEkAwr+h7yYoKWRn6n+Svlc/7R6WAuww9NvSGNViJFL00QTRHVAV5T0+9zYdtRQO67Aynu0GStVx2mF+4kNtKlCUPQNuDx4VjNtctHWBSSMDPRwN8w1uR0XD1BsuR5UQ==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by CYYPR12MB8990.namprd12.prod.outlook.com (2603:10b6:930:ba::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 13 Dec
 2026 23:16:56 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 23:16:56 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: linux@roeck-us.net
Cc: chernyakin.victor.j@outlook.com,
	linux-hwmon@vger.kernel.org,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v8] hwmon: Add Razer PWM PC Fan Controller driver
Date: Sun, 13 Dec 2026 17:16:48 -0600
Message-ID:
 <SN1PR12MB25287B5476DFE5CC839A4983A5512@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <efd8e41c-634a-409a-92e9-4a70e2f1f23e@roeck-us.net>
References: <efd8e41c-634a-409a-92e9-4a70e2f1f23e@roeck-us.net>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0P221CA0038.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:610:11d::24) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261213231648.491905-1-chernyakin.victor.j@outlook.com>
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
X-MS-TrafficTypeDiagnostic: SN1PR12MB2528:EE_|CYYPR12MB8990:EE_
X-MS-Office365-Filtering-Correlation-Id: a044d3c7-5b46-467e-ab36-08df596f2e18
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|8060799015|19110799012|25010399006|51005399006|4140399003|260925184616899003|15080799012|24021099003|5072599009|23021999003|41001999006|24121999003|22091999003|1602099012|40105399003|10035399007|26121999007|440099028|3412199025|4302099013|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?HArh7lX92GXDo4WwEF2weV0MkDV2UgTLya8O8tJRqvH+ip5DaidzE3YmWK//?=
 =?us-ascii?Q?eZe437ouFCkDIgqLxAhNC2uHo9n007XrR/OIB389pGFcmYJZCceBdmp3hNur?=
 =?us-ascii?Q?qXxFRQubuO1oalNfxlWDd9mDqKtXOA6s2coeEBtmJ3sYQ3LxoscCcuo6Q2fu?=
 =?us-ascii?Q?MwHqmRVkzWIoNjdKSCm7YA3R7Jp6Mqmopxq3QGICOYYx4ebFoox3c3BbKbv3?=
 =?us-ascii?Q?1lJcZE8723sQ4TUu2yqPoC9avaP5MvuYApnu74xSjV7PyjfNsBp4tTEr6zHU?=
 =?us-ascii?Q?Qvwn1v9O0jieB6/q8B6s3V6ccFlgJOIgSPWf7k5GO7VqkSrqBGpY/NSkDB48?=
 =?us-ascii?Q?826pAdiLKvLmmlGijvSyRGe3+L4C2KbkI/47DbTLFNSK8/rFXkXZYPToENlp?=
 =?us-ascii?Q?vc8fczB4+L83U+hPzsK7xMaxJ+audjPjHD2hnGz6g/YrQpJFLcK/vExlOq4I?=
 =?us-ascii?Q?F1Fv4/nLRbDfw7ltVLqUsIIzAr7GkZi3yQk5fENKhN0Sz27oPcoglyfyDQEZ?=
 =?us-ascii?Q?9zx1L9LrCVBNKYJkJ7jhxcHTnKBgJZnxjuH/ldfsYuzNLX0vn01OECzTB8jR?=
 =?us-ascii?Q?9iHTeI8ishlY9GUH3uXwTz0Er5NEWaemGHIyiNwsreGXAX9fEQAuvBdI7qQ1?=
 =?us-ascii?Q?7JINUUNb0G67Ue9J5go8IY2mJQHed4ugCrDi+H5XrBU20GqM+wCLUjbvDRdu?=
 =?us-ascii?Q?6enmplVkOLCgK/wuJsqQXq4HTkmuONeW3l9ln3ZHHEkytt+f9+JDN7OkvR8q?=
 =?us-ascii?Q?/UW4zCciek/pGAi5P1wrPqmwj6ZLuLH7Pw+5tSAtyO37gOeUImQi7mD3bN2E?=
 =?us-ascii?Q?yx9bYBmVuOXdIaAiU+CEj084r0qRWeY/jLh8LgWVnTTm0JcyXn8MtLB5DYrU?=
 =?us-ascii?Q?CqJRCGq+gAH0b79W/VCaXzcXRiCaICKdcuCcSZFfsP08ac48mLJnPiI7gWUF?=
 =?us-ascii?Q?1XXk2ppyyFUUv1caYNx4/X+AnrjxRq8dCZBb4E4sC1tQryKlFy2jga2Wv7V9?=
 =?us-ascii?Q?XhtuyQH963r64uLEQnMtLL1lm8j7NIH9yWnQIfDPDaGsYYDhVTEzo9z0Ugxv?=
 =?us-ascii?Q?JnFqsROUAuatN0KnlqKt12v7hlkny+q92L8WAxAXkLFLFGZ5K2JxOSw73s9S?=
 =?us-ascii?Q?FGL98h5RtCpxNYbytl4tWRB2M2aC/pUVXQ=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?49+jQqoUKnbGIKcrfXvuyI9bL7s+AEj2Q+xPJ5VK6zeac1pS6LQu5fkV2e3H?=
 =?us-ascii?Q?O4KDLJ9diKfN3iECSMyWJejVtiEOXkd56pJSDPzfxXHQEjCFvC0NJKb1ZFKK?=
 =?us-ascii?Q?A35cpU/qpCeWtStaGD7vnbYOaeGe+jnHwnPMmEDALL6+/Mj5L5MUPcoZr2rO?=
 =?us-ascii?Q?Vt6rlCVHjTikN3DuY4Et50UAxdj9krBaFBhKjjRI8iL1a3x4Ch8ah8aLSylU?=
 =?us-ascii?Q?MZaXH8CxbEvLnMiVPWjqX+CHu8kwCv1ZzKnRiq8CbNrWdUiFz3VpOf/QMp20?=
 =?us-ascii?Q?LU64AHFtGR65nTdajcv6WgSghCy+QJNw1cTAB8xCzUlHOOhyzEEk5jXHR0uC?=
 =?us-ascii?Q?3THxDqhApRlzxz4DJZVXvQIwKoffRR7yUh4z7xQRr2oCG26YjVTUPiVC27NV?=
 =?us-ascii?Q?4XnNgaSuliLNI21ml9jhPVU0WaXD4a6fwb2nxgbiODgdsYCkKUIW7XmVXhFr?=
 =?us-ascii?Q?AohBesDWkhoK5uFCw5cqPb/r34k4+ALLdnBptUFRxiQG9XTc1ED4+QYxADMd?=
 =?us-ascii?Q?1d1xERGhNR6Wd5Kc9ZWXVu4sn1AbYnCBiz2qXc3gXLWAj6qrAINcL3Ix/6lp?=
 =?us-ascii?Q?ZHJntQhrPT9UUwVERREejRHbvuRemq2oDh9/OuP8zs30G6YPnglWzNNWSkIl?=
 =?us-ascii?Q?AiArxaC1WP4vs5LR58N58i+cL2wUcXyH7xx07atGOnmRdhZXvs43ziDLBtXU?=
 =?us-ascii?Q?iO4llZDqLjvmi186kEaxbrxJPeDULD0mripb3gtdVHs8vK3sWB86AXGGL/9x?=
 =?us-ascii?Q?fK3bKPPfauvSn2W7HvtP+MvgIjqRz2lbJb9JLb1Y8w9C4+ruucPQuIUDFoLZ?=
 =?us-ascii?Q?4tcV9NUuUFJdA9BF69mt5zGbB+UeVgFAViINnE+ukwG1/xblqSgdUw7QgBVl?=
 =?us-ascii?Q?xUX4Hv9Y5WCRqi/L/M6FI3I+5TpmLdZlqhewJDlUdx0r45AVpMUu7EzVcqA8?=
 =?us-ascii?Q?DjFf2rL5CpKt5qE9/RBhRHMdi8wtiy9zb2HUhlidSxXcSs6zfib9jSsPY1Eq?=
 =?us-ascii?Q?XRdJrqbkiYPBkmUyEPZ8uCxu5jvJRpdA6iFOEIVLxrcOLABU+ycEgMg/CFpb?=
 =?us-ascii?Q?FExbI8idBxOjJArgD5ik0tcxW0GnOV0Iq/Qkcr1VJavAv5v+njHxHk9zSDGu?=
 =?us-ascii?Q?vxs1BhvWSBBaFTvGlbgKTd5r0nIxfr9kUV5U3ZyDoW3GiA+CE0RUyHJ+SVi4?=
 =?us-ascii?Q?7WI+ASO8Ce7dZxFSr821Z5jDKAh/roe7shPKcnbt57ELsfKMiZ7ujiOwEoRi?=
 =?us-ascii?Q?HxNwv25AJRpHgRe3UzED7mx316USc8g/cIJgM5814XWPZcBJTeSu7A96R/NR?=
 =?us-ascii?Q?bg79HggXs8v2LFoL2PGAZJe9KoFLLMPkNwQfy+p4DWFQWVV4E4paUuS32RDP?=
 =?us-ascii?Q?FQb0SRlGJERS0JXpsZGS4PukJoiY8MKTD24cEjj8+cchQw6F3Q=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a044d3c7-5b46-467e-ab36-08df596f2e18
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 23:16:56.2778
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB8990

> > > > > Because hwmon_lock() takes no reference on d->hwmon_dev,
> > > > > hwmon_device_unregister() frees the hwmon_device while hwdev->lock is still
> > > > > held, and devres_release_group() frees d while __razer_pwm_resume() is still
> > > > > using it and issuing HID requests after hid_hw_stop().
> > > > 
> > > > This is a repeat of a problem reported on v5, see my response there [1].
> > > > I don't think this is something a driver should be responsible for handling.
> > > > 
> > > > [1] https://lore.kernel.org/linux-hwmon/SN1PR12MB25288BFD12739FAAAB874D24A5512@SN1PR12MB2528.namprd12.prod.outlook.com/
> > > 
> > > Possibly, but it is what it is. Gemini suggests that we'll need another
> > > lock to protect against the problem. Here is what it said:
> > 
> > I want to elaborate my argument a bit:
> > 
> > Even if we can, at great pain, handle this problem on the driver side,
> > I don't think we should. If we genuinely care about it, we should fix it
> > on the HID side, once and for all, for all the existing drivers and all
> > the future ones.
> > 
> > In hwmon alone, it seems to be a problem with corsair-psu.c,
> > arctic_fan_controller.c, nzxt-kraken3.c, and nzxt-smart2.c. I also see
> > several drivers under hid/ with it. Even if we handle it in *this* driver,
> > what about all of those existing ones? Surely we don't want to go and add
> > this complicated "static mutex + hid_drvdata" dance to all of them?
> > If everyone is using the interface wrong, it's a problem with the interface,
> > not with the users.
> > 
> > It may feel like we're knowingly merging buggy code, but I think that's the
> > wrong way to think about it. The bug is in the HID core, it's already there.
> > We're not adding any problems.
> > 
> > I'm open to changing my mind about any of this, but that's my current stance.
> > 
> 
> While Gemini agrees with you (see below; this was with the razer fix
> applied, so it counts that as fixed), I have no control over the hid
> subsystem. At the same time, I don't want to introduce additional problems
> into hwmon subsystem drivers if it can be avoided. If handling the problem
> locally works, we should address it locally. The problem may or may not be
> fixed at some point in the future in the HID subsystem. However, who knows
> if the maintainers would even agree that there is a subsystem problem in
> the first place.
> 
> Some background: I experienced and tried to fix a similar situation in
> another subsystem many years ago. The maintainers did not agree how to
> solve the problem, so it went unresolved for a long time until someone
> else in my company picked it up and spent several years (!) to modify the
> necessary patches to the point where the maintainers accepted it.
> I really don't want to repeat that situation.
> 
> Anyway, in general I do not accept "other drivers have the same problem,
> so it should be ok in this driver as well", or "This problem should be fixed
> in this other subsystem" as reason to introducing new bugs in my scope of
> responsibility if it can be avoided.
> 
> I see two options: Either modify the driver to follow the implementation
> of unaffected drivers (if that is possible), or implement the fix as
> suggested.

Alright, I'll go with the driver-side static mutex for now. I don't want
to block the patch over it. I suppose if I feel strongly about it, I
should just go and try to get the fix into HID, then come back and pretty
up the driver. Sent as v9.


