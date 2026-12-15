Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377029;
	b=1Gexmm0tZjX0V/+OPip6Sd1rWh7FRNih73aYzlNPyhUtxPBpJ7qOcLzaHEXUwfGBFQUz
	 oCo+JevfSSnF+iCZ3TdGkQJDZHlu6uP7ocxLy9Y1SEd/9+K1IR5OSGRyUNr0hKp4e79Ei
	 M6QbhD5K4VarVFFq4oa3+hYi01QH4o0v+wwpdU4Fe/cRVVTzjBPzfWOZXCSXEUs0VTf4+
	 Njue1I8bgF+4q2ujyHjxeuWBILVV2uBIxnPygVHCyhOfDFC1Dr7g2EBsErchugcyz9V3I
	 +wuZJgYIH5nVpanEhH03tLKjfRCWTtPNvjsEJ3qtTRmK4HWi20xkIHP5e9y2abgzvYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xieLXcIdBJXmhJ3PsuCArE4bDfFgcJ9sMJuMz+rwU2A=;
	b=Rnutq7Sn5NvkFYPe83Zl9PDhcAFdSzrhHCWwNLEjt+/y4bgJzEZ8rieAHcVMuVVMcdX+
	 g+ANEcQ1iQUZY8NZR70oyRRzyPXDMleabbkVrjSwkVDIWLgWbHRuDcbJEon+9xt0ZibeO
	 13ck0q/lViA1G5kzFqxB5Fw0tpoowC2G4vWAUNpVZnm0Uqmmni80kenk9LsWrj863UL9V
	 sVjhPIB+Rf0nn7C9uZy1LmqFWaftRDZZhLYrM3g5OVH2pBrnM2n8dYuovM35J4xtNsgjg
	 xVA6i/ty4Z3touYbcXD7W7QFQ0poY6qTLJ53AUS32IRmz21SryGzU1TZfnM8L4iegAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=twaja0E8;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC05606A685
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 23:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFC05606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=twaja0E8
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso11856445e9.1
        for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 15:23:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377027; x=1797981827; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xieLXcIdBJXmhJ3PsuCArE4bDfFgcJ9sMJuMz+rwU2A=;
        b=twaja0E8Nh/b/NiTWEPHKvgT7oOhbHe1ipGSn5FVCYnSoM6x0YR22u0NwwSq/dCFX4
         p1wYrCtGH1AqjTfv0jb+MEi2sUWlQytlHzYZ3lWBthqzQHfpcJAbdnI6AiJASSJa6C5L
         VJVyIrXAqY4WlRhZLelEJNULOyKdJZssTFT/pB6p8IdQwDgaNvD8G8drnZFoN5q3N1Vr
         2uBPrOJSy59LZBZBYb6DbfVg1L4z4r36iiMnQ3dvSM1AGkQHbfGzwr4bmjFNBCAP03pM
         H1ShOlA7LwogHmfHrG9rxw1+w56osmGMi2igor3pTUp/PsAfZHAamz5zJzk98OsbSkpa
         ePAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377027; x=1797981827;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xieLXcIdBJXmhJ3PsuCArE4bDfFgcJ9sMJuMz+rwU2A=;
        b=ebiPVlcutdqDTPDG4BaUqGaiyOW9BeMmxlPPUb3yYXQM1dRolT5C78w+eF3kXlj8c0
         FoRxWvmk+XlHw8EWeJ5MPN6DduGzS3qVRdGrbNE0YCUixrankzzoI9H9hAHWZyEtf4OK
         7zlxzkwgPc3kMwAUK4jTOXmonVoG4IHgcG4iqmxxWQPQ95eBCUcjV2wtgUdOu5Lgb0Km
         WOLn4F8m+ZgvBKDi0BIB2jLtQgiuGcCDN8Vc2cz+hC4bnnSCECjVOqvkG8PO7T3rdENB
         SB5CMdLucfPo9SUM4ZsRu/MukcPFF/GJFZQS3mhWI9cJlDhgkbOZKT1E2pPRDjKvnOop
         CpwQ==
X-Forwarded-Encrypted: i=1; AL+hErGC+/ZAxWhc3HtwMi3IbipzILn1GpXT72ydiuaLbf85TZV2a/c3gJeVBGDzcNUeI9Fgs9ewfJNDxVt5lw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGqOm/LaSi+8Kgr6/REwmu4CeBmuNYZeoacfifc8zIWIzvAbL3b
	rtDlOtmBwI+K8qfslHGhEkBqPkMkGOMfmWRgGxSNwaFktwH2TZSkHO/t
