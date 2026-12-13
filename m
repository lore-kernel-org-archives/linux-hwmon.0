Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.85
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797134549;
	b=HXUaIgV7/ppLSw9zDo6pquPQ5+bWHqIeTG7c4+s9Ve78eoS08DsoZ39c7us+6CYBhhw3
	 6L2cF1JZd10BzHYnSg2A86wgJsEdVFjW4Hcb2DZbBoA4YKsJ1FOi7x3FGP0ujNbEUpD+W
	 6ePyaSPFYPn36wZj2fUiE2fuOkri72KD4mfpZCgR7c8vAH7zbuA+Ej7DbSV2/0+KPoaMC
	 lt9KBqyx/3pQEd4XXlzONgZwRWbkwljjdz6wr9iHq4fpOykWmlWBU4Fu6pqVwvQPBIH4P
	 TVeUYo7XuuqJp6T2hJaZUyIlaGLVjJQJIXwdLsPh6O7bxoKOx7fI6YKPWODnRzcmP5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797134549;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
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
	bh=2dqEGUhYlFAhbFbplTlYrwIWTnC8xPd1RpBzJt02CmM=;
	b=dmRXB3z8i0RGrfhQrypnTuGsliYRwSxUQnwTlPogOTyjElHJFOZ+Gnv3mdlwFQ0/d7jB
	 SPiNvDlDSMEnn17W6Ve0SjLqF7+mfUU3ReZNcmwy/5NUOeqPlwU9xV00ec6TfZJpgzVNH
	 yBsoRXqBxjZaeXQ5VqkeIee9MdZd/RsPWBns7VYbvtWxnwvUGV8nywFQi3f7oHX99dObf
	 bHW+fAkb1BMsiS0NjS6yj3Kz4l9f6cqzJQp8Iw838hwPND7MyYcVokigZisXIJacoiDJa
	 oKUkRbZB6lxl3WDM+RnHgwX9i2sdupMH/VfJ5DakH+AkPfKvf1ToT9ot2SOq2HX0drw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b="QJl/U7xl";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.85
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazolkn19013085.outbound.protection.outlook.com [52.103.7.85])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27DB4606A32F;
	Sun, 13 Dec 2026 04:02:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27DB4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=QJl/U7xl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m/GUb0CuBfB8nlOmb95HyamUDRqMZnVmHOKMMbiAO83tp6Q5HOH3EhZtTbj66YFsbnku7e3HpzUzEKZj0BfGuFgOwr23Mp+bRgdv5EatOb54jr9bGtsDeKpI/mzuQHi8QA2UlhuQmwHYnBJFMa2ScFHTePBO2mj3EZIwNh/w6IEZXAuFk2lmnqx7keY0rI+hFRBagbMjG+Z8aJTL81IGFAWkiSFtfcP1Y6CfUA3JBd5qJsYVPcmCIUZO8miQ6+1upypdvHLmZvAi4oKZs7WIbBI0fyTC7l+0c2QkgXNYN/NJrF8+mMGkoRWpZDCRDYod2+Gf5tTHjfCLYUFfGtYeCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2dqEGUhYlFAhbFbplTlYrwIWTnC8xPd1RpBzJt02CmM=;
 b=MCmynHtIzOatQI+UTv01O6bKL10IAfuvIkzU5MOkjDkZAPqOs+Bw7wmitV+t9nio7xxbgKfJWZF2G+NK0CVTCn3D21DrZ56NtYP3S7nuTh5ESo5U6KPpDFQH4pb2N2pwD8TYXAXZcqVwImsrl0wG2Uvq+wLO37MLn2AurWynAOM5uWk6i/i1RMryr/8oFNu2ujOwe1R3GJfxIjruDyChyu04CNmts97EUdfEZaF+gK3vkGKwk98vSXSfHINV7vLQlB+bXuU9sc06MeZpNRf/+BcY+TUPZrVMTS5E+5EpiOJjDV0f+CZT3uVMKEn9qRPjGLabYgpFylPumiuRi6LBcg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2dqEGUhYlFAhbFbplTlYrwIWTnC8xPd1RpBzJt02CmM=;
 b=QJl/U7xlpGlXC3AJNEoGlYUop8wSDEGuCvshpnEz+LLNMbPxLZJfo6rMmtmO+umPr0yhw3NWZBy1uczYfbHkWMvbPscRK45CpPxqsj/6Iu+exn1EkIaJ+uWnX1Kue79BspLnQNc4akbQQyvGKXiLGQdN7rvbfG/Jf6pcrcV2RtBDx+jHIfDWWXC4OzPitcBCD8h2EFrwJqctISR5nxKLyCaaIoGsYW/HUmq8pJugYZ4Cmszw7Zj9eQsYBKrp2AzsGjxxttqMkS9VlFsDo0KSJm8PPsA3Z3oqFBlxNYZi8EQmUjcOjJ1hWtkHLic28dkDncxCukN61+viI75xa5O1ew==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by LV2PR12MB5918.namprd12.prod.outlook.com (2603:10b6:408:174::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Sun, 13 Dec
 2026 04:02:26 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 04:02:26 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6] hwmon: Add Razer PWM PC Fan Controller driver
