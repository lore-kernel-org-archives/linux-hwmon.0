Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798619510;
	b=4wXGHUpU58WQVo5OSr2QtSusZLS0Prksw2qf8HVyb/AoKElfx+L1CM/Tp0+TkKhSlnHZ
	 EKUuzuATn9Hxyy6qJ1UJyDzoGJtxkevIrqfgj6YB9Nk0WylYVHXPPuCNN22K3VRWly6kW
	 7DeHul/X8sc0Rb0fFKy48KJAZLg+p23q2Zs5fDe3s5H3nkQMKJP5KjZEJWBcCC4OBhtCW
	 +tG2hVNRZuwrPzquSmAbRwXdOOsy8VywNHanp3k1R8LYNnVNfz5BI5wLfFCY2/agcSOsA
	 0eyyraR4fzGmnB4uqx4xVgdLDLeaMYpFWR8+xNzVvX7Lyo2uQE/Jdm1k+h/FEHHgB0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=o1KT/U57JTZ5Wm1HgLhDRxXnABkJVWW4sOmVjuyUoaI=;
	b=sJTKBQnNPAZuxE7GRDA40Vj40bAh5CIQFHxEK8y6pDMaMuzyg029+Ddo49FGS/kwujwr
	 OuUigZKVZ/eO0npAdus9teH4shBpIKgGHg9q0sN0Fjk5PqyPo+5kAMqlWDMTB7EzG22aw
	 eVZKrtnjVNZ1WgDgLXFBK2aeX76Z3lbl+qH+5hKduP4CAD3rtAt60HdffoOu1MW9OBFMU
	 LJ0bGqMzRfmyEn2Ou/ASpR/Bp+HC5m69KQE1CdOfDUgAvCMvDS3vplEWNf8K8XTAsLjiY
	 GSp2A2JujXL/uD4z2Ws3V3lLTm/8Ufwcxo4txpim1EIdPkFyIDPHglpCBB9RGCS+sgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLbDK2OO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A4F606A31F
	for <linux-hwmon@vger.kernel.org>; Wed, 30 Dec 2026 08:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3A4F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLbDK2OO
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-68253bca69fso1229921d50.1
        for <linux-hwmon@vger.kernel.org>; Wed, 30 Dec 2026 00:31:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798619509; cv=none;
        d=google.com; s=arc-20260327;
        b=FTogxBeiULdG5KgZmG1t+VXJvMF1wvUfQDInc2cZJcAQIYgBWcecxmHWOOfyuEZsrS
         COIwQcNLBLTfIMnR/OmtUl1VpUsXFzl7/b37vD25eYSFSRA9tzoxkG0iCzesnx5DBu5P
         necCkIyyRpsAmvRjCtBCpozqXU02ZtumYVArzxRJitcrhy4jhmT9vrtrx2TL5mQOSXon
         PKXeB+P51l/oQ8caEy7A3efXkCSZiey4KvesK9TLDwotlcdfehDSzkVbQlHwCRpJVsEV
         e7+vgt5XZnOVI6nJDWGTujETHlstsuwDCxiYD5vDyZgFEXpxpzJvtrwEnlqdvpmPU+bm
         Yq3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=o1KT/U57JTZ5Wm1HgLhDRxXnABkJVWW4sOmVjuyUoaI=;
        fh=aJvP9WUC2mLwUHKTgQDhuhqKeIDY+c53HE7bucKbuRo=;
        b=GOUbSUB9aNPA3yURNbYq3ZyhKmivOecwR0XBfA5Ow5WnY5T4L7XnkA2QBbC9MbCqQ5
         NSt+iOj4NrQHA1fp3hDXnMJQYem5QEVZRepHsh9/L3KimhvtcLSud3/Kn/wvcflZeb6o
         x3zb63yH9v4b0MKOHrkTiBOd7wGz/QG1hBZZRPv0ULBVG4hBcATly8CLyR9mLFICRtEo
         1wQdJDe0NcheFSyWboScG6a4kyQvUURb5c4fPawNrznK2mb0HcZd4WYW+ZL1VL91Kk1B
         ud1Ddk+RzZgh1fQ8sUt0hokoJFLgkPYVnHcGW5soucSemyKAcx0iVuJRujslpA9ZJ1FI
         BV6Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619509; x=1799224309; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o1KT/U57JTZ5Wm1HgLhDRxXnABkJVWW4sOmVjuyUoaI=;
        b=dLbDK2OOf6XT9A4KC26nxRM2dhJg+5+P0/XgfdgBeJRXbWaeT/0QzI1gCA8CSttRzT
         MPRVXnnNcQc+TMWvivVUBIvuSTRahSbXuCWslrmNMPWUeucplMzXUkwl9L+HgVm0U0kB
         2O0auo2O6SKIl7q8roLfP3PqEkvVD+7yF9XexMjvJA+dZDFfxS13hRl0BsHs+6tvTMx2
         +EZ6XNX+bTF9vh/3QEkNdoe4RRu3eEKcBL3FmyODmVhnUhAO0RJ+w+4MXj40uFXijtDv
         9Z7Y3nD/iwx1SdWoxNJxB6nzpXx+m91mOZwriSXZJhQJuNvrtyMESzYPmIW38uvWzJpx
         mDIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619509; x=1799224309;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=o1KT/U57JTZ5Wm1HgLhDRxXnABkJVWW4sOmVjuyUoaI=;
        b=cF4rgxZBG4iNx0NrwHgg9DfU2aA+5QKCQkdoIFljsOAi2zECMlyN0H3qXFhfRlYaa5
         jY46pAYMExmhhz8bpsxczftzDVLiacGivbasRTwwfEARxsKQRtnI0yffzXbq7sIvGql4
         BgFzUj2fQgJp9kMKnvt6ZNNMkI/Dza7+HEDhIkHzATOTi24qbN99fOIGmBHKghYnmRtj
         xBBR0GLHZoTSQyQye1RssWrwYK3GZ9bSPhuO/yQHH9kC0vQv7JQ4s1EVtVIVkig/39mw
         4y/0M0EDNHdWGardWfIuLuT96FofyCdkTh5avfJpRnGFDwF1NwkbIRbMa67BLby0ybFS
         bXAw==
