Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797027189;
	b=z9DPwKktHBMLCrm1Qe8d8iJQsKnlS/cYlZqsUHgB/hDgdb+3SJ8FEx6SkG94VhtXhBT7
	 BSyx/KuAmm1nKOe+Ygg6TqgCcddcqZizyuirO5qcmvgU6UEFOCFjQd86moRKKALLqqsgv
	 Cq2+Dww2jy8npESkGw02oOt+bZQdk9JNEcwsZMEdf4+E87WWm8FEMRtrdMpfvhlCt6kzh
	 +Kz0vfhe8Kn/hTiOMr9Gqv/XbEOOevSw3KKhqUbmujHSUa/fmgY966Oy4AFVK+8IegadG
	 eHY7lzo5khWYY0W/9casKpbjpMbh9Dpf6eRyZcYIjwBwOpDH1uzCCUPK2z83i1MNNCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027189;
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
	bh=rhyKusgGK26jqo7KLYZDVzBRVbo4RvWEEjmdQaY7G7s=;
	b=VL0UjWpAIhsrC9hSp65G0waHdzz8pn0uGrhpqNurgplbbM2XNXjP0IXR2/rjp37o9JwR
	 g4g8pAEsjxuwvNzaP12Qw40ghSfI0cYYsgsLMELtqIAMUrQGLmQkbP0LTZDsddvgy33ko
	 pGKdo7RZW1iuARHbYm5T16KI4o2Qj79lJZKi1Mh6QOPvnOlOZNvdDu7SDYmXeT6AZ07Zr
	 JPfoR9iEFVeu2oQ6QaWW42L8Y1cNJOCrvNuQnxPAp9dk4sNfgoHx1ExRCiRqPAiw+sH/H
	 ciDfPNYwTqoKeG+W0u+9r+URXOcdKFPAYjcVqGWFY/skueyjlrB9bktLg1+DbYhtE5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=QOIdhMws;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.1
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazolkn19010001.outbound.protection.outlook.com [52.103.2.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD568606A31A;
	Fri, 11 Dec 2026 22:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD568606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=QOIdhMws
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QehklACvAfO0V4eSC8T7foeUO9CGQw5fLQ2mPOOOM2WcCQbJRn5P3eG4bTKnm79hNQYpSjUqjKdlY89mwvmQhlI2IZ5+4oLcj+HrPFxhRQHckPSdUSDcn2T95COsxfCD1amFXgrwTIo0pKq/+2ajmwOtrNU+BiN+AAZPqy/4yIf9KJFWj1RsvkBSEetR5lsVvF56EXY/SqZp0fj+jfZ4Ujk4DJFwaXUbTNf+P9af6qQLGBm7FIW2eFdDYT6vH/cdLGTReloVqvXJlwqxhPZLrwA5Fl99cYOmFgxuG23jRTAiTSmB28pj0lv5dxiFxprNiyNE/a+YtECu45YD6or8Ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rhyKusgGK26jqo7KLYZDVzBRVbo4RvWEEjmdQaY7G7s=;
 b=ZtVkYiKFbqa1goluSJrfmnRynS4y/ul/ccsJSJylUxjEtgwKN8HkNdxKPKWPtmaOlmIXNz+fDgEFnuVhu1povqnSzmenhP+iW6onycglABJ7YPAy0MbnjQ+7vnSmoKXVbk02qRRAmFvxvpNfFdA9ZXFst93DXiP24rzk7JGx7Tv/+1+eYBIIAaRVVMa5/gRkBrDXAmf06xUPdemDVTEhmXw2hX591n2eYq6AHa0HUf4XrRE69+2gRdSN6TAx2Td/X1h05/lrodqQaIyroer//kM2In6bL89frx0mfRot0rFw4EpB9DFVEe5XjfZTHTFAClKqQWPCBR2VfcWLqBT4rw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rhyKusgGK26jqo7KLYZDVzBRVbo4RvWEEjmdQaY7G7s=;
 b=QOIdhMws/wht2vT+Meg7P7VHQ6arxm/tC/Jwy0GLB708DECi+J52tiZhXpJbcJYtE9JrO8uV/L89bi/oG76rAuUGqihoMcHNuY5klBIUAOq1iG0Xao0Hcx/Cxqci83jNzrk3/xepB3hwKfJ6LdVBfRCQvNDjREl/EV813CLIQ6ZBd+SujMApA2ViAZBw87bAsBd9V7KYy4GH5ctKghdyQRY47r38jzzlJVavYpncZ7v1mzXfQ1JIJyjU8tNrlzMsl4qMoYI8dfsX65A0QBkuFgov7Tqn4odz0TSFTzImb3xYk9BNvdnvA5uwNcFaO4XvFPAZsS4lObuqRRDYI6mnaQ==
Received: from MW2PR12MB2523.namprd12.prod.outlook.com (2603:10b6:907:11::22)
 by PH8PR12MB6988.namprd12.prod.outlook.com (2603:10b6:510:1bf::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 22:13:06 +0000
Received: from MW2PR12MB2523.namprd12.prod.outlook.com
 ([fe80::336b:c57a:e118:4352]) by MW2PR12MB2523.namprd12.prod.outlook.com
 ([fe80::336b:c57a:e118:4352%4]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 22:13:06 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4] hwmon: Add Razer PWM PC Fan Controller driver
Date: Fri, 11 Dec 2026 16:12:50 -0600
Message-ID:
 <MW2PR12MB25233A60C1A04F42E3663EF7A5532@MW2PR12MB2523.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH2PR02CA0027.namprd02.prod.outlook.com
 (2603:10b6:610:4e::37) To MW2PR12MB2523.namprd12.prod.outlook.com
 (2603:10b6:907:11::22)
X-Microsoft-Original-Message-ID:
 <20261211221252.333524-1-chernyakin.victor.j@outlook.com>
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
X-MS-TrafficTypeDiagnostic: MW2PR12MB2523:EE_|PH8PR12MB6988:EE_
X-MS-Office365-Filtering-Correlation-Id: a4d549ec-3642-4b4a-88b3-08df57d3ee30
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|41001999006|5072599009|5062599005|24121999003|15080799012|23021999003|12121999013|24021099003|22091999003|8022599003|260925184616899003|19110799012|8060799015|25010399006|440099028|3412199025|4302099013|26121999007|10035399007|3071699003|1602099012|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?EDuGEXzsCNUtx6cvpc5npx2NpkXwSZaoN3FIiHMApEUVmlPsyi3Elc2eZZRn?=
 =?us-ascii?Q?7EGj76S7E8/HL0ngGSh+s0a2+lg9jpFg0PvxDI/n/T7hmY4/sHqcbzKZQncG?=
 =?us-ascii?Q?7MENl3/E8vbo09K7VT0XH4zni69Zijqiq6ZnLRUDM7Cc7DMjDLfFU6GnYQbU?=
 =?us-ascii?Q?Tx9ZQ+2RK9W4mWd2ATvjzWt9FYsOD2FirnNwiDuFD6hUjKDa3F4MA7VgNgHB?=
 =?us-ascii?Q?lWrhK8dzJbUpxE+KboxB0/Iw+86v65S85G+6Yz9dtycDaCXJgQ10CNSqrVFv?=
 =?us-ascii?Q?Th6NdI3gUwWNA9umS2ZWdge+SvA+BlLe3zd0DSkfcqj/Bb33q4wod1PY9hoH?=
 =?us-ascii?Q?cQznoU/OcEM4LWZ6ffVrrNMA4A7WTvNiOrZ/XO1ivhRAFZd1aoYN6iGCU8lH?=
 =?us-ascii?Q?u+bCN6McTP4Sl5mgotkHUu5VqJUhVvWRj0H6c3iEY9zxjNq4DnfRPYw1Rx7C?=
 =?us-ascii?Q?Q90wu1BH/05cGC0gwarkZJxLN3xxW/LoDqiaDKhdje4qbstaARhFKGNX9TQC?=
 =?us-ascii?Q?PrRW1ZiBcThnG49G2Me8OWrHvsIpj+e8cd4DhqR00iH5Wxk+kJDhSxCIwkWd?=
 =?us-ascii?Q?es8/rCSZvf1bfCnzerzi0TgErX9kxEAP7Jt0v0Y45wU5R80vBh8N4i9v6irp?=
 =?us-ascii?Q?+yIIn66Pln58rnT9VM7P5NlmJEr0LMzNoRlrx1ZwZfGWGgJJuCw8SvJlFqEl?=
 =?us-ascii?Q?2UdTi/3ryHQ4IzZqDE36P1Tuh6aAsq7yagr8QnIfVeWBSQAVzHh3aWjC1FXe?=
 =?us-ascii?Q?Sl4qNgFvExBcjC0Ws+GsMijEcXHJAPj9tJEm+x0PX4A2ebRkhmhqYPvsohhl?=
 =?us-ascii?Q?JbK5mBPwMaHCioquoM7NbsvgNM76HJS6K4Yr2GXS34ypm/1EFE6nkYCBkZsU?=
 =?us-ascii?Q?+hInRtdDt1LhkFudr4VenEsdpxcKLniUVMRC7FQcFNBMrMqZocr8b/Z6tKMz?=
 =?us-ascii?Q?Lb63gj7jnBnQ7kSKJcn2cg85FoxZfOY5urb44IkzjEDt2bPMCVttmj4H7+j/?=
 =?us-ascii?Q?EHhBAXBtSttO57TJHBbWZ5IJg3KXA9a/8DNBnvngu+du9/LDj4jAKYvV2Xsf?=
 =?us-ascii?Q?YGft3h4AmGDyUnWU52ARFzoNt5t2ExXCzLi5LiQMgJRpMO7l2t8IZqhfSr26?=
 =?us-ascii?Q?xmLc+0l5D9jSbudDqOlue9jNmkof93mD7SIrH60/TPADWVZz5gvX5KwmN7Fl?=
 =?us-ascii?Q?7eXtzasYsrrudifK?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?N2mtgj78Y31CVWzxoAThfqB7NkQY+XSzqZ1lzeB1dX4pjmubQB46IF3qNAMg?=
 =?us-ascii?Q?MlaYwC8eF2HL+IKtPHbwUxNGbidCXbnw9dJ7KfmWjr9FDZFtPlgQgL73yrN6?=
 =?us-ascii?Q?6OFM8L4yIWV4rFnk0xoTDO+VX4eiay09/Tozx2zWnIdU2T0iZeq7aDgvO54L?=
 =?us-ascii?Q?SKZbARme/27JUbeMqLZiaoX9rRKF6wLkieKRZ20j7qxnImW1BIut8weZGNsa?=
 =?us-ascii?Q?QKwf3kAEpPBTzeQly+EA3lR/Y4BS6iTnX20vCiYMHffZ3Lm1lE4G6iUBsq73?=
 =?us-ascii?Q?H/+9rnWtsrzzqSZqRGz5ndn95sasrv1BJ1B1X3TjGw8Cgmwk5E1TBPH3BkZy?=
 =?us-ascii?Q?6K938BuGPvtDITQpe0xfQP+2cqrXZm4r63zB8itUtrLb4mkZP8vvskIe4B+n?=
 =?us-ascii?Q?AfvaxRJU1dijQt0QBIzgA63dAIJf0ARlGiHSLSkQ6W0mHWwan9mh5Q5fFWyM?=
 =?us-ascii?Q?hFnQ+sawY8T+q8gQ79oEgBWAtXZbEUaF9VIoSJe6dkQUhfOjnZtEcn8mUVM7?=
 =?us-ascii?Q?I781AHPRo5mduuJq2DJh7GMow3jyofHNZOpT+LMQaycsk/SkS0lcuxVPZxP3?=
 =?us-ascii?Q?w0K8d21PTyfYNZWXqCH/27uZdTCoanpWW7iysBTyLL4utOTzbaAagF+/IWuF?=
 =?us-ascii?Q?wpas0AZFcfJcgFsS9v6huSOgJ3a9Sz1ee048RgezreOc30Bi6n0QX4plyg4a?=
 =?us-ascii?Q?glIJVVrfk2LT54KU7tfrhqN0schJJe4W91PdMZPKnK7ZfehsAp0+4ITjrnzm?=
 =?us-ascii?Q?3oT3jluu74lasc1U97fTuy0wFKePlyCytkk0MKOvNOkczXLvC5dqdzsXjClu?=
 =?us-ascii?Q?FZDNWVBpF8g7so9ukWMDe+2lfR+OXhmX0cnXF8QlUSvSON7u7rk6bOBqOHr7?=
 =?us-ascii?Q?wkPbJc7qnfJF2JX4xapTNNB8yGnJuporW1dyy5W8na9OHnVaRzkicm7/W19s?=
 =?us-ascii?Q?0pewrqHKVbwP/n6Izce/Cuzll9N2NHDLwF/TW2H27F+El/d6g/HmHAdbhEfz?=
 =?us-ascii?Q?teYXvpsWZ6M8AOVSA7fFfMNxgKB2lrirsUQkz5DIBJxh0cYaPMP65yU1/0g6?=
 =?us-ascii?Q?HryJffpacwAr6E9d0QqfwpDlC5KW9mMBCZOabP4G4YoL8DZY613sbjMyQpdc?=
 =?us-ascii?Q?OwQQRf5XRKlZ6gTizL7YqpfZxq3v9FOT995mBHk+7oIP1apW3Fz9G7HNJeXU?=
 =?us-ascii?Q?Qt0vP+gP7httdAV0+MOJun9W6HiieeJ0eHvP1a48aJKZwf/OqeGmyPckC+Sv?=
 =?us-ascii?Q?TLUTIlMPG45/OKOq0QsUVIy4/nplwT6H1yVCZdggcobFIRtPAKZcYsEYxX1x?=
 =?us-ascii?Q?uY+sL1S2UpAgDDbItDeD8Uk/uyY6szsWriPs7362k9l8zQN+PFTC1m48FU9j?=
 =?us-ascii?Q?Y34xvm0a+vfCPprJ5L9CgLcpb+fUTaN7YcdiDHevA37b4jau/w=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a4d549ec-3642-4b4a-88b3-08df57d3ee30
X-MS-Exchange-CrossTenant-AuthSource: MW2PR12MB2523.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 22:13:06.5862
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6988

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

Tested by manually poking sysfs attributes, and in CoolerControl.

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
 drivers/hwmon/razer_pwm_pc_fan_controller.c   | 555 ++++++++++++++++++
 6 files changed, 619 insertions(+)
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
index 000000000000..df74b18b1ca4
--- /dev/null
+++ b/drivers/hwmon/razer_pwm_pc_fan_controller.c
@@ -0,0 +1,555 @@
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
+static int razer_pwm_resume(struct hid_device *hdev)
+{
+	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
+
+	for (int channel = 0; channel < RAZER_PWM_CHANNEL_COUNT; channel++) {
+		if (d->fan_type[channel] == RAZER_PWM_FAN_TYPE_4WIRE)
+			(void)razer_pwm_set_pwm(d, channel, d->cached_pwm[channel]);
+	}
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
+	razer_pwm_resume(hdev);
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
+err_hid_hw_power:
+	hid_hw_power(hdev, PM_HINT_NORMAL);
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

