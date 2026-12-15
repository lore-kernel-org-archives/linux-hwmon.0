Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377030;
	b=X8t+y4RxpQAJDGPNiF4B4r9nIXm+PH8r7ecak++wMzPoFQtz/x7Fl5yGH9bMPaxGVb8L
	 a0WD32qReWF+uMuXeWnhKedukPCUjXtVxT75ubQxBV0BMm4do01fQdcK21F6E/QaPW7FW
	 RorXILqQNiuLN5gg9UpimhcLrjVPDkH8AR/mhZM+e++oOxwyhujlHoiDEqFVWcJrfUWGk
	 I4s2iDo72SdawXUsl4/hYYMCJotItlJeVsSA23LpB6C5Jmrr0PIgzTsc/wq0PIlsblvtR
	 mlQvK+7O3oavhfXafGs87HgajvltO2XLeSvwSA7fEYq5T/aQsB9nZuSkjWqoRY+vO2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7kqrk/SqS1/MV7s0AaeRaOreCbLivG2iebQp6LEP1JQ=;
	b=5tmX/sbYjUu7QFaJJuiIQzjJeStxVlRRTL9JShvvF+F5Md8xpGolNsA9ZH3GfwcQ0K76
	 TP66990T6xcRxeRIiaIFkzO0En+OHRsVCNfqz612XguZCREPE4RuAdQkD/60JNIMcOy8J
	 9A95Bg12cMPUTin1fVOvgC6ZjKTIIDwLpIZ+2iWxrsMoDq+kcEx4/7MuQluLVZnthBkF4
	 8fUQIIChmxQfG16KuwaJtDL5y1rvdY+y0aSrfh1Do62i6fOCVj+viNvFLW8KOTr5MNi41
	 vajhkTKlgNxZZ2s1gexHQh38uUECPLqyIEL39dPoX0D5p1wriEavzmm8OKoSMrLONkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qev7xFPs;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C3B606A696
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 23:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98C3B606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qev7xFPs
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd81927addso12142315e9.2
        for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 15:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377028; x=1797981828; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7kqrk/SqS1/MV7s0AaeRaOreCbLivG2iebQp6LEP1JQ=;
        b=qev7xFPsvvgGmY7CQxY4OSWFz2tQBdOT+H468YcmYe4x76i2rinmTf1fqWQs8OQr3w
         dfq+X/8lEfCVSTHOsCTUrOo9tEV6lC+k7R/ES2nGNH/+5gfMa/n2O2bC7l2nAugrgZtH
         OKjeXhkwflKK35pIhZMAxH2O7R/6TbumpG1mxhwkznfeTh3YxWXASq8trdnp6nla6SF4
         sNE3JsWbv+6Yojd89ifp3x/vKL9DxQfkDe8cQ8MXQyTypwcDZoEdPsLcajlPNHQXne6R
         yNcv49YX+i8rkuu+4H6rK9+iBUQ1HkXAx68VKbeYNkK3QQt/VIeN86IjQKmm0z/I+RHl
         wgbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377028; x=1797981828;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7kqrk/SqS1/MV7s0AaeRaOreCbLivG2iebQp6LEP1JQ=;
        b=DIcUcJIXeUoAIvlrbQV9cqjiydtihjA36PAuXaE7VgIA0pNl/fn/HMgJT2PASk/a10
         zdtiu7F7CoY9torRISiyEmFWqUqZ75pNSJJ7K0ElIVxvF3nWWAA0fzRQhUaUi9USgVwY
         w1aclOktPEQdnnkzv7tI92TkDcf3vWmm+OnC0r3l1LL0m/JKhhJdFbXYLfdIRV4mccOj
         RdIokVrxjt94BPXyeHldQECi2nb2JHStNF8UGTd+3WuL88D+DAZdRdApj8b27L/NB6fk
         MWGIbUIzXOxrTN0i3BlgsWYQyy4dV2eZz/9yWHpTH4a6toxm+aN2rIwPXjTmfCw7tsO6
         Jhuw==