X-Forwarded-Encrypted: i=1; AL+hErFUWqHvRRvkahVSqDutR3mxxsAkAQyxq0ePPZWdVIhOPx1yNMxG8vDZC+Olfcm3cnShdMDjOVlYBhbgxw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGzdz3olXoLa3lViQ+Ww8686pL+KEtS4gheWKxZhNhG4N2D8a79
	2JuGJcn8e0Qp4Kz6fl0f7we8cL7rb/jeUnnaj1X2mXrcBSzj3dYENaKJltTKU6uDKL3E5hUCrR6
	Buniq8sTuBEf1YpW7DG9rljjrwPGSG+4=
X-Gm-Gg: AZFdTZeToSBw2hadtqMiB0eeEYRxnFkSC0JZJO1v3p8Msjw0xFRZwVH56Rmp52MIedi
	ETzmv1XQp1B3yS2gGE2oM6q4Iz39S6qxG/oEIhgrbXyg2aUKIOO1pkJNR/rQAndYG+d2qIpU2cK
	eTotoHsI+3uE+SGjOLT5tXqGHSJVZmNniFSoMw1BUKnO3BU3fTOHJJ7FRZLhYsvrAqOyJYETahz
	BTzeOpTKSdoXAlN/1n+Ie7aap9ErYolLqG9vQrHJjB20D0DTXNdeo7BjKwi37cDrJvMZPUkMJ9K
	BRxJGB0hBIfK45qy2nq46X3O42/E62aDyhREtaQ699nCJRZbu2x0NTOdrfkF+UxkG+gZuoNWaGN
	ybuTcmzwU6KwxL1Th86gBbjTNZMGEc1RvymKSwW3krkulasB84dcrcynjnw==
X-Received: by 2002:a05:690e:1c1b:b0:682:170d:6549 with SMTP id
 956f58d0204a3-682170d70c6mr7176476d50.72.1798619508763; Wed, 30 Dec 2026
 00:31:48 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 30 Dec 2026 08:31:47 +0000
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 30 Dec 2026 08:30:35 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: aa3125704472@gmail.com
Date: Wed, 30 Dec 2026 08:31:47 +0000
X-Gm-Features: Aa3M54r-CQGQVxhixTCJTIvg2Ei8MzO5Rv0egemxoF0DsCbk2T_MQ23jen6r4sQ
Message-ID: <CAJHVRqGnNKehS=ZbntE8sgZYQvSbo5Eq58eOw4Qh8zZAoMuTGQ@mail.gmail.com>
Subject: [RFC] hwmon: read-only dual-fan telemetry for Xiaomi Redmi Book TM2303
To: Guenter Roeck <linux@roeck-us.net>, linux-hwmon@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Resending in plain text because the previous message was rejected
by the mailing lists for including an HTML MIME part.

Dear hwmon maintainers,

I would like to request feedback on a read-only hardware monitoring
driver for the Xiaomi Redmi Book 16 (2024), board TM2303, and share
the results of testing on the actual hardware.

