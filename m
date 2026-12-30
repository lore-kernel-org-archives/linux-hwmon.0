Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798658723;
	b=TybjV/Ui5yG2EPJt3p/SntZmqLtL13eyL4bkdqnru4CCG6Ov4MJGpSX1m972KG9LqMA7
	 4RPAZ55/PjtPudY4FyDkqPiAe7w09CTDfxruaDtRR6AT277pBljYiWkH8SYOsEvJW1p5U
	 nJRyh+zvPpadgt7M9o7qFnHIR5WhUWmGtyit3Cl4+pcZbKv5FhAOIBUUxZgAtH53F1hqL
	 qpTfVSjiEnlEOehh79ZunMrPym56j/dtvB7Hh/w5qH1Vf9Iqisqk7DxrxHpaaTkTsvXmZ
	 ihuyz30grj5zY1yfNlbjfcnoFNeb6n0bbIZZdrmWKgN+bivC28S/Sf9PreOolszDA8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=8gsGJlFwHwc/EDocNMuvxOvxLMtL62eCJvms03GDSuI=;
	b=yFlTW1DGNRNF1T+Kn9R0YqurDR4ilhScgpNaivWqWLUkraVUM8nySyMyE2RXH355J7lS
	 xtAHBtAftahwt6Gy1lGeQ8BP/jq49yzUlGKonlbzmbetXdFuYsS+BYkQJSG90eVutC+UB
	 W6D3XsPzDvc/idkJ3v+ggbRzZKuTe1lFPcwxz4ci2KkJaVu3E68Z4cXekT9O7BTLaZTmM
	 FlaPXM3gqfIbpIvsZEhjuJwVmG7tThJmL1+hFrmbx9WbrqGzNxpw/Y0duizdrETY47gj6
	 NRq4i0r9jORdg1/2g4Pa7N7x1EHDJOJm/9wm6S8sEFhNiqbFMwKPCBZal/10ZGzEP/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kygf8mOK;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E436606A683
	for <linux-hwmon@vger.kernel.org>; Wed, 30 Dec 2026 19:25:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E436606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kygf8mOK
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1d46385cc95so4910441c88.0
        for <linux-hwmon@vger.kernel.org>; Wed, 30 Dec 2026 11:25:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798658722; x=1799263522; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8gsGJlFwHwc/EDocNMuvxOvxLMtL62eCJvms03GDSuI=;
        b=kygf8mOK4NUbWGrRaktMDcg2pYkIUGfU6GWLa0Y/cfvPe4WkDPvHAimpl1FRLdF46b
         EMUOzZlQ01+V1J7xX0JDBqHeG8w0JA2EVOOVSuX3YsV+vilDEFSxRtKNHGtF5l5c246u
         zfZRP6q2gxwRbFhpxcCTpt/3KUXBljsMbzZIIiaN6CXXEkMnoHK14E4FOBzd0X61RzqI
         QWX0V/+A4ZU+BKL7Coj8q/eSrWmvPbug4SUWs0dgeBwKsv0dxpZ/VNMTFSSoBaY9/aiH
         n7BILPVw0vFULqxyTK1OaeDDN3JRWgLS/MBWlk86QcS5wSPRcaGzO/jXBNtlRVLRE3Aa
         HdGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798658722; x=1799263522;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8gsGJlFwHwc/EDocNMuvxOvxLMtL62eCJvms03GDSuI=;
        b=wz4dx2vEKLRkP6VD38YHysZBKyfPlNnGc950BUEp4/M3yNgdE1Yn2bkzwxU2mq0u6P
         dew4QCgwEC05eeYhpamUIftBBbXZM9CKvv+Ud+URqei6Dv+CUXCsz0XZNyhetyNhHdGq
         zQ0pOmel+Zxr9uPk8gayOYXH4mPzN8gd/nqxUNBYR3Scb1iAqLZ1kA3i0JzcXYVUcXKl
         mkNErOu5QBKfv6wNOEq94BtVxke1GO21nyf+Gg9TGCkZeAqoMXR0R3tnjgLoR+epaanI
         8qMZMdODral2ZZc2KtbSgqZcSGlCBlVZKhSFHcuTMP8obzQc76c1Wmz2L545zR7C22pj
         53Tw==
