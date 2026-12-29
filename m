Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798509494;
	b=AFwVBxFHZVKORVYCR4+xGbvAxtihac3+cKlUpVGcsiyccYBODixmOSiw5GCnAJtJl1Bf
	 664espGieBi08pN3fabuxprA5w+gKrYEliMZYo9jWtk3h6tbZqsjqzrPlryu3hL3mz40g
	 999nIIBRsVbBAk3nRPxY//vuhYs40wPtdGzPyQHITc+dFZjHn0uPblY1v2NijlvUCpqU0
	 E+U9xeUDsKPGbfigacjhddZYq8xa+SBRszaEwq/KymWpralszoJxWkcZi1SLup32gobkz
	 4RqNTv9qytpgcczQQktjMhkRoR26AOyW/SoUQsXELGPi170SY0gyehv0QK7MRjamedQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509494;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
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
	bh=CeMMMdS5k5mai0S9FxXVxSI3KulPc1BUebbGn8NFddw=;
	b=dCYEIefZD6NLmowHdbed2RxN2/CWaCI2kja5BvgTp0mKp2LoRON1nJOPATXfbUEDst58
	 ktX88aem8EZm20Jz5VVZ3t8K+T69phJUOirLjJvmTlbCoan1cdQ4h3ld6kMBiDcdkTIlJ
	 K29zdFtxJe+eh4FDq5+6i+T22X8QwVJLoJpG4lmArI+p/Q2YBsORnsal6AK1Vh1GT9nId
	 yFaM3U++M4+mJO0GcINAFtAaRHMpAfNA3W16nfNfzM727QVi1pth6Xq9iEQXfJqGpCUGt
	 QQOaNAvHpNd9COv0ZlG3chwjS9dZ+3NdJAcwV/8UTb+INdSfcFWYFWAdQz4Evsoahgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nHh8cr5t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.63
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012063.outbound.protection.outlook.com [40.93.195.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B61606A68A;
	Tue, 29 Dec 2026 01:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12B61606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nHh8cr5t
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NMdcNlkb/z61SOjcVVPPKxufsEeEcpwlFX/5LtaoCHBvvDprpenKwf+M+scilHJrks3eVrVW2K4k5C/h/NjMJas/7vR2hkpUwMVEOK5HzKrLvPJpoGBS1wfxAupRnzkLL2ucC8L1jZNMYFfMpi9tY8VsdcJ3ay9Utd6IIiFVSGM6+xu1JuFR60wwi0IuPcr0bMyxOx/MDkv+FMmCYyJuVqRlVezVAYmRrlMueE1YyLb43bvZzwpJSMcy9JHgD074LCM71vZf5IMqFkmE9jNu2u+E/Q4a/jOABandUYHXUtR6TVwUD9hV7/sM/PF1XgpZylfpL5uqXd/hkZ96rHZjUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CeMMMdS5k5mai0S9FxXVxSI3KulPc1BUebbGn8NFddw=;
 b=YBxQ1uJ7j7H6kkxpW4ViHkTOCSQZI76tQOh3O5QSfk0j6GK/SuMPebcFcQWyWjMmDaaSgDPV0Ki7Sxf97h9pxnVo+ZNDMm9Psdn7E6Cr+CxvUndHHymEc4Gy/9RruTEBpkAY/+4FCBarx+ZrK2odjhNy65qxW4VMjFHxGEZafS3Ry9+MmtCFF7ciNQ16AMJQs+EhYuCvDnViiKDSK9XUfOF+uymQAOfQ2OrUSVCpF1pA7BC41Xh/ONbl2NBLAdBmKTnlJzX8UCao8CWrIFFA5hkqGGkH5a2MGUSI48SSvemT/Ac/JUlM7RHBrDyPefEj/e/m7VKHX5yLrVxZSCARIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lwn.net smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CeMMMdS5k5mai0S9FxXVxSI3KulPc1BUebbGn8NFddw=;
 b=nHh8cr5tlXEXSKoveJvJPYjLpEHghMO9c18Sr+V4V8s1vF6HE5jDhBfTBgbniko4lrkd+F8ybbVcC9Ml6nzcC5yesSlxqxmHhuqdRDyZPdusUB6oPZcZ6H5uSGLXraFlpvAsiIcDXFXitKM+ntbLU9vlsibAsx8N1140vbuU0T4=
Received: from BY5PR17CA0054.namprd17.prod.outlook.com (2603:10b6:a03:1b8::29)
 by PH7PR12MB7188.namprd12.prod.outlook.com (2603:10b6:510:204::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 01:58:07 +0000
Received: from PH4PEPF0000B60E.namprd21.prod.outlook.com
 (2603:10b6:a03:1b8:cafe::71) by BY5PR17CA0054.outlook.office365.com
 (2603:10b6:a03:1b8::29) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend
 Transport; Tue, 29 Dec 2026 01:58:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH4PEPF0000B60E.mail.protection.outlook.com (10.167.243.89) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Tue, 29 Dec 2026 01:58:06 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 19:58:05 -0600
Received: from [127.0.1.1] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 28 Dec 2026 19:58:03 -0600
From: Carl Lee <carl.lee@amd.com>
Date: Tue, 29 Dec 2026 10:10:40 +0800
Subject: [PATCH v2] hwmon: (pmbus/e50sn12051) Avoid spurious SMBALERT# on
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
Message-ID: <20261229-e50sn12051-avoid-spurious-smbalert-v2-1-8e6a13213ad5@amd.com>
X-B4-Tracking: v=1; b=H4sIAJ8WM2sC/5WNQQ6DIBAAv2I4dxshYrEn/9F4AFzrJlUMq6SN8
 e+l/qDHmcPMLhgjIYt7sYuIiZjCnEFdCuFHOz8RqM8sVKlqqZQB1CXPUpVagk2BeuBlixQ2Bp6
 cfWFcYaiV8TftjK5qkUNLxIHe5+TRZR6J1xA/5zPJn/0rnyRIaFxlnfUNysG0duqvPkyiO47jC
 /SN4kzSAAAA
X-Change-ID: 20261228-e50sn12051-avoid-spurious-smbalert-f628c75b8546
To: Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>
CC: <linux-hwmon@vger.kernel.org>, <linux-doc@vger.kernel.org>,
	<kevin.chang2@amd.com>, <carl.lee@amd.com>, <colin.huang2@amd.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798510242; l=6883;
 i=carl.lee@amd.com; s=20260203; h=from:subject:message-id;
 bh=pb5SkiKZN43+tkp/smmIIcysxoC6O5RXFjC48+U4S/o=;
 b=UnyrIL3pA/1ipBU7VDoraRGzv+tW/U9KVbU+ALyhiuEnvlnBLGraatCrV4y7+2pywuCqzXcNk
 Fkpt7WQ9DA1CspSBdIn4sPZxgjUT3xkA6wz2ZJQXRDUwfsHEsxp6UkC
X-Developer-Key: i=carl.lee@amd.com; a=ed25519;
 pk=pyq7QaQvoxMg806KVkRwpCbiah+7ncWr4MBpK1AEyjA=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60E:EE_|PH7PR12MB7188:EE_
X-MS-Office365-Filtering-Correlation-Id: 3b4571c7-6908-4bb9-9a60-08df654f2e8f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|376014|82310400026|36860700016|23010399003|1800799024|11063799006|56012099006|261009223027099003|6133799003|3023799007|18002099003|260925021911599003|260925022911599003|260925021311599003|261022075727099003|261026121527099003|261021123027099003|261021121427099003|261021135927099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	qx11IkNyGfMdOFDJQvjSF7XRXIoBYyABPWgHEcO6Jm/TGFF+O5GqAj3qUNGsM+A9Z9lJIAt0ff4oGl6s1fM3OEhOmwFOQduKaq25StQ4dQAuoIm3vVQfDzR7YGuzORIIym/2wm+TKtFGQ6a7Tfw/Ex1t0wtgOUzk/acFNW0aiH/SRfYLT45Ps9AGNq2i52h2Bm0oZNvLb6pxvW2r7SqHslfoxIvXT2lGofAHyAEeroF27YBx0N9b96Ycgtnz58SbQhXONMRHFuMw4ZFSzFXOlviSvh5nmEOTbA3+QW3HD4VKs9nruOKyS/xPs5EiwWnlMz6rbNkioU4h7c5dNjl0LI8MaiZkgaCu++n+0OI5X1kidXekYFW6x/94Nsdcac+KvSS1E/Vtx51JxZo/5kl8RNlpqOxaGC3tokgZWt8KENOvSFVGv8urmC0Y1qY8eZGYIXg0f3cFK0MP/ES+DAgk+071v28NURWCgnt2sXzLqfoO1rYMKAaYetx//uVJybFm0+9Wcr3raH0smvWMS9qrn6MWH1ZWQTVqWXREvdVCVJ1dgRtmHj+qg+QYhKCnR+NVuAySGiAHix5/2l+MzsmO1iN3h+iXj6yf6MtY3FdGQTKqr0KS0Doh1EIBSBPTrPr6MsqMZJBIkXfpW9VsL+DYYg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(18002099003)(260925021911599003)(260925022911599003)(260925021311599003)(261022075727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261021135927099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ci0/K7HR3l7Qamgxci93APaKCVMi6kNxljPjwCzpI5iuXtrXGILEeb46w9/1YwZsF68LOBsG5At3C4QFeZ7XEy6VXE9Q8p4xLEwNh0SoAJdsBLRURRN/elXb6fHRnUJCkMuhjkQryybIFzcKIz+ZHfUwrlX2UsnfpkHO1t15yf3b+ePY5DO15hptxEmPVG39PIAafbYhGKr/TE40bGncWqA9eY48woiwzBcCTJA621h9CGwSNCXOZm76776aTexkouMJseX2lUmHCdvmTpUGjUKkb1pzF6ibM1jvkbaV3z7Umooz0DXjL7XCBDlUHACsH+4aHkPgPKldPPYz960k54N5c1XE7AlsJCDM+xE2WBNoAv/9z8tfaFuOTbnRhV9pfeJwXfQDJJTYcELhfJCLQV3kT1tYr7bL54MrhVaW3rrZikvFD1tfRyuigW4l4ccb
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 01:58:06.5815
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3b4571c7-6908-4bb9-9a60-08df654f2e8f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH4PEPF0000B60E.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7188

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
through the driver callbacks, and do not send CLEAR_FAULTS, writes to
the status registers or SMBALERT_MASK. Describe this behavior in the
driver documentation. Note that PEC is no longer enabled since it was
only enabled by the 0xff returned for CAPABILITY.

Fixes: 98be2444a645 ("hwmon: (pmbus) add support for Delta E50SN12051")
Signed-off-by: Carl Lee <carl.lee@amd.com>
---
Changes in v2:
- Do not send writes to the status registers, which the PMBus core
  issues to clear reported alarms.
- Do not send SMBALERT_MASK, which the PMBus core writes when an
  interrupt is configured.
- Update the documentation and the commit message accordingly.
- Add the Fixes tag.
- Link to v1: https://lore.kernel.org/r/20261228-e50sn12051-avoid-spurious-smbalert-v1-1-9b4abac9e1f8@amd.com
---
 Documentation/hwmon/e50sn12051.rst |   9 ++++
 drivers/hwmon/pmbus/e50sn12051.c   | 103 +++++++++++++++++++++++++++++++++++++
 2 files changed, 112 insertions(+)

diff --git a/Documentation/hwmon/e50sn12051.rst b/Documentation/hwmon/e50sn12051.rst
index cbbfa7895d82..7a3da3dbd951 100644
--- a/Documentation/hwmon/e50sn12051.rst
+++ b/Documentation/hwmon/e50sn12051.rst
@@ -32,6 +32,15 @@ The device provides measurements for:
 The driver is based on the PMBus core and exposes standard hwmon
 sysfs attributes.
 
+The module answers PMBus commands it does not implement instead of rejecting
+them, latches a communication fault and asserts SMBALERT#. The driver therefore
+only passes the commands the module implements on to the device.
+
+The module powers up write protected. While it is write protected it also
+rejects CLEAR_FAULTS and writes to the status registers, so the driver does not
+send them. The limit attributes are read-only, and latched faults and alarms
+stay set until the module is power cycled.
+
 Sysfs attributes
 ----------------
 
diff --git a/drivers/hwmon/pmbus/e50sn12051.c b/drivers/hwmon/pmbus/e50sn12051.c
index abad39bdbd37..ad1b7d5f0830 100644
--- a/drivers/hwmon/pmbus/e50sn12051.c
+++ b/drivers/hwmon/pmbus/e50sn12051.c
@@ -5,8 +5,96 @@
 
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
+static int e50sn12051_write_byte_data(struct i2c_client *client, int page,
+				      int reg, u8 value)
+{
+	/*
+	 * The PMBus core writes to a status register to clear the bits it has
+	 * reported. The write protected module rejects that as well, so do not
+	 * send it and leave the bits set.
+	 */
+	switch (reg) {
+	case PMBUS_STATUS_VOUT:
+	case PMBUS_STATUS_IOUT:
+	case PMBUS_STATUS_INPUT:
+	case PMBUS_STATUS_TEMPERATURE:
+	case PMBUS_STATUS_CML:
+		return 0;
+	default:
+		return -ENODATA;
+	}
+}
+
+static int e50sn12051_write_word_data(struct i2c_client *client, int page,
+				      int reg, u16 word)
+{
+	/* The module does not implement SMBALERT_MASK. */
+	return reg == PMBUS_SMBALERT_MASK ? -EOPNOTSUPP : -ENODATA;
+}
+
 static struct pmbus_driver_info e50sn12051_info = {
 	.pages = 1,
 	.format[PSC_VOLTAGE_IN] = linear,
@@ -17,6 +105,19 @@ static struct pmbus_driver_info e50sn12051_info = {
 		   PMBUS_HAVE_VOUT | PMBUS_HAVE_STATUS_VOUT |
 		   PMBUS_HAVE_IOUT | PMBUS_HAVE_STATUS_IOUT |
 		   PMBUS_HAVE_TEMP | PMBUS_HAVE_STATUS_TEMP,
+	.read_byte_data = e50sn12051_read_byte_data,
+	.read_word_data = e50sn12051_read_word_data,
+	.write_byte = e50sn12051_write_byte,
+	.write_byte_data = e50sn12051_write_byte_data,
+	.write_word_data = e50sn12051_write_word_data,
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
@@ -30,6 +131,8 @@ MODULE_DEVICE_TABLE(of, e50sn12051_of_match);
 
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