X-Gm-Gg: AZFdTZfBpwfZnou+WaTM8IMRcbodr1uiiGCAT8hebXVFWuBS+ymNX4D20PuOtc9xbPv
	+Zf9bGJSyhuSV6z5b9DRr6fe93rYikVvWnZudUSm2zo4jJcW6z4VAATrjSilXZ4byzziLzmUgjx
	Fn2ELExiuN8z6TotHty3fNoy+CkulvJGeW6rXvQ+TR0zZOQ9mByR5abLACutuhpzWkUURHecLWb
	dBSEROJWa68FO/4dSK1pqmkVHJYKhXQyNbZGlQ1F0Rjg2FFOqba1zjJjMLUxlTcS6cWFpmHWpvn
	dQ1jRmrrE49tu5ANUE6gK8wbt8gIlqaMqZjEFE9PBLdZ7xqhz8U5Yi+1uICZOBUJ6KWPseWot3z
	qgVzX+BIfH3KaIeL4dkJf/D6jj11HFIeGCqLjRf4lgmtj6ZbCS1tpphf2LS61V+rVqiA0MQlmqc
	U9l9DSmUis8/UmIQFY6duQ6anxpgAJHV4dQqWPk55p0XftzBvKPM0SLS4rSji3rZdHe82UZafkr
	N/lCcpLXMVt1QC2eBtT2vdVmhmrejvK/3zWJ3OnirQAYNnRJpOQS8OXhSL6AQ90VltO+HNbMwvc
	YZ8uroyJWfKyNLfbPybsH2RUYa1SL+OomzvqB6wxhqoCVRS+nzLWsQdNJ0k1xIx6zCovuvA73J4
	g9vQYe/DSkVvW4lDLXbKn3IpjLWddfQnXZB0Jvg9OS9Juqg950FkFLZztjrfwlStsl5eYtwwvwk
	Itp4nljpohX/225QoQzoLxbZrPhiQYshk6bxQhwsykuK0NUQ==
X-Received: by 2002:a05:600c:3496:b0:4a3:5991:718 with SMTP id 5b1f17b1804b1-4bd92d1b471mr12578975e9.16.1797377027063;
        Tue, 15 Dec 2026 15:23:47 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm119698655e9.10.2026.12.15.15.23.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:23:46 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH 3/5] platform/x86: huawei-wmi: Add fan speed support for MateBook 16s
Date: Wed, 16 Dec 2026 00:23:39 +0100
Message-ID: <20261215232341.2420890-4-christophm30@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215232341.2420890-1-christophm30@gmail.com>
References: <20261215232341.2420890-1-christophm30@gmail.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Huawei MateBook 16s (CREF-XX) has two fans, but the ACPI fan device
reports the speed of the first one only. The speeds of both can be read
with the WMI command 0x0802, so add a hwmon device for them.

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
 drivers/platform/x86/Kconfig      |  5 ++-
 drivers/platform/x86/huawei-wmi.c | 65 +++++++++++++++++++++++++++++++
 2 files changed, 68 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
index 84cb73e66131..f804e751ecaf 100644
--- a/drivers/platform/x86/Kconfig
+++ b/drivers/platform/x86/Kconfig
@@ -21,6 +21,7 @@ config HUAWEI_WMI
 	depends on ACPI_BATTERY
 	depends on ACPI_EC
 	depends on ACPI_WMI
+	depends on HWMON || HWMON=n
 	depends on INPUT
 	depends on SERIO_I8042 || SERIO_I8042=n
 	select INPUT_SPARSEKMAP
@@ -28,8 +29,8 @@ config HUAWEI_WMI
 	select NEW_LEDS
 	help
 	  This driver provides support for Huawei WMI hotkeys, battery charge
-	  control, fn-lock, mic-mute LED, keyboard backlight, and other extra
-	  features.
+	  control, fn-lock, mic-mute LED, keyboard backlight, fan speeds, and
+	  other extra features.
 
 	  To compile this driver as a module, choose M here: the module
 	  will be called huawei-wmi.
diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index f406cec86f12..7bf36165025b 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -11,6 +11,7 @@
 #include <linux/delay.h>
 #include <linux/devm-helpers.h>
 #include <linux/dmi.h>
