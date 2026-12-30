Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659740;
	b=ch926ezxgNM+6d15P/+fCIIY0jPRM9BDSFpBhJra92Q1Bg0Q7Y0BF8O95gekrCi5eDC7
	 ebSqMXpWxTqnyoCZfpJ0iNFFfZh6f0ogW3nco6sEZz2ZS/GmVdsKZ/if/gGcGeNuwV2WJ
	 cH872zFoapGvSH2fSwq2TCcT/bNhuzmI7MKtmS2hbfODxdAAKXafwF9muSydaLrfMt7es
	 ISnJBTBvRXZdIUYP+GbTEH5hijhc0vND7lot4dXs8bUkgil5LiAiuMRlzlVbcQAHPJ3hd
	 QlrInPXLTVb7UzLKpm5Vng4DI+4qXTKMd4YvILzIE+I5xD5SseHrZ8D8FjOhMXfCXqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9FxO4UtlMOa4/wm6WSt03NShmwBoofHnFLKLHO40u+Q=;
	b=S98kQM+OuMBNs2ZBL/FsKkR0zNPinabRYemDbvymc83+mrzeBB2fpiD7oMe6fm6MEWxW
	 IBB6pAIz/gZGOPRiw4jw5aSFEKVSQpKyVBGDStzgLJEk1V3g/u8eWp20qqov66bAKeyn6
	 gLOZIfQFkGd6pHIUBeMXF79ao6m/PqoJoqOMMUelY/Ecy1cRjsn1kZSbi5Sf2v2BC+BAd
	 K4i5ai7Zp0EE8JTsehW4v8u8gKGFikVpSkmi7ynirLmZoxgme/HQRqjl/mx3EcbPswfQn
	 pd1TeREFrlTGN5mdJICFArXAgct7SBUkxsZb+aY5cAw/5o1MR53aotHvjVZcP41Scxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5qTXQLm;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E3D8606A31F
	for <linux-hwmon@vger.kernel.org>; Wed, 30 Dec 2026 19:42:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E3D8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5qTXQLm
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38aa699ce1cso12584620eec.1
        for <linux-hwmon@vger.kernel.org>; Wed, 30 Dec 2026 11:42:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798659739; x=1799264539; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9FxO4UtlMOa4/wm6WSt03NShmwBoofHnFLKLHO40u+Q=;
        b=V5qTXQLmWf0F02fiw+BgHn1Fg0o+PlomAm1G2Qr6ajcUoS75EFhAbfs/xzQVQjQBzS
         AwrprsLBhCOKpmNhtANs80bUJwwbjSxi3tODCllpixpWzVGXJntKlnYl62a0YruokrkE
         fnZAl8Trq/BJjz94gA3uuJnRtDiOV+DEgZSacCmAt13JiG6WQ1nVQCLLhdQtgMvrzADF
         O8HcbRqgnhVe8tayTMUSrDz70jtXq3Ii8wHSAE4L8yw4TuzhlbBIkncRfzojVOT62mAC
         ypFIVBCT90EmRWD2PPNtugH9/rKhDJr/KeS8mW8AMUaTs+VUbvAh3NNru9NNBO7b+JNR
         BSoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659739; x=1799264539;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9FxO4UtlMOa4/wm6WSt03NShmwBoofHnFLKLHO40u+Q=;
        b=xRfW9RG7/OgDKZdgW/yOVyWAV1aetwiFN/V9yUpSOrRfWC3Sb++OWDbfkPHoudWIG+
         5gvxjkuZKKdyk1RZ6JNzvc60tIAvPRPt7dBWDJBldMNhkZbNAUVPVzyq2Q6fp+lAg8ni
         X+QtvQESlqQldoJOyK8gtf7yIVbC72i+2tt+IQdb2bfZT0d3WeQEtz1KY6c2u/Mv1c09
         UC706jdslaWD9Nzj+pocxGTqRfBnjHP/QcwMNuvbJaWiiNSNS1jPmJkcbJw6ByjmmTFN
         pv6D/HLEXXHr+hR4f6cQBI8aqBIewDQE18Us7lgCxVxgy0B8D+hx6sje1mwmzughD1wD
         y9vQ==
X-Gm-Message-State: AB4q+uGoLStbGSmrOBb1DJubK0fJV2BFC4BRraI9y/MqKLmfWYRT9p4p
	TOS+3mBtJhu9G+oRwH8YGvCgVKo7n1AtOAiVxWF2YtnrAWveQT/y6Q6w
X-Gm-Gg: AZFdTZcCMxEv9FmUROj9531HGC94Q0qQW+qaH9fvwUL7AYaYrtu30fWnu72byXYuyU8
	ZIXDJ2xkqPg6huCnoCgQGOlXBjWmpr/npJWpslkMFe0Hy6uHT1KU99hAO0StnXYutQk/2BjfY8p
	GngblRMvGG6AT+gs4OukvrbuI5Vm5LZQkspzrc/ERqxcj1d9IdPLphX292qryrQENTPEH2KLsYT
	6AF3b8vHGRbQHj7aOA42wsutXiu1FsX9nQDN4A6maAqYrdSSEeZ5uNYFllKvPEQImWDdTXqaEQm
	eTswrrN3IWSZqhFpjnZIR8D3n2+w/NCAEP15NCsVfNE2AcpVFDc0SQB5aMnW2jwmA1h1VsnDv7R
	SVfKR6f73bz828ye6iM6nWhVBRQegnitzPBWCVl4RTZyJE/qPS+VP1YrOk4g2x2a2qaZavdaSlY
	QO+Uc2lpxk8yPfs2JjbjAONLvQ//qY9S607GZ3mlBFqE5TTk72rKjmDNJqLA2z9oeAeXnfaIYQr
	H6/sqg1YuWlqV+pyyggbVE99916o5vPULhZyumay/XYgLTCyn9EmUsRq01vGC5HKGBKHCazSlG5
	s35RLYlqOY2NaBZ2/5pN7FtVSYXr1aGK4h3qHoVnwsScbBzECTwh5dTp9F7NzkA3WWWIpUPjbNn
	kTwLcb5nLP9PSgP0f9sQhc9Owjk8Mn8xxwm+QA4A5WiT/uKfXGUC42FC1cMmQwnQeU+c/PIFeTh
	Svwzy3VG6fgF0x2ojBz+UqoBPML4UhA6YtZXF+hgGFNTtji5cIjBUdW0uT
