Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797187747;
	b=KMgOciSSr5lPttjKY+OEh/5ynDe+/k6gua+Yma0hEg1ADVOGasZLBvvZW4e4d5XW75Ud
	 daWYGa1B/nz7HnIXfNHn8iqQygC+yKDDzIaKqTuqvpAcYXk1ud6wC9YLleTqaDtT09rah
	 yG47Rrt1X6dJ+mfLf6doJ+GNmoorNV6ZsjmZk3cuU+HoKLh5QSOqgxkiHNTDnsGQmqTy9
	 eVPmR9R1LBah4FRd0Yf8kSVZvBvbfoTS9+sWyhhnHK+UDb5oaP+yC7XvWPlJPF3VfTBr0
	 l1oyrXdX3JXn/rPVMBm1/xGUnxh++DgHc3krZEBO94KpHeHV973HrzD2tkph8BrrbJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187747;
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
	bh=0bhSLfPBvHhB3YTplkfgK67Ee98+vkbvMYNxmILEsO0=;
	b=biIZVhq1k4icqkjrZn/yblANBTxjK94cqtt4jlI53yGWACDaXAEwvhvSvLZXT+KgM/g3
	 E9lRvhRh6nPU7YDLVy4RDX5PBvxWnyB5ICPmsRqM/hPDLtsC0P+8ydEm1LQaOt3VQdVUv
	 kbUbWIktRWTYxO8poYJo7vnPNnl9FHKqwcfkgG4RDXgzTwA0Dv6MqScVqAmvH8BIXrJ5E
	 b8H4x80hm5bOeVs4A1ScKnjngjNVjJsJp6Yy7jCzhhcURJLAH+s+HfpEulzv65vxMOdXy
	 xS5oU3Y/KB3Tt8wI/uIDd6S3zp8SlZJdzMUexeM8VVRFBsdF7bbgcu786vWc9IDFenw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=B3xBLmIX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.54
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazolkn19012054.outbound.protection.outlook.com [52.103.2.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4020606A31D;
	Sun, 13 Dec 2026 18:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4020606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=B3xBLmIX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rcO+WpMyAhos78ufRXfTpZupReZ+4iTxZWZiyAuWzl63/zwbd7OQ5M3A+gyOfygp+XSw5G3k6WCJCyIZFCUIofBQx6wcekjbYiBAUQIfxovtinCnO1y+OZQMazNs2d+b9nGUBpvi79hn1dZLREhRcuk7BtdTtM/O1vzEnIG2m38QprVNdemA/R4htqquvXkHASiqF2zw6WYbJ3wYaLyaHjpImuXMDU/EThciFAesyNmN+XPCFJcHPgk7HpTdVrtmbK7mukg9KLOh5TYBHZ/EWxB+t/fnioBCHMfm/+f3C0we2NK7uq6+j3NcSWBuSgAnNR3nzPS+jZ7oRNMdjX4DNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0bhSLfPBvHhB3YTplkfgK67Ee98+vkbvMYNxmILEsO0=;
 b=q1dZ/lShnWK9iT7o74vSfzuPBbQNbX9Ig2vbxf2SHksZZF7Ts3o0sHwvvQEKG7w44nKoa6Y1d1iRUyfRO7ElnvuBHwE+K/cgqXbKi9ccRk3aGMWZ5w+JlgJoiHoh0f7KZsPNLBx1bSjW5RR10657QUOQwmCyvhQ/N0tezP73+xMWm+FcHTz7uIDfjksXboR4Kl4YLHgI5m+535nHpyxFU710so7yQ3FYq9YdjhHrZ809gstXMQodkO6srDdaGN9kjaZxiHyo96kLdhUJUF3AIBjm+/seVW1DMVjw4RFRenl6hgFHPYpAhcil2H7ikhk7Ihx4tMJfs1z+8Xf8Yng5zw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0bhSLfPBvHhB3YTplkfgK67Ee98+vkbvMYNxmILEsO0=;
 b=B3xBLmIXiaXoRIrvZL4WSkz37ffQ0zt3e3GlBdK+3cf9lAV4ztgSurs/hGpx2oMjWkIyb5otPVGqoSYOB8Y9+pIYJHEjSTgbAG8xO56BBwlSDNaTVFK3F9wrTcRZjRAdtmxk89B6wehmAK5eAxuHnte7tP7b/fAxvh5O0qahUtlbTs+xH05j6XWMZ5UX27+P4gx3R49ycbVcsgGCw/Qi7qyubggNsERrhQWuSMv708LnkBm39kjml7xZnls8q40gZFfS+z8D/Z1PjjSarA2tRljLId3hjNr+lJEc33wIjNTihFRnwQygWmUaVHMzmTBwq9C1kcP07Z9UIXVNpp+5SQ==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by PH7PR12MB8014.namprd12.prod.outlook.com (2603:10b6:510:27c::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Sun, 13 Dec
 2026 18:49:04 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 18:49:04 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8] hwmon: Add Razer PWM PC Fan Controller driver
Date: Sun, 13 Dec 2026 12:48:51 -0600
Message-ID:
 <SN1PR12MB25287F16F9BC5823598BFB05A5512@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH8P221CA0019.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:610:25c::23) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261213184852.457129-1-chernyakin.victor.j@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: 8f3b3730-aa7b-45e0-20c0-08df5949c1ed
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|24121999003|22091999003|5062599005|260925184616899003|41001999006|15080799012|5072599009|12121999013|23021999003|25010399006|24021099003|8060799015|19110799012|8022599003|26121999007|3412199025|4302099013|440099028|1602099012|10035399007|3071699003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?+dE5D7R8uDrMHhAZeTIqBW1ckr2rSb11Hzxdfo2BtEbdP7MoC5HWhsy7SoT7?=
 =?us-ascii?Q?tdbBUv/c/+8i/qJGh7rikN1sqJ1q6VjFt9y8W9hO9xSlSUm+i4NmnQt3e6xH?=
 =?us-ascii?Q?W4IzRod5GZ1ADtSPrr62JGEZfDTFCvadVuMvPlROVNxbxg7GGeC0pLMGyRjt?=
 =?us-ascii?Q?uQYUhaFNtoY+xf8q7G7W/5kTya9DR+zoYHNvz7r89TZpLXkcnPTDCaADEklP?=
 =?us-ascii?Q?cGl3gIa4DaLDAggXqNxd1x4CUZrlbwtRGxvg+ZbjpoPYZkFQfeOOozg4HHc2?=
 =?us-ascii?Q?CdcAsYir6js7OYCZv361CGwL9srh0yEG9k4KWLgqQbjekpV3yHy4dipmZiA5?=
 =?us-ascii?Q?2QLU1EOVYsu0CP0cYO4AjeE9LPCR0i+FaPGytOruFp0ba5feVGF9+qcIYRTX?=
 =?us-ascii?Q?7r9Cm52nIbJ+1f7JdaVPaiGTpQXcxZpMPs9ej7XSu86Pb1Kwbjam1qfSkALC?=
 =?us-ascii?Q?iy2vDd6KwsAn0a37G1zHfE6DPJfvrDHJnoWqE3fhQE5Rf74NrcO3iJElP5td?=
 =?us-ascii?Q?qAGB0GcXoAkgmFBXJIYx6MSimRDp5K0J1hNq3iQTcnTT1nKVs3pbwC83gBGp?=
 =?us-ascii?Q?slluaIoreWaxx2E6dmcOELQmb/3zWKHAXm8IQlPDHaeOzfrbUbtM029twgt/?=
 =?us-ascii?Q?8IUo6Wh2RjPGrnf9XpeedGZQhTm2q0pJUrzbscIAsAk0LVni/zA96yTOWOsn?=
 =?us-ascii?Q?wH0emAghdw29GFV6eKPgvXT2b8ZtL2s7zA4IQtybCLOsTbTPl+9MzqpPWzj5?=
 =?us-ascii?Q?dUdX7QrKmHiCj9G+vHrXtcpfrsIXcwqHkWQ8NLcRHg2GNfL3LyQanUqUXMbS?=
 =?us-ascii?Q?LInCD6ROKitBfQV45Vy+CxVluFsh3/oUnM3ubMX4euwXMrLJzf8lk6Tt0Upy?=
 =?us-ascii?Q?5+Ge8vm3WwMhA+2OfLCLsqbVffg9FSPj71EIOkVMECjZTg9KbfnPsZuz4NA9?=
 =?us-ascii?Q?f0MU5H7rPudyBjVACCEqmPnIZfCFMtodB+YWjkRVskrbqwrhngiEwqZ2Nq0I?=
 =?us-ascii?Q?4ceIcg847N8wlA7fdvnbg5+ZgknixsKhk8alfanieF3ne3vWczoCiYND7Gcd?=
 =?us-ascii?Q?dQ3k6bfW3uVkH44RIeO3IUhWmE2topAvelAvDvtAwv9LyYEMyalJSEOthT/7?=
 =?us-ascii?Q?aPUN/XJxqLq1BTEkJKYvep9T8AX5dgaeDut9a0XOMX0cryd9jm7ZOyB6a32s?=
 =?us-ascii?Q?1v0cOdTUgfG0A6ai?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tqy15gNN4F5RmmthmeYei4OXHryqixmU7FvD1mGxSmyfLUROFGqPu0wzck6E?=
 =?us-ascii?Q?SWX22lFUD9PhYnUgWB0jPnYNOdxsmQgdD/lx272KxPSywrkbVN/fxR60v3re?=
 =?us-ascii?Q?+gMB/t/98ORnFOjOu2z8/Qw31LGwPi5UcCYlM9VDL9++R7Xr7/EJRGcgI2Pb?=
 =?us-ascii?Q?i/I/Rq0XpOoqs394feo7Z8RdUbFdbcYtXY0DPobLXbitErBheAB20icIIEL0?=
 =?us-ascii?Q?LtR1x+v4FqNyW0XGaD9ulboVdjj/wvEQM24RcuDj22PMVp1IiHji/1z1DW+U?=
 =?us-ascii?Q?J8x9j0YBfKzxMD7ZcpB9GRbN6F6r3S63xSAcHrUjQQTgZ/ZYtZGhsrwXWzFe?=
 =?us-ascii?Q?Ku3TnpkDpcpoKHhXTn3bnFqa5gGsgriHLZ6rV6GMSNu8hDm5u5KkkFR8ugdS?=
 =?us-ascii?Q?WDbLcw2R40nIaofGq8hstZTxuEWLKa6fEx6Yom/pUS5pHI4rIKmzsE5RbL68?=
 =?us-ascii?Q?JjS953vCm8jTzKgzQHHrMKOAR5bmsPK+AbV8mVcZoEqZlFzBO2uJLuqSvNkR?=
 =?us-ascii?Q?OhWSVWcYHcGcf+r8260Jq1xmm5NbvQha1SL8vgQxLgK//gVxMHkNUaT7wA/C?=
 =?us-ascii?Q?diEZGoQdcQP327ZwQsROZ7uj1q1bKM9RB7YE13SWq3mcsGiNlbC8CyC18z2l?=
 =?us-ascii?Q?Ke8s9DTaEz4/LG4UzlerEXo2blgsdRNV9RtuqqD1BHrv3C/cC8T9IzYI373M?=
 =?us-ascii?Q?8h+9L/fjCiZ0kgF5EbF426qA7gNML5JYgOzS+n7vCymQ2F1+264gc3ritHb2?=
 =?us-ascii?Q?TjrzV8mjpOaf9mZlQIb6s3JlR36moxS+Agq0KoezvYT31vOCvk1n0YeGSZ7q?=
 =?us-ascii?Q?JhXetkra1HnrciXEvVg51RsyaI+4+g5ovGbgIPwyavaFeAf1lGTA9MDUbi+l?=
 =?us-ascii?Q?HJg5UWoWmKOmEwMzJOwNVjiA1JqkqKGQH2NWomUHWM4Vs0OwiJxRZTDO3H/w?=
 =?us-ascii?Q?mXp9tjKQYpIiJjCvMhwxLv0LDph+75kjPDsmvqlBdQ6Xy5ok62QkhBulrjP4?=
 =?us-ascii?Q?tEW/q+81z16/hkWuVqZSF3SQbtSZHmrRY8p4E+1ty+zA229l0WjXLIiBb7C5?=
 =?us-ascii?Q?hN9oErv/Dv+JZTmKbbCmkjI56vJ+pUKcryN7a/t+SFBgHKPJ9bIvZOAjJw5c?=
 =?us-ascii?Q?7zo2EkqZnU9tLrEGNqQsrqdjOTrWxtq6bw6T/rukyUbAHjoIo3WX+3RsJAjS?=
 =?us-ascii?Q?FkrXCEfBIewga4NGJt7qfdXXMfMlj8DhCzNRg+YD71YJGR+Wu5XOEdd7e0fw?=
 =?us-ascii?Q?fh7vNSCksqW0s/Dy259aTOEcKiJtN1dMtiqw/eYjiOywd6XuErIhhbmw88kG?=
 =?us-ascii?Q?rZki9WqUhZJgQHMU8HY5e/SwL76OUY9ALCL409N9LnjUadMzCv3CcsqJMMqH?=
 =?us-ascii?Q?zcY1pVKY9cgkCPr2YamcE98zyk+lotZoMe2RWsXgwHTCn3Iajg=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f3b3730-aa7b-45e0-20c0-08df5949c1ed
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 18:49:04.6439
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB8014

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
Changes in v8:

- Reverted v7, it was also the wrong approach.
- Made resume() a noop until we've called hid_set_drvdata, and only
  call hid_set_drvdata at the end of probe()

Link to v7: https://lore.kernel.org/SN1PR12MB25285BEAE784C35DE6B4CBBBA5512@SN1PR12MB2528.namprd12.prod.outlook.com

--
Changes in v7:

- Reverted v6, it didn't do what I thought it did.
- Switched to setting the razer_pwm_driver.driver.pm instead
  of razer_pwm_driver.{suspend,resume,reset_resume}

Link to v6: https://lore.kernel.org/SN1PR12MB25284B286818EC8F2C86779AA5512@SN1PR12MB2528.namprd12.prod.outlook.com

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
 drivers/hwmon/razer_pwm_pc_fan_controller.c   | 566 ++++++++++++++++++
 6 files changed, 630 insertions(+)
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
index 000000000000..8e2aab6663f0
--- /dev/null
+++ b/drivers/hwmon/razer_pwm_pc_fan_controller.c
@@ -0,0 +1,566 @@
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
+#include <linux/debugfs.h>
+#include <linux/delay.h>
+#include <linux/device.h>
+#include <linux/dma-mapping.h>
+#include <linux/hid.h>
+#include <linux/hwmon.h>
+#include <linux/jiffies.h>
+#include <linux/module.h>
+#include <linux/pm.h>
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
+	/*
+	 * hid_hw_power() can trigger a resume before probe finishes
+	 * registering hwmon_dev or while remove is tearing down the device.
+	 */
+	if (!d)
+		return 0;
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
+	d = devm_kzalloc_obj(&hdev->dev, *d);
+	if (!d)
+		return -ENOMEM;
+
+	d->hdev = hdev;
+
+	ret = hid_parse(hdev);
+	if (ret)
+		return ret;
+
+	/*
+	 * We keep the controller fully powered for as long as the driver
+	 * is bound, because fans are important for system health and should
+	 * not be suspended as long as the system is running.
+	 */
+	ret = hid_hw_power(hdev, PM_HINT_FULLON);
+	if (ret)
+		return ret;
+
+	ret = hid_hw_start(hdev, HID_CONNECT_DRIVER);
+	if (ret)
+		goto err_hid_hw_power;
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
+	hid_set_drvdata(hdev, d);
+
+	return 0;
+
+err_remove_debugfs:
+	debugfs_remove_recursive(d->debugfs);
+err_hid_hw_stop:
+	hid_hw_stop(hdev);
+err_hid_hw_power:
+	hid_hw_power(hdev, PM_HINT_NORMAL);
+	return ret;
+}
+
+static void razer_pwm_remove(struct hid_device *hdev)
+{
+	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
+
+	hid_set_drvdata(hdev, NULL);
+	hwmon_device_unregister(d->hwmon_dev);
+	debugfs_remove_recursive(d->debugfs);
+	hid_hw_stop(hdev);
+	hid_hw_power(hdev, PM_HINT_NORMAL);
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