+#include <linux/hwmon.h>
 #include <linux/i8042.h>
 #include <linux/input.h>
 #include <linux/input/sparse-keymap.h>
@@ -21,6 +22,7 @@
 #include <linux/power_supply.h>
 #include <linux/serio.h>
 #include <linux/sysfs.h>
+#include <linux/unaligned.h>
 #include <linux/wmi.h>
 #include <linux/workqueue.h>
 #include <acpi/battery.h>
@@ -44,6 +46,7 @@ enum {
 	FN_LOCK_SET			= 0x00000704, /* \SFRS */
 	KBD_BACKLIGHT_GET		= 0x00000602, /* \GLIV */
 	KBD_BACKLIGHT_SET		= 0x00000702, /* \SLIV */
+	FAN_SPEED_GET			= 0x00000802, /* \GFNS */
 	MICMUTE_LED_SET			= 0x00000b04, /* \SMLS */
 };
 
@@ -58,6 +61,7 @@ struct quirk_entry {
 	bool report_brightness;
 	bool battery_off_stale;
 	bool kbd_backlight;
+	bool fans;
 };
 
 static struct quirk_entry *quirks;
@@ -139,6 +143,7 @@ static struct quirk_entry quirk_matebook_x = {
 static struct quirk_entry quirk_matebook_16s = {
 	.battery_off_stale = true,
 	.kbd_backlight = true,
+	.fans = true,
 };
 
 static const struct dmi_system_id huawei_quirks[] = {
@@ -461,6 +466,62 @@ static int huawei_wmi_kbd_backlight_setup(struct device *dev)
 	return devm_add_action_or_reset(dev, huawei_wmi_i8042_filter_remove, NULL);
 }
 
+/* Fans */
+
+#define FAN_SPEED_INVALID	0xffff
+
+static int huawei_wmi_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
+				 u32 attr, int channel, long *val)
+{
+	union hwmi_arg arg;
+	u8 ret[0x100] = { 0 };
+	u16 speed;
+	int err;
+
+	arg.cmd = FAN_SPEED_GET;
+	arg.args[2] = channel;
+
+	err = huawei_wmi_cmd(arg.cmd, ret, sizeof(ret));
+	if (err)
+		return err;
+
+	speed = get_unaligned_le16(&ret[1]);
+	if (speed == FAN_SPEED_INVALID)
+		return -ENODATA;
+
+	*val = speed;
+
+	return 0;
+}
+
+static const struct hwmon_ops huawei_wmi_hwmon_ops = {
+	.visible = 0444,
+	.read = huawei_wmi_hwmon_read,
+};
+
+static const struct hwmon_channel_info * const huawei_wmi_hwmon_info[] = {
+	HWMON_CHANNEL_INFO(fan, HWMON_F_INPUT, HWMON_F_INPUT),
+	NULL
+};
+
+static const struct hwmon_chip_info huawei_wmi_hwmon_chip_info = {
+	.ops = &huawei_wmi_hwmon_ops,
+	.info = huawei_wmi_hwmon_info,
+};
+
+static int huawei_wmi_hwmon_setup(struct device *dev)
+{
+	struct device *hwmon;
+
+	if (!IS_ENABLED(CONFIG_HWMON) || !quirks || !quirks->fans)
+		return 0;
+
+	hwmon = devm_hwmon_device_register_with_info(dev, "huawei_wmi", NULL,
+						     &huawei_wmi_hwmon_chip_info, NULL);
+
+	return PTR_ERR_OR_ZERO(hwmon);
+}
+
 /* Battery protection */
 
 static int huawei_wmi_battery_get(int *start, int *end)
@@ -1081,6 +1142,10 @@ static int huawei_wmi_probe(struct platform_device *pdev)
 		if (err)
 			dev_warn(&pdev->dev, "Failed to set up keyboard backlight: %d\n", err);
 
+		err = huawei_wmi_hwmon_setup(&pdev->dev);
+		if (err)
+			dev_warn(&pdev->dev, "Failed to set up hwmon: %d\n", err);
+
 		huawei_wmi_fn_lock_setup(&pdev->dev);
 		huawei_wmi_battery_setup(&pdev->dev);
 		huawei_wmi_debugfs_setup(&pdev->dev);
-- 
2.56.1

