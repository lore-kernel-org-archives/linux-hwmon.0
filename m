Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599456;
	b=GJAgA/jay34K5SSI4EMzBnR2KhPJ9Vlr4ksMhf8CRYroVEjQ/TgG1IjmylVdN0ACdmLV
	 2ouUrSEERkuZRVlglfC82As2FKAuftpQfxLC938j6klXqEE6FrFOrJtdeFKUiAO3Q0Cqv
	 EndRoKyOyRJf060oaY2QkJUiGEIIYd2ZvT7KEtSV8Y3WNe5q5Cr1GzDqOHR3399ehvWFZ
	 lHK1vzqMYV1jaJCMkM5p0hDrCX4WD8PIQLJ8mikq4ll4gTovUgSkiHuAT8JPKPQ855FJR
	 EOkqXZY//9lUyPbHO4jKxhaZuqwH1isenGNDxC9SBi+RXeUu/vlVDm8UZ8adRmrKM/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=DYXMC43Pkko8TZbGzlRJsDG4/tDWx8moxrpCAwDYRFE=;
	b=MNmV05cPvztbtcY0zzmYKKrno2T0xqF8EVZhW/vDtlWI4OG26TAv5LAFPS/uK+hzymEX
	 QY1qJxzlNdL5whXDEPyeNQu7i8xauK0jH0PvGpR0kNaUlK9baYDO+9zVZankMn3CULmZm
	 5Q5YBAZ+NjxtW+XARuYN5X+oXVzv9xSIW8q3vLoCHKsUJKFz1suq9CHOQ64CZrIegYWLy
	 z0RJugNjzI7iUgbhPvVLIQRzkcHw+N5myR9lyYM6fM1xLen7Cmpu88zHAGPeuGOnQBq6p
	 zeobSfNVjWlK8VxkblMNvIDwwxwx+M85atdIUgYQsXtmE2koCd2suDg1MhSOXpZO46g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pe37I5ih;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE45D606A686
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 13:10:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE45D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pe37I5ih
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso18417635e9.3
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 05:10:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797599451; x=1798204251; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DYXMC43Pkko8TZbGzlRJsDG4/tDWx8moxrpCAwDYRFE=;
        b=pe37I5ihAElEPJWG+PFJwkk4YFuu3EGdVTKAMQg24CXNoTp3L1eV4A+9oLLpNQKKG+
         gmX+Ys/+zbeDGSfx9WC+jfHYRuW0onkLMViv45YgEXtB1bfdR2q7CQ9vVekE48ljxgsa
         K3IicrQD158/iI1jMA5yfqdOa4foqrgdHDbZLDUM0ptSQO7XElKGD9ufutCR4QrSZXRd
         hvWzCDmr5cmrpqiLZgTzi7u9xOcBa/ze+eC1fyppltP0VTBJ0WurMZpUUqhDtsSSNrW3
         RzbzzBW+iOAg8HCp6eTI2tXy5287h1VSUBXZetAoPXKg9SPc0U1duAZitokV1B+Os8Yu
         4NCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599451; x=1798204251;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=DYXMC43Pkko8TZbGzlRJsDG4/tDWx8moxrpCAwDYRFE=;
        b=DiIcNgng6p3yxVG4loKCdGU/pwv+R0z19pJJFrcRORv7TJOQYhqJiT4PEJCrJm4Zho
         PYvFWciY6JGmZaRq5mMlT0kRZlFZm4Iy4Zyi0IqnqNzAB9zr28qS1lKEB3o8niBZeYnv
         Pk8sSgr6xwXPQ5/6yYa3emtUcT3Cs+oFYDS0MMh0/6aAHGM7wU2bSqD2mggp25jSRsVH
         /lBT92f2EjRH5cGQzVyD8Z2MhclZRSjuj56zZzEhIlzhT/D7hVZgIn/p3nYTTFrL8XET
         du+cjm48ftcrOVYSZ9EeZq0ozV3kRX2sTqi/yqtNHam7X+TvChZyD/pvuZp35GFwtTCe
         la0Q==
