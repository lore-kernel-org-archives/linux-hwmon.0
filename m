Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797937877;
	b=L492HGSaKD9u3EiW44bliju6ZfqYZdgXHbA8Zl2DIW3ly/o3/73lK922PuxZZRI/hOtD
	 wVzWZybNrtc5CS5H/+a4uWDLjGSpM4zuH1ujjHhGfdd1wRH2WdaZwLukZqByAQWRZ/5fl
	 SVTAVRwVL/hznK2fOooZVZldWftORVWWnVRSSyu1Vez3uiZ0H0ofCAgtbokUbtrviLWJJ
	 Q8eBTZ0AxUhtLv+r6s1FuIV0l9Mqnwi4X01ElJLr88CpmIUd20YTGEQOBds77iiZxsh9f
	 TuIOpnh3UvwKrjgCWRQIHrccCkpQ15vU4zh82dINCwS5RSboK2XiwPPLGYCb8dEkQkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937877;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=zwfQ8JzA6p4oLhqboqv6MMLYuGutBuNNRZm57nfVSXY=;
	b=BV/FdhH725pG2wyx7d/wSi/xSZD+MJBYdCRrP49BoiBIpMnXeseakaUmWq+0grevhGC0
	 wDJKAk56C6W6nZYpgTMHOQfpn7s9Sb0RFk/eGxGoHY6RbgE2LM7h0dnUFXmBNqYZPwP39
	 xR5KUg+Wrh2aHJGITv/Sw85AHgrutlOo8+DI5T7nBAyWWHOUNlBmvnwzjAITjibj7Jh9H
	 rqZ3RuwHNMW1KO9TTTGuZZjuxMtdo2Q86S+vIxkaTpRwJayUmTKq8gNloygD6vknYFInn
	 sgG8krB8IjJbrXzcpgnDv2w8DoxVErU/py9fNWAp+NIU/dWyfXUmF8PKvzd+Rew64Xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vTcgbnXN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.35
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011035.outbound.protection.outlook.com [52.101.52.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7914C606A33C;
	Tue, 22 Dec 2026 11:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7914C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vTcgbnXN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XAhstaYSQ0JdeGn/f/kJ51jJ0SaGyjKAT8cus8emUNby6VUYfm3t4kMujZIxfMdBO5fKpiTaMpM3r1U2eIEaSFpI+ZeFlEvux5IH1L2Zt6NDdOHGq4Mh9jCZtBnPoxXV1aDiLgAvoTyeRcbIQj7so24bT0odDW/zdh6vKjMkYTVXcoGiVpYLGcZwVnHBoQNplWrKiS1OSKwR5EcyajG3UI+Iono7slT0Ti1UOfvLA0m3oQJ37G3RfFpT7oJNdbbFpLG2/q9VeVRrHWLpymoA/CmdQAQr5qcjQD81nTjkLS9HBEGkAVO8wI9OtipEDKxze8bsTPjfBG1lmGq7VolbDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zwfQ8JzA6p4oLhqboqv6MMLYuGutBuNNRZm57nfVSXY=;
 b=P7TV9T8C2pQea1M3p49sKj0G5Wdc/rUODvvciw7uIPRV4FnYeQSdBY4wGW+0eFuV5dCL61EZ46OtLzwpinrfXD5PjdoX+37nraaPHhUGX2GkrB0kpKz/dUMfsMPNrnRa7X275gt5ImrMN5wRMTqDj39uuiT9Gb5XaEs1Pck1v4If0ABWfczPQrROgaltxmdqD7I/wTGM+HmLffRSq204QY3+QjfO3vDibYBco7IXgb0SMWoF3+e98z2OI/e0G15ScJZRZH9VNbr9hev9rt6OrCCuub5/KClIdtl4bPyrNBjwHTJn9h1kPQ5dUWjRYJD8J6hN4/NwGfl7mxXxcIMP5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zwfQ8JzA6p4oLhqboqv6MMLYuGutBuNNRZm57nfVSXY=;
 b=vTcgbnXNa9Spi6e9RYsP3cVBmEulK/JQEN/ge7xeMghXa/qlQkskIIiMQXlK61XyDK+jq+ImuW9ozG2Uh8FwaA41pKX94nZFuTpUlXOs9l7wCRK1faj0mdkQ8yYfTQeGty4aS0A0/FH1cxBs5FMQsbx0VRBK1qyNLQHAT30gt+0=
Received: from CH5PR04CA0017.namprd04.prod.outlook.com (2603:10b6:610:1f4::17)
 by IA1PR12MB6649.namprd12.prod.outlook.com (2603:10b6:208:3a2::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Tue, 22 Dec
 2026 11:11:11 +0000
Received: from CH01EPF000BE945.namprd02.prod.outlook.com
 (2603:10b6:610:1f4:cafe::59) by CH5PR04CA0017.outlook.office365.com
 (2603:10b6:610:1f4::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 11:11:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH01EPF000BE945.mail.protection.outlook.com (10.167.244.137) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 11:11:11 +0000
Received: from dcsm-trdripper1.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 05:11:06 -0600
From: Akshay Gupta <Akshay.Gupta@amd.com>
To: <linux-hwmon@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
CC: <linux@roeck-us.net>, <robh@kernel.org>, <krzk+dt@kernel.org>,
	<conor+dt@kernel.org>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <arnd@arndb.de>, <gregkh@linuxfoundation.org>,
	<naveenkrishna.chatradhi@amd.com>, <Anand.Umarji@amd.com>, Prathima Lk
	<Prathima.Lk@amd.com>, Akshay Gupta <Akshay.Gupta@amd.com>
Subject: [PATCH v2 4/4] Documentation: hwmon: document DIMM thermal sensor channels
Date: Tue, 22 Dec 2026 16:40:12 +0530
Message-ID: <20261222111012.35092-5-Akshay.Gupta@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222111012.35092-1-Akshay.Gupta@amd.com>
References: <20261222111012.35092-1-Akshay.Gupta@amd.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE945:EE_|IA1PR12MB6649:EE_
X-MS-Office365-Filtering-Correlation-Id: 0a899420-b1de-4be9-c797-08df601c4916
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|1800799024|7416014|376014|36860700016|56012099006|11063799006|261009223027099003|3023799007|18002099003|22082099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Xf3+pXASL48No8RSpgdUSi0N9bbGOUNlcACpRKgz+dkn/wiS3tuzyOvGUbKttNW9BFfanmrqhfKwd3o2/pA9P/HivvrBbnI5IcxGpqa1+GBOSpXZF3Ncugpx9k4WSGOogHGm5cHY4qH4EiHuKHob89fMjwYO0iCS2SWfZeb3G6J15xXibK7Yr4GV3JbmW6Sr4FRXYNa4tdNYnhnKzFxpg+AHLDWISYjXKPfsPOA2udQYNJ3uFvmj7KM3y7QizvZIFnjed19lUebiMgC8MzXH/2ZclqOoF3k7TrVtLysQJkXey+jUyKRPoV+LS2gvpcKWebRA0zI8aU6EisFrpRWzRG281j92sLlMhZx1cMiGxuRXT4NGy/RXbgIHIOtq/60nKy5buikWBrOy3jOmrtmiRu5l4usGW9uoVHRyoOW23yw8AYDeXR69QZpcOdE1llfT0UICVgG0WfzUDc9gQTUNw0l1vTtVgSm/+YBG2xJeTpVhZrDL5jZCnOtbKPIGcIC+RmWIJ6nsYPD8qzhOHvM8m/04+yKcgxMip6BBlcnfdr5rrpawP6QEle3cRYl0WAZc1m5QIQnDKc2OSgstSyHNV5RkgI9ko2HJwVxknppV1zsLbeipkBRPya9kqqnFpFknk98NvjAaFIp/X7LP+4MIxkImh14NK1yfJEi6u6XM9Gxb/l5we7PTVGzX+1PG9Ng27dWH+yo0LwqLqPukle5kBA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(7416014)(376014)(36860700016)(56012099006)(11063799006)(261009223027099003)(3023799007)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	wY+JEpZ9/QVZy0yDehewVStrmuBFxyV7YXXXheCJFns1R6z7kNdTVxe0HlmW1IWoJB+EvBsT7i4uqiAXhf+1ez1f0V9gtGpUTu7YaAr6yeRyauWfGth7dLSYyqlxz+DWn2fijiRQ089PIy5oXKSUIn6FNSHY/ZiW8xCQAyOOMc/juyX7A3wUUQp07a3CIceUaiPfMVFG1M42mSzcCgO9I9Th3OSEbdhTe1NPDzKnXjrtT/I5kRsYArGEhKASKYVMWhvXLdOrr0mnVbIjj8kVd4JWILr3vAu8Ju4cCR52SedMe28vJ/WLt0IhphdiIzPfgnqwnjM8syBQsJRbZpqj9Vb5mR+VrUMvDpahpvH4HUif+kVJxjhFeZXnwaN/WXdBMFvmFvFJzmbXGlwSWoPMpcY4l1+jWEdBdAdURYm5hojmo91Z2GUFlN1v1sU9hZWv
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:11:11.0927
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a899420-b1de-4be9-c797-08df601c4916
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE945.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6649

From: Prathima Lk <Prathima.Lk@amd.com>

sbrmi.rst described only the power1_* attributes. Document the
tempX_input and tempX_label attributes for the DIMM thermal sensors,
the DIMM to temp index mapping for one and two DIMMs per channel, the
DIMM_TS<t>_UMC<n> labels and the effect of amd,dimm-ids, and add a
sysfs read example.

Also point to it from the SB-RMI section of
Documentation/misc-devices/amd-sbi.rst, which listed only the power
attributes.

Signed-off-by: Prathima Lk <Prathima.Lk@amd.com>
Signed-off-by: Akshay Gupta <Akshay.Gupta@amd.com>
---
Changes since v1:
- Rename the amd,dpc property to amd,dimms-per-chan, as requested in review

 Documentation/hwmon/sbrmi.rst          | 37 ++++++++++++++++++++++++++
 Documentation/misc-devices/amd-sbi.rst |  4 ++-
 2 files changed, 40 insertions(+), 1 deletion(-)

diff --git a/Documentation/hwmon/sbrmi.rst b/Documentation/hwmon/sbrmi.rst
index 296049e13ac9..2c4b4bf447f6 100644
--- a/Documentation/hwmon/sbrmi.rst
+++ b/Documentation/hwmon/sbrmi.rst
@@ -41,6 +41,8 @@ power on AMD platforms using mailbox command and resembles a typical 8-pin remot
 power sensor's I2C interface to BMC.
 
 This driver implements current power with power cap and power cap max.
+It also reports DIMM thermal sensor (TS0 and TS1) temperatures read with
+the SB-RMI DIMM thermal mailbox command.
 
 sysfs-Interface
 ---------------
@@ -57,6 +59,28 @@ power1_cap       RW    Power limit can be set between 0 and power1_cap_max
 power1_cap_max   RO    Maximum powerlimit calculated and reported by the SMU FW
 ================ ===== ========================================================
 
+DIMM thermal sensors are reported as temperature channels:
+
+================ ===== ========================================================
+Name             Perm   Description
+================ ===== ========================================================
+tempX_input      RO    DIMM thermal sensor temperature in milli-degrees Celsius
+tempX_label      RO    Channel label, ``DIMM_TS0_UMCn`` or ``DIMM_TS1_UMCn``
+                       (n = 0..15)
+================ ===== ========================================================
+
+Each DIMM has two sensors, TS0 and TS1. DIMM ``n`` (0-15) is reported on
+``temp(n+1)_*`` (TS0) and ``temp(n+17)_*`` (TS1). With one DIMM per memory
+channel (the default), ``n`` is the memory channel and the labels are
+``DIMM_TS0_UMCn`` and ``DIMM_TS1_UMCn``. With two
+(``amd,dimms-per-chan = /bits/ 8 <2>``), ``n`` is memory channel * 2 + slot,
+the DIMM number on the board, with the same labels.
+
+The optional ``amd,dimm-ids`` firmware property lists the DIMM_ADDRESS of
+each sensor (TS0 or TS1) and only those sensors are reported; without it,
+all 16 DIMMs are reported. A read fails with an error if the DIMM or sensor
+is not present or the firmware rejects the command.
+
 The following example show how the 'Power' attribute from the i2c-addresses
 can be monitored using the userspace utilities like ``sensors`` binary::
 
@@ -77,3 +101,16 @@ Also, Below shows how get and set the values from sysfs entries individually::
   # echo 180000000 > /sys/class/hwmon/hwmon1/power1_cap
   # cat /sys/class/hwmon/hwmon1/power1_cap
   180000000
+
+Reading the TS0 and TS1 sensors of the first DIMM without ``amd,dimm-ids``
+(temperatures are in milli-degrees Celsius)::
+
+  # cat /sys/class/hwmon/hwmonN/temp1_label
+  DIMM_TS0_UMC0
+  # cat /sys/class/hwmon/hwmonN/temp1_input
+  42000
+
+  # cat /sys/class/hwmon/hwmonN/temp17_label
+  DIMM_TS1_UMC0
+  # cat /sys/class/hwmon/hwmonN/temp17_input
+  41750
diff --git a/Documentation/misc-devices/amd-sbi.rst b/Documentation/misc-devices/amd-sbi.rst
index 648d743903b7..a1ef4872c90f 100644
--- a/Documentation/misc-devices/amd-sbi.rst
+++ b/Documentation/misc-devices/amd-sbi.rst
@@ -34,7 +34,9 @@ among protocols as transactions may create race condition.
    crw-------    1 root     root       10,  53 Jul 10 11:13 /dev/sbrmi-3c
 
 apml_sbrmi driver registers hwmon sensors for monitoring power_cap_max,
-current power consumption and managing power_cap.
+current power consumption and managing power_cap. It also reports the
+TS0/TS1 DIMM thermal sensors as temperature channels; see
+Documentation/hwmon/sbrmi.rst.
 
 Characteristics of the dev node:
  * Differnet xfer protocols are defined:
-- 
2.34.1