Date: Sat, 12 Dec 2026 22:02:07 -0600
Message-ID:
 <SN1PR12MB25284B286818EC8F2C86779AA5512@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH2PR18CA0054.namprd18.prod.outlook.com
 (2603:10b6:610:55::34) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261213040219.409594-1-chernyakin.victor.j@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: 08172798-23d6-4ce5-7812-08df58cde642
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|41001999006|23021999003|260925184616899003|12121999013|15080799012|5062599005|22091999003|24121999003|51005399006|25010399006|4140399003|8060799015|19110799012|24021099003|26121999007|3412199025|440099028|4302099013|1602099012|40105399003|10035399007|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?3uTsbIXO6MB5p6IZQuaswQVBj67hrcA37VkPhSXyFusZlbfg8Txhpjp95SJb?=
 =?us-ascii?Q?ZY0NMkMgGBKsnDBaKcaIkkeHg2orFaXMqELC5Y/kAwo6i2MPLPPnFiwLjZoC?=
 =?us-ascii?Q?lz46eslJMX/yMSqFOl//qwybsadCd20mjqG8NcZrTvhLrv14hvxlSyR8n3JV?=
 =?us-ascii?Q?Hsln4F5TNr0CcKqHl6JmV4k9A/w4nJQg7fHsd9JNW094PpPJyNLDT9Xw6F5L?=
 =?us-ascii?Q?aRiV445Mj9ZZMZiySMj1cKGr+jBX3nQ7D/0uEG2S+RNXYgVj/FqdJetiAvzr?=
 =?us-ascii?Q?5I7Yr79s/whhMf8s2L8YCaVBNtJspSHqJi6r1g7Ee+92/9Q6caCmnIEmrDdx?=
 =?us-ascii?Q?XPzC+zGiRp0Zxe5Mrczcfr2lPjy3imn1XvJj6GSHLV2nGfwCGyn3dw6Jkfx6?=
 =?us-ascii?Q?hfGFot8edkDeiaIIiLT3gB7o84XsfHZ7LPmStjk6z5sVVVLE/AsjiXVbH7uR?=
 =?us-ascii?Q?wjAsZHGucOKcb5O3H29H3unQIpIknpbbY+Em2orSO2jAU0yrurti2SqqvgJf?=
 =?us-ascii?Q?KZeDhDfsnD80CL/FaoVHprtW5Zflfmqx8h9frvH2T9rYgEww+GT4OZy5BMry?=
 =?us-ascii?Q?Y8AWgYcN8+lCM4lyI711I2HXxYur1AcY9GxqfMh3ogis2LOc6GxLBB5KcoX2?=
 =?us-ascii?Q?EwH47dp8gSSJEM8ik+Nk9z0LfE6mn3Z3DUNklng/4wBFuOpttL6R6IYxifNk?=
 =?us-ascii?Q?Jy4PH+ezWCeKXuRZAc2m9/bk27uu5zkPwxPuMCalo6/etWkoBWNrg9kMTOfs?=
 =?us-ascii?Q?eE9E4kFX1Fgw46KP4J7cMZb60jElOeZc0gnr2C+SgI23jeNMLAJSDydvG71c?=
 =?us-ascii?Q?tZBQm8NyOeAA0g9lUYL8d6B0Sl3zFbsuzxgmdJngdnq87x+ekFD5nPh15/Em?=
 =?us-ascii?Q?WvtSzznpxQ8vI3l7I9B98CudU1vkpb69yiSUjT7UEZYkoHV9nZ5/G7/Va4ey?=
 =?us-ascii?Q?DIylLQ8n6hhElqeQ/OketLbiW9IoKCCbVWvkzkp3p2Qab5eE1NkO0p3u3Za5?=
 =?us-ascii?Q?S0pj5Bbkvl/URsLv80r6jFJ98x2P4GGutqtu1stw1xagdjqwfD4CZ8uoBw0A?=
 =?us-ascii?Q?YIbk9oIL4k29M2HEftTzvW06Du0d9y46FjE6cnlwTX2s3NayQGpGZPZ8DQb9?=
 =?us-ascii?Q?LKAA8M+4Oz3KuqzyyJRVLoMpTT84KBZdAvK4AzKSxgTsy7bu7fo+qvhwVFga?=
 =?us-ascii?Q?cXZWYpn6QCgGv3Kp?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?rUPNXnHzcx75dIGovsVOp+cNwd3emCx1Rpxx9r4PXOiX/aQmt+/VaPXxaMlT?=
 =?us-ascii?Q?otvvZOc4C1/QX/JZZj0KXFuCeTp82Lo2ui9kkJMqJ5eLRQcOWa4adTohcl3M?=
 =?us-ascii?Q?SNN+lDWhX4LOSJX/iTCon1a0v0fDfh2RGus/lncKsr5iAfhnl2ejUvTrth82?=
 =?us-ascii?Q?bDkcwQ7OgHpMOluZ9iRg//Fw9QLglvwfRG9hkLNa5TuQ8T5dfoI4Aur+vVSk?=
 =?us-ascii?Q?kFwCIbia/onXTqohvSifRFOTsIzex09WAx4E+iMShwRyFvbyJG91lmFcOp3x?=
 =?us-ascii?Q?mTOONjPaTZdRgxFBCANP3XebEvWyjerXHpiIeYZXJPHaZtHG+3/4MdxHQ3lA?=
 =?us-ascii?Q?MPkkJJaB7vI5WuWyH/uL1UMs9Sr0nzgEnuNJEJlVqbfIdHjHsn+2cbF20yia?=
 =?us-ascii?Q?GIvKh9CYJunXvwx7w00HCUK2mWTOt3wHrlvZw20G1PgPKyRn7lav5doEhZaL?=
 =?us-ascii?Q?B4STMvJWXHn2iKYXcRcyC0rXxdHwBpRyXqPyDAL8lfgN1Am9afk7ExkeNXSr?=
 =?us-ascii?Q?Q8CsKGBvyEWTcea0PL4C+GGAGaL2gFOpqnwuWu5tqr4Xfh/BUGFA1cZ3BUaa?=
 =?us-ascii?Q?0XewNXk8z8B7T7ag/nNTQry6575QkLEqC6v4bRVMqljzyE/3iEQqwjMEq063?=
 =?us-ascii?Q?n6y3u0TDBVx4vmeyoyFs4MQ8GzHjeYrbJFbJM1o3DbSQGVfX8u7/maZ7ujAi?=
 =?us-ascii?Q?fOLbIOBQXPfuDEXEr5AQXF5drEZyiiN+/RSZpSX/wB0X2rmOsCDQSV01ybXp?=
 =?us-ascii?Q?4QvQ2Y0Nolwlk4DOXXBSPabONTAys5xTZeSJatsFsYghiilh5VG5PzIhM9BT?=
 =?us-ascii?Q?h+kBXpkyMcWz/sK7Y6ETEK5+szi17qy0xGN2ARqyo6gP5+gcHpBeP5pLwbH0?=
 =?us-ascii?Q?GDHqOuGVCTp9myQ0z979I/Zqgk2rMcDTwEpwTGHS3e2ugMbSkECJIeC8feqN?=
 =?us-ascii?Q?xVfwwfMQ6r7DTXv/nhy6EoMYX6rQ3+S+Md/w2ojiMu7NpA20ee0/L9JR8kW3?=
 =?us-ascii?Q?B88v7yuxaEaGMLTjQI7stX1EUs0HrctvftyVUX5E6kDpyffCunHVh7lXQhN5?=
 =?us-ascii?Q?MsgnGX3wLAqf0gSqlD7rRPcy08+YxlhZdi5o7JlO8kGDtl78aP4kYWgnBNmN?=
 =?us-ascii?Q?IImw6Gh+rIvN8tc8rEa05zWLzxzGyyET/ecwOEJuMf3gqZhy3Ba7dGpWEdn+?=
 =?us-ascii?Q?v6ldSQqMAF+tQXubnNr1r8gwevwJhkC9Tukka5F2omF0oaq54IcIvirgk4+a?=
 =?us-ascii?Q?F19yW4fvSXeFJlb1gZ24MVg/MZCYfkdUmBuz/2O9MxOSkimkiMY/HX+yh1mu?=
 =?us-ascii?Q?zQ/JQJBRu5fcCTLDtYUY4Ofto2RsW4ffkXDqcqk+eqYK9EydiGoR+TStJrVa?=
 =?us-ascii?Q?TAPxaHotg5rPjzUAVR4o1+E0LH961kklhkFEQ3MErpBNaIEfqw=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 08172798-23d6-4ce5-7812-08df58cde642
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 04:02:26.7246
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5918