On this machine Linux can report CPU package and ACPI board
temperatures, but the existing interfaces do not expose the speed of
either fan. Initially, I could not determine whether the fans were
working or when the OEM thermal policy started them. This motivated
the development of a read-only monitoring module.

Tested hardware:
- Product: Xiaomi Redmi Book 16 2024 (Gen12 CPU), TM2303 / M58A
- CPU: Intel Core i5-12450H (8 cores, 12 threads)
- BIOS: RMAAD6B0P0303; EC P.103 (DMI 1.3)
- OS: Ubuntu 26.04; custom Linux 6.1.99-yinhe-server.2610.x86

Investigation and implementation:
1. I distinguished the CPU temperature sensors, ACPI CPU-area
   temperature, OEM WMI performance profiles and actual fan
   feedback. The WMI fan-speed query returned no usable RPM.
2. Offline analysis of the OEM firmware for the same board and
   cross-checks against the running P.103 firmware identified
   independent feedback and target values for both fans. The
   balanced and performance curves were verified on this machine.
3. The prototype exposes fan1_input, fan2_input, fan1_target and
   fan2_target through the standard hwmon interface. It checks
   exact DMI/BIOS/EC identity, the eSPI PCI device and mapping,
   the entire known OEM curve and sample consistency. It rejects
   unknown or unstable readings rather than reporting false zeros.
4. It does not write EC registers or implement manual PWM control.
   All fan actuation remains under the original EC firmware.

Measured results (OEM performance profile; MSR PL1/PL2 25/35 W):

Condition                         Turbo off      Turbo on
Workload                          12 CPU threads CPU + memory + local TCP
Load duration                     210 s          120 s
Peak CPU package temperature      58 C           90 C
Peak SEN2 (CPU-area) temperature   43.05 C        54.05 C
Peak measured fan 1 RPM           2833           4418
Peak measured fan 2 RPM           3036           4637
First nonzero RPM (both fans)     43.05 C        43.05 C
New hardware thermal events       0              0

With Turbo enabled, CPU utilization reached 100%. After peaking at
90 C, the package temperature settled near 68-70 C while the CPU
was still close to full utilization and the long-term package power
limit took effect. Both fans independently followed their OEM
targets. This demonstrates the original thermal policy, not
software fan actuation. The workloads differ, so this is not a
controlled Turbo on/off A/B comparison.

The module was compiled and loaded on the custom 6.1.99 kernel, and
11 local tests passed. The integrated Kconfig option was enabled
through make menuconfig on the existing upstream Linux 7.4.0-rc2
source tree (base 23c62304dde29abe92013d85910d03a77dada35d), and
the .ko compiled and linked successfully. The source passes
checkpatch without warnings or errors. That upstream kernel has
not been booted or tested on the laptop. The latest upstream head,
suspend/resume and review of the direct EC/eSPI access still need
further validation.

The RFC patch is included inline below. It contains only the driver,
build integration and necessary hwmon documentation. Test scripts,
raw logs, vendor firmware, graphs and binaries are not included.

Would a narrowly DMI-scoped read-only hwmon driver for this machine
be appropriate, or would you prefer integration with an existing
platform/x86 driver? I would appreciate guidance on resource
ownership, the EC read approach and firmware compatibility
before a formal submission.

Thank you for your time and guidance.

Best regards,
Hu Liang

From: Hu Liang <aa3125704472@gmail.com>
Subject: [RFC PATCH] hwmon: add read-only TM2303 dual-fan telemetry

The Xiaomi Redmi Book 16 2024 Gen12 (TM2303) exposes no usable fan
speed data through the vendor WMI query on BIOS RMAAD6B0P0303.
Expose the two EC tachometer inputs and OEM target values through
the standard read-only hwmon interface. Restrict access to verified
DMI and firmware identities, eSPI mapping and known OEM curve data.
Reject mismatched or unstable observations rather than returning zero.
The embedded controller retains all fan control; no EC writes are added.

Validated on a TM2303 with EC P.103 in OEM balanced and performance
modes. A 120-second Turbo-enabled CPU, memory and local TCP workload
at existing 25/35 W limits reached 90 C peak CPU package temperature,
4418/4637 RPM measured fan speeds and no new hardware thermal events.
The module has been built and loaded on a custom Linux 6.1.99 kernel.
The integrated driver has been selected via make menuconfig and
compiled and linked on the existing upstream 7.4.0-rc2 source tree.

