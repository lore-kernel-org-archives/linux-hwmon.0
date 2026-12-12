Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797102845;
	b=Og8iAAt5vkXcONTC6DvJ7Z1MKZTDoeeT7FqZa9t68G1P9Ys3zL3RF3VS/QmXVYasMA4q
	 UJErxFt64h0O7poY8xVK0qjsrXfXossF1ejAdXBOfIKzUEexWCXC4xUOFfdCfOaT9aGgV
	 JGMGYB2/L34N0p/ViXxGl4C13YhBDd2lGMk0c0R9SMegNV8rm07unb1+9lCQyMpTeWN9Q
	 a9rFJio7zsN7fP3GISjyOqqT/4be9ujJWz+Knyr4loRUG6+V4rAFNxAGgOepe1Gdyof0M
	 rN9JijvmDGVB0iMdsaprFg7+VIJ9lbnY68cUDmc79AyeVOxc7rA17TE03R5uiq3jeBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DynP0Mvo0z69cmde3MiP9ueqsX53FiFbwlobSFnrJL8=;
	b=cbSEGqe59ZcUFlIPUDM/25tpctlxOEwxrpy9+thmLKFtx9dPLsQU9NRSycpQEt6m033Y
	 K3NaAVfxEDAx/s49W3WnIApZA0hcVbrcCwFTbkSci2NkM1mGwIjF+enmhV9jtilQwMNdx
	 1J0NkPTENDAk/4Oe73PaN6VIg29dFkR96DdfvTH2Ew1loSC1ebfHQIcMCFpKbUn3CRZgP
	 4ktGB9+02zsGtYM/X9YZJJBK5v6TPpHWcD6uUWl1AcE0b2qKZkKd4rKnj4GPAvkcuHiug
	 aBZFlEQDhacv1OH/o751z7+31nGG9Zl8WU/GRgBwTRbTWYnYdwrjUNXuh/mIhlMhH8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uD1kYgTZ;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D339A606A31D
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 19:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D339A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uD1kYgTZ
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38190551625so3056736eec.1
        for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 11:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797102844; x=1797707644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DynP0Mvo0z69cmde3MiP9ueqsX53FiFbwlobSFnrJL8=;
        b=uD1kYgTZJhZCdsQxBfvGJGf5sk4idfyoMAGu7Te3IWdr098aM8OZI5TtakIshfLvkn
         /jE/l4qwIeXNThe1vAmpCGriwG2zJh5cq2wpAeQwJiuuJY3cwQpq27miOTE7rRGTCbzo
         c21aEoaY+hBflztitG1n51ZWxh4r0dT77OMrIkNGROxvG7YCVHJW5JkBd/9D6gbkr8uB
         Lb1MCFQTpt3FSwhm3H8T43gJIq2ON0IuikhTWS2lQxxTjZjSghWYztJKO4sL7d+1dLcC
         VZWqWxD0Xj5j4uP29VaEI7ezXb4WR9F0VODeQf9Nwg73Q72497e1GkvJ2exu/fEdK/lA
         qZXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797102844; x=1797707644;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DynP0Mvo0z69cmde3MiP9ueqsX53FiFbwlobSFnrJL8=;
        b=LjDI66p15IetrcAdhGoqpAx1e+KFCn4XY/reNIQvLNePFb2cEhROQhFXMhPVJL/SBs
         A4MedzvhPVYUmNXaHWV2HOP9/cMHzzjgdYy67/rZ5yVPGErAFbjcsLSmiieNsQYPRB8f
         D28mgZO5E75V8FGw9GqqHXRuni9BXMr/wuO3JYtVHZWUKu/XYvkB7bqjpTM8JrgXwI4d
         zRw95XJDNj1JM1x4xtVNgayb67TW6MtFMGorkIbgZkyg5/wXm0Q9uLcYP/u2VuspTB+N
         JknzyTnX+Osey5WWPvjtVHYLl/fEl6X1K0/qxZlCqB22SBHk6w48Zr438Jxd/W5byqaN
         FgVA==
X-Gm-Message-State: AB4q+uFZG2bXI0uZbwjSXFvaaJ5OeKnXmkST9NlEQEmoWqQBk5xaPQeo
	sgM3Km1Njn1AKnQEG/YwV/0ciuTSL/K25P/NRB4HbZ4xjy7yoAv1yTHZ4swOZrvx