This is a USB fan controller (VID 0x1532, PID 0x0F3C) that supports
up to 8 connected fans. The driver exposes their RPM readings and allows
setting their PWM duty cycles.

The controller can report which of its ports actually have fans connected,
and whether those fans are 3-wire or 4-wire. The driver uses this
information to limit the exposed sysfs attributes to meaningful ones.

Although the controller supports hotplugging fans (it can generate an event
when this happens), I've chosen to not implement this in the driver,
because it seems like a big headache (manually tracking and dynamically
adding/removing all those sysfs files) for little gain (is anyone actually
hotplugging their fans?). Instead the driver just queries which fans are
present once at startup and goes with that.

Signed-off-by: Victor Chernyakin <chernyakin.victor.j@outlook.com>
---
Changes in v6:

- Changed hid_hw_power() calls into pm_runtime_{resume_and_get,put_autosuspend}
  calls on the controller's usb_device, because we don't want these calls to
  result in calls to our suspend() and resume()

Link to v5: https://lore.kernel.org/SN1PR12MB2528DA7C9D0B2771173955A6A5522@SN1PR12MB2528.namprd12.prod.outlook.com

---
Changes in v5:

- Took the hwmon lock in resume()

Link to v4: https://lore.kernel.org/MW2PR12MB25233A60C1A04F42E3663EF7A5532@MW2PR12MB2523.namprd12.prod.outlook.com

---
Changes in v4:

- Made hid_hw_power(hdev, PM_HINT_NORMAL) be called only after hid_hw_stop()

Link to v3: https://lore.kernel.org/SN1PR12MB2528AFCFA9CF8CFDF73DECE2A5552@SN1PR12MB2528.namprd12.prod.outlook.com

---
Changes in v3:

- Removed hid_open, it's unnecessary if we don't care about hotplug events
- Disabled runtime PM by adding hid_hw_power(hdev, PM_HINT_FULLON) to probe()
- Wrapped PM callbacks in pm_ptr()

Link to v2: https://lore.kernel.org/SN1PR12MB25289CFE2379FCE6727E8DCAA5482@SN1PR12MB2528.namprd12.prod.outlook.com

---
Changes in v2:

