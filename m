Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798449158;
	b=iNbC5hdl5RIeDvzzFFzehAAsZDDFINva/KpU+Jx4pWpQ3wkpcs53m/HHgNDbnTTPJ3Lw
	 XVPdfQMfAvZNrkR0pw+U7M+Anci28GIv1Ha349qPmPD9NnGfxfEUI1/yO8JwwbxrzyAv4
	 pqzUjitSGYaYdS/ynMryytQW+uVY0TqWFS1oBJXMdMaqpdytTafbLqd3pa7RexiEk3ua4
	 LJvANxpiGr4Z47rREoE6Mrt+Me4qUC/PbzbLXRBFh8yXLEn4v/Fm66Ewxp0HT7J8naFzJ
	 U9CNXsS+x5NR/DHWG2S9OwWxjyiC3l1rcIJSDBEbVjc1S35TihHXjDUsJhCfgxvpGZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798449158;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:X-B4-Tracking:X-Change-ID:To:CC:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=2vfvGXmTCl2pBFziJriuYfU+e9PMHIhbXxjEzj5KvS0=;
	b=IurijD7OxtjRFmBUjf3pe0mVh2FHH4o5TKM82TUKiHn+xLvM8dGpuXtRR2SFHiORZaYk
	 35rlIr1OotHXsFAIhcPQH3eQEGqWnbisQS/TON4FH9fdjEP7FbDLHoqpvo5EOzjv0JAIW
	 pYTHVDMHAcb6MzECDtFAcvfKoqT4VSoeN0FZ2jkwaeOZu2aKBIaCu81I8l5+3ufrhOO2u
	 SjJNlZEHC0mVD1boH9Cu0wWixIuZR/LmlGvT23J3/0N5vikAU8F0rOE8dwoYgaUsanGMr
	 7Vr0AcoGRIS2rcVI0dD+07nXNMGcz/ykS5SS514YN8KHtyKXligTtjQjw8aUpERAaXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=geG7OYLl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.55
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013055.outbound.protection.outlook.com [40.93.201.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE83C606A31F;
	Mon, 28 Dec 2026 09:12:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE83C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=geG7OYLl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mZIiTt5P/1kLA68LzmXarkAMpEB2h39ChhCoP7lzAfNgSLjo8r4Pw+wizyMmT7pdM7V6SarcSa1RFEm85Gp4T/IaBatvEcmIFD661632Rg0RGIkUqTQerfAwNhGL26pbLfmLKDAMWqRjYhiRj7dzPMqoo4nB80RF62sQkhUnn1tj1yFOO2ekU5K6q/eSGBGhaA9MUx46MIo54YuwwvvuRiqbc2X7kWjDbzZge4MujgCWnYXU1K6fkdasbW3mwVVy2PGszlbR1UD4EvWrOkbnElfvGZikSbovf/mlyV79FcoNeVEEbKOv6q8P5yAd8aUKcbfVuYuDLtAbOqI17gusLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2vfvGXmTCl2pBFziJriuYfU+e9PMHIhbXxjEzj5KvS0=;
 b=VgxTIL46OKqqF/JcJYfRkU7j3r0dXaTi9rVo0Jmuu0TCSMsDJSV66ROlMAKkgvqsaxTKF9oLpZFbP5VI3LC520M+oiC/Pw8H4f/o3JfL+JLDUN4Ow1B20N4fLgCfRPG/MWngRIVhT3waMCz1adOsxVAcA9QdVoSp/Q5aRDuEp3pQDQ15Arimbl/7cvlaA1B8TW8I5l/5le5NYS1sg35PUbL6h7YgG0JFH5XzCzW/HrY8K5dr1gr17PGYj0/HvNhZN8ywCI/lKK9tWxdfDYYOSNNoml10Bpu/HYajUAKR+xe5+aSs/ohQRecNltZ5FxCYgnrWZX37evgZRRA8fovfYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lwn.net smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2vfvGXmTCl2pBFziJriuYfU+e9PMHIhbXxjEzj5KvS0=;
 b=geG7OYLlWLatdjmCnc6i4joiNf6JZVbnE7Cw+7sXPM3ci3dCJcn3ENRwC37EUcNH3/9wmTWfDCULoiTueJapK2Oz8jLcWt5eKePclx1ABHCtNUyUXBlPAMCSX1rKJuQ7nRNzWC4DIN8ozR+TIHXJwr8OzqYnHSOqHOOjYwyHhIA=
Received: from BN0PR04CA0016.namprd04.prod.outlook.com (2603:10b6:408:ee::21)
 by DS4PR12MB444842.namprd12.prod.outlook.com (2603:10b6:8:3e8::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 09:12:33 +0000
Received: from BN3PEPF00022BD9.namprd03.prod.outlook.com
 (2603:10b6:408:ee:cafe::8) by BN0PR04CA0016.outlook.office365.com
 (2603:10b6:408:ee::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 09:12:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN3PEPF00022BD9.mail.protection.outlook.com (10.167.248.107) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 09:12:33 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 03:12:33 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 01:12:33 -0800
Received: from [127.0.1.1] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 28 Dec 2026 03:12:31 -0600
From: Carl Lee <carl.lee@amd.com>
Date: Mon, 28 Dec 2026 17:24:56 +0800
Subject: [PATCH] hwmon: (pmbus/e50sn12051) Avoid spurious SMBALERT# on
 probe
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261228-e50sn12051-avoid-spurious-smbalert-v1-1-9b4abac9e1f8@amd.com>
X-B4-Tracking: v=1; b=H4sIAOcqMmsC/x3NwQqDMAyA4VeRnBdog+3KXmXsUDVuga2VZMpAf
 HfLjt/l/3cwVmGDW7eD8iYmtTT4SwfjK5cno0zNQI6iJ0rIwVnx5ILHvFWZ0JZVpa6G9hnym/W
 Lc6Q0XsOQQh+hhRblWX7/yf1xHCcMwlmRdAAAAA==
X-Change-ID: 20261228-e50sn12051-avoid-spurious-smbalert-f628c75b8546
To: Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>
CC: <linux-hwmon@vger.kernel.org>, <linux-doc@vger.kernel.org>,
	<kevin.chang2@amd.com>, <carl.lee@amd.com>, <colin.huang2@amd.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798449911; l=5424;
 i=carl.lee@amd.com; s=20260203; h=from:subject:message-id;
 bh=X2ZmyY75fqTZoGl5aUesfs6J8MeiNPMCdGgdrA8/wIY=;
 b=W2UrvhhHX8jmj5UpnrZb6Dg200uTWzNBf4tKVevKu/TUhG78TYu7IPAcAvStwXviy8ne4JuXY
 jOnnFmfNREbDV4wu8V3aZSRZPdbHE2ASe6CzFaMRti0MLmcAsJ7WmG7
X-Developer-Key: i=carl.lee@amd.com; a=ed25519;
 pk=pyq7QaQvoxMg806KVkRwpCbiah+7ncWr4MBpK1AEyjA=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BD9:EE_|DS4PR12MB444842:EE_
X-MS-Office365-Filtering-Correlation-Id: da037495-2dd1-40a8-1885-08df64c2b554
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|82310400026|23010399003|376014|1800799024|36860700016|11063799006|56012099006|6133799003|3023799007|18002099003|260925021911599003|260925022911599003|260925021311599003|261026121527099003|261021121427099003|261009223027099003|261021135927099003|261022075727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	vhKKnySb5jydRnuxtCdzYd7cloROISRb+nixAdM0Ke/HZ2Abf74q5omKeumv9192MNEFBLhyoOYT+wf+86Wx1IJE632M5efSHhVfTxx6Rr/uq1ZeT0wCZ69DUgomPu7Ug/l3AugzXJmsj2oRPAdW/BoRYD3GI8gtdF64ptFJOETuSlPz0VFSJ0iqAhD9ENa958zJUqhSxnZRlzrswN8OEePk+41Gb/rrC5ZHeCaHUQExaFXf6ztibu7yjtTrJPYMwy2IYpszrTEY0Z235UIkbCis/d9dnWo4swhXN9V81zolmohyDkHEsPQCz5v+uTvQ7ar5SjFtZVhnRkmm5m2wM7zwtxbDgz6Dcqhc/JbgcuKYmBtiY8j44MTws6UeGUhdObAjg6ZREcZmOUOPcRdtHHACcQWuvrIqGCFcQbSO3T5L14AHW0Cy3x3cIQ9zlwZAMCCrXLFL7Z0tPBtrteeNaSaECZ3oJtr742GWKtae0edDSILKdlHcjONDxMRxZPldRWDal3WFUAmuO9zZp2D/iLREu20CMf6/vYxljwsxkX/WBrwYycU0+qPByeHtMO/wB382MEwhQd/4uJGnG0Fo+KSjMY/X1UaaWFGdNL2oVyMHCX3/g5SJly8E/2AfgWoLY93veqR5ngrcqlEvUFf+FCQ55lK5Mx4xP+SrPGvNkAcPJPUfmqrBsz3RVwTA7X92Shr9nzTNabvTbSZCjFMR3Q==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(261223233116899003)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(11063799006)(56012099006)(6133799003)(3023799007)(18002099003)(260925021911599003)(260925022911599003)(260925021311599003)(261026121527099003)(261021121427099003)(261009223027099003)(261021135927099003)(261022075727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	tfg7ntvlzs21Ua7Fb/xc6aCuNdfOaB/LuAVjo35QPeWccMOaMaqXGyDX2gXNFoXO0nG9iMvo8UDXy3uPyXkKRd/rLw9q/jZReGxulcd14bNCV9228EopQcfDTDUU8LY9FeX2xaR5CHfa162dfF5PBR7DkBjTdfHYzIxLBUUleUaA5sNHHG6mh8uK4/0SpOZROEw1OvmdjDHpw6lN6uSO39FOVyTCxQrr1BIuuoNoY6gnjyi9iCz/mPq8Q7RJ5IyBlyCr9/Pkt1oQNHGhhbOECH7RnzdtpTG37YjpgODcM90aBvj6ywpj6rPJ4d1n+3h02oxj/8X/FbgLonAqmC8FCi4l303aOFIiI6USOipKZ64gDMZUoizJGjgnU1o4sJ/WJ42+UejtOq7U9/iEs7A5uDbHCM0ca1ueAwx5cH7afi7GLWk72piyOAJczQ19/LaO
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 09:12:33.8074
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: da037495-2dd1-40a8-1885-08df64c2b554
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BD9.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB444842

The E50SN12051 does not NACK PMBus commands it does not implement. It
answers them with 0xff, sets the invalid command bit in STATUS_CML and
asserts SMBALERT#. The module also powers up with WRITE_PROTECT set to
0x80, and in that state it rejects CLEAR_FAULTS, sets the invalid data
bit in STATUS_CML and asserts SMBALERT# as well.

When the driver is probed, the PMBus core reads CAPABILITY and a number
of optional limit and status registers which the module does not
implement, and sends CLEAR_FAULTS after each of them. As a result,
SMBALERT# is asserted as soon as the driver is bound although the
module reports no power fault: STATUS_WORD reads 0x0002 and STATUS_CML
reads 0xc0. It stays asserted until the module is power cycled because
the fault cannot be cleared.

Only pass the commands listed in the datasheet on to the module, set
PMBUS_NO_CAPABILITY because the core reads CAPABILITY without going
through the driver callbacks, and do not send CLEAR_FAULTS. Describe
this behavior in the driver documentation. Note that PEC is no longer
enabled since it was only enabled by the 0xff returned for CAPABILITY.

Signed-off-by: Carl Lee <carl.lee@amd.com>
---
 Documentation/hwmon/e50sn12051.rst |  8 +++++
 drivers/hwmon/pmbus/e50sn12051.c   | 74 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 82 insertions(+)

diff --git a/Documentation/hwmon/e50sn12051.rst b/Documentation/hwmon/e50sn12051.rst
index cbbfa7895d82..6cddc8109972 100644
--- a/Documentation/hwmon/e50sn12051.rst
+++ b/Documentation/hwmon/e50sn12051.rst
@@ -32,6 +32,14 @@ The device provides measurements for:
 The driver is based on the PMBus core and exposes standard hwmon
 sysfs attributes.
 
+The module answers PMBus commands it does not implement instead of rejecting
+them, latches a communication fault and asserts SMBALERT#. The driver therefore
+only passes the commands the module implements on to the device.
+
+The module powers up write protected. While it is write protected it also
+rejects CLEAR_FAULTS, so the driver does not send it. The limit attributes are
+read-only and latched faults stay set until the module is power cycled.
+
 Sysfs attributes
 ----------------
 
diff --git a/drivers/hwmon/pmbus/e50sn12051.c b/drivers/hwmon/pmbus/e50sn12051.c
index abad39bdbd37..1aa2f642b6c0 100644
--- a/drivers/hwmon/pmbus/e50sn12051.c
+++ b/drivers/hwmon/pmbus/e50sn12051.c
@@ -5,8 +5,69 @@
 
 #include <linux/i2c.h>
 #include <linux/module.h>
+#include <linux/pmbus.h>
 #include "pmbus.h"
 
+/*
+ * The module does not NACK commands it does not implement. It answers them
+ * with 0xff, latches a CML fault and asserts SMBALERT#. Only let the PMBus
+ * core access the commands the module is known to implement.
+ */
+static int e50sn12051_read_byte_data(struct i2c_client *client, int page,
+				     int reg)
+{
+	switch (reg) {
+	case PMBUS_OPERATION:
+	case PMBUS_ON_OFF_CONFIG:
+	case PMBUS_WRITE_PROTECT:
+	case PMBUS_VOUT_MODE:
+	case PMBUS_STATUS_VOUT:
+	case PMBUS_STATUS_IOUT:
+	case PMBUS_STATUS_INPUT:
+	case PMBUS_STATUS_TEMPERATURE:
+	case PMBUS_STATUS_CML:
+	case PMBUS_REVISION:
+		return -ENODATA;
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static int e50sn12051_read_word_data(struct i2c_client *client, int page,
+				     int phase, int reg)
+{
+	if (reg >= PMBUS_VIRT_BASE)
+		return -ENODATA;
+
+	switch (reg) {
+	case PMBUS_VOUT_COMMAND:
+	case PMBUS_VOUT_OV_FAULT_LIMIT:
+	case PMBUS_VOUT_OV_WARN_LIMIT:
+	case PMBUS_IOUT_OC_FAULT_LIMIT:
+	case PMBUS_IOUT_OC_WARN_LIMIT:
+	case PMBUS_OT_FAULT_LIMIT:
+	case PMBUS_OT_WARN_LIMIT:
+	case PMBUS_STATUS_WORD:
+	case PMBUS_READ_VIN:
+	case PMBUS_READ_VOUT:
+	case PMBUS_READ_IOUT:
+	case PMBUS_READ_TEMPERATURE_1:
+		return -ENODATA;
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static int e50sn12051_write_byte(struct i2c_client *client, int page, u8 value)
+{
+	/*
+	 * The module powers up with WRITE_PROTECT set to 0x80. It then rejects
+	 * CLEAR_FAULTS, latches a CML fault and asserts SMBALERT#, so do not
+	 * send it.
+	 */
+	return value == PMBUS_CLEAR_FAULTS ? -EOPNOTSUPP : -ENODATA;
+}
+
 static struct pmbus_driver_info e50sn12051_info = {
 	.pages = 1,
 	.format[PSC_VOLTAGE_IN] = linear,
@@ -17,6 +78,17 @@ static struct pmbus_driver_info e50sn12051_info = {
 		   PMBUS_HAVE_VOUT | PMBUS_HAVE_STATUS_VOUT |
 		   PMBUS_HAVE_IOUT | PMBUS_HAVE_STATUS_IOUT |
 		   PMBUS_HAVE_TEMP | PMBUS_HAVE_STATUS_TEMP,
+	.read_byte_data = e50sn12051_read_byte_data,
+	.read_word_data = e50sn12051_read_word_data,
+	.write_byte = e50sn12051_write_byte,
+};
+
+/*
+ * CAPABILITY is one of the commands the module does not implement, and the
+ * PMBus core reads it without going through the driver callbacks.
+ */
+static struct pmbus_platform_data e50sn12051_pdata = {
+	.flags = PMBUS_NO_CAPABILITY,
 };
 
 static const struct i2c_device_id e50sn12051_id[] = { { "e50sn12051", 0 }, {} };
@@ -30,6 +102,8 @@ MODULE_DEVICE_TABLE(of, e50sn12051_of_match);
 
 static int e50sn12051_probe(struct i2c_client *client)
 {
+	client->dev.platform_data = &e50sn12051_pdata;
+
 	return pmbus_do_probe(client, &e50sn12051_info);
 }
 

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261228-e50sn12051-avoid-spurious-smbalert-f628c75b8546

Best regards,
-- 
Carl Lee <carl.lee@amd.com>