Assisted-by: LLM
---
RFC for local review; not submitted. Human DCO sign-off still pending.
No tests, logs, firmware images, graphs or binaries are in this patch.

 Documentation/hwmon/index.rst  |   1 +
 Documentation/hwmon/tm2303.rst |  40 +++++
 drivers/hwmon/Kconfig          |  14 ++
 drivers/hwmon/Makefile         |   1 +
 drivers/hwmon/tm2303_curve.h   | 137 ++++++++++++++++
 drivers/hwmon/tm2303_ec_diag.c | 344 +++++++++++++++++++++++++++++++++++++++++
 6 files changed, 537 insertions(+)

diff --git a/Documentation/hwmon/index.rst b/Documentation/hwmon/index.rst
index 199ca79621e9..c815628a41af 100644
--- a/Documentation/hwmon/index.rst
+++ b/Documentation/hwmon/index.rst
@@ -270,6 +270,7 @@ Hardware Monitoring Kernel Drivers
    tc74
    tda38740
    thmc50
+   tm2303
    tmp102
    tmp103
    tmp108
diff --git a/Documentation/hwmon/tm2303.rst b/Documentation/hwmon/tm2303.rst
new file mode 100644
index 000000000000..6d31f575c713
--- /dev/null
+++ b/Documentation/hwmon/tm2303.rst
@@ -0,0 +1,40 @@
+.. SPDX-License-Identifier: GPL-2.0-only
+
+Kernel driver tm2303_ec_diag
+============================
+
+Supported device
+----------------
+
+Xiaomi Redmi Book 16 2024 (Gen12 CPU), board TM2303,
+BIOS RMAAD6B0P0303, EC firmware P.103 (DMI 1.3).
+The supported Intel eSPI bridge is 8086:5182.
+
+Description
+-----------
+
+This manually loaded driver makes the two EC tachometer feedback values
+and firmware target values available through hwmon. The EC continues to
+control the fans using the OEM thermal profile.
+
+The driver verifies the exact DMI identity, EC version, eSPI resource,
+and full current OEM curve. The balanced and performance profiles are
+supported. Unknown or mismatched firmware profiles do not produce
+synthetic speed readings. A short sampling cache and double reads help
+detect updates in progress. Transient errors can occur during profile
+transitions.
+
+Sysfs attributes
+----------------
+
+================= ====================================================
+fan1_input        Fan channel 1 measured speed, RPM (read-only)
+fan2_input        Fan channel 2 measured speed, RPM (read-only)
+fan1_target       OEM target for fan channel 1, RPM (read-only)
+fan2_target       OEM target for fan channel 2, RPM (read-only)
+================= ====================================================
+
+Zero measured speed represents no valid tachometer pulses as reported
+by the EC, rather than an unavailable read. The channel numbers do not
+establish physical fan positions. This driver neither writes to the EC
+nor exposes PWM or arbitrary fan curve changes.
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 18c682e1a475..9d569ee56eab 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -2487,6 +2487,20 @@ config SENSORS_THMC50
 	  This driver can also be built as a module. If so, the module
 	  will be called thmc50.

+config SENSORS_TM2303_EC
+	tristate "Xiaomi Redmi Book TM2303 embedded controller"
+	depends on X86 && DMI && ACPI && PCI && m
+	help
+	  Enable read-only monitoring of the two fans on the Xiaomi Redmi Book
+	  16 (2024), board TM2303, BIOS RMAAD6B0P0303, and EC P.103. The
+	  driver reports measured and firmware target fan speeds when the
+	  OEM balanced or performance curve matches.
+
+	  No manual PWM control is provided. Load this module manually
+	  on supported hardware.
+
+	  The module will be called tm2303_ec_diag.
+
 config SENSORS_TMP102
 	tristate "Texas Instruments TMP102"
 	depends on I2C
diff --git a/drivers/hwmon/Makefile b/drivers/hwmon/Makefile
index d4c345ed7261..4b60143d0c5d 100644
--- a/drivers/hwmon/Makefile
+++ b/drivers/hwmon/Makefile
@@ -238,6 +238,7 @@ obj-$(CONFIG_SENSORS_SY7636A)	+= sy7636a-hwmon.o
 obj-$(CONFIG_SENSORS_AMC6821)	+= amc6821.o
 obj-$(CONFIG_SENSORS_TC74)	+= tc74.o
 obj-$(CONFIG_SENSORS_THMC50)	+= thmc50.o
+obj-$(CONFIG_SENSORS_TM2303_EC) += tm2303_ec_diag.o
 obj-$(CONFIG_SENSORS_TMP102)	+= tmp102.o
 obj-$(CONFIG_SENSORS_TMP103)	+= tmp103.o
 obj-$(CONFIG_SENSORS_TMP108)	+= tmp108.o