X-Forwarded-Encrypted: i=1; AL+hErHWCE/xfIjycJEil66lYkWLPmrWBP1LZC+Ch4Kx5iq3MfD4TZa2iTbjN6oEHsEcaJnzd3mRIJw8NCHYCg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEL0WFoP7WVEI/r0tDGDYFucbHHIuAo2mgKmmBCyCQJPfpM68g+
	AMRg++IS9PKLgRn7fNKSN8OKBmZwqBywEdG5gt/T1e1oukVxuaS0tJuZtYqXz4GW
X-Gm-Gg: AZFdTZeLlRdi4dMTVS1w91sd+/vvfpYEygAgXU9ostPL+nBlj2aAeG233Z3lG/Td5TC
	Jk4HrkrY8yZjKVowfIf51+Lh75QN+xOQ9h2AQrwoAz8TauMY33qy5fCXWJHCMVZCRqzoMgndCL4
	aWr22fZYZFDa1htOy194PqcD1/X5OslXgc04X8vqBtlgA9iyNaM2tVEhWA2OnybimMk1YbW5pJd
	bxXNRTsO0tIwT/NzWPT17KxPqcUHehel5NHkW5x6ps9xK7QQXPCXebCo/NivBMKUsPNJFPMdk/+
	bUDV0gJFwgrtDOApLXABRbFlNkYJh4kF08F9/nlb4l6rwNGBI20uE9Zn3fYd7/HfR+ci8tKgmXP
	oUI0S5+WkCoYQhyzF/VjHSuWpLytWbYyYBY1Br1Y2bMrB7gyG89cINgEtuWA5IIAyE6KZbZDvGX
	tdpmWZZI017LmhmP23Tt1o6gkkTEJpk2PJokiZ5vsW39ajAkKoXKhipeoZxDEfsil9IV3Fa3tRU
	RmRBReNIHgwW/hQO4shFu6f43Ams9ypAn/NYfT88DZ4Qgjp9SaKcRSFA8XKvOreXLRX0JPx3g0C
	nBqtSrrIV0mXEbpbEoWNEg1a/CXkpjV82zktboCYN7O6+pEL6mADv69zbkXxv3QLhEQDiX0wDR7
	t2YjwT+pM0a3XsK2ax99V2WfrjP4r9i7KLdBASD8QUvDzae/TeEKgSr19Ks+FtCmdlZfNYVxsTR
	bd9VsGmHhFl6bjZMfVjrcGBsw/
X-Received: by 2002:a05:600c:8286:b0:4bd:8168:edb4 with SMTP id 5b1f17b1804b1-4bd92f71643mr13139045e9.35.1797377028019;
        Tue, 15 Dec 2026 15:23:48 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm119698655e9.10.2026.12.15.15.23.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:23:47 -0800 (PST)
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
Subject: [PATCH 4/5] platform/x86: huawei-wmi: Add platform profile support for MateBook 16s
Date: Wed, 16 Dec 2026 00:23:40 +0100
Message-ID: <20261215232341.2420890-5-christophm30@gmail.com>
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

The Huawei MateBook 16s (CREF-XX) has a turbo mode, which is toggled by
the EC when Fn+P is pressed. It can also be controlled with the WMI
commands 0x0e04 (get) and 0x0f04 (set).

In turbo mode the EC cools more aggressively. Under full load on the
tested machine the fans ran at about 4200 instead of 3000 rpm, and the
CPU stayed at 77 instead of 83 degrees Celsius. The sustained CPU power
was 45 W in both modes.

Register a platform profile with the choices balanced and performance.
The EC sends the WMI events 0x2a0 and 0x2a1 when the mode has changed, so
use them to notify user space.

The turbo mode is not available on battery. There the EC refuses any
change of the mode and sends the event 0x2a6. So return -EBUSY in this
case, and ignore the event.

