Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797203844;
	b=b1o1p9RI99AEwgwPJMr65NEEGB77u/RDNuKLkXpLgCg1xW/GkHyqmrTeRL/sTMuSGFls
	 gfoDqyyGpYGgykxfEcdIY7RboVNE/L2avw2/5TA72vTIxerCFQfSY+1mNtsV2mQ64Yvq7
	 VCLFogGsBqjzMxtljtO8UWhxzpO0Y5Z8yepoPV5q+o3DvZNDk4oe7xM3N08HkeQvus1LE
	 lnKI2DNM8xAmcaQB/8/sbB7R8Tr4oLrPTTLnirh+myXejV6Mlc7Hmdx+vqOihgnRJ+x5Q
	 6xK++DAL3KOtvUUPLZZGLaFLrQlks/IvDv0zFYgTPcRlzWV47mZ3ZKGSCFySI1wc+yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203844;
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
	bh=8k1xElTU54AVrkoh0AtpMaaxgwobAkZxw9dm8XDCe2E=;
	b=w/pV8FsP12iCkFfU29Q51lKO5QB6TU8BgrHft4BHRo0qFMmJUonRJS5/g6IuJpIEpuJ8
	 UlwUyPl/xHj8SK6YTwT80qsFwzZCwtHVZRKIGgwZCZWKVL/E/jtc5V8quQxY9o2ES2x5J
	 Y6eepqezpFPiuXJcso+hsaDWtjvBOgtMOjX5IX1aFxoQQ2pCsHw24qQRN5GL+QI5JG+MY
	 1xBeGSHxsmBuSzPkYR/TUSe5z22+TQmrELcD01gpvuvWlN09K3itUoEdf+dEliKJ6Q2Q7
	 rthONLwm/+IkPAofmQMY4ETmljFXPT4jYNLpjO8jyU/rd12/6Kv1p2MDpoziY55yX6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=isASrUWW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.20
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azolkn19010020.outbound.protection.outlook.com [52.103.23.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 789FA606A31D;
	Sun, 13 Dec 2026 23:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 789FA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=isASrUWW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r1QuA8A3ohVn01GgHIUncXtMoSawMHRcsaZGTDDqFhvKoiY0p9UB4gfyfKYg+SsE7+ieCRWo7XT8XVAz17FpHhmoSpkfgIWvZchkgK0SPNd+hCE6SDCbM+oSG75WgW+pCHA0qD5g48/uNfra0wS3Wwg6GB723iGy2hUH0dNlCGnuAuA8JAUUUE5jYZd1zKy1HzDdmAKomADklXGrXrRZPDIX2S4mBrZYkSC9d6uj/NLeQoNeE/dAMoGofNVHvBt4xgdOjgPvHxPq22mr0+T/ZNY+JRTmrIqNesGRm02y1MGpH7ACgBSl9YyviRDi67mqN9uxCWXJ+mFtvosvgEBO0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8k1xElTU54AVrkoh0AtpMaaxgwobAkZxw9dm8XDCe2E=;
 b=rNxbjl4bSdGnzcCml4/FgByrP0CxuArs84D+NTNb1GFUJEOEoLzDrqgbcqrNghRhqugIVfWEvRvSYM0tW5G5lH8/7OqrEyw2rsRXqOyVJArxSCmlGSKK03bezO2wlPlPRMQaQ0oLtqbqoXhu+oA5+crd6vQFioV0JgUVGPPm2RaiBYUJSgXE7zWwv5f2kC7kUlUvFPxaMG0ekFv+4jLOyg2k8T8x617qk17yL1ePiJlNWZxZMSyFULCZ9xDmvtM4tNyP8XbFZ/tGWWyCHJWp/loHapXKEkEoxVumT+UVOmoOSvPNTOfLG61+Th6R1hBXlle2FLDkoKWot8SLLyhk0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8k1xElTU54AVrkoh0AtpMaaxgwobAkZxw9dm8XDCe2E=;
 b=isASrUWWwf0mtz0OAd9FWaxXfaqZY2uHCQwELt/7TdFH6fSEKVzalHRIz30FBfxOS9PfMXYD6T4JcgX56Qxii4OlJwFHXqgyAza9QTmKBIihZWDMghmH8jsWeDgfl5gxwfDCPkgXRzEVfuezZsU1NLLBcVb2iEn8ELQxhByg/yVa/xptNwB7Nzr/FiszjROOQfaic5KQks3Ek/LSCe5iSfXmd2d4I4rNPonEjmux5rF1Drt9IZLZXEPq+g2zt0dpIsc6Rd6APy8yeJg48MqF6QnMU/44iuL1BaQL+BLqjJVRYNjZcsQuEWDHj8Wn1uwBDYTV9WFdhnRvs6r9ePp65w==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by CYYPR12MB8990.namprd12.prod.outlook.com (2603:10b6:930:ba::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 13 Dec
 2026 23:17:21 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 23:17:21 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v9] hwmon: Add Razer PWM PC Fan Controller driver
Date: Sun, 13 Dec 2026 17:17:12 -0600
Message-ID:
 <SN1PR12MB252815A80EE59C4D8E73065BA5512@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR03CA0281.namprd03.prod.outlook.com
 (2603:10b6:610:e6::16) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261213231713.492073-1-chernyakin.victor.j@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: 08c97171-91bf-406e-0a5c-08df596f3d5e
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|8060799015|19110799012|25010399006|51005399006|4140399003|260925184616899003|15080799012|24021099003|5072599009|12121999013|23021999003|41001999006|24121999003|5062599005|22091999003|1602099012|40105399003|10035399007|26121999007|56899033|440099028|3412199025|4302099013|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?ckBiz/sDZy/uD3uDZIo1S6+x0K+uNJj51Ltxs/WgGVR3uwfX1PB+0ZSB2DEo?=
 =?us-ascii?Q?bwiU4245y1AJByvYObRJnRsC5IkVDIjvC+VWLAy2szz8jy2h+FL1w3z82UZD?=
 =?us-ascii?Q?eCNAdXKS8rPNG4BvLIzTjEH2N2jQmK8z0HFQiVu2pGQNrykAz2a5AK6EqfR7?=
 =?us-ascii?Q?a/O7e3TSRkzzQydJUeA9d8HS2+v+ej2wi2Pai5FJEkT0St1NBt3n1HWUzZE+?=
 =?us-ascii?Q?iYh51BF8ciWCv6060JPpnC8LN70XguXfWtbXZKW64qfHgm/JBEEdhr1n7cxx?=
 =?us-ascii?Q?Xtz7NOY/GBa0CcZ1t/hntYuGZcUrVHT9vBSje2tN9MJ4sxfcRsx+wtn4pTgR?=
 =?us-ascii?Q?IjTk1OxKrd7x4a+zd2tW61LJ1Wp0Xqr77Y3Rb2NKbMn5zEf8Sx7uBGZFcKkL?=
 =?us-ascii?Q?mZpHdYup4PnqxfcHm19jyblqvlwp6Z2v5GStnnPb8/RFHzlemyxAFxy6XC6F?=
 =?us-ascii?Q?r9dxl3KRb06ng6swhBG81MXyVQjDRYVP0f8DpwVupuG49BJGkNkfH60eY5Id?=
 =?us-ascii?Q?EQZnqnyI++L3sfW4RuyuFBlEhuooewmpYe+BNyoUqvzVvoy6omLbvlvEt8YU?=
 =?us-ascii?Q?rG/QQrgEv7O2ylXEW0MnfVnFS6YwvkhO6LGGcOs2kNcgZiZntwr71bnm2iU7?=
 =?us-ascii?Q?rmy4lx2GTh/ckoax8mBsM3aMI/kXbHbO+TIk3Sb7/t8twzPyZ01HMI/hSp5t?=
 =?us-ascii?Q?/RrZVhe2q+/CKAoPqo8bop4TvD9TWSzX2vuf2Z1HprZbEoCphrySHVBSx8F2?=
 =?us-ascii?Q?7x+gyB287ArkMz92HQIkc9WQENr63p9WGOKvr2Ih1gHUlJHfUBJHrBB4hfdl?=
 =?us-ascii?Q?Kdnr2C8hVHbTTbM6Tl54TzQMSILDV80MGcXVGSjbLrVW8eZ/DRlsdUifbJRQ?=
 =?us-ascii?Q?3ye0+SSS+M1FOMEpySKtk0BXTVNWNDvLzr4/X4mDQigJaMi9X7kdRvvFN4Fy?=
 =?us-ascii?Q?85l1BaW0Jc+HyY1Z3HdVfi4i1RXtOSTaIbe9RWETkxUiLHwQMNB6+KmGZdLv?=
 =?us-ascii?Q?wTxJegsZQrgRrao/vzf7Xmc5vmO16urFuz3PAhkNTI0B+AMzRpiYt+8IEl3W?=
 =?us-ascii?Q?AzYT+PFCNiVtHIUpTjSgONGSLHnqbTug3FCk0E+5TqBt5bVseirO7RXrjsIk?=
 =?us-ascii?Q?FhlDXd4NLBM0eLjzSnG9nbrIMWgczmuTdCtw+kyav1ZfkJJxLRTRXfpz1v6w?=
 =?us-ascii?Q?A2hJdVu7Xg7qXWZW?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?bbWXTNe0GFZ9jPWsvl8i7TZv428zaWHW6l9bw/elU6WQi7LoVpZM+JcRgkO0?=
 =?us-ascii?Q?7bw9JB4T6NPKgIcEA5jgWchzDFnlSSeLeQwrzUSe7ObRDYy7Ex35BK82Aebj?=
 =?us-ascii?Q?7bZFbgXDeoHhDyT7fIRYDHUXaBpiAk84Pckv8Ek2XegXpWvcqUGMA3URjKMv?=
 =?us-ascii?Q?nmg0cZulbBzSSxYDLCGl9I/mOt2vlRNZtn3u9bg9Lg+0Wa//Sgi5v0frvN7w?=
 =?us-ascii?Q?UWPWVdYAdHUfR2IRqwTVbYXxZ9h/wfQBbWvOli8rQsc1anLi5eift2x7aMnk?=
 =?us-ascii?Q?8NWot2yR48KfclicHyS3rhl/sHuvfn/FnBNUM6WntXRyXTd1whzK43pgPLGO?=
 =?us-ascii?Q?uJg59axPiHD5H/8R07ih9ltKw6P4wS9sFE2F2t1MYeMMSJKJ2ZscHu5u4rbq?=
 =?us-ascii?Q?bmYavLRh3mieNIF0fd3r3BLnnFp/GJRh78cP8Zo4UKYE1pZe+Mh7+ezVAaM7?=
 =?us-ascii?Q?j+mSHkIa3HoIDXtwrBIh70DNe9+2I3aPotGxPnb8gaSmw6pkt5D3s6pYFpM+?=
 =?us-ascii?Q?ovOjXNlcnDE413knlQDg+QwMRoqQ7eWdCYelB5Lp2WzwhQBP2Sv38RJT8fez?=
 =?us-ascii?Q?usuDcTN/HIi1M0cFDXfmZMXX9wfkodufE/zgbVn+JGrP2c76Xs5Y8CCEZx0T?=
 =?us-ascii?Q?8jeHwV2bQscN7GkkrBAUJRk7mV6/25HYHYEHCA3mzw3CIt97oSt8r3PyHo0/?=
 =?us-ascii?Q?U5jd31CoPYfgBRJNFMdov4aimL/rBoRGOSfAMnj6VMu9vKyb1//ut3Jab4hK?=
 =?us-ascii?Q?633N9CWqD2JAvmq7zWk6dj4iEyftU9RbJ1QkbtvKYtTOJpUeFtRLzSGD/U9t?=
 =?us-ascii?Q?V6ckyCR5vFutiqwA4R6PG/bWQHIUKTBcrW8G0lJ2LtFmFGnFfRXu7PiIWiT+?=
 =?us-ascii?Q?N+rSLvfcuicbzcGZ9mjAV3GRh+bHZN2thu96El243FMdtvCEUGP367aXUjqt?=
 =?us-ascii?Q?ZFfwgUMVUM1w0ILuOsUOhCqIEdEwqZOX36JP8LX7j0Sx9obhzVgP9p9rSEl0?=
 =?us-ascii?Q?OjR97cZ3U1S514o6hPrDnmgIp8y2CU+LwfAzQAJJeLbv0DtnTDzIDMxDvbHt?=
 =?us-ascii?Q?e5qjxHev22jnQmw2wu39/1t5HpYiUrfaoignqqkaU6OvKCc8KzoeKM85arVw?=
 =?us-ascii?Q?oCn2P80z5AgpXl93zFJ48jSfToBkpDDYcjkk8I6Ow+xeimcHLRH8yG0icBrJ?=
 =?us-ascii?Q?zGoHFrzS1zRiYhuPW1h79IYjNH2B0JkAhG9brRI3D/NB7Cigx5FSTewrD/pw?=
 =?us-ascii?Q?6DRgQxoPaQrpKn/6Ijhnj8/XKbg0oDGsEAEPnl8LACqNBHjDk5m3Gt9Ig2hF?=
 =?us-ascii?Q?3CnHsiIT3xDjH2CTkzOhlVkS3MbhLnpvVcYkpXzCBVXRZGN2nMOiFP55aFqG?=
 =?us-ascii?Q?KKwUhh4LIOn4wniFsgCQh0kBWQ33P4X5EZR2BGPbjkCSN5/odw=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 08c97171-91bf-406e-0a5c-08df596f3d5e
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 23:17:21.8109
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB8990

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
Changes in v9:

- Serialized probe(), resume(), and remove() with a static mutex to work
  around the lack of serialization provided by HID

Link to v8: https://lore.kernel.org/SN1PR12MB25287F16F9BC5823598BFB05A5512@SN1PR12MB2528.namprd12.prod.outlook.com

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
 drivers/hwmon/razer_pwm_pc_fan_controller.c   | 585 ++++++++++++++++++
 6 files changed, 649 insertions(+)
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
index 000000000000..673d722e3019
--- /dev/null
+++ b/drivers/hwmon/razer_pwm_pc_fan_controller.c
@@ -0,0 +1,585 @@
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
+#include <linux/mutex.h>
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
+/*
+ * Serializes hid_get/set_drvdata() and razer_pwm_resume() against
+ * razer_pwm_probe() and razer_pwm_remove(), since hid_driver_resume() and
+ * hid_driver_reset_resume() do not hold hdev's device or input locks.
+ * Ideally, this serialization should be implemented in the HID bus itself,
+ * but for now we handle it here in the driver.
+ */
+static DEFINE_MUTEX(razer_pwm_pm_lock);
+
+static int razer_pwm_resume(struct hid_device *hdev)
+{
+	struct razer_pwm_dev *d;
+
+	/*
+	 * hid_hw_power() can trigger a resume before probe finishes
+	 * registering hwmon_dev, and remove can run concurrently with resume.
+	 */
+	guard(mutex)(&razer_pwm_pm_lock);
+
+	d = hid_get_drvdata(hdev);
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
+	scoped_guard(mutex, &razer_pwm_pm_lock)
+		hid_set_drvdata(hdev, d);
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
+	struct razer_pwm_dev *d;
+
+	scoped_guard(mutex, &razer_pwm_pm_lock) {
+		d = hid_get_drvdata(hdev);
+		hid_set_drvdata(hdev, NULL);
+	}
+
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