diff --git a/drivers/hwmon/tm2303_curve.h b/drivers/hwmon/tm2303_curve.h
new file mode 100644
index 000000000000..143a462178cd
--- /dev/null
+++ b/drivers/hwmon/tm2303_curve.h
@@ -0,0 +1,137 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef TM2303_CURVE_H
+#define TM2303_CURVE_H
+
+#include <linux/types.h>
+
+#define TM2303_STEPS	10
+#define TM2303_CHANNELS	2
+
+/*
+ * Balanced, dual-channel SKU. P.103 has the same 80 bytes as the decoded
+ * P.106 tables. Store the target in hundreds, as in the firmware image.
+ * These values identify the layout. They are never written to the EC.
+ */
+struct tm2303_curve_row {
+	__u8 low;
+	__u8 high;
+	__u8 target[TM2303_CHANNELS];
+};
+
+static const struct tm2303_curve_row tm2303_balanced[TM2303_STEPS] = {
+	{  0, 39, {  0,  0 } },
+	{ 39, 43, { 28,  0 } },
+	{ 42, 45, { 28, 30 } },
+	{ 44, 47, { 31, 33 } },
+	{ 46, 49, { 34, 36 } },
+	{ 48, 51, { 37, 39 } },
+	{ 50, 53, { 43, 45 } },
+	{ 52, 55, { 47, 48 } },
+	{ 54, 57, { 50, 51 } },
+	{ 54, 57, { 50, 51 } },
+};
+
+/* P.106 candidate; require the entire live P.103 table to match. */
+static const struct tm2303_curve_row tm2303_performance[TM2303_STEPS] = {
+	{  0, 39, {  0,  0 } },
+	{ 39, 43, { 28, 30 } },
+	{ 44, 46, { 31, 33 } },
+	{ 46, 48, { 34, 36 } },
+	{ 48, 50, { 37, 39 } },
+	{ 50, 52, { 44, 46 } },
+	{ 52, 54, { 47, 48 } },
+	{ 54, 56, { 50, 51 } },
+	{ 57, 59, { 56, 57 } },
+	{ 59, 60, { 56, 57 } },
+};
+
+static inline const struct tm2303_curve_row
*tm2303_curve_for_mode(unsigned int mode)
+{
+	switch (mode) {
+	case 1:
+		return tm2303_balanced;
+	case 3:
+		return tm2303_performance;
+	default:
+		return 0;
+	}
+}
+
+struct tm2303_ec_sample {
+	__u8 low;
+	__u8 input;
+	__u8 high;
+	__u8 level;
+	__u16 target;
+	__u16 feedback;
+};
+
+static inline __u16 tm2303_be_word(__u8 msb, __u8 lsb)
+{
+	return ((__u16)msb << 8) | lsb;
+}
+
+static inline int tm2303_row_matches_for(const struct tm2303_curve_row *curve,
+					 unsigned int channel, unsigned int level,
+				     __u8 low, __u8 high, __u16 target)
+{
+	const struct tm2303_curve_row *row;
+
+	if (!curve || channel >= TM2303_CHANNELS || level >= TM2303_STEPS)
+		return 0;
+	row = &curve[level];
+	return low == row->low && high == row->high &&
+	       target == row->target[channel] * 100;
+}
+
+static inline int tm2303_row_matches(unsigned int channel, unsigned int level,
+				     __u8 low, __u8 high, __u16 target)
+{
+	return tm2303_row_matches_for(tm2303_balanced, channel, level, low,
high, target);
+}
+
+/*
+ * P.106 divides 2156250 by a 16-bit count in [1,7999]; zero means no pulses.
+ * Check compatibility with the integer division, never manufacture an RPM.
+ */
+static inline int tm2303_feedback_valid(__u16 rpm)
+{
+	unsigned int count;
+
+	if (!rpm)
+		return 1;
+	count = 2156250U / rpm;
+	if (count > 7999)
+		count = 7999;
+	return 2156250U / count == rpm;
+}
+
+static inline int tm2303_sample_valid_for(const struct tm2303_curve_row *curve,
+					  unsigned int channel,
+				      const struct tm2303_ec_sample *s)
+{
+	const struct tm2303_curve_row *row;
+
+	if (!curve || channel >= TM2303_CHANNELS || s->level >= TM2303_STEPS ||
+	    s->input > 125 || !tm2303_feedback_valid(s->feedback))
+		return 0;
+
+	/*
+	 * On rising transitions the EC takes the target from the current
+	 * row before advancing to the next pair of thresholds. On descent
+	 * it decrements first. Validate both cases against the table.
+	 */
+	row = &curve[s->level];
+	if (row->low != s->low || row->high != s->high)
+		return 0;
+	return s->target == row->target[channel] * 100 ||
+	       (s->level && s->target == (row - 1)->target[channel] * 100);
+}
+
+static inline int tm2303_sample_valid(unsigned int channel,
+				      const struct tm2303_ec_sample *s)
+{
+	return tm2303_sample_valid_for(tm2303_balanced, channel, s);
+}
+
+#endif /* TM2303_CURVE_H */
diff --git a/drivers/hwmon/tm2303_ec_diag.c b/drivers/hwmon/tm2303_ec_diag.c
new file mode 100644
index 000000000000..908aa6ef4184
--- /dev/null
+++ b/drivers/hwmon/tm2303_ec_diag.c
@@ -0,0 +1,344 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Redmi Book TM2303 EC P.103. Manually loaded read-only tachometers.
+ * No port commands, WMI requests, writes, timers or automatic binding.
+ */
+#include <linux/acpi.h>
+#include <linux/debugfs.h>
+#include <linux/dmi.h>
+#include <linux/err.h>
+#include <linux/hwmon.h>
+#include <linux/init.h>
+#include <linux/io.h>
+#include <linux/ioport.h>
+#include <linux/jiffies.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/pci.h>
+#include <linux/seq_file.h>
+
+#include "tm2303_curve.h"
+
+#define TM2303_EC_PATH		"\\_SB.PC00.LPCB.H_EC"
+#define TM2303_ESPI_LGMR	0x98
+#define TM2303_ESPI_BASE	0xfe0b0000U
+#define TM2303_ESPI_ENABLED	0x01
+#define TM2303_ESPI_DEVICE	0x5182
+
+/*
+ * Each range is disjoint from the AML ERAM and SMA2 OperationRegions.
+ * All offsets below are relative to their individual resource.
+ */
+struct tm2303_window {
+	struct resource res;
+	void __iomem *base;
+	u8 curve;
+	u8 state;
+	u8 feedback;
+};
+
+static struct tm2303_window windows[TM2303_CHANNELS] = {
+	{
+		.res = DEFINE_RES_MEM_NAMED(TM2303_ESPI_BASE + 0x290, 0x66, KBUILD_MODNAME),
+		.curve = 0x10,
+		.state = 0,
+		.feedback = 0x64,
+	}, {
+		.res = DEFINE_RES_MEM_NAMED(TM2303_ESPI_BASE + 0xd0d, 0x5b, KBUILD_MODNAME),
+		.curve = 0x03,
+		.state = 0x53,
+		.feedback = 0,
+	},
+};
+
+static struct dentry *diag_file;
+static struct acpi_device *ec_device;
+static struct device *hwmon_dev;
+static DEFINE_MUTEX(sample_lock);
+static struct tm2303_ec_sample cache[TM2303_CHANNELS];
+static bool cache_valid;
+static unsigned long expires;
+
+static bool tm2303_espi_matches(void)
+{
+	struct pci_dev *bridge;
+	bool matches;
+	u32 lgmr;
+
+	bridge = pci_get_domain_bus_and_slot(0, 0, PCI_DEVFN(31, 0));
+	if (!bridge)
+		return false;
+
+	matches = bridge->vendor == PCI_VENDOR_ID_INTEL &&
+		  bridge->device == TM2303_ESPI_DEVICE &&
+		  !pci_read_config_dword(bridge, TM2303_ESPI_LGMR, &lgmr) &&
+		  lgmr == (TM2303_ESPI_BASE | TM2303_ESPI_ENABLED);
+	pci_dev_put(bridge);
+	return matches;
+}
+
+/* The WMAA GET default can hide an unknown STNM. Check the named fields. */
+static unsigned int tm2303_ec_mode(void)
+{
+	static const struct {
+		char name[5];
+		u8 value;
+	} fields[] = {
+		{ "ECAV", 1 }, { "ECMV", 'P' }, { "ECSV", 1 }, { "ECTV", 0 },
+		{ "ECRV", 3 }, { "OKF3", 0 },
+	};
+	unsigned long long value;
+	unsigned int i;
+	acpi_handle ec;
+
+	if (!tm2303_espi_matches() ||
+	    ACPI_FAILURE(acpi_get_handle(NULL, TM2303_EC_PATH, &ec)))
+		return 0;
+
+	for (i = 0; i < ARRAY_SIZE(fields); i++) {
+		char name[5];
+
+		memcpy(name, fields[i].name, sizeof(name));
+		if (ACPI_FAILURE(acpi_evaluate_integer(ec, name, NULL, &value)) ||
+		    (u8)value != fields[i].value)
+			return 0;
+	}
+	if (ACPI_FAILURE(acpi_evaluate_integer(ec, "STNM", NULL, &value)) ||
+	    (value != 1 && value != 3))
+		return 0;
+	return value;
+}
+
+static bool tm2303_curves_match(const struct tm2303_curve_row *rows)
+{
+	unsigned int ch, i;
+
+	for (ch = 0; ch < ARRAY_SIZE(windows); ch++) {
+		void __iomem *curve = windows[ch].base + windows[ch].curve;
+
+		for (i = 0; i < TM2303_STEPS; i++) {
+			u8 low = readb(curve + i);
+			u8 high = readb(curve + 0x10 + i);
+			u8 msb = readb(curve + 0x30 + i);
+			u8 lsb = readb(curve + 0x40 + i);
+
+			if (!tm2303_row_matches_for(rows, ch, i, low, high,
+						    tm2303_be_word(msb, lsb)))
+				return false;
+		}
+	}
+	return true;
+}
+
+static u16 tm2303_read_word(void __iomem *p)
+{
+	u8 msb = readb(p);
+	u8 lsb = readb(p + 1);
+
+	return tm2303_be_word(msb, lsb);
+}
+
+static void tm2303_capture(const struct tm2303_window *w, struct
tm2303_ec_sample *s)
+{
+	void __iomem *state = w->base + w->state;
+
+	s->low = readb(state);
+	s->input = readb(state + 1);
+	s->high = readb(state + 2);
+	s->level = readb(state + 3);
+	s->target = tm2303_read_word(state + 6);
+	s->feedback = tm2303_read_word(w->base + w->feedback);
+}
+
+static int tm2303_take_sample(struct tm2303_ec_sample *samples)
+{
+	struct tm2303_ec_sample check = {};
+	const struct tm2303_curve_row *rows;
+	unsigned int ch, mode;
+
+	mode = tm2303_ec_mode();
+	rows = tm2303_curve_for_mode(mode);
+	if (!rows || !tm2303_curves_match(rows))
+		return -ENODATA;
+
+	/* Reject torn 16-bit reads and changes in progress. No busy polling. */
+	for (ch = 0; ch < ARRAY_SIZE(windows); ch++)
+		tm2303_capture(&windows[ch], &samples[ch]);
+	for (ch = 0; ch < ARRAY_SIZE(windows); ch++) {
+		tm2303_capture(&windows[ch], &check);
+		if (memcmp(&samples[ch], &check, sizeof(check)))
+			return -EAGAIN;
+		if (!tm2303_sample_valid_for(rows, ch, &check))
+			return -ENODATA;
+	}
+	if (tm2303_ec_mode() != mode)
+		return -EAGAIN;
+
+	return 0;
+}
+
+/* One coherent snapshot for readers fetching multiple sysfs attributes. */
+static int tm2303_snapshot(struct tm2303_ec_sample *samples)
+{
+	int ret = 0;
+
+	mutex_lock(&sample_lock);
+	if (!cache_valid || time_after_eq(jiffies, expires)) {
+		ret = tm2303_take_sample(cache);
+		cache_valid = !ret;
+		expires = jiffies + msecs_to_jiffies(250);
+	}
+	if (!ret)
+		memcpy(samples, cache, sizeof(cache));
+	mutex_unlock(&sample_lock);
+	return ret;
+}
+
+static umode_t tm2303_fan_visible(const void *data, enum
hwmon_sensor_types type,
+				  u32 attr, int channel)
+{
+	if (type == hwmon_fan && channel >= 0 && channel < TM2303_CHANNELS &&
+	    (attr == hwmon_fan_input || attr == hwmon_fan_target))
+		return 0444;
+	return 0;
+}
+
+static int tm2303_fan_read(struct device *dev, enum hwmon_sensor_types type,
+			   u32 attr, int channel, long *val)
+{
+	struct tm2303_ec_sample samples[TM2303_CHANNELS];
+	int ret;
+
+	if (!tm2303_fan_visible(NULL, type, attr, channel))
+		return -EOPNOTSUPP;
+	ret = tm2303_snapshot(samples);
+	if (ret)
+		return ret;
+	*val = attr == hwmon_fan_input ? samples[channel].feedback :
samples[channel].target;
+	return 0;
+}
+
+static const struct hwmon_ops tm2303_fan_ops = {
+	.is_visible = tm2303_fan_visible,
+	.read = tm2303_fan_read,
+};
+
+static const struct hwmon_channel_info *tm2303_fan_info[] = {
+	HWMON_CHANNEL_INFO(fan, HWMON_F_INPUT | HWMON_F_TARGET,
HWMON_F_INPUT | HWMON_F_TARGET),
+	NULL
+};
+
+static const struct hwmon_chip_info tm2303_fan_chip = {
+	.ops = &tm2303_fan_ops,
+	.info = tm2303_fan_info,
+};
+
+static int tm2303_diag_show(struct seq_file *seq, void *unused)
+{
+	struct tm2303_ec_sample samples[TM2303_CHANNELS];
+	unsigned int ch;
+	int ret;
+
+	ret = tm2303_snapshot(samples);
+	if (ret)
+		return ret;
+	seq_puts(seq, "channel level low_c input_c high_c target_rpm feedback_rpm\n");
+	for (ch = 0; ch < ARRAY_SIZE(windows); ch++) {
+		const struct tm2303_ec_sample *s = &samples[ch];
+
+		seq_printf(seq, "%u %u %u %u %u %u %u\n", ch + 1, s->level,
+			   s->low, s->input, s->high, s->target, s->feedback);
+	}
+	return 0;
+}
+DEFINE_SHOW_ATTRIBUTE(tm2303_diag);
+
+static void tm2303_unmap(void)
+{
+	unsigned int ch;
+
+	for (ch = 0; ch < ARRAY_SIZE(windows); ch++) {
+		struct tm2303_window *w = &windows[ch];
+
+		if (!w->base)
+			continue;
+		iounmap(w->base);
+		w->base = NULL;
+		release_mem_region(w->res.start, resource_size(&w->res));
+	}
+}
+
+static int tm2303_map(struct tm2303_window *w)
+{
+	resource_size_t size = resource_size(&w->res);
+
+	if (acpi_check_resource_conflict(&w->res) ||
+	    !request_mem_region(w->res.start, size, w->res.name))
+		return -EBUSY;
+	w->base = ioremap(w->res.start, size);
+	if (!w->base) {
+		release_mem_region(w->res.start, size);
+		return -ENOMEM;
+	}
+	return 0;
+}
+
+static int __init tm2303_diag_init(void)
+{
+	struct tm2303_ec_sample samples[TM2303_CHANNELS];
+	acpi_handle handle;
+	unsigned int ch;
+	int ret;
+
+	if (!dmi_match(DMI_SYS_VENDOR, "XIAOMI") ||
+	    !dmi_match(DMI_PRODUCT_NAME, "Redmi Book 16 2024 (Gen12 CPU)") ||
+	    !dmi_match(DMI_BOARD_NAME, "TM2303") ||
+	    !dmi_match(DMI_BIOS_VERSION, "RMAAD6B0P0303") ||
+	    !dmi_match(DMI_EC_FIRMWARE_RELEASE, "1.3") || !tm2303_ec_mode())
+		return -ENODEV;
+
+	for (ch = 0; ch < ARRAY_SIZE(windows); ch++) {
+		ret = tm2303_map(&windows[ch]);
+		if (ret)
+			goto fail;
+	}
+	ret = tm2303_snapshot(samples);
+	if (ret)
+		goto fail;
+
+	ret = -ENODEV;
+	if (ACPI_FAILURE(acpi_get_handle(NULL, TM2303_EC_PATH, &handle)))
+		goto fail;
+	ec_device = acpi_get_acpi_dev(handle);
+	if (!ec_device)
+		goto fail;
+	hwmon_dev = hwmon_device_register_with_info(&ec_device->dev,
"tm2303_fan", NULL,
+						    &tm2303_fan_chip, NULL);
+	if (IS_ERR(hwmon_dev)) {
+		ret = PTR_ERR(hwmon_dev);
+		acpi_put_acpi_dev(ec_device);
+		goto fail;
+	}
+	/* The standard hwmon ABI works even without debugfs. */
+	diag_file = debugfs_create_file(KBUILD_MODNAME, 0400, NULL, NULL,
&tm2303_diag_fops);
+	return 0;
+
+fail:
+	tm2303_unmap();
+	return ret;
+}
+
+static void __exit tm2303_diag_exit(void)
+{
+	debugfs_remove(diag_file);
+	hwmon_device_unregister(hwmon_dev);
+	acpi_put_acpi_dev(ec_device);
+	tm2303_unmap();
+}
+
+module_init(tm2303_diag_init);
+module_exit(tm2303_diag_exit);
+
+MODULE_LICENSE("GPL");
+MODULE_VERSION("1.2");
+MODULE_DESCRIPTION("Redmi Book TM2303 P.103 read-only dual fan tachometers");

base-commit: 23c62304dde29abe92013d85910d03a77dada35d