X-Forwarded-Encrypted: i=1; AL+hErH2IGZLWXoGuvIkqAJPR85NkNnLEnd5RpYu4X9R0qlt1f4UKjjcIzqsGxiJv05xX2WwQNi+gm7+THiR6Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGGp1Hn5nyHUr2L8hMIxhwrlx3EzvkI/LPP96MT6qo4VMYumrTT
	VyLyyWQAX/khAX0jCpuCOJhNE0m+Oyk26t0AgWg4ky4lptTV9VPhASie
X-Gm-Gg: AZFdTZdSjo00McUN7qYCnjNgjDzV3xuBqMG5Fz211mLIxGbGZnSiBDCXsA/rn8uxh4Y
	zPT7/hN3ZwIEwH4DhSN5W4T/d4EYrlDa5QDZE0b0jwvvNVR4yV34xFSuciV8P174RMYsnCGr+/B
	HWMQAJ26ve0d4PGSMGaCW3cNhMZxILTk0wdriqdRLKMiyQYpmJVMFnZC8AYWYhji8V/Z7hLF5xo
	IdFzgzC2en6TrgijiS6Uy/mmSdNbHaFbEN5vHU4kOqaX83MuLzi7DbWmzGVThbZ7UwqlCM/9s7s
	j1d+QibJXkzgAmd4240fGuuiCplGTUJ2ra7QCgFxA6SHL2znl/Z3cesKBCgeU2dB1GbGLdowQNv
	kGSt5TDLahFWdk/TyMpeB+o4W/Hx3SG6eQQIIJk/8Aezn4Rb+C+38NKLXZGqzG4//Tctd3YcPWG
	6HRvpTILkx5COcQ5ZmohrubZ061w6MYwIu2zr7It1sTEtOi87L749LeiX707G/mIitwAeuQ20/k
	FhSnS9wvfUXUml0zB11mjz5UwS72wWRf4J8GeFGWU6vxc5RFt9Bc1+4W7kyq81EsyrJb/qt+s40
	JVpTxafc8XTmW9sspZUwu6IilpAPST09EgCx9r+QtIz57wPwWvqcKf+/LlZhw6Rvm/Sat3hXIZ5
	QhzTUKM3RWHhpKOFQFixMuUQOLBJVTAXWX6Qb/aoA2dWxSg==
X-Received: by 2002:a05:600c:4e54:b0:4bd:8a16:c794 with SMTP id 5b1f17b1804b1-4bda5f3fe98mr33466535e9.11.1797599451103;
        Fri, 18 Dec 2026 05:10:51 -0800 (PST)
Received: from dev.local ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92e49c51sm202439005e9.6.2026.12.18.05.10.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:10:50 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
Date: Fri, 18 Dec 2026 14:10:50 +0100
Subject: [PATCH v2] platform/x86: lenovo-wmi-other: Expose fan full speed
 via pwm1_enable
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
Message-Id: <20261218-feat-lenovo-wmi-other-fullspeed-v2-1-63d0446ed3f1@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42QS26EMBBEr4K8TkduAyZmlXtEs2jj9uCI32DDJ
 Bpx9wATKdssn1SqV90PEXkOHEWdPcTMa4hhHHZQL5loWhquDMHtLJRUGhVq8EwJOh7GdYR7H2B
 MLc/gl66LE7MD71BVZF1VKRZ7yzSzD1+n4ePy5LjYT27SUfubmPm27Or0jP2Z64w8a12yhe6Qe
 Rpguvdg3ywW0hgrtapXdbRYigzN2Pch1RnnpEnmVjExFliRlkTemJJRo8GmqHIjqSnFsagNMY3
 z9/mCFc8B/752RUDYLb5gZxuH+v3aU+he9yHism3bD0+alxJgAQAA