- Made the driver a HID USB instead of USB driver
- Moved nonstandard sysfs attributes into debugfs
- Made packet sequence numbers go from 0 to 31 instead of 0 to 30
- Fixed checkpatch warnings (added empty line, msleep(10) -> fsleep(10 * USEC_PER_MSEC))
- Ensured padding bytes in razer_pwm_report are zero-initialized
- Added reset_resume
- Set cached_pwm_might_be_stale to true when PWM initialization in probe() fails

Link to v1: https://lore.kernel.org/SN1PR12MB25286AB7CB896D4B92FD8914A5492@SN1PR12MB2528.namprd12.prod.outlook.com

---
 Documentation/hwmon/index.rst                 |   1 +
 .../hwmon/razer_pwm_pc_fan_controller.rst     |  45 ++
 MAINTAINERS                                   |   7 +
 drivers/hwmon/Kconfig                         |  10 +
 drivers/hwmon/Makefile                        |   1 +
 drivers/hwmon/razer_pwm_pc_fan_controller.c   | 563 ++++++++++++++++++
 6 files changed, 627 insertions(+)
 create mode 100644 Documentation/hwmon/razer_pwm_pc_fan_controller.rst
 create mode 100644 drivers/hwmon/razer_pwm_pc_fan_controller.c

diff --git a/Documentation/hwmon/index.rst b/Documentation/hwmon/index.rst
index 9955a525436a..ebe686e9547f 100644
--- a/Documentation/hwmon/index.rst
+++ b/Documentation/hwmon/index.rst
@@ -235,6 +235,7 @@ Hardware Monitoring Kernel Drivers
    q54sj108a2
    qnap-mcu-hwmon
    raspberrypi-hwmon
+   razer_pwm_pc_fan_controller
    sbrmi
    sbtsi_temp
    sch5627
diff --git a/Documentation/hwmon/razer_pwm_pc_fan_controller.rst b/Documentation/hwmon/razer_pwm_pc_fan_controller.rst
new file mode 100644
index 000000000000..6a6fb7886687
--- /dev/null
+++ b/Documentation/hwmon/razer_pwm_pc_fan_controller.rst
@@ -0,0 +1,45 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+Kernel driver razer_pwm_pc_fan_controller
+=========================================
+
+Supported devices:
+
+* Razer PWM PC Fan Controller (USB HID, VID 0x1532, PID 0x0F3C)
+
+Author: Victor Chernyakin <chernyakin.victor.j@outlook.com>
+
+Description
+-----------
+
+This driver provides hwmon support for the Razer PWM PC Fan Controller, a USB
+fan controller that supports up to 8 3-wire or 4-wire fans.
+
+At startup, the driver queries which of the controller's ports have fans
+connected, and doesn't query this again. This means that if a fan is hotplugged,
+the change will not be detected until the controller itself is disconnected
+and reconnected, or the system is rebooted.
+
+Sysfs entries
+-------------
+
+================= ==== ========================================================
+fan[1-8]_input    RO   Fan speed in RPM. Only exposed for those ports that
+                       have a fan connected (whether 3-wire or 4-wire).
+pwm[1-8]          RW   PWM duty cycle (0-255). Reads return the last
+                       successfully written value. Initialized to 127.
+                       Only exposed for those ports that have a 4-wire fan
+                       connected. Because the controller's firmware doesn't
+                       allow setting a duty cycle less than 33%, any values
+                       below 85 are rounded up to 85 (expect for 0, which
+                       disables the fan).
+================= ==== ========================================================
+
+Debugfs entries
+---------------
+
+================= ===== =======================================================
+firmware_version  RO    The controller's firmware version in the format
+                        "%u.%u.%u.%u".
+serial_number     RO    The controller's serial number as an ASCII string.
+================= ===== =======================================================
diff --git a/MAINTAINERS b/MAINTAINERS
index 4d926c47ad8d..4483023994e1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -22834,6 +22834,13 @@ F:	drivers/clk/clk-rp1.c
 F:	drivers/misc/rp1/
 F:	drivers/pinctrl/pinctrl-rp1.c
 
+RAZER PWM PC FAN CONTROLLER DRIVER
+M:	Victor Chernyakin <chernyakin.victor.j@outlook.com>
+L:	linux-hwmon@vger.kernel.org
+S:	Maintained
+F:	Documentation/hwmon/razer_pwm_pc_fan_controller.rst
+F:	drivers/hwmon/razer_pwm_pc_fan_controller.c
+
 RC-CORE / LIRC FRAMEWORK
 M:	Sean Young <sean@mess.org>
 L:	linux-media@vger.kernel.org
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index fecff8610ea8..c37b39815d03 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -1981,6 +1981,16 @@ config SENSORS_RASPBERRYPI_HWMON
 	  This driver can also be built as a module. If so, the module
 	  will be called raspberrypi-hwmon.
 
+config SENSORS_RAZER_PWM_PC_FAN_CONTROLLER
+	tristate "Razer PWM PC Fan Controller"
+	depends on USB_HID
+	help
+	  This driver provides support for the 8-channel Razer PWM PC Fan
+	  Controller.
+
+	  This driver can also be built as a module. If so, the module
+	  will be called razer_pwm_pc_fan_controller.
+
 config SENSORS_SL28CPLD
 	tristate "Kontron sl28cpld hardware monitoring driver"
 	depends on MFD_SL28CPLD || COMPILE_TEST