X-Gm-Message-State: AB4q+uEs9qp1rj1OPEgWrtROugJAaUiAQHVatrBuOehZdTESUI6ziLEK
	RIThne0Zxh/yzDstsDuiFpEUmFtpayv3KejpUMTvo0ZOtegns9zzpwCy
X-Gm-Gg: AZFdTZftT6ia1k/HO5znMc6eVMmvOxOYslTjdq70mBugQCcCGLOMIK04ky86BN4o/Cf
	EHVMz1X2PvS63jDuaZodBh+McqhyC+u+qqQl33jpEWZaC8ezeGCX2LpLPEoxeVD+tpPiInZiLGM
	lDTZBu9XcsS8BEt0pzz57zygF3fkafDgG+f5aZeT5Qh32RCcLL/nkKOBM2pIEzPIUJyVVa4NDBO
	uDqoyQvth19ISilW2GFcy7eBfsFLGyNFezgnNf/xbBxSA/4/RD8B275mnz7VuHva08cbHzLXFax
	TdleiRQPB/3UHyCig6XVNpYQgJTjKILZ5VfgWIsWW5cC3BFFwmZz17Ynau44qELfwaZqEqHmqhg
	EaueLf3QFwGPPwUze2s/4BWv67iDpeXSfJdK7E49dTIN+kO0NiDyhih58nlJmYPU+RvxunJBkIX
	ttMnyf1i0e4WAffbXL+NhhIRaev/DGgy3djxHfj8nYxSwliwzeznC5/zSf72WcltYAexKIDQLM8
	svaI6TbtqhVQu6kB1SbuNKyiUe5JGK8rLJCY7rTxuXTw6sbI2HRzxncn0aHfLSZ76xcnfNdjrQu
	DgSQF7BUq4AzYcrwMfPe3xxBRo0btIi21G+QSA0FE9ldIKSDydeCfnLViTZx/6VXAyhBPMoKXVN
	q7PKO6iyr1/beQ7h/i/aC1qtrK1vJuszI5JgtG1mj+NhiGC8HUbcOj3k6KjyNDdRcOy3Fhu1ick
	HC9WuIOD3jSKLJm97nvxk1Kg7DrmBfheokHguZ4oGLnkWrhKf4fzD5/5dUMMK07lx8eE9jCB+gb
	2xmmQ==
X-Received: by 2002:a05:7022:b147:20b0:179:a1d0:be39 with SMTP id a92af1059eb24-1c9b96cc5e1mr22891216c88.29.1798658722089;
        Wed, 30 Dec 2026 11:25:22 -0800 (PST)
Received: from seppy ([2600:8800:206:8e00::fc6f])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm111785392c88.8.2026.12.30.11.25.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:25:21 -0800 (PST)
From: Ethan Jimmy <duhxu0@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Ethan Jimmy <duhxu0@gmail.com>
Subject: [PATCH v3] hwmon: (acer-aspire14-ec) Add platform profile support
Date: Wed, 30 Dec 2026 12:24:59 -0700
Message-ID: <20261230192459.252105-1-duhxu0@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The embedded controller exposes a performance profile that selects the
firmware fan curves. The EC reports three modes: silent, normal, and
performance.

Register a platform profile handler that maps quiet, balanced, and
performance to those EC modes. Reading the profile sends the
performance-mode command as a GET; writing it sends the same command as
a SET with the requested mode.

Fan and profile access both use a SET_REPORT followed by a GET_REPORT,
and their callbacks can run concurrently. Move that exchange into a
shared helper and serialize it with the hwmon lock.

The driver does not use ACPI, but the platform profile interface lives
in drivers/acpi/platform_profile.c and is available only when
CONFIG_ACPI is enabled. Select ACPI_PLATFORM_PROFILE only when ACPI is
enabled, and guard the platform profile handler with
IS_ENABLED(CONFIG_ACPI_PLATFORM_PROFILE) so the driver still builds and
exposes the fan sensor with CONFIG_ACPI=n.

