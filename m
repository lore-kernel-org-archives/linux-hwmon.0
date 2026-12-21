Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.11.74
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797858245;
	b=ciclZn7ravD6lJiaczEWHTabu9gGn6xO4e+w/NBABoV6JuCY/XyGGPnR63zFc5xGkjTM
	 y6vZd3S7ME+B7eAlB55BpN4fMeDvZKbOd8y4wzSKuHIUoUGE5EqS/kaWITSdFm59bGayt
	 CKKcJxxGOzpzFIVA3uayg6fZw5N3Zo5BT6fjzP4PMtbt9bVwCWBJh9Q4Ccg2iHBYiUs+M
	 1LKGMOfFacDzaHy+eJOhZQLhcJUbJEZAFLZYvIj/iEfLnUNwDak7CLCJzhT7zGJgKXLvW
	 ZxkiqgaVNjh2aGzF5QkTnxr51n+yP2t4HvYcEY1CkbvJDjoYyevXvswaOSR53dv+TVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858245;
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
	bh=MLABIc0ZW5b0uNjovKtYD8fk+K3Al4EwTaE9BFGxRrA=;
	b=Xq/nB/RnIzUrRaLTktB+bm54qUq4mzFENt1xZwax4jqJzuz4zDB0ECuzgHOrJAtmuNeO
	 VzOQ6NiSVmqPasb0hcLK2kXtu+YMxqHgXIYcq272q+F72ZImtpo4PjukXqos1/woD3F4J
	 Qw/CIWww9ak0Z2Vfpr65klrGuVNtswVii6oES+BHMSoXq0eHPJFCBD4egz9dIgvhqFd6B
	 Y/MVaAJvpLpIW30Cc4ufQPyDrUgMOWJTqCkpKK5kxCILDLQE8kY6/VTbYSP22wL7SwKnv
	 x6axFciVYE9pPyi5mVmG+5RDrvvDrTd6AE87Q+UXLLKrylifCYCRT8QkVN94Fx4Rj2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=uN84HGa8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.11.74
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazolkn19012074.outbound.protection.outlook.com [52.103.11.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B07606A33D;
	Mon, 21 Dec 2026 13:04:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64B07606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=uN84HGa8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D9ZKnxRttLyvAlQjGkGSEcEBQrg9kTeqU8Irw3re247GpWFBn5hbYpxFUxoOFfRgnS6eA8Mum+mTsHrvInPJw8X0mUaVlStBOGNyTKDohroPy/qlW+Qcu66BO3+Me5hb7a998zp3SSpTUoboEfN//wpnXYeilUYqAGrSGfigCvQ3ZlD1yIjhz4B1F+KK5cEaUEkaPacK4a6U6UcwgYqNmJhQI57TufJv3D+WaMky4+uta80Y88UBq1akLb1izwHtwIRH/slK6YspGUGMtxHj+t8Ofti1zp26KXLunobHvlDsX8zoTf6zLbZ4nOmwMNbh5rstk0GPNMb0hkBfb0+fRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MLABIc0ZW5b0uNjovKtYD8fk+K3Al4EwTaE9BFGxRrA=;
 b=RMn553kzKr3fcdX4gxniyO5+ab/Cy3wXwiwwIb5R/eAc9OYBhO7p9Jub95BWf7TMEZOTWQgm87PYFCgpGLAzZvOkZLCNhyEd4HhYrX4a0z4ujUnCqoSmWs8p7N2GUIN/uDa2/SXDCLZUz+Rz6f+5Dpj/xuFVYyTOGWMiqAkD8eRgfT26JstAOSYyJjjjumI9SX+it+XnrRgBs+vE1qUycLDkmNGnoCDV5mK2cwgvMclzLg1ueMlR+5L3/6uV/96aaGssYfvB0XazScFrAiM/m97zcssBagQTQZINRjargtxIiUOraK0Sl5fJny59DreZROuSnY6Sq4MTtltAPXtSgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MLABIc0ZW5b0uNjovKtYD8fk+K3Al4EwTaE9BFGxRrA=;
 b=uN84HGa8lbC0B9FykN9aEXc9FuEtBHIdB1WJ1YmuST5RXYZl5EHrr/hdLar7h+nME+Wz4wWNXgoQjq1a24p31pEi6QMF/PB7RKJQxqpF/5aGEaVRercx+jPRFIontA/R6+QgUt/UhGo4vxp3Iac5n6P8uLR4Xevp8321dPW1RD7RPPqyOK3b2UIp9qW0IlBgpiItmBiwDjLT0tqRzqtb+oEq4HTr0agdqfFJfsFMO6U94IuFh9z23aEHWLgcrDjyQz36KERpdo6hGNi4DVT8M0jR6CGFO35wUBN8vNgbBYa20SvknPr75541i4ObkGP+zlc+GjcwbTFjxEpcdaLHLQ==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by SA6PR12MB999200.namprd12.prod.outlook.com (2603:10b6:806:450::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Mon, 21 Dec
 2026 13:04:03 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 13:04:02 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>
Subject: [PATCH 2/2] hwmon: remove __maybe_unused from OF match tables
Date: Mon, 21 Dec 2026 07:03:48 -0600
Message-ID:
 <SN1PR12MB252844D6621F1AA11CD63CBFA5592@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <SN1PR12MB25281AFFF52F34DFB602BC02A5592@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB25281AFFF52F34DFB602BC02A5592@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0P221CA0029.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:610:11d::7) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261221130350.193029-3-chernyakin.victor.j@outlook.com>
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
X-MS-TrafficTypeDiagnostic: SN1PR12MB2528:EE_|SA6PR12MB999200:EE_
X-MS-Office365-Filtering-Correlation-Id: 53b78b18-b157-445d-87ca-08df5f62e2d4
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|41001999006|260925184616899003|24021099003|24121999003|15080799012|22091999003|23021999003|5072599009|25010399006|19110799012|8060799015|8022599003|26121999007|440099028|3412199025|3071699003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?tVF6oGWB7c4ZBkYUpRuIpGB5v4dP7HU/MyLtQlx6Ne561P56QYgvAzlXskHx?=
 =?us-ascii?Q?R4VNzVe/F94HA5PnQQ1NWu3jMETuFBucYBxLAtWObeoTATaG0IwUBHgBTYxZ?=
 =?us-ascii?Q?GDOtZtdKF6MYo4UkN2fIN7yevO4DeiuZawPRN3Tl6gYpUKShhnvpYjfpZlWX?=
 =?us-ascii?Q?ZeBBFfalEHhkZupMBFZg6Zf9/Zw5oUh7JRiDkoLtWVmkJHZPM0J+2NcWuB6U?=
 =?us-ascii?Q?OxeCoIw5Zmccul8f+mNaIfnFIbwVxKJQ0UwTOjGKnnWqRwPVYvX6qD0w2m1/?=
 =?us-ascii?Q?1qc/zg4yj3H60pp/v1vNiXfslBhOnNbsKtVJ8WSjeRNzbKNGESFjqIjjGPI1?=
 =?us-ascii?Q?r+Qtqwu+mjDrczZX7CMITXUG6FAElYlTWx1ceWVxq3ZpCboUHdcvwh5Q01sd?=
 =?us-ascii?Q?cjrhCLDiEghzWfWgkqyXAbZ/gV2lT5SaE5JyJrTysaQICQNJeCrW8kHpd2ge?=
 =?us-ascii?Q?FXDG6C0BUhzS5PHEOc4WzgjXsfDz2s6X/P3FdO2EijuCkqrrFO50QfnOPP7j?=
 =?us-ascii?Q?ZBMiBdYINd4BbKgk2zek8SGI9TsDMdsTkDAXjH5RBCK3Y0NjFHN5CBsyawwJ?=
 =?us-ascii?Q?gKNr8iZNt+jO6miJ6AkcMruHRR2SEmDNaQVQVeFyffHoju3n5Z7KMaobJS2Q?=
 =?us-ascii?Q?9xKT0XLlNAkX9HVV1L4jDWQAuA/KBpFw9vodhQgfcCUR8mveVDwYuS98JcGb?=
 =?us-ascii?Q?qT46Dhfox39UEIPXKf9O8qcLRXinYveEXLyZ9OSqbGqM3DsW1U85ecrPbA1j?=
 =?us-ascii?Q?DEL/Sre5nDWvJ+Cz8jkXOKAUErt4wdWpl8hedTecuiTNCSMYst6S44PEA+hM?=
 =?us-ascii?Q?LJmn51LpkpGpSHhPvVKp2CgtE9+K+yjoAD2+2HlFCKGA/stPIEmLWjET2jLf?=
 =?us-ascii?Q?5NXdswU0pWI+jSfJ78GR3aOBwC72o4DizHHIvGVmO59yhZ7uxoBED44vM5/N?=
 =?us-ascii?Q?0Su+pDEeRXhWZrXIac/LxvkZ6Miycs6MAOVjt+r0JSu0mTQyBOs5HIIvcn0j?=
 =?us-ascii?Q?DaTHJcYeCJEyGu8d/3uSgALswBoo7g3cp3ZZHPQ+si8eEC77fnRDFhDBdUDi?=
 =?us-ascii?Q?bn2bO6rW0H+7WKoIPMdc/TAhWpPjgg=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?bdxqpxLCI41AvjxYBmIIfLxrQLuNtQr++12d+7yTI9k6rgxgNuRpC4NU6a3o?=
 =?us-ascii?Q?f145BvwgfkbdklE93xeqST8sxGy9zxin1mFzG2n4jV1Qhn70bx4wNQYczdVj?=
 =?us-ascii?Q?RXUrpaEm+XcFWtyHVRbFd8qoVG0+ipuXuqmb5c9/QEPkKCWzxFGKSJ8wIn5n?=
 =?us-ascii?Q?hvR0VGQXzbVRkAW9T5uIkH2wlLDmVuL8AkC9cbK9eSyJobSpkSK8LFVm1YVL?=
 =?us-ascii?Q?XCUwPuFBmbaKwmrz9hqhKDeEqkakO7JBiXZsb9vRXGgRqEvwf60Tb+YBdJ/5?=
 =?us-ascii?Q?V4LcAz8i71ZrQ1u/mIdFj6+ZJ1iLaSD28+DBUjbjzbl71jhx92dGjn8YSBYt?=
 =?us-ascii?Q?07pEBNaf1F4Ki1UIT4oku3qeYOaS8MdmcpCMx+VZovy5yekqewKO4nnZyg3y?=
 =?us-ascii?Q?ivSRtjlO/TCl60fVvTsbu7R4q/FQCR3s9PxdhYxHRvjzNyaJoFw+krQVvQoV?=
 =?us-ascii?Q?5JcqDHIhvtd1AGgHHLDTZYzBqvCkqQhjL3jm8UuX9ReQjB2xphge4uO3qoEa?=
 =?us-ascii?Q?Bc6LdUTJVHEFRM1enLblhngxrV/GGcgQWogqXAgKJ3cQGu+5vCULia+j8g5V?=
 =?us-ascii?Q?85BB/dd3+vEzFy+r+j2hCR2I8b59Co8BwbXv8U6eDEzkrM90c+PEH3/C/pUp?=
 =?us-ascii?Q?Sw4T0PfsqYI7Xr1fOc6KMyZDlcnieeicwSnFCjwZfgXQiNg4uMnwmYjPOUL9?=
 =?us-ascii?Q?T9PuOztHQ+kmJFnntOcwwMMRLdfFEyylpbWpu7HOU8sMFnodZwVWoQI66+cX?=
 =?us-ascii?Q?khUA/XHW+8hI1SNDXB7W4JCmeUr/hFtgHvr+MmVqBgyW+EYIJ5M9+aGcz0dB?=
 =?us-ascii?Q?M72n5k6jVFfDL0ADlyiZ+mgQYSJCh08YzIvko6ANv2f+ot8P3wiYjyWxa6ha?=
 =?us-ascii?Q?yKBd63nYUoWxd+O+NTrrKRWiY8rhcglaclhyKy1r3gatL1kr813znMvYII5O?=
 =?us-ascii?Q?6p1QtCV/m7Ek1R2AkBL/ntBZu6wl3VYf0WMAPozipS1oDDFjYeLmSZZX3yun?=
 =?us-ascii?Q?XnucehGNOMIaeEjI7zToVewzyUBpLmA1zkZl1hSE/vcJRhq5179GENMSNzZn?=
 =?us-ascii?Q?EK+JObYjVP0Ith9I56FGdvjOkWLXleXk0AEHJ+y9oKuIA4knUKx+nCKW8dNS?=
 =?us-ascii?Q?liy0AQjGW+LGqbPA2mav+xz2pxi7MldlVNAlQAOh2D9uO7foQtCT4R2ibfZn?=
 =?us-ascii?Q?GXyMj9pj0OobGHbzN9vfjkGTDf4HgtJajlAwqLDzJyCXP8drC6pugnjSMnjB?=
 =?us-ascii?Q?LKBe6IbmLkI3Onno4ZWy4RDNDB3nKe0G3kXt/il/wsKPBiydcL8WMkWbeUYm?=
 =?us-ascii?Q?IbfbD88MXzvyhfFd90R2ANMzD3rS5R973eXPpco1d/tpKo5rW3oHteorWJWL?=
 =?us-ascii?Q?9veXcA5yANh3zN+UmxUDdOW1e4n+2TzKEO36hvviGtEykyOxHA=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 53b78b18-b157-445d-87ca-08df5f62e2d4
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 13:04:02.9302
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA6PR12MB999200

MODULE_DEVICE_TABLE used to expand to nothing when a driver
was built into the kernel, and of_match_ptr() expands to nothing
when CONFIG_OF=n, so if both those conditions were met, an OF match
table would be left with no references, causing a warning.

Since commit 5ab23c7923a1 ("modpost: Create modalias for builtin modules")
however, MODULE_DEVICE_TABLE always counts as a use, so
__maybe_unused is no longer necessary.

Signed-off-by: Victor Chernyakin <chernyakin.victor.j@outlook.com>
---
 drivers/hwmon/ad7414.c                  | 2 +-
 drivers/hwmon/adc128d818.c              | 2 +-
 drivers/hwmon/ads7828.c                 | 2 +-
 drivers/hwmon/amc6821.c                 | 2 +-
 drivers/hwmon/hih6130.c                 | 2 +-
 drivers/hwmon/ina209.c                  | 2 +-
 drivers/hwmon/ina238.c                  | 2 +-
 drivers/hwmon/ina2xx.c                  | 2 +-
 drivers/hwmon/isl28022.c                | 2 +-
 drivers/hwmon/lm63.c                    | 2 +-
 drivers/hwmon/lm85.c                    | 2 +-
 drivers/hwmon/lm95245.c                 | 2 +-
 drivers/hwmon/ltc2945.c                 | 2 +-
 drivers/hwmon/ltc4151.c                 | 2 +-
 drivers/hwmon/max31730.c                | 2 +-
 drivers/hwmon/max6621.c                 | 2 +-
 drivers/hwmon/max6650.c                 | 2 +-
 drivers/hwmon/max6697.c                 | 2 +-
 drivers/hwmon/mc34vr500.c               | 2 +-
 drivers/hwmon/nct6775-i2c.c             | 2 +-
 drivers/hwmon/pmbus/aps-379.c           | 2 +-
 drivers/hwmon/pmbus/bpa-rs600.c         | 2 +-
 drivers/hwmon/pmbus/delta-ahe50dc-fan.c | 2 +-
 drivers/hwmon/pmbus/dps920ab.c          | 2 +-
 drivers/hwmon/pmbus/ina233.c            | 2 +-
 drivers/hwmon/pmbus/ir36021.c           | 2 +-
 drivers/hwmon/pmbus/ir38064.c           | 2 +-
 drivers/hwmon/pmbus/lm25066.c           | 2 +-
 drivers/hwmon/pmbus/lt3074.c            | 2 +-
 drivers/hwmon/pmbus/lt7182s.c           | 2 +-
 drivers/hwmon/pmbus/mp2856.c            | 2 +-
 drivers/hwmon/pmbus/mp2888.c            | 2 +-
 drivers/hwmon/pmbus/mp2891.c            | 2 +-
 drivers/hwmon/pmbus/mp2925.c            | 2 +-
 drivers/hwmon/pmbus/mp29502.c           | 2 +-
 drivers/hwmon/pmbus/mp2985.c            | 2 +-
 drivers/hwmon/pmbus/mp2993.c            | 2 +-
 drivers/hwmon/pmbus/mp5023.c            | 2 +-
 drivers/hwmon/pmbus/mp9941.c            | 2 +-
 drivers/hwmon/pmbus/mp9945.c            | 2 +-
 drivers/hwmon/pmbus/mpq82d00.c          | 2 +-
 drivers/hwmon/pmbus/mpq8646.c           | 2 +-
 drivers/hwmon/pmbus/mpq8785.c           | 2 +-
 drivers/hwmon/pmbus/pm6764tr.c          | 2 +-
 drivers/hwmon/pmbus/stef48h28.c         | 2 +-
 drivers/hwmon/pmbus/tda38640.c          | 2 +-
 drivers/hwmon/pmbus/tps53679.c          | 2 +-
 drivers/hwmon/pmbus/tps546d24.c         | 2 +-
 drivers/hwmon/pmbus/ucd9000.c           | 2 +-
 drivers/hwmon/pmbus/ucd9200.c           | 2 +-
 drivers/hwmon/pmbus/xdpe12284.c         | 2 +-
 drivers/hwmon/pmbus/xdpe152c4.c         | 2 +-
 drivers/hwmon/pmbus/xdpe1a2g7b.c        | 2 +-
 drivers/hwmon/pt5161l.c                 | 2 +-
 drivers/hwmon/stts751.c                 | 2 +-
 drivers/hwmon/tmp103.c                  | 2 +-
 drivers/hwmon/tmp401.c                  | 2 +-
 drivers/hwmon/tmp421.c                  | 2 +-
 drivers/hwmon/tmp464.c                  | 2 +-
 drivers/hwmon/tps23861.c                | 2 +-
 drivers/hwmon/tsc1641.c                 | 2 +-
 drivers/hwmon/w83773g.c                 | 2 +-
 62 files changed, 62 insertions(+), 62 deletions(-)

diff --git a/drivers/hwmon/ad7414.c b/drivers/hwmon/ad7414.c
index c2df631ae93a..4bcdc0a85851 100644
--- a/drivers/hwmon/ad7414.c
+++ b/drivers/hwmon/ad7414.c
@@ -210,7 +210,7 @@ static const struct i2c_device_id ad7414_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, ad7414_id);
 