diff --git a/drivers/hwmon/Makefile b/drivers/hwmon/Makefile
index 1229b6b3996d..abf23654a3a5 100644
--- a/drivers/hwmon/Makefile
+++ b/drivers/hwmon/Makefile
@@ -207,6 +207,7 @@ obj-$(CONFIG_SENSORS_PT5161L)	+= pt5161l.o
 obj-$(CONFIG_SENSORS_PWM_FAN)	+= pwm-fan.o
 obj-$(CONFIG_SENSORS_QNAP_MCU_HWMON)	+= qnap-mcu-hwmon.o
 obj-$(CONFIG_SENSORS_RASPBERRYPI_HWMON)	+= raspberrypi-hwmon.o
+obj-$(CONFIG_SENSORS_RAZER_PWM_PC_FAN_CONTROLLER) += razer_pwm_pc_fan_controller.o
 obj-$(CONFIG_SENSORS_SBTSI)	+= sbtsi_temp.o
 obj-$(CONFIG_SENSORS_SCH56XX_COMMON)+= sch56xx-common.o
 obj-$(CONFIG_SENSORS_SCH5627)	+= sch5627.o
diff --git a/drivers/hwmon/razer_pwm_pc_fan_controller.c b/drivers/hwmon/razer_pwm_pc_fan_controller.c
new file mode 100644
index 000000000000..c4b019c3dfc4
--- /dev/null
+++ b/drivers/hwmon/razer_pwm_pc_fan_controller.c
@@ -0,0 +1,563 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Razer PWM PC Fan Controller driver
+ *
+ * Based on a userspace C# driver by Evan Mulawski, a kernel driver
+ * derived from it by SlimRG, and partly on code from the OpenRazer project.
+ *
+ * Copyright (C) 2026 Victor Chernyakin <chernyakin.victor.j@outlook.com>
+ *
+ * As with all Razer device drivers, this driver was developed by reverse
+ * engineering Razer's config program Synapse. The controller's protocol
+ * is still not 100% understood, hence some fields here have funny
+ * names like "always_1".
+ *
+ * This driver was developed against firmware version 1.1.0.0. If you're seeing
+ * issues, one thing to check is whether your firmware version differs.
+ */
+
+#include <linux/cleanup.h>
+#include <linux/debugfs.h>
+#include <linux/delay.h>
+#include <linux/device.h>
+#include <linux/dma-mapping.h>
+#include <linux/hid.h>
+#include <linux/hwmon.h>
+#include <linux/jiffies.h>
+#include <linux/module.h>
+#include <linux/usb.h>
+
+#define RAZER_PWM_CHANNEL_COUNT		8
+
+#define RAZER_PWM_STATUS_BUSY		0x01
+#define RAZER_PWM_STATUS_SUCCESS	0x02
+#define RAZER_PWM_STATUS_ERROR		0x03
+#define RAZER_PWM_STATUS_TIMEDOUT	0x04
+#define RAZER_PWM_STATUS_INVALID	0x05
+
+#define RAZER_PWM_CMD(_command, _payload_len)	\
+	.command = cpu_to_be16(_command),	\
+	.payload_len = (_payload_len)
+
+#define RAZER_PWM_CMD_GET_SERIAL_NUMBER		RAZER_PWM_CMD(0x0082, 16)
+#define RAZER_PWM_CMD_GET_FIRMWARE_VERSION	RAZER_PWM_CMD(0x0087,  4)
+#define RAZER_PWM_CMD_GET_FAN_INFO		RAZER_PWM_CMD(0x00B5, 80)
+#define RAZER_PWM_CMD_SET_CHANNEL_MODE		RAZER_PWM_CMD(0x0D02,  4)
+#define RAZER_PWM_CMD_SET_DUTY_CYCLE		RAZER_PWM_CMD(0x0D0D,  3)
+#define RAZER_PWM_CMD_GET_RPM			RAZER_PWM_CMD(0x0D81,  6)
+
+#define RAZER_PWM_CHANNEL_MODE_MANUAL		0x04
+#define RAZER_PWM_CHANNEL_MODE_QUIET		0x05
+#define RAZER_PWM_CHANNEL_MODE_NORMAL		0x06
+#define RAZER_PWM_CHANNEL_MODE_PERFORMANCE	0x07
+
+#define RAZER_PWM_FAN_TYPE_NOT_PRESENT	0
+#define RAZER_PWM_FAN_TYPE_4WIRE	1
+#define RAZER_PWM_FAN_TYPE_3WIRE	2
+
+struct razer_pwm_firmware_version {
+	u8 major;
+	u8 minor;
+	u8 patch;
+	u8 hotfix;
+};
+
+struct __packed razer_pwm_report {
+	u8 report_id;
+	u8 status;
+	u8 sequence_number;
+	__be16 remaining_count;
+	u8 protocol_type;
+	u8 payload_len;
+	__be16 command;
+	union {
+		u8 payload[80];
+
+		char serial_number[16]; /* ASCII string, null terminated. */
+
+		struct razer_pwm_firmware_version firmware_version;
+
+		struct __packed {
+			u8 always_5; /* Is this why the channels below are + 5? */
+			u8 always_8; /* The number of channels? */
+			u8 fan_type[RAZER_PWM_CHANNEL_COUNT];
+			u8 unused[70];
+		} fan_info;
+
+		struct __packed {
+			u8 always_1;
+			u8 channel_plus_5;
+			u8 percent;
+			u8 unused[77];
+		} set_duty_cycle;
+
+		struct __packed {
+			u8 always_1;
+			u8 channel_plus_5;
+			u8 mode;
+			u8 unused[77];
+		} set_channel_mode;
+
+		struct __packed {
+			u8 always_1;
+			u8 channel_plus_5;
+			__be32 rpm;
+			u8 unused[74];
+		} get_rpm;
+	};
+	u8 checksum;
+	u8 reserved;
+};
+
+static_assert(sizeof(struct razer_pwm_report) == 91);
+
+struct razer_pwm_dev {
+	__dma_from_device_group_begin();
+	struct razer_pwm_report report;
+	__dma_from_device_group_end();
+	struct hid_device *hdev;
+	struct device *hwmon_dev;
+	struct dentry *debugfs;
+	char serial_number[16];
+	struct razer_pwm_firmware_version firmware_version;
+	u8 cached_pwm[RAZER_PWM_CHANNEL_COUNT]; /* [0, 255] */
+	bool cached_pwm_might_be_stale[RAZER_PWM_CHANNEL_COUNT];
+	u8 fan_type[RAZER_PWM_CHANNEL_COUNT];
+	u8 current_sequence_number;
+};
+
+static u8 razer_pwm_compute_checksum(const struct razer_pwm_report *report)
+{
+	u8 checksum = 0;
+
+	/* Not all the report's bytes participate in the checksum. */
+	for (int i = 3; i < 89; i++)
+		checksum ^= ((const u8 *)report)[i];
+
+	return checksum;
+}
+
+static int razer_pwm_send_report(struct razer_pwm_dev *d)
+{
+	unsigned long timeout;
+	int ret;
+
+	++d->current_sequence_number;
+	d->current_sequence_number %= 32;
+
+	d->report.sequence_number = d->current_sequence_number;
+	d->report.checksum = razer_pwm_compute_checksum(&d->report);
+
+	ret = hid_hw_raw_request(d->hdev, 0, (u8 *)&d->report, sizeof(d->report),
+				 HID_FEATURE_REPORT, HID_REQ_SET_REPORT);
+	if (ret < 0)
+		return ret;
+	if (ret != sizeof(d->report))
+		return -EIO;
+
+	timeout = jiffies + msecs_to_jiffies(500);
+	for (;;) {
+		/* Synapse seems to use approximately this delay. */
+		fsleep(10 * USEC_PER_MSEC);
+
+		ret = hid_hw_raw_request(d->hdev, 0,
+					 (u8 *)&d->report, sizeof(d->report),
+					 HID_FEATURE_REPORT, HID_REQ_GET_REPORT);
+		if (ret < 0)
+			return ret;
+		if (ret != sizeof(d->report))
+			return -EIO;
+
+		if (d->report.checksum != razer_pwm_compute_checksum(&d->report))
+			return -EIO;
+
+		if (d->report.sequence_number != d->current_sequence_number ||
+		    d->report.status == RAZER_PWM_STATUS_BUSY) {
+			if (time_after(jiffies, timeout))
+				return -ETIMEDOUT;
+
+			continue;
+		}
+
+		switch (d->report.status) {
+		case RAZER_PWM_STATUS_SUCCESS:
+			return 0;
+		case RAZER_PWM_STATUS_TIMEDOUT:
+			return -ETIMEDOUT;
+		case RAZER_PWM_STATUS_INVALID:
+			return -EINVAL;
+		default:
+			return -EIO;
+		}
+	}
+}
+
+static int razer_pwm_set_pwm(struct razer_pwm_dev *d, u8 channel, u8 val)
+{
+	int ret;
+
+	d->cached_pwm_might_be_stale[channel] = true;
+
+	d->report = (struct razer_pwm_report) {
+		RAZER_PWM_CMD_SET_CHANNEL_MODE,
+		.set_channel_mode = {
+			.always_1 = 1,
+			.channel_plus_5 = channel + 5,
+			.mode = RAZER_PWM_CHANNEL_MODE_MANUAL,
+		},
+	};
+	ret = razer_pwm_send_report(d);
+	if (ret)
+		return ret;
+
+	/*
+	 * The controller's firmware refuses to set any duty cycle lower
+	 * than 33% (it rounds up any lower values to 33%, expect of course for
+	 * the value 0, which disables the fan). Reflect that behaviour here.
+	 */
+	if (val != 0)
+		val = umax(val, 255 / 3);
+
+	d->report = (struct razer_pwm_report) {
+		RAZER_PWM_CMD_SET_DUTY_CYCLE,
+		.set_duty_cycle = {
+			.always_1 = 1,
+			.channel_plus_5 = channel + 5,
+			.percent = DIV_ROUND_CLOSEST(val * 100, 255),
+		},
+	};
+	ret = razer_pwm_send_report(d);
+	if (ret)
+		return ret;
+
+	d->cached_pwm_might_be_stale[channel] = false;
+	d->cached_pwm[channel] = val;
+	return 0;
+}
+
+static int razer_pwm_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
+				u32 attr, int channel, long *val)
+{
+	struct razer_pwm_dev *d = dev_get_drvdata(dev);
+	int ret;
+
+	switch (type) {
+	case hwmon_fan:
+		switch (attr) {
+		case hwmon_fan_input:
+			d->report = (struct razer_pwm_report) {
+				RAZER_PWM_CMD_GET_RPM,
+				.get_rpm = {
+					.always_1 = 1,
+					.channel_plus_5 = channel + 5,
+				},
+			};
+			ret = razer_pwm_send_report(d);
+			if (ret)
+				return ret;
+
+			*val = be32_to_cpu(d->report.get_rpm.rpm);
+			return 0;
+		default:
+			return -EOPNOTSUPP;
+		}
+	case hwmon_pwm:
+		switch (attr) {
+		case hwmon_pwm_input:
+			if (d->cached_pwm_might_be_stale[channel])
+				return -ENODATA;
+
+			*val = d->cached_pwm[channel];
+			return 0;
+		default:
+			return -EOPNOTSUPP;
+		}
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static int razer_pwm_hwmon_write(struct device *dev, enum hwmon_sensor_types type,
+				 u32 attr, int channel, long val)
+{
+	struct razer_pwm_dev *d = dev_get_drvdata(dev);
+
+	switch (type) {
+	case hwmon_pwm:
+		switch (attr) {
+		case hwmon_pwm_input:
+			if (val < 0 || val > 255)
+				return -EINVAL;
+
+			return razer_pwm_set_pwm(d, channel, val);
+		default:
+			return -EOPNOTSUPP;
+		}
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static umode_t razer_pwm_hwmon_is_visible(const void *drvdata,
+					  enum hwmon_sensor_types type,
+					  u32 attr, int channel)
+{
+	const struct razer_pwm_dev *d = drvdata;
+
+	switch (type) {
+	case hwmon_fan:
+		switch (attr) {
+		case hwmon_fan_input:
+			switch (d->fan_type[channel]) {
+			case RAZER_PWM_FAN_TYPE_3WIRE:
+			case RAZER_PWM_FAN_TYPE_4WIRE:
+				return 0444;
+			default:
+				return 0;
+			}
+		default:
+			return 0;
+		}
+	case hwmon_pwm:
+		switch (attr) {
+		case hwmon_pwm_input:
+			switch (d->fan_type[channel]) {
+			case RAZER_PWM_FAN_TYPE_4WIRE:
+				return 0644;
+			default:
+				return 0;
+			}
+		default:
+			return 0;
+		}
+	default:
+		return 0;
+	}
+}
+
+#ifdef CONFIG_DEBUG_FS
+
+static int firmware_version_show(struct seq_file *seqf, void *unused)
+{
+	struct razer_pwm_dev *d = seqf->private;
+
+	seq_printf(seqf, "%u.%u.%u.%u\n",
+		   d->firmware_version.major, d->firmware_version.minor,
+		   d->firmware_version.patch, d->firmware_version.hotfix);
+
+	return 0;
+}
+DEFINE_SHOW_ATTRIBUTE(firmware_version);
+
+static int serial_number_show(struct seq_file *seqf, void *unused)
+{
+	struct razer_pwm_dev *d = seqf->private;
+
+	seq_printf(seqf, "%.*s\n", (int)sizeof(d->serial_number), d->serial_number);
+
+	return 0;
+}
+DEFINE_SHOW_ATTRIBUTE(serial_number);
+
+static void razer_pwm_debugfs_init(struct razer_pwm_dev *d)
+{
+	char dir_name[64];
+	int ret;
+
+	d->report = (struct razer_pwm_report) {
+		RAZER_PWM_CMD_GET_FIRMWARE_VERSION,
+	};
+	ret = razer_pwm_send_report(d);
+	if (ret)
+		return;
+
+	d->firmware_version = d->report.firmware_version;
+
+	d->report = (struct razer_pwm_report) {
+		RAZER_PWM_CMD_GET_SERIAL_NUMBER,
+	};
+	ret = razer_pwm_send_report(d);
+	if (ret)
+		return;
+
+	memcpy(d->serial_number, d->report.serial_number, sizeof(d->serial_number));
+
+	scnprintf(dir_name, sizeof(dir_name), "razer_pwm_pc_fan_controller-%s",
+		  dev_name(&d->hdev->dev));
+	d->debugfs = debugfs_create_dir(dir_name, NULL);
+
+	debugfs_create_file("serial_number", 0444, d->debugfs, d, &serial_number_fops);
+	debugfs_create_file("firmware_version", 0444, d->debugfs, d, &firmware_version_fops);
+}
+
+#else
+
+static void razer_pwm_debugfs_init(struct razer_pwm_dev *d) {}
+
+#endif /* CONFIG_DEBUG_FS */
+
+static const struct hwmon_ops razer_pwm_hwmon_ops = {
+	.is_visible = razer_pwm_hwmon_is_visible,
+	.read = razer_pwm_hwmon_read,
+	.write = razer_pwm_hwmon_write,
+};
+
+static const struct hwmon_channel_info *const razer_pwm_hwmon_info[] = {
+	HWMON_CHANNEL_INFO(fan,
+			   HWMON_F_INPUT, HWMON_F_INPUT,
+			   HWMON_F_INPUT, HWMON_F_INPUT,
+			   HWMON_F_INPUT, HWMON_F_INPUT,
+			   HWMON_F_INPUT, HWMON_F_INPUT),
+	HWMON_CHANNEL_INFO(pwm,
+			   HWMON_PWM_INPUT, HWMON_PWM_INPUT,
+			   HWMON_PWM_INPUT, HWMON_PWM_INPUT,
+			   HWMON_PWM_INPUT, HWMON_PWM_INPUT,
+			   HWMON_PWM_INPUT, HWMON_PWM_INPUT),
+	NULL
+};
+
+static const struct hwmon_chip_info razer_pwm_chip_info = {
+	.ops = &razer_pwm_hwmon_ops,
+	.info = razer_pwm_hwmon_info,
+};
+
+static int razer_pwm_suspend(struct hid_device *hdev, pm_message_t message)
+{
+	return 0;
+}
+
+static void __razer_pwm_resume(struct razer_pwm_dev *d)
+{
+	for (int channel = 0; channel < RAZER_PWM_CHANNEL_COUNT; channel++) {
+		if (d->fan_type[channel] == RAZER_PWM_FAN_TYPE_4WIRE)
+			(void)razer_pwm_set_pwm(d, channel, d->cached_pwm[channel]);
+	}
+}
+
+static int razer_pwm_resume(struct hid_device *hdev)
+{
+	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
+
+	guard(hwmon_lock)(d->hwmon_dev);
+
+	__razer_pwm_resume(d);
+
+	return 0;
+}
+
+static int razer_pwm_probe(struct hid_device *hdev, const struct hid_device_id *id)
+{
+	struct usb_interface *intf;
+	struct razer_pwm_dev *d;
+	int ret;
+
+	if (!hid_is_usb(hdev))
+		return -ENODEV;
+
+	intf = to_usb_interface(hdev->dev.parent);
+	if (intf->cur_altsetting->desc.bInterfaceNumber != 0)
+		return -ENODEV;
+
+	d = devm_kzalloc(&hdev->dev, sizeof(*d), GFP_KERNEL);
+	if (!d)
+		return -ENOMEM;
+
+	d->hdev = hdev;
+	hid_set_drvdata(hdev, d);
+
+	ret = hid_parse(hdev);
+	if (ret)
+		return ret;
+
+	/*
+	 * We keep a PM reference on the controller's usb_device for as long as
+	 * the driver is bound, because fans are important for system health and
+	 * should not be suspended as long as the system is running.
+	 */
+	ret = pm_runtime_resume_and_get(hdev->dev.parent->parent);
+	if (ret)
+		return ret;
+
+	ret = hid_hw_start(hdev, HID_CONNECT_DRIVER);
+	if (ret)
+		goto err_pm_runtime_put;
+
+	d->report = (struct razer_pwm_report) {
+		RAZER_PWM_CMD_GET_FAN_INFO,
+	};
+	ret = razer_pwm_send_report(d);
+	if (ret)
+		goto err_hid_hw_stop;
+
+	memcpy(d->fan_type, d->report.fan_info.fan_type, sizeof(d->fan_type));
+
+	/* Set fans to 50% by default. */
+	memset(d->cached_pwm, 127, sizeof(d->cached_pwm));
+	__razer_pwm_resume(d);
+
+	razer_pwm_debugfs_init(d);
+
+	d->hwmon_dev = hwmon_device_register_with_info(&hdev->dev,
+						       "razer_pwm_pc_fan_controller",
+						       d,
+						       &razer_pwm_chip_info,
+						       NULL);
+	if (IS_ERR(d->hwmon_dev)) {
+		ret = PTR_ERR(d->hwmon_dev);
+		goto err_remove_debugfs;
+	}
+
+	return 0;
+
+err_remove_debugfs:
+	debugfs_remove_recursive(d->debugfs);
+err_hid_hw_stop:
+	hid_hw_stop(hdev);
+err_pm_runtime_put:
+	pm_runtime_put_autosuspend(hdev->dev.parent->parent);
+	return ret;
+}
+
+static void razer_pwm_remove(struct hid_device *hdev)
+{
+	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
+
+	hwmon_device_unregister(d->hwmon_dev);
+	debugfs_remove_recursive(d->debugfs);
+	hid_hw_stop(hdev);
+	pm_runtime_put_autosuspend(hdev->dev.parent->parent);
+}
+
+static const struct hid_device_id razer_pwm_table[] = {
+	{ HID_USB_DEVICE(0x1532, 0x0F3C) },
+	{ }
+};
+MODULE_DEVICE_TABLE(hid, razer_pwm_table);
+
+static struct hid_driver razer_pwm_driver = {
+	.name = "razer_pwm_pc_fan_controller",
+	.id_table = razer_pwm_table,
+	.probe = razer_pwm_probe,
+	.remove = razer_pwm_remove,
+	.suspend = pm_ptr(razer_pwm_suspend),
+	.resume = pm_ptr(razer_pwm_resume),
+	.reset_resume = pm_ptr(razer_pwm_resume),
+};
+
+static int __init razer_pwm_init(void)
+{
+	return hid_register_driver(&razer_pwm_driver);
+}
+
+static void __exit razer_pwm_exit(void)
+{
+	hid_unregister_driver(&razer_pwm_driver);
+}
+
+/* When compiled into the kernel, initialize after the HID bus. */
+late_initcall(razer_pwm_init);
+module_exit(razer_pwm_exit);
+
+MODULE_AUTHOR("Victor Chernyakin <chernyakin.victor.j@outlook.com>");
+MODULE_DESCRIPTION("Razer PWM PC Fan Controller driver");
+MODULE_LICENSE("GPL");
-- 
2.53.0