Runtime tested on an Acer Aspire A14-52MT.

Signed-off-by: Ethan Jimmy <duhxu0@gmail.com>
---
Changes in v3:
- Drop the hard "depends on ACPI" dependency.
- Select ACPI_PLATFORM_PROFILE only when ACPI is enabled, and guard the
  platform profile handler with IS_ENABLED(CONFIG_ACPI_PLATFORM_PROFILE)
  so the driver still builds with CONFIG_ACPI=n.
- Document the platform profile ACPI dependency.
- Document the performance-mode frame, use a named mode offset, and
  clarify the platform profile class device wording.
- Comment the lock sharing with hwmon and the manual teardown order.

Changes in v2:
- Use the hwmon lock instead of a private mutex.
- Unregister the platform profile handler before stopping the HID device.

 Documentation/hwmon/acer-aspire14-ec.rst |  36 ++++-
 drivers/hwmon/Kconfig                    |   9 +-
 drivers/hwmon/acer-aspire14-ec.c         | 174 ++++++++++++++++++++---
 3 files changed, 196 insertions(+), 23 deletions(-)

diff --git a/Documentation/hwmon/acer-aspire14-ec.rst b/Documentation/hwmon/acer-aspire14-ec.rst
index 73acfb181c39..6630eed8bbeb 100644
--- a/Documentation/hwmon/acer-aspire14-ec.rst
+++ b/Documentation/hwmon/acer-aspire14-ec.rst
@@ -24,11 +24,41 @@ and A14-52MT). The embedded controller is an I2C HID device (vendor
 
 The device is autodetected on those models. The same product id is used
 by other Acer keyboards; those machines stay with hid-generic. On the
-Aspire A14-52M and A14-52MT this driver provides both the keyboard and
-the fan sensor.
+Aspire A14-52M and A14-52MT this driver provides the keyboard and the
+fan sensor, and exposes the performance profile described below.
 
 Fan speed is reported in RPM through the standard hwmon attribute
-``fan1_input``. The driver does not change fan speed.
+``fan1_input``. The driver does not set fan speed directly.
+
+When ACPI platform profile support is enabled (``CONFIG_ACPI_PLATFORM_PROFILE``,
+selected automatically when ACPI is enabled), the driver also exposes
+the performance profile of the embedded controller as a platform
+profile handler. The available profiles are ``quiet``, ``balanced`` and
+``performance``, mapped to the EC's ``silent``, ``normal`` and
+``performance`` modes. The mode selects the firmware fan curves used
+by the EC. The fan sensor works without ACPI platform profile support.
+
+Platform profile
+----------------
+
+The handler is registered as a ``platform-profile`` class device whose
+``name`` attribute is ``acer-aspire14-ec``. The ``choices`` attribute
+lists the supported profiles and the ``profile`` attribute reads or
+changes the active one::
+
+  /sys/class/platform-profile/platform-profile-X/choices
+  /sys/class/platform-profile/platform-profile-X/profile
+
+The platform profile core also exposes the registered handlers
+through the ACPI interface::
+
+  /sys/firmware/acpi/platform_profile_choices
+  /sys/firmware/acpi/platform_profile
+
+When more than one handler is registered, the ACPI interface only
+lists the profiles common to all of them, and shows ``custom`` while
+they are set to different profiles. See
+Documentation/userspace-api/sysfs-platform_profile.rst for details.
 
 Sysfs entries
 -------------
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 2513ad19b0f5..93233c689ab7 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -68,11 +68,12 @@ config SENSORS_ABITUGURU3
 	  will be called abituguru3.
 
 config SENSORS_ACER_ASPIRE14_EC
-	tristate "Acer Aspire 14 AI EC fan sensor"
+	tristate "Acer Aspire 14 AI EC fan sensor and performance profile"
 	depends on HID
 	depends on X86 || COMPILE_TEST
 	depends on DMI || COMPILE_TEST
 	depends on I2C_HID_ACPI || I2C_HID_OF || COMPILE_TEST
+	select ACPI_PLATFORM_PROFILE if ACPI
 	help
 	  If you say yes here you get support for reading the fan
 	  speed from the embedded controller on the Acer Aspire 14 AI
@@ -80,6 +81,12 @@ config SENSORS_ACER_ASPIRE14_EC
 	  device (vendor 0x1025, product 0x174b) that also provides the
 	  keyboard. Fan speed is read-only.
 
+	  The embedded controller also provides the performance profile
+	  (quiet, balanced or performance), which selects the firmware
+	  fan curves. The profile is exposed when ACPI platform profile
+	  support is enabled (selected when ACPI is enabled); the fan
+	  sensor works without it.
+
 	  The same product id is used by other Acer keyboards. This driver
 	  registers only on the Aspire A14-52M and A14-52MT, where it also
 	  provides the keyboard. Other machines stay with hid-generic.
diff --git a/drivers/hwmon/acer-aspire14-ec.c b/drivers/hwmon/acer-aspire14-ec.c
index 58a60f1c6d4d..9141b772532b 100644
--- a/drivers/hwmon/acer-aspire14-ec.c
+++ b/drivers/hwmon/acer-aspire14-ec.c
@@ -11,12 +11,18 @@
  *
  * Fan speed is read with one feature report: A0 00 A0 08 00 02 02. The
  * reply carries a little-endian status word, command id, and RPM.
+ *
+ * The performance mode command (0x0001) shares the frame: byte 5 holds
+ * the operation (SET or GET), byte 6 the mode argument for SET, and the
+ * current mode is returned in byte 5 of the reply.
  */
 
+#include <linux/bitops.h>
 #include <linux/dmi.h>
 #include <linux/hid.h>
 #include <linux/hwmon.h>
 #include <linux/module.h>
+#include <linux/platform_profile.h>
 #include <linux/string.h>
 #include <linux/unaligned.h>
 
@@ -24,30 +30,42 @@
 #define ACER_ASPIRE14_PID 0x174b
 #define ACER_ASPIRE14_REPORT_ID 0xa0
 #define ACER_ASPIRE14_PREFIX 0xa0
-#define ACER_ASPIRE14_CMD_MARK 0x02
+#define ACER_ASPIRE14_MODE_OFFSET 5
 #define ACER_ASPIRE14_RPM_OFFSET 8
 #define ACER_ASPIRE14_MIN_REPLY (ACER_ASPIRE14_RPM_OFFSET + sizeof(u16))
 #define ACER_ASPIRE14_STATUS_OK 0xe000
+#define ACER_ASPIRE14_CMD_PERF_MODE 0x0001
 #define ACER_ASPIRE14_CMD_FAN_RPM 0x0008
 
+#define ACER_ASPIRE14_OP_SET 0x01
+#define ACER_ASPIRE14_OP_GET 0x02
+#define ACER_ASPIRE14_FAN_TACH 0x02
+
+#define ACER_ASPIRE14_MODE_PERFORMANCE 0x00
+#define ACER_ASPIRE14_MODE_NORMAL 0x01
+#define ACER_ASPIRE14_MODE_SILENT 0x02
+
 struct acer_aspire14_data {
 	struct hid_device *hdev;
 	struct device *hwmon_dev;
+#if IS_ENABLED(CONFIG_ACPI_PLATFORM_PROFILE)
+	struct device *ppdev;
+#endif
 	u8 *buf;
 	u32 report_len;
 };
 
-static int acer_aspire14_fan_rpm(struct acer_aspire14_data *data, long *val)
+static int acer_aspire14_exchange(struct acer_aspire14_data *data, u16 command,
+				  u8 op, u8 arg)
 {
-	u16 status, command_id;
 	int ret;
 
 	memset(data->buf, 0, data->report_len);
 	data->buf[0] = ACER_ASPIRE14_REPORT_ID;
 	data->buf[2] = ACER_ASPIRE14_PREFIX;
-	put_unaligned_le16(ACER_ASPIRE14_CMD_FAN_RPM, &data->buf[3]);
-	data->buf[5] = ACER_ASPIRE14_CMD_MARK;
-	data->buf[6] = ACER_ASPIRE14_CMD_MARK;
+	put_unaligned_le16(command, &data->buf[3]);
+	data->buf[5] = op;
+	data->buf[6] = arg;
 
 	ret = hid_hw_raw_request(data->hdev, ACER_ASPIRE14_REPORT_ID, data->buf,
 				 data->report_len, HID_FEATURE_REPORT,
@@ -67,12 +85,23 @@ static int acer_aspire14_fan_rpm(struct acer_aspire14_data *data, long *val)
 	if (ret < ACER_ASPIRE14_MIN_REPLY)
 		return -EIO;
 
-	status = get_unaligned_le16(&data->buf[1]);
-	command_id = get_unaligned_le16(&data->buf[3]);
-	if (status != ACER_ASPIRE14_STATUS_OK ||
-	    command_id != ACER_ASPIRE14_CMD_FAN_RPM)
+	if (get_unaligned_le16(&data->buf[1]) != ACER_ASPIRE14_STATUS_OK ||
+	    get_unaligned_le16(&data->buf[3]) != command)
 		return -EIO;
 
+	return 0;
+}
+
+static int acer_aspire14_fan_rpm(struct acer_aspire14_data *data, long *val)
+{
+	int ret;
+
+	ret = acer_aspire14_exchange(data, ACER_ASPIRE14_CMD_FAN_RPM,
+				     ACER_ASPIRE14_OP_GET,
+				     ACER_ASPIRE14_FAN_TACH);
+	if (ret)
+		return ret;
+
 	*val = get_unaligned_le16(&data->buf[ACER_ASPIRE14_RPM_OFFSET]);
 	return 0;
 }
@@ -106,6 +135,93 @@ static const struct hwmon_chip_info acer_aspire14_chip_info = {
 	.info = acer_aspire14_info,
 };
 
+/*
+ * Platform profile support lives in drivers/acpi and is only built when
+ * CONFIG_ACPI is enabled. Guard the handler with CONFIG_ACPI_PLATFORM_PROFILE
+ * so the fan sensor driver also builds and works without ACPI.
+ */
+#if IS_ENABLED(CONFIG_ACPI_PLATFORM_PROFILE)
+static int acer_aspire14_profile_probe(void *drvdata, unsigned long *choices)
+{
+	set_bit(PLATFORM_PROFILE_QUIET, choices);
+	set_bit(PLATFORM_PROFILE_BALANCED, choices);
+	set_bit(PLATFORM_PROFILE_PERFORMANCE, choices);
+
+	return 0;
+}
+
+static int acer_aspire14_profile_get(struct device *dev,
+				     enum platform_profile_option *profile)
+{
+	struct acer_aspire14_data *data = dev_get_drvdata(dev);
+	u8 mode;
+	int ret;
+
+	/*
+	 * hwmon callbacks are serialized by the hwmon lock, but platform
+	 * profile callbacks are only serialized by profile_lock. Take the
+	 * hwmon lock as well to protect the shared EC buffer.
+	 */
+	guard(hwmon_lock)(data->hwmon_dev);
+
+	ret = acer_aspire14_exchange(data, ACER_ASPIRE14_CMD_PERF_MODE,
+				     ACER_ASPIRE14_OP_GET, 0);
+	if (ret)
+		return ret;
+
+	mode = data->buf[ACER_ASPIRE14_MODE_OFFSET];
+
+	switch (mode) {
+	case ACER_ASPIRE14_MODE_SILENT:
+		*profile = PLATFORM_PROFILE_QUIET;
+		break;
+	case ACER_ASPIRE14_MODE_NORMAL:
+		*profile = PLATFORM_PROFILE_BALANCED;
+		break;
+	case ACER_ASPIRE14_MODE_PERFORMANCE:
+		*profile = PLATFORM_PROFILE_PERFORMANCE;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static int acer_aspire14_profile_set(struct device *dev,
+				     enum platform_profile_option profile)
+{
+	struct acer_aspire14_data *data = dev_get_drvdata(dev);
+	u8 mode;
+
+	switch (profile) {
+	case PLATFORM_PROFILE_QUIET:
+		mode = ACER_ASPIRE14_MODE_SILENT;
+		break;
+	case PLATFORM_PROFILE_BALANCED:
+		mode = ACER_ASPIRE14_MODE_NORMAL;
+		break;
+	case PLATFORM_PROFILE_PERFORMANCE:
+		mode = ACER_ASPIRE14_MODE_PERFORMANCE;
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	/* Serialize with hwmon reads; see acer_aspire14_profile_get(). */
+	guard(hwmon_lock)(data->hwmon_dev);
+
+	return acer_aspire14_exchange(data, ACER_ASPIRE14_CMD_PERF_MODE,
+				      ACER_ASPIRE14_OP_SET, mode);
+}
+
+static const struct platform_profile_ops acer_aspire14_profile_ops = {
+	.probe = acer_aspire14_profile_probe,
+	.profile_get = acer_aspire14_profile_get,
+	.profile_set = acer_aspire14_profile_set,
+};
+#endif
+
 static const struct dmi_system_id acer_aspire14_dmi_table[] = {
 	{
 		.matches = {
@@ -144,7 +260,6 @@ static int acer_aspire14_probe(struct hid_device *hdev,
 			       const struct hid_device_id *id)
 {
 	struct acer_aspire14_data *data;
-	struct device *hwmon_dev;
 	long rpm;
 	u32 report_len;
 	int ret;
@@ -187,15 +302,28 @@ static int acer_aspire14_probe(struct hid_device *hdev,
 	else
 		hid_dbg(hdev, "initial fan speed %ld RPM\n", rpm);
 
-	hwmon_dev =
+	data->hwmon_dev =
 		hwmon_device_register_with_info(&hdev->dev, "aspire14_ec", data,
 						&acer_aspire14_chip_info, NULL);
-	if (IS_ERR(hwmon_dev)) {
-		ret = PTR_ERR(hwmon_dev);
-		hid_warn(hdev, "failed to register hwmon: %pe\n", hwmon_dev);
+	if (IS_ERR(data->hwmon_dev)) {
+		ret = PTR_ERR(data->hwmon_dev);
+		hid_warn(hdev, "failed to register hwmon: %pe\n",
+			 data->hwmon_dev);
+		goto stop;
+	}
+
+#if IS_ENABLED(CONFIG_ACPI_PLATFORM_PROFILE)
+	data->ppdev = platform_profile_register(&hdev->dev, "acer-aspire14-ec",
+						data,
+						&acer_aspire14_profile_ops);
+	if (IS_ERR(data->ppdev)) {
+		ret = PTR_ERR(data->ppdev);
+		hid_warn(hdev, "failed to register platform profile: %pe\n",
+			 data->ppdev);
+		hwmon_device_unregister(data->hwmon_dev);
 		goto stop;
 	}
-	data->hwmon_dev = hwmon_dev;
+#endif
 
 	return 0;
 
@@ -208,8 +336,16 @@ static void acer_aspire14_remove(struct hid_device *hdev)
 {
 	struct acer_aspire14_data *data = hid_get_drvdata(hdev);
 
-	if (data && data->hwmon_dev)
-		hwmon_device_unregister(data->hwmon_dev);
+	/*
+	 * Tear down in reverse order of registration: the profile handler and
+	 * the hwmon device both talk to the EC, so both must be gone before
+	 * hid_hw_stop(). This cannot use devm because devres is released only
+	 * after .remove() returns, once HID has already been stopped.
+	 */
+#if IS_ENABLED(CONFIG_ACPI_PLATFORM_PROFILE)
+	platform_profile_remove(data->ppdev);
+#endif
+	hwmon_device_unregister(data->hwmon_dev);
 	hid_hw_stop(hdev);
 }
 
@@ -251,5 +387,5 @@ late_initcall(acer_aspire14_init);
 module_exit(acer_aspire14_exit);
 
 MODULE_AUTHOR("Ethan Jimmy <duhxu0@gmail.com>");
-MODULE_DESCRIPTION("Acer Aspire 14 AI EC fan driver");
+MODULE_DESCRIPTION("Acer Aspire 14 AI EC driver");
 MODULE_LICENSE("GPL");

base-commit: cc857992480e1d4a9a945bbdcc3c63770cac488e
-- 
2.98.0