The EC also turns the turbo mode off when the system is suspended, and
reports this with the event 0x2a0. The driver doesn't restore the mode on
resume, so the profile is balanced then, until user space sets it again.

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
 drivers/platform/x86/Kconfig      |   5 +-
 drivers/platform/x86/huawei-wmi.c | 126 ++++++++++++++++++++++++++++++
 2 files changed, 129 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
index f804e751ecaf..1841a5211494 100644
--- a/drivers/platform/x86/Kconfig
+++ b/drivers/platform/x86/Kconfig
@@ -24,13 +24,14 @@ config HUAWEI_WMI
 	depends on HWMON || HWMON=n
 	depends on INPUT
 	depends on SERIO_I8042 || SERIO_I8042=n
+	select ACPI_PLATFORM_PROFILE
 	select INPUT_SPARSEKMAP
 	select LEDS_CLASS
 	select NEW_LEDS
 	help
 	  This driver provides support for Huawei WMI hotkeys, battery charge
-	  control, fn-lock, mic-mute LED, keyboard backlight, fan speeds, and
-	  other extra features.
+	  control, fn-lock, mic-mute LED, keyboard backlight, fan speeds,
+	  platform profile, and other extra features.
 
 	  To compile this driver as a module, choose M here: the module
 	  will be called huawei-wmi.
diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 7bf36165025b..6aac80e38cb7 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -19,6 +19,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
+#include <linux/platform_profile.h>
 #include <linux/power_supply.h>
 #include <linux/serio.h>
 #include <linux/sysfs.h>