X-Gm-Gg: AZFdTZdAtc3IOkTasMwRfwwD7YwrwaCOzsVpzEA3q/ZYoJDiFzaFj/IzjP8YIINYabJ
	CrBFtFlTythw3En1rXCnYqkDgxTqyLE6daATN7GqNvmjKsmHETzuLzuADbk+FDsjCIHmQoCP+yO
	a+VV8Wfit1HUUyRXhesuuOyDnxNIU37cB/PXAfaVE5MFtCo+dAjZgjEnZZuJo4g6cq/Sv6MRt8X
	ClTpotBzl46tL8dOp5OOr6xtG1yc10c3momiSAJ6TazEYd2HTg3WwCRQqEBMgGW4AkJAnW+f3kK
	L6RZThgiyC1ZCDDqoCoWA+BpyIO3jXX9y1yHyPKHD4oQwXFYNS6GZLi0RPJyFnym3QMnjg/TmYm
	e2k7W7HHk+zbDjG1XzSoyGUU4gwjsgihLFj2KkPYHjZoHPVgDzJhx09FOzKeDkOIBW96WNah6yD
	Gf+MkusxVeck5LkPoUWWblCpwPQxWlNCOgngjJym6Fe7NyyU4SLwuYB+StKcVi3ZuwxZ0pPs0Hl
	k2GGaXRVQI0fhP0u7HcjZml5pkSS1tx0s4wCIogrMgRmVOuRqAvjSCcbPT0u/zyRBqeYD6HTgb+
	IIO3luKryeAGqs57bGrLc8J30CSeg9p9ensAVdOt/6W82BhClV/9w36tUZKp2zz09u1kvdDR3Hb
	4eiF3IucutOMSl6UCnYARJ5XMGA52tgE4RoRUEtZ/hVSrhxa4Esq4ghN7aeKlvapl1Kg+MS0627
	ul3OEarDiSOGmnvc8mpXHFa6ScX06MMANk42GNmNS573DLfu8mYm1a9ULzfsxYcCaTUM7V0+I2s
	+9SJkjdwaYaf+A=
X-Received: by 2002:a05:7301:2c84:b0:387:47d9:aa0e with SMTP id 5a478bee46e88-389f6457741mr2673310eec.31.1797102843735;
        Sat, 12 Dec 2026 11:14:03 -0800 (PST)
Received: from seppy (wsip-184-191-139-12.ph.ph.cox.net. [184.191.139.12])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm11047542eec.26.2026.12.12.11.14.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 11:14:03 -0800 (PST)
From: Ethan Jimmy <duhxu0@gmail.com>
To: linux-hwmon@vger.kernel.org
Cc: linux@roeck-us.net,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ethan Jimmy <duhxu0@gmail.com>
Subject: [PATCH v2] hwmon: (acer-aspire14-ec) Add platform profile support
Date: Sat, 12 Dec 2026 12:14:00 -0700
Message-ID: <20261212191400.6926-1-duhxu0@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The embedded controller has a performance profile setting that selects
the firmware fan curves. The EC reports one of three modes: silent,
normal or performance.

Register a platform profile handler with quiet, balanced and
performance profiles, mapped to those modes. Reading the profile sends
a GET command for the performance mode; writing it sends a SET command
with the mode as argument.

Fan and profile access both talk to the EC with a SET_REPORT followed
by a GET_REPORT, and their callbacks can run concurrently. Move the
exchange into a shared helper and serialize it with the hwmon lock.

The new code depends on ACPI, so add that dependency and select
ACPI_PLATFORM_PROFILE.

Runtime tested on an Acer Aspire A14-52MT.

Signed-off-by: Ethan Jimmy <duhxu0@gmail.com>

---
Changes in v2:
- Use the hwmon lock instead of a private mutex.
- Unregister the platform profile handler before stopping the HID device.
---
 Documentation/hwmon/acer-aspire14-ec.rst |  30 ++++-
 drivers/hwmon/Kconfig                    |   8 +-
 drivers/hwmon/acer-aspire14-ec.c         | 143 ++++++++++++++++++++---
 3 files changed, 161 insertions(+), 20 deletions(-)

diff --git a/Documentation/hwmon/acer-aspire14-ec.rst b/Documentation/hwmon/acer-aspire14-ec.rst
index 73acfb181c39..fd81b441cba6 100644
--- a/Documentation/hwmon/acer-aspire14-ec.rst
+++ b/Documentation/hwmon/acer-aspire14-ec.rst
@@ -28,7 +28,35 @@ Aspire A14-52M and A14-52MT this driver provides both the keyboard and
 the fan sensor.
 
 Fan speed is reported in RPM through the standard hwmon attribute
-``fan1_input``. The driver does not change fan speed.
+``fan1_input``. The driver does not set fan speed directly.
+
+The driver also exposes the performance profile of the embedded
+controller as a platform profile handler. The available profiles are
+``quiet``, ``balanced`` and ``performance``, mapped to the EC's
+``silent``, ``normal`` and ``performance`` modes. The mode selects the
+firmware fan curves used by the EC.
+
+Platform profile
+----------------
+
+The handler is registered as a platform profile class device named
+``acer-aspire14-ec``. Its ``choices`` attribute lists the supported
+profiles and its ``profile`` attribute reads or changes the active
+one::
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
index cd1478ada259..287f8dcb2465 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -68,11 +68,13 @@ config SENSORS_ABITUGURU3
 	  will be called abituguru3.
 
 config SENSORS_ACER_ASPIRE14_EC