X-Change-ID: 20261216-feat-lenovo-wmi-other-fullspeed-fd127abd772e
To: Punnay Sharma <punnaysharma805@gmail.com>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Armin Wolf <W_Armin@gmx.de>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Antheas Kapenekakis <lkml@antheas.dev>, 
 Aditya Dash <mradityadash@gmail.com>, Guenter Roeck <linux@roeck-us.net>, 
 platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599450; l=12197;
 i=karpenkovladyslav227@gmail.com; h=from:subject:message-id;
 bh=p7RR28atkKdn177wM/PAk0BSnI9BSeQaL3pyw27tbgc=;
 b=manVza+2xFX1fkZcP2DO4gG7stqI2wkffmz+HqLgbH8y3dj8YNFb3jTKu0Fk+vEs6LZaZta2z
 oduJYRBfLDtD8JoagOqsFSMroN0pr2ebTGJHUe0tAzf/wj3KCcs4Vea
X-Developer-Key: i=karpenkovladyslav227@gmail.com; a=ed25519;
 pk=w7IGqmD9QlFJxWxRLOSj23do9QEIuVMCQHSHtzenNJI=

The Lenovo LOQ 16IRH8 (82XW, BIOS LZCN45WW) has no LENOVO_FAN_TEST_DATA
and its per-fan RPM setters are no-ops, so its fans are exposed
read-only. Its LENOVO_CAPABILITY_DATA_00 still advertises the global Fan
Full Speed switch, which toggles all fans between automatic control and
full speed.

When no fan channel is tunable and the switch is advertised with GET and
SET support and an initial read succeeds, expose pwm1_enable without
pwm1. Accept 0 (full speed) and 2 (auto) and return -EINVAL otherwise.
Per-channel control already owns pwmX_enable with 0 simulated through
the RPM setter, so prefer per-channel control whenever it is exposed.

SetFeatureValue() gives no reliable confirmation that a write took
effect (the no-op RPM setters on this laptop return 0), so read the
switch back after each write and return -EIO on a mismatch.

On the tested laptop, the EC retains the switch across platform profile
changes but acts on it only on AC power in the custom profile, where
both fans ramp to 5200 RPM. In other profiles or on battery, pwm1_enable
still reads 0 while the switch is set, even though the fans follow the
automatic curve. Do not gate writes on the GameZone thermal mode: the
HWMON interface does not depend on lenovo-wmi-gamezone, and GameZone
still reports custom on battery.

Signed-off-by: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
---
Rebased on v2 of Rong Zhang's "Improve fan reporting and add simulated
PWM control" series [1] for Punnay Sharma to carry in the Fan Method
series.

AI coding assistants (Gemini, Claude, and Codex) helped with code
drafting, review, and changelog editing; all changes were verified and
hardware-tested on the target laptop by the author.

[1] https://lore.kernel.org/platform-driver-x86/20261218-lwmi-fan-pwm-v2-0-f2546bdfa010@rong.moe/

Changes in v2:
- Rebase on v2 of Rong Zhang's fan reporting / simulated PWM series and
  drop the documentation hunk picked up there.
- Merge fullspeed_supported and fullspeed_exposed into a single
  expose_fullspeed flag.
- Move Full Speed handling into the hwmon_pwm switch blocks and call
  lwmi_om_fan_fullspeed_set() directly in lwmi_om_hwmon_write().
- Document the valid == 0 guard with an inline comment.
- Replace the specific laptop model in lenovo-wmi-other.rst with
  "on some devices".
- Link to v1: https://patch.msgid.link/20261216-feat-lenovo-wmi-other-fullspeed-v1-1-2eaf4edbcd16@gmail.com
---
 Documentation/wmi/devices/lenovo-wmi-other.rst |   8 ++
 drivers/platform/x86/lenovo/wmi-other.c        | 127 +++++++++++++++++++++++++
 2 files changed, 135 insertions(+)

diff --git a/Documentation/wmi/devices/lenovo-wmi-other.rst b/Documentation/wmi/devices/lenovo-wmi-other.rst
index 78475ce49..a2616dbca 100644
--- a/Documentation/wmi/devices/lenovo-wmi-other.rst
+++ b/Documentation/wmi/devices/lenovo-wmi-other.rst
@@ -70,6 +70,14 @@ Writing 0 (no fan speed control) to pwmX_enable sets the fan to the maximum
 mapped RPM, but reading back in this case will return 1 (manual) because the
 full speed behavior is simulated using manual control.
 