@@ -48,6 +49,8 @@ enum {
 	KBD_BACKLIGHT_SET		= 0x00000702, /* \SLIV */
 	FAN_SPEED_GET			= 0x00000802, /* \GFNS */
 	MICMUTE_LED_SET			= 0x00000b04, /* \SMLS */
+	TURBO_GET			= 0x00000e04, /* \GTUB */
+	TURBO_SET			= 0x00000f04, /* \STUB */
 };
 
 union hwmi_arg {
@@ -62,6 +65,7 @@ struct quirk_entry {
 	bool battery_off_stale;
 	bool kbd_backlight;
 	bool fans;
+	bool platform_profile;
 };
 
 static struct quirk_entry *quirks;
@@ -79,6 +83,7 @@ struct huawei_wmi {
 	struct led_classdev cdev;
 	struct led_classdev kbd_cdev;
 	struct work_struct kbd_hotkey_work;
+	struct device *ppdev;
 	struct device *dev;
 
 	struct mutex wmi_lock;
@@ -144,6 +149,7 @@ static struct quirk_entry quirk_matebook_16s = {
 	.battery_off_stale = true,
 	.kbd_backlight = true,
 	.fans = true,
+	.platform_profile = true,
 };
 
 static const struct dmi_system_id huawei_quirks[] = {
@@ -522,6 +528,107 @@ static int huawei_wmi_hwmon_setup(struct device *dev)
 	return PTR_ERR_OR_ZERO(hwmon);
 }
 
+/* Platform profile */
+
+enum {
+	TURBO_OFF	= 0,
+	TURBO_ON	= 1,
+};
+
+/* Sent when the turbo mode has changed, no matter if by Fn+P or by software */
+#define TURBO_EVENT_OFF		0x2a0
+#define TURBO_EVENT_ON		0x2a1
+
+/* Sent when the EC has refused to change the turbo mode */
+#define TURBO_EVENT_REFUSED	0x2a6
+
+static int huawei_wmi_platform_profile_probe(void *drvdata, unsigned long *choices)
+{
+	__set_bit(PLATFORM_PROFILE_BALANCED, choices);
+	__set_bit(PLATFORM_PROFILE_PERFORMANCE, choices);
+
+	return 0;
+}
+
+static int huawei_wmi_platform_profile_get(struct device *dev,
+					   enum platform_profile_option *profile)
+{
+	u8 ret[0x100] = { 0 };
+	int err;
+
+	err = huawei_wmi_cmd(TURBO_GET, ret, sizeof(ret));
+	if (err)
+		return err;
+
+	switch (ret[1]) {
+	case TURBO_OFF:
+		*profile = PLATFORM_PROFILE_BALANCED;
+		return 0;
+	case TURBO_ON:
+		*profile = PLATFORM_PROFILE_PERFORMANCE;
+		return 0;
+	default:
+		return -EINVAL;
+	}
+}
+
+static int huawei_wmi_platform_profile_set(struct device *dev,
+					   enum platform_profile_option profile)
+{
+	enum platform_profile_option cur;
+	union hwmi_arg arg;
+	int err;
+
+	/* The EC refuses any change on battery, even to the current mode */
+	err = huawei_wmi_platform_profile_get(dev, &cur);
+	if (!err && profile == cur)
+		return 0;
+
+	arg.cmd = TURBO_SET;
+
+	switch (profile) {
+	case PLATFORM_PROFILE_BALANCED:
+		arg.args[2] = TURBO_OFF;
+		break;
+	case PLATFORM_PROFILE_PERFORMANCE:
+		arg.args[2] = TURBO_ON;
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	err = huawei_wmi_cmd(arg.cmd, NULL, 0);
+	if (err && power_supply_is_system_supplied() == 0)
+		return -EBUSY;
+
+	return err;
+}
+
+static const struct platform_profile_ops huawei_wmi_platform_profile_ops = {
+	.probe = huawei_wmi_platform_profile_probe,
+	.profile_get = huawei_wmi_platform_profile_get,
+	.profile_set = huawei_wmi_platform_profile_set,
+};
+
+static int huawei_wmi_platform_profile_setup(struct device *dev)
+{
+	struct huawei_wmi *huawei = dev_get_drvdata(dev);
+	struct device *ppdev;
+
+	if (!quirks || !quirks->platform_profile)
+		return 0;
+
+	ppdev = devm_platform_profile_register(dev, "huawei-wmi", NULL,
+					       &huawei_wmi_platform_profile_ops);
+	if (IS_ERR(ppdev))
+		return PTR_ERR(ppdev);
+
+	/* The event handler is already installed */
+	WRITE_ONCE(huawei->ppdev, ppdev);
+
+	return 0;
+}
+
 /* Battery protection */
 
 static int huawei_wmi_battery_get(int *start, int *end)
@@ -1046,6 +1153,18 @@ static void huawei_wmi_process_key(struct input_dev *idev, int code)
 		kfree(response.pointer);
 	}
 
+	if (code == TURBO_EVENT_OFF || code == TURBO_EVENT_ON) {
+		struct device *ppdev = READ_ONCE(huawei_wmi->ppdev);
+
+		if (ppdev) {
+			platform_profile_notify(ppdev);
+			return;
+		}
+	}
+
+	if (code == TURBO_EVENT_REFUSED && quirks && quirks->platform_profile)
+		return;
+
 	key = sparse_keymap_entry_from_scancode(idev, code);
 	if (!key) {
 		dev_info(&idev->dev, "Unknown key pressed, code: 0x%04x\n", code);
@@ -1146,6 +1265,10 @@ static int huawei_wmi_probe(struct platform_device *pdev)
 		if (err)
 			dev_warn(&pdev->dev, "Failed to set up hwmon: %d\n", err);
 
+		err = huawei_wmi_platform_profile_setup(&pdev->dev);
+		if (err)
+			dev_warn(&pdev->dev, "Failed to set up platform profile: %d\n", err);
+
 		huawei_wmi_fn_lock_setup(&pdev->dev);
 		huawei_wmi_battery_setup(&pdev->dev);
 		huawei_wmi_debugfs_setup(&pdev->dev);
@@ -1170,6 +1293,9 @@ static void huawei_wmi_remove(struct platform_device *pdev)
 		huawei_wmi_battery_exit(&pdev->dev);
 		huawei_wmi_fn_lock_exit(&pdev->dev);
 	}
+
+	/* Freed after this, but huawei_wmi outlives the device */
+	WRITE_ONCE(huawei_wmi->ppdev, NULL);
 }
 
 static struct platform_driver huawei_wmi_driver = {
-- 
2.56.1