X-Received: by 2002:a05:7300:2302:b0:38a:3d57:ac0 with SMTP id 5a478bee46e88-38b145b171cmr35646792eec.0.1798659739027;
        Wed, 30 Dec 2026 11:42:19 -0800 (PST)
Received: from seppy ([2600:8800:206:8e00::fc6f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm50639480eec.21.2026.12.30.11.42.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:42:18 -0800 (PST)
From: Ethan Jimmy <duhxu0@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH v4] hwmon: (acer-aspire14-ec) Add platform profile support
Date: Wed, 30 Dec 2026 12:42:17 -0700
Message-ID: <20261230194217.26073-1-duhxu0@gmail.com>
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
exposes the fan sensor with CONFIG_ACPI=n. Skip registering the handler
when ACPI is disabled at boot, since the platform profile core is not
initialized in that case.

Runtime tested on an Acer Aspire A14-52MT.

Signed-off-by: Ethan Jimmy <duhxu0@gmail.com>
---
Changes in v4:
- Skip platform profile registration when ACPI is disabled at boot
  (acpi=off); the platform profile core is not initialized in that case.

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
 drivers/hwmon/acer-aspire14-ec.c         | 184 ++++++++++++++++++++---
 3 files changed, 206 insertions(+), 23 deletions(-)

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
index 58a60f1c6d4d..84b66426aa10 100644
--- a/drivers/hwmon/acer-aspire14-ec.c
+++ b/drivers/hwmon/acer-aspire14-ec.c
@@ -11,12 +11,19 @@
  *
  * Fan speed is read with one feature report: A0 00 A0 08 00 02 02. The
  * reply carries a little-endian status word, command id, and RPM.
+ *
+ * The performance mode command (0x0001) shares the frame: byte 5 holds
+ * the operation (SET or GET), byte 6 the mode argument for SET, and the
+ * current mode is returned in byte 5 of the reply.
  */
 
+#include <linux/acpi.h>
+#include <linux/bitops.h>
 #include <linux/dmi.h>
 #include <linux/hid.h>
 #include <linux/hwmon.h>
 #include <linux/module.h>
+#include <linux/platform_profile.h>
 #include <linux/string.h>
 #include <linux/unaligned.h>
 
@@ -24,30 +31,42 @@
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
@@ -67,12 +86,23 @@ static int acer_aspire14_fan_rpm(struct acer_aspire14_data *data, long *val)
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
@@ -106,6 +136,93 @@ static const struct hwmon_chip_info acer_aspire14_chip_info = {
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
@@ -144,7 +261,6 @@ static int acer_aspire14_probe(struct hid_device *hdev,
 			       const struct hid_device_id *id)
 {
 	struct acer_aspire14_data *data;
-	struct device *hwmon_dev;
 	long rpm;
 	u32 report_len;
 	int ret;
@@ -187,15 +303,37 @@ static int acer_aspire14_probe(struct hid_device *hdev,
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
 		goto stop;
 	}
-	data->hwmon_dev = hwmon_dev;
+
+#if IS_ENABLED(CONFIG_ACPI_PLATFORM_PROFILE)
+	/*
+	 * The platform profile core is not initialized when ACPI is disabled
+	 * at boot; registering would touch the missing ACPI kobject. Skip it
+	 * and keep the fan sensor working.
+	 */
+	if (!acpi_disabled) {
+		data->ppdev =
+			platform_profile_register(&hdev->dev,
+						  "acer-aspire14-ec",
+						  data,
+						  &acer_aspire14_profile_ops);
+		if (IS_ERR(data->ppdev)) {
+			ret = PTR_ERR(data->ppdev);
+			hid_warn(hdev, "failed to register platform profile: %pe\n",
+				 data->ppdev);
+			hwmon_device_unregister(data->hwmon_dev);
+			goto stop;
+		}
+	}
+#endif
 
 	return 0;
 
@@ -208,8 +346,16 @@ static void acer_aspire14_remove(struct hid_device *hdev)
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
 
@@ -251,5 +397,5 @@ late_initcall(acer_aspire14_init);
 module_exit(acer_aspire14_exit);
 
 MODULE_AUTHOR("Ethan Jimmy <duhxu0@gmail.com>");
-MODULE_DESCRIPTION("Acer Aspire 14 AI EC fan driver");
+MODULE_DESCRIPTION("Acer Aspire 14 AI EC driver");
 MODULE_LICENSE("GPL");

base-commit: cc857992480e1d4a9a945bbdcc3c63770cac488e
-- 
2.98.0