-	tristate "Acer Aspire 14 AI EC fan sensor"
+	tristate "Acer Aspire 14 AI EC fan sensor and performance profile"
 	depends on HID
 	depends on X86 || COMPILE_TEST
 	depends on DMI || COMPILE_TEST
 	depends on I2C_HID_ACPI || I2C_HID_OF || COMPILE_TEST
+	depends on ACPI
+	select ACPI_PLATFORM_PROFILE
 	help
 	  If you say yes here you get support for reading the fan
 	  speed from the embedded controller on the Acer Aspire 14 AI
@@ -80,6 +82,10 @@ config SENSORS_ACER_ASPIRE14_EC
 	  device (vendor 0x1025, product 0x174b) that also provides the
 	  keyboard. Fan speed is read-only.
 
+	  The embedded controller also provides the performance profile
+	  (quiet, balanced or performance), which selects the firmware
+	  fan curves.
+
 	  The same product id is used by other Acer keyboards. This driver
 	  registers only on the Aspire A14-52M and A14-52MT, where it also
 	  provides the keyboard. Other machines stay with hid-generic.
diff --git a/drivers/hwmon/acer-aspire14-ec.c b/drivers/hwmon/acer-aspire14-ec.c
index 58a60f1c6d4d..1fe2bb870330 100644
--- a/drivers/hwmon/acer-aspire14-ec.c
+++ b/drivers/hwmon/acer-aspire14-ec.c
@@ -13,10 +13,12 @@
  * reply carries a little-endian status word, command id, and RPM.
  */
 
+#include <linux/bitops.h>
 #include <linux/dmi.h>
 #include <linux/hid.h>
 #include <linux/hwmon.h>
 #include <linux/module.h>
+#include <linux/platform_profile.h>
 #include <linux/string.h>
 #include <linux/unaligned.h>
 
@@ -24,30 +26,39 @@
 #define ACER_ASPIRE14_PID 0x174b
 #define ACER_ASPIRE14_REPORT_ID 0xa0
 #define ACER_ASPIRE14_PREFIX 0xa0
-#define ACER_ASPIRE14_CMD_MARK 0x02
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
+	struct device *ppdev;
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
@@ -67,12 +78,23 @@ static int acer_aspire14_fan_rpm(struct acer_aspire14_data *data, long *val)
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
@@ -106,6 +128,80 @@ static const struct hwmon_chip_info acer_aspire14_chip_info = {
 	.info = acer_aspire14_info,
 };
 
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
+	guard(hwmon_lock)(data->hwmon_dev);
+
+	ret = acer_aspire14_exchange(data, ACER_ASPIRE14_CMD_PERF_MODE,
+				     ACER_ASPIRE14_OP_GET, 0);
+	if (ret)
+		return ret;
+
+	mode = data->buf[5];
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
+
 static const struct dmi_system_id acer_aspire14_dmi_table[] = {
 	{
 		.matches = {
@@ -144,7 +240,6 @@ static int acer_aspire14_probe(struct hid_device *hdev,
 			       const struct hid_device_id *id)
 {
 	struct acer_aspire14_data *data;
-	struct device *hwmon_dev;
 	long rpm;
 	u32 report_len;
 	int ret;
@@ -187,18 +282,30 @@ static int acer_aspire14_probe(struct hid_device *hdev,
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
+	data->ppdev = platform_profile_register(&hdev->dev, "acer-aspire14-ec",
+						data,
+						&acer_aspire14_profile_ops);
+	if (IS_ERR(data->ppdev)) {
+		ret = PTR_ERR(data->ppdev);
+		hid_warn(hdev, "failed to register platform profile: %pe\n",
+			 data->ppdev);
+		goto unregister_hwmon;
+	}
 
 	return 0;
 
+unregister_hwmon:
+	hwmon_device_unregister(data->hwmon_dev);
 stop:
 	hid_hw_stop(hdev);
 	return ret;
@@ -208,8 +315,8 @@ static void acer_aspire14_remove(struct hid_device *hdev)
 {
 	struct acer_aspire14_data *data = hid_get_drvdata(hdev);
 
-	if (data && data->hwmon_dev)
-		hwmon_device_unregister(data->hwmon_dev);
+	platform_profile_remove(data->ppdev);
+	hwmon_device_unregister(data->hwmon_dev);
 	hid_hw_stop(hdev);
 }
 

base-commit: a0206908803175ddfeed4aff7aba930418c7a438
-- 
2.56.1

