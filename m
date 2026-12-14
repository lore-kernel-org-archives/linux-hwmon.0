Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797211427;
	b=B2b+zuCGdnpS7dOmhOzybQ4KmX6h1dDlaw3gft7QHXnzY5A+uKhJV26PxojAD6GFmikZ
	 rQ74JZt/3Naf2R9UmIJ9mztHB7TuzPJuAJIAz7J3/kUo83cy5uX5sue7RLtKNSiQIck3T
	 9HHOWPxDjF//Uf/d4GSyxCWIVn5XBfT9n+xfioGocBDvtt8HBjoxCwZMiPIjyEasy1Sp4
	 qp7QSBlb+l50T75dIYnGlScpoNhixfOpkOareZC37NDHcmkrKU6OzKi3pYl//zZiFOrvL
	 aE1xpSP+pPdXlrYe5nkPxXtXG7K9qQYpLhiALN0QYotV+6WishHQ84virjwk0V8oajQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211427;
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
	bh=NczXOaAeoPczdAAM8cN59q8nVgYEb2GJe5rYUG89eaM=;
	b=vRV/lTsHJGC4l2qE5xTpcgy89NjS1Cj0F9tKm9AHnGk3BiYC7ZxIlSZNzKIL1tKnypn5
	 yuyuNYBt55wfntVx0xFPsUGmROrs0kXHksupIUnlvAQCqIob95kJFNLqJhHzPa5sl620p
	 bIxhVoNdQ4TZD03f4QX8SLi3dN+NZa0vslHp2TZozu5dqUh5bE4TnsT2ROCgkri10tatT
	 Ay3ldTl4W8Rezv1s578gkjlQlofkNqFlUhH5zPTLZH+F7jxazgYA5DnmUxwPzw3bvstQk
	 5I6N0Su2ShpPTja0g9yg0xNKsyXFfCGM0HLeO/f9FpBAKjWpKbkiJQjfo79ILuTg25Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=pzN6wAsL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.12
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazolkn19012012.outbound.protection.outlook.com [52.103.14.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 962A7606A327
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 01:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 962A7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=pzN6wAsL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e5y3J2YYbC/9hbyLmoN5oYmf4nkCnMbDj8CnATJv3RIvTYZ0qnZyUNk+bxMbPZB1w6GOADB8MvUVmkwty0unh4mrG00NKMV2hbMoEkD0FD4kpzgudVMwMewpLxU6PnZP4McSgG2ix09AI3KqDPH/ihTD6CHE2Hjp3g0aYEIFCeGVS24biMMnqC5BDu+9njM35gWDI6gNy88k41fhDMvkv4Kq/NV3QA32tmyvhBo0SnBDP8/GvX7BJeqd7L6tjek1TEmG6xQIehNgabgmKDVvWegnCTjhs8Oy2AZc2zxKxcBoarRmDSibIyK2/3Q44eoBvw+YbyF3Nxp8tPrc4UIZtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NczXOaAeoPczdAAM8cN59q8nVgYEb2GJe5rYUG89eaM=;
 b=PiHLQ432hGy58LCwbFT0mYeMUPX4dhxanamv1viJ1YADaLRN1szJErXvJRNnLy+/3a/OjfWsFTPQZtHp6OjlIKGFehHs9PJkyy+gL8qBjYAN8XUKem43JglDdkAe8apvp4FHE+IJ46aKD4xvKiJVfuodq+UO1+zMuag7LAR8FUwhJvJqnKlT/F7MofWuxgnCwpzXZazoGr0lEbUzhoUCmeLu+hjaItYonX/aRoI9HJFE/Juc5BGyNN/HdzJyhx4HQ9N7E0E/ydrgrcxhYyFOYncvR30jiW/E72DeazhtuLSp9m/7xi9lghjYHgqAVI6OfAvDfIvVucLK35k0B8CIiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NczXOaAeoPczdAAM8cN59q8nVgYEb2GJe5rYUG89eaM=;
 b=pzN6wAsLQLweV4DB2oVO8VVGvT88QwCiHMuE8+R9Oa+H+sjheXKGmNeMPQDdPRXBQBOP+LAJpZT8eNHXqZYshY2pwx5vHUM7amLGg7LhgW1Ia67jcXafoDMg7BrahB/H8SbYLXdFSYR2KKSIsb5LHFWqMCte1Ygky5ER6ADzfObCO6i0n4AHdfHqGWACTaCQIpuWyWoXwT+GiNrKyvyAN2U35T3n/a4Tm2B49nrcwsGJRyWCZs9EzCYz1ZodNlx1wXV8zvW/YwpckEMG3BgacrUamP2Cmopft/Crj+Nd7iKpR6beCiWMqxt0ZYYLVDMqmkyM081nDZsuM0xi6La8CQ==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by PH0PR12MB8799.namprd12.prod.outlook.com (2603:10b6:510:28e::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 01:23:43 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 01:23:43 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: sashiko-bot@kernel.org
Cc: chernyakin.victor.j@outlook.com,
	linux-hwmon@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	linux@roeck-us.net
Subject: Re: [PATCH 0/7] hwmon: use pm_ptr(), pm_sleep_ptr(), and DEFINE_SIMPLE_DEV_PM_OPS
Date: Sun, 13 Dec 2026 19:23:35 -0600
Message-ID:
 <SN1PR12MB25288EA6D0BFE454BDACB4D0A5502@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-267551@kernel.org>
References: <sashiko-outbox-267551@kernel.org>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH5P222CA0019.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:610:1ee::20) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261214012335.516445-1-chernyakin.victor.j@outlook.com>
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
X-MS-TrafficTypeDiagnostic: SN1PR12MB2528:EE_|PH0PR12MB8799:EE_
X-MS-Office365-Filtering-Correlation-Id: bac4f7b4-ad76-4d27-015b-08df5980e45a
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|24021099003|25010399006|51005399006|4140399003|19110799012|2604032031799003|8060799015|260925184616899003|24121999003|5072599009|22091999003|23021999003|15080799012|40105399003|26121999007|440099028|3412199025|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?40bxplRAHnd5x6HTaSaJYSuP8qJDVXo9UJoH1bnU4z3p3YiR3Py75DqLQoUv?=
 =?us-ascii?Q?8w7lFOsnKnb5ptnY5go8b0CoXD5Q+OMqV0na47ynFGxgKlj+7KWNG8dEmSx8?=
 =?us-ascii?Q?syc3gI1bHTV1LBAKGHJmXLQyqJBvRBY4G+W1KgVQ6ZnmGwg1I2CEatZNTnI0?=
 =?us-ascii?Q?pj/9OU26oCaaEBDhrtrwZ6txdlky/SLpEdgC+F8MOOH0epwdtrSXUuSWk3z0?=
 =?us-ascii?Q?0uaBvbx7/g+eYxJfN/3sC+3IHO3wR3kwpdLkY/AYtsDNocilUzZTahVySvwU?=
 =?us-ascii?Q?JT/5KSHp9do/8zaKScPeNLzm1vsoCGGbAAH2/8OgZB/JyVHYhrgqVUL5qozk?=
 =?us-ascii?Q?L3IoioF7B2XWGxaGsPDoHhv+NL3Zr2uGy0RaYZgTuUucj8wOd40dXYd+WJ34?=
 =?us-ascii?Q?pwIB3wDtA1SqxvIRZi/XSVWvcItJWmxTIEZiL6/WDsDdQeMpRW0UuSVVpjoH?=
 =?us-ascii?Q?yxAB2OcN24yXNyE5NrRBg3tfaG0jt8UWq8FXD324wwsQ7mDjtigzc0TthFTH?=
 =?us-ascii?Q?CSXXyI+GE9tjKA5dMWGdGEi62WGbPo++fT282SV66a+blwlIBxKw5tjh+bU3?=
 =?us-ascii?Q?IdkaM2CDGvHHidWGX8WYv0HWBdJeTm2Ar6Am752kz7qaCDeUgeDcBFiF71MZ?=
 =?us-ascii?Q?GeEbGwUyRsqBUkKkIISjtEAjcLeKSIswr/FIJ3AzMkA9WyMDB2Q92pp32G0R?=
 =?us-ascii?Q?bX6yvOwVpaBRzc+2M0X5KIF4wigFlvrx4kjDqSYrCi8k9AGIfAmK2mU/Wyi/?=
 =?us-ascii?Q?ZPeLooAfK1S+5LTFjNsJdkHPvuHcV0r2sB+RHLYiTb+SEuIRs5dkB3ossCBO?=
 =?us-ascii?Q?Q/DRiCCkqMgSE3cG4W6+0xGLkT28hvx1RCKSo6LvhNE7q7ZsFom9rZe6daz/?=
 =?us-ascii?Q?b/D5AdYMMCXnF2l7AaeaKK6OIsz1/1vA7CPxLUIyIwBr2DGkdpSYHXuz86UK?=
 =?us-ascii?Q?9l7Y3KnE2ETbvYWzCnVbvqQ9L1iSiPU0qIHHXselnloa1XhxsdQp53P+rRpa?=
 =?us-ascii?Q?rkSDMJume0Ee7BomOpYrCv7cRG4uaw4lILzMxBHGi5ahHIdG0Vd82pUpIoXt?=
 =?us-ascii?Q?T/OtXt1ZzDrN5vc512G/2ivUjxE5Tlt59evbHJHiq9SaeGhQAzI=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?qgyAOcvRNSrB0icheVWVK2K3Y0aStVextgRzc9w+xpunVmBUzGIKL4k67t94?=
 =?us-ascii?Q?E4jd+y/oy5/UkvTb6eZXsm7zE/r/OqwkbQ+12n7cyZZKtV0AImb+klGGq4g+?=
 =?us-ascii?Q?UITVUEUz+rydXOWGMcnYlfjVVWDC8ChYJ499/6wVhAUrHhWMANJnmudbuqW0?=
 =?us-ascii?Q?D3NusqZ8Frg2exdtGbHKneJPNHjvrG7BnV11b/I8StYwKqH2bFIMCzTanX3A?=
 =?us-ascii?Q?xffterngts/m3iFdpLukbSBJVUCtuaSOSW59CoRL/ca7xL9s4jp3xXzmib5f?=
 =?us-ascii?Q?f9QrMzCuYt6p/SExK2gCoGSFrWWom24/OIx/lzJP4UOPMW267T/0B0wbJwJy?=
 =?us-ascii?Q?2TNqs/OOc4VtAw7SKON2ccDXCMkBlx1pn07OcfPj18NR9/YcaatwlDqhjB1W?=
 =?us-ascii?Q?JIq5TOxP9i0Q6Y5pF+0CeQJ3emCEzDO9B4eAkGSU4Hm6bkdNPRYyJ85OXJ4M?=
 =?us-ascii?Q?fM6s0t9+3RZK0VKnoZnIApWL6KZc28ILnOWXs2XlWQDla4Wp+uOgGUZHzFsZ?=
 =?us-ascii?Q?W9AzZVks0yXNZrH0ulK+Tq70cGaGq+ckD0Q9UBKnqsMYVVF9eXvY8QEO3zX2?=
 =?us-ascii?Q?tZwO1TUVWRG3K6F91OwAPdVIxH5diJ1dr5WLQ5MAKQfMceUX/mrJzRlj8Rif?=
 =?us-ascii?Q?rOKsBbv9EkpjNPTaJJ+4n3rjKCfcK+P4pPJG9Xd79ayRsvFGnAf1IJ+LpeXI?=
 =?us-ascii?Q?LIp7Qk4LGyhIrX7eRPvjuLk0M+HRkGx5ExIcQfGfv3Z+IG4orIu/ZHVnCqqg?=
 =?us-ascii?Q?cbQkK5Jcn//KbOQj+YhgWTMfkGobr+ZjEPrbSMMRztJ5z/S+MYDZ75FLdhHw?=
 =?us-ascii?Q?fJjI/BaBFBw3XR6OrH+uiRhaZhKDROpvl74y0bgOd6vIwsy0AT07D3vFOVTq?=
 =?us-ascii?Q?EtAE9r6F6VNa27EgLJbgjrr6jy3YBql970y+qGJ5vEFQqniK0K3JnmlEWdfw?=
 =?us-ascii?Q?NjJqAO8xT6yNxxIIGfJB94OUiGoWz4GzhXt++4U6znMm5QAd2AmapXgy2KC/?=
 =?us-ascii?Q?HIe4xPD8lSKWi08dEcyDBU41N6Wv6qt/n1nqda4FkdtnrnTOH1vZXWkT7JJc?=
 =?us-ascii?Q?KNmFKlXa1iCOqsDvxmnieQiTwvg1gtwByf+xbKFYj/rpo7Q+NDtjK8mCFX7A?=
 =?us-ascii?Q?bYvhy97qDHRuYiGaVdfqohBWbNU/86hkA23O9lM0pcWpO1wQ7HOKBjue/jes?=
 =?us-ascii?Q?PAbpMYcRqaRfVarEdzPElAxFjfcDtg009tgJn4kZJWpjFXcArlNMyixmrGWO?=
 =?us-ascii?Q?7/RXgub43MkfEvibj3OOeJeizR33fIKbQmcWzhG7shIfeq1qX4ujI30dJeuc?=
 =?us-ascii?Q?eCSdWxtUd6GiObgUchuSULmHBUjMMcc9bbSoEP6ExP/iKlPo+CT79+xqYzDj?=
 =?us-ascii?Q?Chp4AEEsKh6bLm5MBeSojX2oGsUJ+TVM3fZ23tq6mvQgl9HgKg=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bac4f7b4-ad76-4d27-015b-08df5980e45a
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:23:43.5209
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8799

> Sashiko has finished reviewing this 7-patch series:
> 
> - Patches 1, 3-5, and 7: no issues found.
> - Patch 2 ("hwmon: jc42: use pm_sleep_ptr() and DEFINE_SIMPLE_DE..."): 1
>   potential issue (1 Low)
> - Patch 6 ("hwmon: w83627hf: use pm_sleep_ptr() and DEFINE_SIMPL..."): 1
>   potential issue (1 Low)
> 
> 
> [Severity: Low]
> Should the commit message mention that DEFINE_SIMPLE_DEV_PM_OPS() also
> enables the hibernation callbacks?
> 
> Previously jc42_dev_pm_ops only set .suspend and .resume, leaving
> hibernation as a no-op.  DEFINE_SIMPLE_DEV_PM_OPS() also wires .freeze,
> .poweroff, .thaw, and .restore, so hibernation will now shut down the
> sensor and run regcache_sync() on thaw and restore.
> 
> [Severity: Low]
> Is enabling the hibernation callbacks here intentional?
> 
> Before this patch, w83627hf_dev_pm_ops only set .suspend and .resume
> under CONFIG_PM.  DEFINE_SIMPLE_DEV_PM_OPS() also populates .freeze,
> .thaw, .poweroff, and .restore, and pm_sleep_ptr() changes the gating
> from CONFIG_PM to CONFIG_PM_SLEEP.
> 
> The commit message presents this strictly as an #ifdef cleanup for
> CONFIG_PM=n.  If wiring up hibernation support is intended, the commit
> message should mention it; otherwise only .suspend and .resume should
> remain populated.

I mentioned that using DEFINE_SIMPLE_DEV_PM_OPS is a functional change
in the cover letter, but yeah, I suppose I should've put it in the
individual commit descriptions too. Does this warrant a resend?