+If no fan channel is tunable and the firmware advertises a readable and
+writable global Fan Full Speed switch that can be read at registration,
+pwm1_enable is exposed without pwm1 and controls all fans at once. Writing 0
+requests full speed and writing 2 restores automatic control; other values
+return -EINVAL. Reading returns the switch state (0 or 2), which may differ
+from actual fan behavior: on some devices the EC retains the switch across
+platform profile changes and honors it only on AC power in the custom profile.
+
 LENOVO_CAPABILITY_DATA_01
 -------------------------
 
diff --git a/drivers/platform/x86/lenovo/wmi-other.c b/drivers/platform/x86/lenovo/wmi-other.c
index c25cd969a..4b55e8580 100644
--- a/drivers/platform/x86/lenovo/wmi-other.c
+++ b/drivers/platform/x86/lenovo/wmi-other.c
@@ -86,6 +86,7 @@ enum lwmi_feature_id_psu {
 	LWMI_FEATURE_ID_PSU_CHARGE_BEHAVIOUR =	0x02,
 };
 
+#define LWMI_FEATURE_ID_FAN_FULLSPEED 0x02
 #define LWMI_FEATURE_ID_FAN_RPM 0x03
 
 #define LWMI_TYPE_ID_CROSSLOAD	0x01
@@ -114,6 +115,10 @@ enum lwmi_feature_id_psu {
 #define LWMI_CHARGE_TYPE_STANDARD	0x00
 #define LWMI_CHARGE_TYPE_LONGLIFE	0x01
 
+#define LWMI_ATTR_ID_FAN_FULLSPEED                                      \
+	lwmi_attr_id(LWMI_DEVICE_ID_FAN, LWMI_FEATURE_ID_FAN_FULLSPEED, \
+		     LWMI_GZ_THERMAL_MODE_NONE, LWMI_TYPE_ID_NONE)
+
 #define LWMI_ATTR_ID_FAN_RPM(x)                                   \
 	lwmi_attr_id(LWMI_DEVICE_ID_FAN, LWMI_FEATURE_ID_FAN_RPM, \
 		     LWMI_GZ_THERMAL_MODE_NONE, LWMI_FAN_ID(x))
@@ -215,6 +220,7 @@ struct lwmi_om_priv {
 		bool capdata00_collected : 1;
 		bool capdata_fan_collected : 1;
 		bool has_fan_test_data : 1;
+		bool expose_fullspeed : 1;
 	} fan_flags;
 
 	enum power_supply_charge_behaviour charge_behaviour;
@@ -245,6 +251,10 @@ struct lwmi_om_priv {
  * 4. expose_all_fans skips the probe and keeps channels without a usable constraint;
  *    relax_fan_constraint makes fanX_target tunable, but only for channels kept by
  *    expose_all_fans.
+ * 5. When no fan channel is tunable and capdata00 advertises LWMI_ATTR_ID_FAN_FULLSPEED,
+ *    a single pwm1_enable (0=full speed, 2=auto) is exposed as a device-wide fallback.
+ *    Per-channel tuning (including via expose_all_fans + relax_fan_constraint) takes
+ *    precedence.
  */
 static bool expose_all_fans;
 module_param(expose_all_fans, bool, 0444);
@@ -314,6 +324,64 @@ static int lwmi_om_fan_get_set(struct lwmi_om_priv *priv, int channel, u32 *val,
 	return (retval == 0 || retval == 1) ? 0 : -EIO;
 }
 
+/**
+ * lwmi_om_fan_fullspeed_get() - Get global fan Full Speed switch state
+ * @priv: Driver private data structure
+ * @enable: Output pointer for the current switch state
+ *
+ * Return: 0 on success, or an error code.
+ */
+static int lwmi_om_fan_fullspeed_get(struct lwmi_om_priv *priv, bool *enable)
+{
+	struct wmi_method_args_32 args = {
+		.arg0 = LWMI_ATTR_ID_FAN_FULLSPEED,
+	};
+	u32 retval;
+	int err;
+
+	err = lwmi_dev_evaluate_int(priv->wdev, 0x0, LWMI_FEATURE_VALUE_GET,
+				    (unsigned char *)&args, sizeof(args), &retval);
+	if (err)
+		return err;
+
+	if (retval > 1)
+		return -EIO;
+
+	*enable = retval;
+	return 0;
+}
+
+/**
+ * lwmi_om_fan_fullspeed_set() - Set global fan Full Speed switch state
+ * @priv: Driver private data structure
+ * @enable: True to enable Full Speed, false to restore automatic control
+ *
+ * Updates the firmware's global fan Full Speed switch and reads it back to
+ * verify that the firmware latched the switch.
+ *
+ * Return: 0 on success, or an error code.
+ */
+static int lwmi_om_fan_fullspeed_set(struct lwmi_om_priv *priv, bool enable)
+{
+	struct wmi_method_args_32 args = {
+		.arg0 = LWMI_ATTR_ID_FAN_FULLSPEED,
+		.arg1 = enable,
+	};
+	bool readback;
+	int err;
+
+	err = lwmi_dev_evaluate_int(priv->wdev, 0x0, LWMI_FEATURE_VALUE_SET,
+				    (unsigned char *)&args, sizeof(args), NULL);
+	if (err)
+		return err;
+
+	err = lwmi_om_fan_fullspeed_get(priv, &readback);
+	if (err)
+		return err;
+
+	return readback == enable ? 0 : -EIO;
+}
+
 /**
  * lwmi_om_hwmon_is_visible() - Determine visibility of HWMON attributes
  * @drvdata: Driver private data
@@ -335,7 +403,14 @@ static umode_t lwmi_om_hwmon_is_visible(const void *drvdata, enum hwmon_sensor_t
 	if (type == hwmon_pwm) {
 		switch (attr) {
 		case hwmon_pwm_input:
+			if (priv->fan_flags.expose_fullspeed)
+				return 0;
+
+			fallthrough;
 		case hwmon_pwm_enable:
+			if (priv->fan_flags.expose_fullspeed)
+				return channel == 0 ? 0644 : 0;
+
 			type = hwmon_fan;
 			attr = hwmon_fan_target;
 			break;
@@ -467,6 +542,18 @@ static int lwmi_om_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
 						       clamp_val(retval, min_rpm, max_rpm));
 			return 0;
 		case hwmon_pwm_enable:
+			if (priv->fan_flags.expose_fullspeed) {
+				bool fullspeed;
+
+				err = lwmi_om_fan_fullspeed_get(priv, &fullspeed);
+				if (err)
+					return err;
+
+				*val = fullspeed ? LWMI_FAN_PWM_ENABLE_FULL
+						 : LWMI_FAN_PWM_ENABLE_AUTO;
+				return 0;
+			}
+
 			*val = priv->fan_info[channel].last_target == LWMI_FAN_RPM_AUTO
 				? LWMI_FAN_PWM_ENABLE_AUTO : LWMI_FAN_PWM_ENABLE_MANUAL;
 			return 0;
@@ -508,6 +595,17 @@ static int lwmi_om_hwmon_write(struct device *dev, enum hwmon_sensor_types type,
 						      val);
 			break;
 		case hwmon_pwm_enable:
+			if (priv->fan_flags.expose_fullspeed) {
+				switch (val) {
+				case LWMI_FAN_PWM_ENABLE_FULL:
+					return lwmi_om_fan_fullspeed_set(priv, true);
+				case LWMI_FAN_PWM_ENABLE_AUTO:
+					return lwmi_om_fan_fullspeed_set(priv, false);
+				default:
+					return -EINVAL;
+				}
+			}
+
 			switch (val) {
 			case LWMI_FAN_PWM_ENABLE_FULL:
 				val = max_rpm;
@@ -632,6 +730,7 @@ static bool lwmi_om_fan_probe_ro(struct lwmi_om_priv *priv, int channel)
  */
 static void lwmi_om_hwmon_add(struct lwmi_om_priv *priv)
 {
+	bool has_tunable = false;
 	int i, valid;
 
 	if (WARN_ON(priv->hwmon_dev))
@@ -658,11 +757,15 @@ static void lwmi_om_hwmon_add(struct lwmi_om_priv *priv)
 			continue;
 
 		if (priv->fan_info[i].min_rpm >= 0 && priv->fan_info[i].max_rpm >= 0) {
+			if (priv->fan_info[i].supported & LWMI_SUPP_SET)
+				has_tunable = true;
 			valid++;
 			continue;
 		}
 
 		if (expose_all_fans) {
+			if (relax_fan_constraint && (priv->fan_info[i].supported & LWMI_SUPP_SET))
+				has_tunable = true;
 			warn_disabled = (!relax_fan_constraint &&
 					 (priv->fan_info[i].supported & LWMI_SUPP_SET));
 		} else if (!priv->fan_flags.has_fan_test_data && lwmi_om_fan_probe_ro(priv, i)) {
@@ -684,12 +787,29 @@ static void lwmi_om_hwmon_add(struct lwmi_om_priv *priv)
 		}
 	}
 
+	/* Do not expose global Full Speed when fan reporting is unavailable. */
 	if (valid == 0) {
 		dev_warn(&priv->wdev->dev,
 			 "fan reporting/tuning is unsupported on this device\n");
 		return;
 	}
 
+	if (priv->fan_flags.expose_fullspeed) {
+		if (has_tunable) {
+			priv->fan_flags.expose_fullspeed = false;
+		} else {
+			bool fullspeed;
+			int err;
+
+			err = lwmi_om_fan_fullspeed_get(priv, &fullspeed);
+			if (err) {
+				dev_dbg(&priv->wdev->dev,
+					"failed to probe fan full speed: %d\n", err);
+				priv->fan_flags.expose_fullspeed = false;
+			}
+		}
+	}
+
 	priv->hwmon_dev = hwmon_device_register_with_info(&priv->wdev->dev,
 							  LWMI_OM_HWMON_NAME, priv,
 							  &lwmi_om_hwmon_chip_info,
@@ -749,6 +869,7 @@ static void lwmi_om_fan_info_init(struct lwmi_om_priv *priv)
 	priv->fan_flags.capdata00_collected = false;
 	priv->fan_flags.capdata_fan_collected = false;
 	priv->fan_flags.has_fan_test_data = false;
+	priv->fan_flags.expose_fullspeed = false;
 }
 
 /**
@@ -767,6 +888,12 @@ static void lwmi_om_fan_info_collect_cd00(struct lwmi_om_priv *priv)
 		priv->fan_info[i].supported = err ? 0 : capdata00.supported;
 	}
 
+	err = lwmi_cd00_get_data(priv->cd00_list, LWMI_ATTR_ID_FAN_FULLSPEED, &capdata00);
+	if (!err &&
+	    (capdata00.supported & (LWMI_SUPP_VALID | LWMI_SUPP_GET | LWMI_SUPP_SET)) ==
+	    (LWMI_SUPP_VALID | LWMI_SUPP_GET | LWMI_SUPP_SET))
+		priv->fan_flags.expose_fullspeed = true;
+
 	priv->fan_flags.capdata00_collected = true;
 	lwmi_om_hwmon_add(priv);
 }

---
base-commit: e3a6a03b2eae1417a60aaf995e16191c47390ac5
change-id: 20261216-feat-lenovo-wmi-other-fullspeed-fd127abd772e
prerequisite-change-id: afe665eb-lwmi-fan-pwm-b8b14099b062:v2
prerequisite-patch-id: b951b3f5c2af854d2084e512abd935b10ed3d42e
prerequisite-patch-id: c5e39018bf02afb3762cffa3e05d05c444b4fbdd
prerequisite-patch-id: 8c670d08a1ebfb2820c02a47f0a202f612886335
prerequisite-patch-id: 4d5cbc42ace1acbce84067cf27adb83bf4bd3fa9
prerequisite-patch-id: 76efe569dc9a5d6f53154c1f9ae9e7fa26efc617
prerequisite-patch-id: b0839fd08c0ddf10e065264f268ae09a36a1881d

Best regards,
--  
Vladyslav Karpenko <karpenkovladyslav227@gmail.com>