-static const struct of_device_id __maybe_unused ad7414_of_match[] = {
+static const struct of_device_id ad7414_of_match[] = {
 	{ .compatible = "ad,ad7414" },
 	{ },
 };
diff --git a/drivers/hwmon/adc128d818.c b/drivers/hwmon/adc128d818.c
index e45adc0b84d1..434251cf4dfe 100644
--- a/drivers/hwmon/adc128d818.c
+++ b/drivers/hwmon/adc128d818.c
@@ -485,7 +485,7 @@ static const struct i2c_device_id adc128_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, adc128_id);
 
-static const struct of_device_id __maybe_unused adc128_of_match[] = {
+static const struct of_device_id adc128_of_match[] = {
 	{ .compatible = "ti,adc128d818" },
 	{ },
 };
diff --git a/drivers/hwmon/ads7828.c b/drivers/hwmon/ads7828.c
index f8f2f621dfea..58142607513f 100644
--- a/drivers/hwmon/ads7828.c
+++ b/drivers/hwmon/ads7828.c
@@ -183,7 +183,7 @@ static const struct i2c_device_id ads7828_device_ids[] = {
 };
 MODULE_DEVICE_TABLE(i2c, ads7828_device_ids);
 
-static const struct of_device_id __maybe_unused ads7828_of_match[] = {
+static const struct of_device_id ads7828_of_match[] = {
 	{
 		.compatible = "ti,ads7828",
 		.data = (void *)ads7828
diff --git a/drivers/hwmon/amc6821.c b/drivers/hwmon/amc6821.c
index 5e6611d6e1bd..a92b91da2ec5 100644
--- a/drivers/hwmon/amc6821.c
+++ b/drivers/hwmon/amc6821.c
@@ -1089,7 +1089,7 @@ static const struct i2c_device_id amc6821_id[] = {
 
 MODULE_DEVICE_TABLE(i2c, amc6821_id);
 
-static const struct of_device_id __maybe_unused amc6821_of_match[] = {
+static const struct of_device_id amc6821_of_match[] = {
 	{
 		.compatible = "ti,amc6821",
 	},
diff --git a/drivers/hwmon/hih6130.c b/drivers/hwmon/hih6130.c
index 7984be1e706d..fb88f2189de7 100644
--- a/drivers/hwmon/hih6130.c
+++ b/drivers/hwmon/hih6130.c
@@ -238,7 +238,7 @@ static const struct i2c_device_id hih6130_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, hih6130_id);
 
-static const struct of_device_id __maybe_unused hih6130_of_match[] = {
+static const struct of_device_id hih6130_of_match[] = {
 	{ .compatible = "honeywell,hih6130", },
 	{ }
 };
diff --git a/drivers/hwmon/ina209.c b/drivers/hwmon/ina209.c
index 39aca2cdf27f..c767bf1250ea 100644
--- a/drivers/hwmon/ina209.c
+++ b/drivers/hwmon/ina209.c
@@ -574,7 +574,7 @@ static const struct i2c_device_id ina209_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, ina209_id);
 
-static const struct of_device_id __maybe_unused ina209_of_match[] = {
+static const struct of_device_id ina209_of_match[] = {
 	{ .compatible = "ti,ina209" },
 	{ },
 };
diff --git a/drivers/hwmon/ina238.c b/drivers/hwmon/ina238.c
index 3632bbca607e..c54704bcd578 100644
--- a/drivers/hwmon/ina238.c
+++ b/drivers/hwmon/ina238.c
@@ -1003,7 +1003,7 @@ static const struct i2c_device_id ina238_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, ina238_id);
 
-static const struct of_device_id __maybe_unused ina238_of_match[] = {
+static const struct of_device_id ina238_of_match[] = {
 	{
 		.compatible = "ti,ina228",
 		.data = (void *)ina228
diff --git a/drivers/hwmon/ina2xx.c b/drivers/hwmon/ina2xx.c
index 19b35f3bf3a3..46e0b09fe258 100644
--- a/drivers/hwmon/ina2xx.c
+++ b/drivers/hwmon/ina2xx.c
@@ -1146,7 +1146,7 @@ static const struct i2c_device_id ina2xx_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, ina2xx_id);
 
-static const struct of_device_id __maybe_unused ina2xx_of_match[] = {
+static const struct of_device_id ina2xx_of_match[] = {
 	{
 		.compatible = "silergy,sy24655",
 		.data = (void *)sy24655
diff --git a/drivers/hwmon/isl28022.c b/drivers/hwmon/isl28022.c
index 0c60d2ef28f5..9406febbb9fe 100644
--- a/drivers/hwmon/isl28022.c
+++ b/drivers/hwmon/isl28022.c
@@ -480,7 +480,7 @@ static const struct i2c_device_id isl28022_ids[] = {
 };
 MODULE_DEVICE_TABLE(i2c, isl28022_ids);
 
-static const struct of_device_id __maybe_unused isl28022_of_match[] = {
+static const struct of_device_id isl28022_of_match[] = {
 	{ .compatible = "renesas,isl28022"},
 	{ /* LIST END */ }
 };
diff --git a/drivers/hwmon/lm63.c b/drivers/hwmon/lm63.c
index da09770c05e7..6d0e8c61794c 100644
--- a/drivers/hwmon/lm63.c
+++ b/drivers/hwmon/lm63.c
@@ -1291,7 +1291,7 @@ static const struct i2c_device_id lm63_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, lm63_id);
 
-static const struct of_device_id __maybe_unused lm63_of_match[] = {
+static const struct of_device_id lm63_of_match[] = {
 	{
 		.compatible = "national,lm63",
 		.data = (void *)lm63
diff --git a/drivers/hwmon/lm85.c b/drivers/hwmon/lm85.c
index c56e164d61c1..ed5750c5516a 100644
--- a/drivers/hwmon/lm85.c
+++ b/drivers/hwmon/lm85.c
@@ -1634,7 +1634,7 @@ static const struct i2c_device_id lm85_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, lm85_id);
 
-static const struct of_device_id __maybe_unused lm85_of_match[] = {
+static const struct of_device_id lm85_of_match[] = {
 	{
 		.compatible = "adi,adm1027",
 		.data = (void *)adm1027
diff --git a/drivers/hwmon/lm95245.c b/drivers/hwmon/lm95245.c
index 11553391f54b..72b9dfff376c 100644
--- a/drivers/hwmon/lm95245.c
+++ b/drivers/hwmon/lm95245.c
@@ -552,7 +552,7 @@ static const struct i2c_device_id lm95245_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, lm95245_id);
 
-static const struct of_device_id __maybe_unused lm95245_of_match[] = {
+static const struct of_device_id lm95245_of_match[] = {
 	{ .compatible = "national,lm95235" },
 	{ .compatible = "national,lm95245" },
 	{ },
diff --git a/drivers/hwmon/ltc2945.c b/drivers/hwmon/ltc2945.c
index b521100afe53..ef670daeba64 100644
--- a/drivers/hwmon/ltc2945.c
+++ b/drivers/hwmon/ltc2945.c
@@ -58,7 +58,7 @@
 #define CONTROL_MULT_SELECT	(1 << 0)
 #define CONTROL_TEST_MODE	(1 << 4)
 
-static const struct of_device_id __maybe_unused ltc2945_of_match[] = {
+static const struct of_device_id ltc2945_of_match[] = {
 	{ .compatible = "adi,ltc2945" },
 	{ }
 };
diff --git a/drivers/hwmon/ltc4151.c b/drivers/hwmon/ltc4151.c
index fa7c57aae5f5..21fffc17d10f 100644
--- a/drivers/hwmon/ltc4151.c
+++ b/drivers/hwmon/ltc4151.c
@@ -193,7 +193,7 @@ static const struct i2c_device_id ltc4151_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, ltc4151_id);
 
-static const struct of_device_id __maybe_unused ltc4151_match[] = {
+static const struct of_device_id ltc4151_match[] = {
 	{ .compatible = "lltc,ltc4151" },
 	{},
 };
diff --git a/drivers/hwmon/max31730.c b/drivers/hwmon/max31730.c
index d132be2d6487..c9f34b90288b 100644
--- a/drivers/hwmon/max31730.c
+++ b/drivers/hwmon/max31730.c
@@ -350,7 +350,7 @@ static const struct i2c_device_id max31730_ids[] = {
 };
 MODULE_DEVICE_TABLE(i2c, max31730_ids);
 
-static const struct of_device_id __maybe_unused max31730_of_match[] = {
+static const struct of_device_id max31730_of_match[] = {
 	{
 		.compatible = "maxim,max31730",
 	},
diff --git a/drivers/hwmon/max6621.c b/drivers/hwmon/max6621.c
index 1a644d787143..9753c3a3e7fa 100644
--- a/drivers/hwmon/max6621.c
+++ b/drivers/hwmon/max6621.c
@@ -542,7 +542,7 @@ static const struct i2c_device_id max6621_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, max6621_id);
 
-static const struct of_device_id __maybe_unused max6621_of_match[] = {
+static const struct of_device_id max6621_of_match[] = {
 	{ .compatible = "maxim,max6621" },
 	{ }
 };
diff --git a/drivers/hwmon/max6650.c b/drivers/hwmon/max6650.c
index 90c37f5647bc..42c0d359299e 100644
--- a/drivers/hwmon/max6650.c
+++ b/drivers/hwmon/max6650.c
@@ -125,7 +125,7 @@ static const u8 tach_reg[] = {
 	MAX6650_REG_TACH3,
 };
 
-static const struct of_device_id __maybe_unused max6650_dt_match[] = {
+static const struct of_device_id max6650_dt_match[] = {
 	{
 		.compatible = "maxim,max6650",
 		.data = (void *)1
diff --git a/drivers/hwmon/max6697.c b/drivers/hwmon/max6697.c
index c864093f015c..25bb4bf58e9b 100644
--- a/drivers/hwmon/max6697.c
+++ b/drivers/hwmon/max6697.c
@@ -578,7 +578,7 @@ static const struct i2c_device_id max6697_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, max6697_id);
 
-static const struct of_device_id __maybe_unused max6697_of_match[] = {
+static const struct of_device_id max6697_of_match[] = {
 	{
 		.compatible = "maxim,max6581",
 		.data = (void *)max6581
diff --git a/drivers/hwmon/mc34vr500.c b/drivers/hwmon/mc34vr500.c
index 8cb9d5c09033..1a1c84f98d09 100644
--- a/drivers/hwmon/mc34vr500.c
+++ b/drivers/hwmon/mc34vr500.c
@@ -240,7 +240,7 @@ static const struct i2c_device_id mc34vr500_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, mc34vr500_id);
 
-static const struct of_device_id __maybe_unused mc34vr500_of_match[] = {
+static const struct of_device_id mc34vr500_of_match[] = {
 	{ .compatible = "nxp,mc34vr500" },
 	{ },
 };
diff --git a/drivers/hwmon/nct6775-i2c.c b/drivers/hwmon/nct6775-i2c.c
index 07783910c058..d4b86da0bb2c 100644
--- a/drivers/hwmon/nct6775-i2c.c
+++ b/drivers/hwmon/nct6775-i2c.c
@@ -74,7 +74,7 @@ static int nct6775_i2c_write(void *ctx, unsigned int reg, unsigned int value)
 	return 0;
 }
 
-static const struct of_device_id __maybe_unused nct6775_i2c_of_match[] = {
+static const struct of_device_id nct6775_i2c_of_match[] = {
 	{ .compatible = "nuvoton,nct6106", .data = (void *)nct6106, },
 	{ .compatible = "nuvoton,nct6116", .data = (void *)nct6116, },
 	{ .compatible = "nuvoton,nct6775", .data = (void *)nct6775, },
diff --git a/drivers/hwmon/pmbus/aps-379.c b/drivers/hwmon/pmbus/aps-379.c
index 3ec0940ae564..c321d164752a 100644
--- a/drivers/hwmon/pmbus/aps-379.c
+++ b/drivers/hwmon/pmbus/aps-379.c
@@ -132,7 +132,7 @@ static int aps_379_probe(struct i2c_client *client)
 	return pmbus_do_probe(client, &aps_379_info);
 }
 
-static const struct of_device_id __maybe_unused aps_379_of_match[] = {
+static const struct of_device_id aps_379_of_match[] = {
 	{ .compatible = "sony,aps-379" },
 	{},
 };
diff --git a/drivers/hwmon/pmbus/bpa-rs600.c b/drivers/hwmon/pmbus/bpa-rs600.c
index e364dcb59dd4..e9447555f484 100644
--- a/drivers/hwmon/pmbus/bpa-rs600.c
+++ b/drivers/hwmon/pmbus/bpa-rs600.c
@@ -185,7 +185,7 @@ static int bpa_rs600_probe(struct i2c_client *client)
 	return pmbus_do_probe(client, &bpa_rs600_info);
 }
 
-static const struct of_device_id __maybe_unused bpa_rs600_of_match[] = {
+static const struct of_device_id bpa_rs600_of_match[] = {
 	{ .compatible = "blutek,bpa-rs600" },
 	{},
 };
diff --git a/drivers/hwmon/pmbus/delta-ahe50dc-fan.c b/drivers/hwmon/pmbus/delta-ahe50dc-fan.c
index 2df655b20ea5..32e7ac9cfc83 100644
--- a/drivers/hwmon/pmbus/delta-ahe50dc-fan.c
+++ b/drivers/hwmon/pmbus/delta-ahe50dc-fan.c
@@ -108,7 +108,7 @@ static const struct i2c_device_id ahe50dc_fan_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, ahe50dc_fan_id);
 
-static const struct of_device_id __maybe_unused ahe50dc_fan_of_match[] = {
+static const struct of_device_id ahe50dc_fan_of_match[] = {
 	{ .compatible = "delta,ahe50dc-fan" },
 	{ }
 };
diff --git a/drivers/hwmon/pmbus/dps920ab.c b/drivers/hwmon/pmbus/dps920ab.c
index 0d2901c314c2..1a584a21fd41 100644
--- a/drivers/hwmon/pmbus/dps920ab.c
+++ b/drivers/hwmon/pmbus/dps920ab.c
@@ -183,7 +183,7 @@ static int dps920ab_probe(struct i2c_client *client)
 	return 0;
 }
 
-static const struct of_device_id __maybe_unused dps920ab_of_match[] = {
+static const struct of_device_id dps920ab_of_match[] = {
 	{ .compatible = "delta,dps920ab", },
 	{}
 };
diff --git a/drivers/hwmon/pmbus/ina233.c b/drivers/hwmon/pmbus/ina233.c
index c72aa258b7c6..0b24e03f04aa 100644
--- a/drivers/hwmon/pmbus/ina233.c
+++ b/drivers/hwmon/pmbus/ina233.c
@@ -173,7 +173,7 @@ static const struct i2c_device_id ina233_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, ina233_id);
 
-static const struct of_device_id __maybe_unused ina233_of_match[] = {
+static const struct of_device_id ina233_of_match[] = {
 	{ .compatible = "ti,ina233" },
 	{}
 };
diff --git a/drivers/hwmon/pmbus/ir36021.c b/drivers/hwmon/pmbus/ir36021.c
index 58d8c4aac0d1..2aa73c8036f1 100644
--- a/drivers/hwmon/pmbus/ir36021.c
+++ b/drivers/hwmon/pmbus/ir36021.c
@@ -48,7 +48,7 @@ static const struct i2c_device_id ir36021_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, ir36021_id);
 
-static const struct of_device_id __maybe_unused ir36021_of_id[] = {
+static const struct of_device_id ir36021_of_id[] = {
 	{ .compatible = "infineon,ir36021" },
 	{},
 };
diff --git a/drivers/hwmon/pmbus/ir38064.c b/drivers/hwmon/pmbus/ir38064.c
index 47ce88e9d13a..7d99646792bd 100644
--- a/drivers/hwmon/pmbus/ir38064.c
+++ b/drivers/hwmon/pmbus/ir38064.c
@@ -62,7 +62,7 @@ static const struct i2c_device_id ir38064_id[] = {
 
 MODULE_DEVICE_TABLE(i2c, ir38064_id);
 
-static const struct of_device_id __maybe_unused ir38064_of_match[] = {
+static const struct of_device_id ir38064_of_match[] = {
 	{ .compatible = "infineon,ir38060" },
 	{ .compatible = "infineon,ir38064" },
 	{ .compatible = "infineon,ir38164" },
diff --git a/drivers/hwmon/pmbus/lm25066.c b/drivers/hwmon/pmbus/lm25066.c
index 497802c646e9..8c57a2321e71 100644
--- a/drivers/hwmon/pmbus/lm25066.c
+++ b/drivers/hwmon/pmbus/lm25066.c
@@ -453,7 +453,7 @@ static const struct i2c_device_id lm25066_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, lm25066_id);
 
-static const struct of_device_id __maybe_unused lm25066_of_match[] = {
+static const struct of_device_id lm25066_of_match[] = {
 	{ .compatible = "ti,lm25056", .data = (void *)lm25056, },
 	{ .compatible = "ti,lm25066", .data = (void *)lm25066, },
 	{ .compatible = "ti,lm5064",  .data = (void *)lm5064,  },
diff --git a/drivers/hwmon/pmbus/lt3074.c b/drivers/hwmon/pmbus/lt3074.c
index a7f9edf02511..993e1965c2e4 100644
--- a/drivers/hwmon/pmbus/lt3074.c
+++ b/drivers/hwmon/pmbus/lt3074.c
@@ -99,7 +99,7 @@ static const struct i2c_device_id lt3074_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, lt3074_id);
 
-static const struct of_device_id __maybe_unused lt3074_of_match[] = {
+static const struct of_device_id lt3074_of_match[] = {
 	{ .compatible = "adi,lt3074" },
 	{}
 };
diff --git a/drivers/hwmon/pmbus/lt7182s.c b/drivers/hwmon/pmbus/lt7182s.c
index 3bb00fbc9436..e53d9b69d0cc 100644
--- a/drivers/hwmon/pmbus/lt7182s.c
+++ b/drivers/hwmon/pmbus/lt7182s.c
@@ -173,7 +173,7 @@ static const struct i2c_device_id lt7182s_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, lt7182s_id);
 
-static const struct of_device_id __maybe_unused lt7182s_of_match[] = {
+static const struct of_device_id lt7182s_of_match[] = {
 	{ .compatible = "adi,lt7182s" },
 	{}
 };
diff --git a/drivers/hwmon/pmbus/mp2856.c b/drivers/hwmon/pmbus/mp2856.c
index 3d6621e36fd3..a7c38b432409 100644
--- a/drivers/hwmon/pmbus/mp2856.c
+++ b/drivers/hwmon/pmbus/mp2856.c
@@ -442,7 +442,7 @@ static int mp2856_probe(struct i2c_client *client)
 	return pmbus_do_probe(client, info);
 }
 
-static const struct of_device_id __maybe_unused mp2856_of_match[] = {
+static const struct of_device_id mp2856_of_match[] = {
 	{.compatible = "mps,mp2856", .data = (void *)mp2856},
 	{.compatible = "mps,mp2857", .data = (void *)mp2857},
 	{}
diff --git a/drivers/hwmon/pmbus/mp2888.c b/drivers/hwmon/pmbus/mp2888.c
index c5f35daa3fe1..9f0bbf66f760 100644
--- a/drivers/hwmon/pmbus/mp2888.c
+++ b/drivers/hwmon/pmbus/mp2888.c
@@ -384,7 +384,7 @@ static const struct i2c_device_id mp2888_id[] = {
 
 MODULE_DEVICE_TABLE(i2c, mp2888_id);
 
-static const struct of_device_id __maybe_unused mp2888_of_match[] = {
+static const struct of_device_id mp2888_of_match[] = {
 	{.compatible = "mps,mp2888"},
 	{}
 };
diff --git a/drivers/hwmon/pmbus/mp2891.c b/drivers/hwmon/pmbus/mp2891.c
index 316c1fc0d6cc..13a6c5292577 100644
--- a/drivers/hwmon/pmbus/mp2891.c
+++ b/drivers/hwmon/pmbus/mp2891.c
@@ -577,7 +577,7 @@ static const struct i2c_device_id mp2891_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, mp2891_id);
 
-static const struct of_device_id __maybe_unused mp2891_of_match[] = {
+static const struct of_device_id mp2891_of_match[] = {
 	{.compatible = "mps,mp2891"},
 	{}
 };
diff --git a/drivers/hwmon/pmbus/mp2925.c b/drivers/hwmon/pmbus/mp2925.c
index 0a58b1ffd791..3cafc6c1b2ed 100644
--- a/drivers/hwmon/pmbus/mp2925.c
+++ b/drivers/hwmon/pmbus/mp2925.c
@@ -311,7 +311,7 @@ static const struct i2c_device_id mp2925_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, mp2925_id);
 
-static const struct of_device_id __maybe_unused mp2925_of_match[] = {
+static const struct of_device_id mp2925_of_match[] = {
 	{.compatible = "mps,mp2925"},
 	{.compatible = "mps,mp2929"},
 	{}
diff --git a/drivers/hwmon/pmbus/mp29502.c b/drivers/hwmon/pmbus/mp29502.c
index afc5e8c07e25..0c1e6eb3a9d7 100644
--- a/drivers/hwmon/pmbus/mp29502.c
+++ b/drivers/hwmon/pmbus/mp29502.c
@@ -647,7 +647,7 @@ static const struct i2c_device_id mp29502_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, mp29502_id);
 
-static const struct of_device_id __maybe_unused mp29502_of_match[] = {
+static const struct of_device_id mp29502_of_match[] = {
 	{.compatible = "mps,mp29502"},
 	{}
 };
diff --git a/drivers/hwmon/pmbus/mp2985.c b/drivers/hwmon/pmbus/mp2985.c
index b0a4796ca8ce..36464ba1abc6 100644
--- a/drivers/hwmon/pmbus/mp2985.c
+++ b/drivers/hwmon/pmbus/mp2985.c
@@ -379,7 +379,7 @@ static const struct i2c_device_id mp2985_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, mp2985_id);
 
-static const struct of_device_id __maybe_unused mp2985_of_match[] = {
+static const struct of_device_id mp2985_of_match[] = {
 	{.compatible = "mps,mp2985"},
 	{}
 };
diff --git a/drivers/hwmon/pmbus/mp2993.c b/drivers/hwmon/pmbus/mp2993.c
index 3a6a6c55a1f1..fdee2ecaf934 100644
--- a/drivers/hwmon/pmbus/mp2993.c
+++ b/drivers/hwmon/pmbus/mp2993.c
@@ -238,7 +238,7 @@ static const struct i2c_device_id mp2993_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, mp2993_id);
 
-static const struct of_device_id __maybe_unused mp2993_of_match[] = {
+static const struct of_device_id mp2993_of_match[] = {
 	{.compatible = "mps,mp2993"},
 	{}
 };
diff --git a/drivers/hwmon/pmbus/mp5023.c b/drivers/hwmon/pmbus/mp5023.c
index c466d67e9a8f..571e2f72d984 100644
--- a/drivers/hwmon/pmbus/mp5023.c
+++ b/drivers/hwmon/pmbus/mp5023.c
@@ -44,7 +44,7 @@ static int mp5023_probe(struct i2c_client *client)
 	return pmbus_do_probe(client, &mp5023_info);
 }
 
-static const struct of_device_id __maybe_unused mp5023_of_match[] = {
+static const struct of_device_id mp5023_of_match[] = {
 	{ .compatible = "mps,mp5023", },
 	{}
 };
diff --git a/drivers/hwmon/pmbus/mp9941.c b/drivers/hwmon/pmbus/mp9941.c
index d9049d326c80..3f6deee0e8a2 100644
--- a/drivers/hwmon/pmbus/mp9941.c
+++ b/drivers/hwmon/pmbus/mp9941.c
@@ -296,7 +296,7 @@ static const struct i2c_device_id mp9941_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, mp9941_id);
 
-static const struct of_device_id __maybe_unused mp9941_of_match[] = {
+static const struct of_device_id mp9941_of_match[] = {
 	{.compatible = "mps,mp9941"},
 	{}
 };
diff --git a/drivers/hwmon/pmbus/mp9945.c b/drivers/hwmon/pmbus/mp9945.c
index 199480d85515..ae612ce5bb42 100644
--- a/drivers/hwmon/pmbus/mp9945.c
+++ b/drivers/hwmon/pmbus/mp9945.c
@@ -220,7 +220,7 @@ static const struct i2c_device_id mp9945_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, mp9945_id);
 
-static const struct of_device_id __maybe_unused mp9945_of_match[] = {
+static const struct of_device_id mp9945_of_match[] = {
 	{.compatible = "mps,mp9945"},
 	{}
 };
diff --git a/drivers/hwmon/pmbus/mpq82d00.c b/drivers/hwmon/pmbus/mpq82d00.c
index d51fcffcc6d9..7348e79f5714 100644
--- a/drivers/hwmon/pmbus/mpq82d00.c
+++ b/drivers/hwmon/pmbus/mpq82d00.c
@@ -226,7 +226,7 @@ static const struct i2c_device_id mpq82d00_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, mpq82d00_id);
 
-static const struct of_device_id __maybe_unused mpq82d00_of_match[] = {
+static const struct of_device_id mpq82d00_of_match[] = {
 	{.compatible = "mps,mpq82d00"},
 	{}
 };
diff --git a/drivers/hwmon/pmbus/mpq8646.c b/drivers/hwmon/pmbus/mpq8646.c
index 6ac82beb0981..9c8a064fd43b 100644
--- a/drivers/hwmon/pmbus/mpq8646.c
+++ b/drivers/hwmon/pmbus/mpq8646.c
@@ -364,7 +364,7 @@ static const struct i2c_device_id mpq8646_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, mpq8646_id);
 
-static const struct of_device_id __maybe_unused mpq8646_of_match[] = {
+static const struct of_device_id mpq8646_of_match[] = {
 	{ .compatible = "mps,mpq8646" },
 	{}
 };
diff --git a/drivers/hwmon/pmbus/mpq8785.c b/drivers/hwmon/pmbus/mpq8785.c
index bbde55028290..f635575e2908 100644
--- a/drivers/hwmon/pmbus/mpq8785.c
+++ b/drivers/hwmon/pmbus/mpq8785.c
@@ -118,7 +118,7 @@ static const struct i2c_device_id mpq8785_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, mpq8785_id);
 
-static const struct of_device_id __maybe_unused mpq8785_of_match[] = {
+static const struct of_device_id mpq8785_of_match[] = {
 	{ .compatible = "mps,mpm3695", .data = (void *)mpm3695 },
 	{ .compatible = "mps,mpm3695-25", .data = (void *)mpm3695_25 },
 	{ .compatible = "mps,mpm82504", .data = (void *)mpm82504 },
diff --git a/drivers/hwmon/pmbus/pm6764tr.c b/drivers/hwmon/pmbus/pm6764tr.c
index a97901d5fb14..c2e3b2ad89b3 100644
--- a/drivers/hwmon/pmbus/pm6764tr.c
+++ b/drivers/hwmon/pmbus/pm6764tr.c
@@ -53,7 +53,7 @@ static const struct i2c_device_id pm6764tr_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, pm6764tr_id);
 
-static const struct of_device_id __maybe_unused pm6764tr_of_match[] = {
+static const struct of_device_id pm6764tr_of_match[] = {
 	{.compatible = "st,pm6764tr"},
 	{}
 };
diff --git a/drivers/hwmon/pmbus/stef48h28.c b/drivers/hwmon/pmbus/stef48h28.c
index 4fd21b3a0885..c801b0cf8e96 100644
--- a/drivers/hwmon/pmbus/stef48h28.c
+++ b/drivers/hwmon/pmbus/stef48h28.c
@@ -52,7 +52,7 @@ static const struct i2c_device_id stef48h28_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, stef48h28_id);
 
-static const struct of_device_id __maybe_unused stef48h28_of_match[] = {
+static const struct of_device_id stef48h28_of_match[] = {
 	{.compatible = "st,stef48h28"},
 	{}
 };
diff --git a/drivers/hwmon/pmbus/tda38640.c b/drivers/hwmon/pmbus/tda38640.c
index 803926633370..8ceb760b289e 100644
--- a/drivers/hwmon/pmbus/tda38640.c
+++ b/drivers/hwmon/pmbus/tda38640.c
@@ -200,7 +200,7 @@ static const struct i2c_device_id tda38640_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, tda38640_id);
 
-static const struct of_device_id __maybe_unused tda38640_of_match[] = {
+static const struct of_device_id tda38640_of_match[] = {
 	{ .compatible = "infineon,tda38640"},
 	{ },
 };
diff --git a/drivers/hwmon/pmbus/tps53679.c b/drivers/hwmon/pmbus/tps53679.c
index 6c25701b36fc..c8809ef7fc84 100644
--- a/drivers/hwmon/pmbus/tps53679.c
+++ b/drivers/hwmon/pmbus/tps53679.c
@@ -313,7 +313,7 @@ static const struct i2c_device_id tps53679_id[] = {
 
 MODULE_DEVICE_TABLE(i2c, tps53679_id);
 
-static const struct of_device_id __maybe_unused tps53679_of_match[] = {
+static const struct of_device_id tps53679_of_match[] = {
 	{.compatible = "ti,tps53647", .data = (void *)tps53647},
 	{.compatible = "ti,tps53667", .data = (void *)tps53667},
 	{.compatible = "ti,tps53676", .data = (void *)tps53676},
diff --git a/drivers/hwmon/pmbus/tps546d24.c b/drivers/hwmon/pmbus/tps546d24.c
index 4222ff355e02..b57bb3b838dd 100644
--- a/drivers/hwmon/pmbus/tps546d24.c
+++ b/drivers/hwmon/pmbus/tps546d24.c
@@ -47,7 +47,7 @@ static const struct i2c_device_id tps546d24_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, tps546d24_id);
 
-static const struct of_device_id __maybe_unused tps546d24_of_match[] = {
+static const struct of_device_id tps546d24_of_match[] = {
 	{.compatible = "ti,tps546d24"},
 	{}
 };
diff --git a/drivers/hwmon/pmbus/ucd9000.c b/drivers/hwmon/pmbus/ucd9000.c
index f76c2913c9ca..17fcc3d7ec6d 100644
--- a/drivers/hwmon/pmbus/ucd9000.c
+++ b/drivers/hwmon/pmbus/ucd9000.c
@@ -154,7 +154,7 @@ static const struct i2c_device_id ucd9000_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, ucd9000_id);
 
-static const struct of_device_id __maybe_unused ucd9000_of_match[] = {
+static const struct of_device_id ucd9000_of_match[] = {
 	{
 		.compatible = "ti,ucd9000",
 		.data = (void *)ucd9000
diff --git a/drivers/hwmon/pmbus/ucd9200.c b/drivers/hwmon/pmbus/ucd9200.c
index 5e07bba111a1..b4bb916cab73 100644
--- a/drivers/hwmon/pmbus/ucd9200.c
+++ b/drivers/hwmon/pmbus/ucd9200.c
@@ -34,7 +34,7 @@ static const struct i2c_device_id ucd9200_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, ucd9200_id);
 
-static const struct of_device_id __maybe_unused ucd9200_of_match[] = {
+static const struct of_device_id ucd9200_of_match[] = {
 	{
 		.compatible = "ti,cd9200",
 		.data = (void *)ucd9200
diff --git a/drivers/hwmon/pmbus/xdpe12284.c b/drivers/hwmon/pmbus/xdpe12284.c
index ed93e17ce8d5..c2fcd326eded 100644
--- a/drivers/hwmon/pmbus/xdpe12284.c
+++ b/drivers/hwmon/pmbus/xdpe12284.c
@@ -172,7 +172,7 @@ static const struct i2c_device_id xdpe122_id[] = {
 
 MODULE_DEVICE_TABLE(i2c, xdpe122_id);
 
-static const struct of_device_id __maybe_unused xdpe122_of_match[] = {
+static const struct of_device_id xdpe122_of_match[] = {
 	{.compatible = "infineon,xdpe11280"},
 	{.compatible = "infineon,xdpe12254"},
 	{.compatible = "infineon,xdpe12284"},
diff --git a/drivers/hwmon/pmbus/xdpe152c4.c b/drivers/hwmon/pmbus/xdpe152c4.c
index b557d2971d5f..5fcbbd8470cb 100644
--- a/drivers/hwmon/pmbus/xdpe152c4.c
+++ b/drivers/hwmon/pmbus/xdpe152c4.c
@@ -51,7 +51,7 @@ static const struct i2c_device_id xdpe152_id[] = {
 
 MODULE_DEVICE_TABLE(i2c, xdpe152_id);
 
-static const struct of_device_id __maybe_unused xdpe152_of_match[] = {
+static const struct of_device_id xdpe152_of_match[] = {
 	{.compatible = "infineon,xdpe152c4"},
 	{.compatible = "infineon,xdpe15284"},
 	{}
diff --git a/drivers/hwmon/pmbus/xdpe1a2g7b.c b/drivers/hwmon/pmbus/xdpe1a2g7b.c
index 9455ef443b2b..3a1f401355d5 100644
--- a/drivers/hwmon/pmbus/xdpe1a2g7b.c
+++ b/drivers/hwmon/pmbus/xdpe1a2g7b.c
@@ -105,7 +105,7 @@ static const struct i2c_device_id xdpe1a2g7b_id[] = {
 
 MODULE_DEVICE_TABLE(i2c, xdpe1a2g7b_id);
 
-static const struct of_device_id __maybe_unused xdpe1a2g7b_of_match[] = {
+static const struct of_device_id xdpe1a2g7b_of_match[] = {
 	{ .compatible = "infineon,xdpe1a2g5b" },
 	{ .compatible = "infineon,xdpe1a2g7b" },
 	{}
diff --git a/drivers/hwmon/pt5161l.c b/drivers/hwmon/pt5161l.c
index 2b408a69b085..7c63f44506f7 100644
--- a/drivers/hwmon/pt5161l.c
+++ b/drivers/hwmon/pt5161l.c
@@ -604,7 +604,7 @@ static int pt5161l_probe(struct i2c_client *client)
 	return 0;
 }
 
-static const struct of_device_id __maybe_unused pt5161l_of_match[] = {
+static const struct of_device_id pt5161l_of_match[] = {
 	{ .compatible = "asteralabs,pt5161l" },
 	{},
 };
diff --git a/drivers/hwmon/stts751.c b/drivers/hwmon/stts751.c
index ce23681f7981..d4640f0e9db4 100644
--- a/drivers/hwmon/stts751.c
+++ b/drivers/hwmon/stts751.c
@@ -76,7 +76,7 @@ static const struct i2c_device_id stts751_id[] = {
 	{ }
 };
 
-static const struct of_device_id __maybe_unused stts751_of_match[] = {
+static const struct of_device_id stts751_of_match[] = {
 	{ .compatible = "st,stts751" },
 	{ },
 };
diff --git a/drivers/hwmon/tmp103.c b/drivers/hwmon/tmp103.c
index f13d24767575..a43f4229206f 100644
--- a/drivers/hwmon/tmp103.c
+++ b/drivers/hwmon/tmp103.c
@@ -199,7 +199,7 @@ static const struct i2c_device_id tmp103_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, tmp103_id);
 
-static const struct of_device_id __maybe_unused tmp103_of_match[] = {
+static const struct of_device_id tmp103_of_match[] = {
 	{ .compatible = "ti,tmp103" },
 	{ },
 };
diff --git a/drivers/hwmon/tmp401.c b/drivers/hwmon/tmp401.c
index 83aafe4bd3e7..1391c3adefe4 100644
--- a/drivers/hwmon/tmp401.c
+++ b/drivers/hwmon/tmp401.c
@@ -735,7 +735,7 @@ static int tmp401_probe(struct i2c_client *client)
 	return 0;
 }
 
-static const struct of_device_id __maybe_unused tmp4xx_of_match[] = {
+static const struct of_device_id tmp4xx_of_match[] = {
 	{ .compatible = "ti,tmp401", },
 	{ .compatible = "ti,tmp411", },
 	{ .compatible = "ti,tmp431", },
diff --git a/drivers/hwmon/tmp421.c b/drivers/hwmon/tmp421.c
index ed00ccfdd7b3..9c8c29746333 100644
--- a/drivers/hwmon/tmp421.c
+++ b/drivers/hwmon/tmp421.c
@@ -65,7 +65,7 @@ static const struct i2c_device_id tmp421_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, tmp421_id);
 
-static const struct of_device_id __maybe_unused tmp421_of_match[] = {
+static const struct of_device_id tmp421_of_match[] = {
 	{
 		.compatible = "ti,tmp421",
 		.data = (void *)2
diff --git a/drivers/hwmon/tmp464.c b/drivers/hwmon/tmp464.c
index c3e031044d1e..56fd93209ce0 100644
--- a/drivers/hwmon/tmp464.c
+++ b/drivers/hwmon/tmp464.c
@@ -71,7 +71,7 @@ static const struct i2c_device_id tmp464_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, tmp464_id);
 
-static const struct of_device_id __maybe_unused tmp464_of_match[] = {
+static const struct of_device_id tmp464_of_match[] = {
 	{
 		.compatible = "ti,tmp464",
 		.data = (void *)TMP464_NUM_CHANNELS
diff --git a/drivers/hwmon/tps23861.c b/drivers/hwmon/tps23861.c
index 4cb3960d5170..4148f910a287 100644
--- a/drivers/hwmon/tps23861.c
+++ b/drivers/hwmon/tps23861.c
@@ -548,7 +548,7 @@ static int tps23861_probe(struct i2c_client *client)
 	return 0;
 }
 
-static const struct of_device_id __maybe_unused tps23861_of_match[] = {
+static const struct of_device_id tps23861_of_match[] = {
 	{ .compatible = "ti,tps23861", },
 	{ },
 };
diff --git a/drivers/hwmon/tsc1641.c b/drivers/hwmon/tsc1641.c
index fc53cd5bb6e0..f9eee559a7b4 100644
--- a/drivers/hwmon/tsc1641.c
+++ b/drivers/hwmon/tsc1641.c
@@ -726,7 +726,7 @@ static const struct i2c_device_id tsc1641_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, tsc1641_id);
 
-static const struct of_device_id __maybe_unused tsc1641_of_match[] = {
+static const struct of_device_id tsc1641_of_match[] = {
 	{ .compatible = "st,tsc1641" },
 	{ },
 };
diff --git a/drivers/hwmon/w83773g.c b/drivers/hwmon/w83773g.c
index 54224dac10ae..9441d273820e 100644
--- a/drivers/hwmon/w83773g.c
+++ b/drivers/hwmon/w83773g.c
@@ -40,7 +40,7 @@ static const struct i2c_device_id w83773_id[] = {
 
 MODULE_DEVICE_TABLE(i2c, w83773_id);
 
-static const struct of_device_id __maybe_unused w83773_of_match[] = {
+static const struct of_device_id w83773_of_match[] = {
 	{
 		.compatible = "nuvoton,w83773g"
 	},
-- 
2.53.0

