Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.119
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798058081;
	b=aawFrp8RYJvUp854Vm5hbij4pP3pka+fR5Uj/vTFDomjS9eFVOWVQFjXhX1hjFMmQoA4
	 m8cdnHm2oGAUPynmsGSEdre4QfuMV/qncNqd2oMk3dI7MVNmWuKaNBfOzWfB7XjAimWWW
	 2hg5p7L7Uq1nx4BVwJD6CFlAEAIHQ5/06QZWuUJwTcvJsUjNZiYFxJdmyLLIHaHhQYuo7
	 BlEXc1+/GfCSft1c50RcY5x9CBQJqS/X9Xw0j5p7+q3xMES4dIOnTyMLaNMvjcAb3ZepF
	 hL4qRERDKVsTq+ZO1INabqtNuLo4EP2+F9EeqB5cqBNQLE+S8ApqEAx1oDzAnYgXwZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798058081;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=tRssV1heCeATiW0y66D+JO0mnEkyQDHRuJF8Ra6OL5E=;
	b=H9bXWNhE4B01avdXrWxS/RXVPlwRw01QlRv4IDUTKcRjmyw4vT1tsyCfzxzBrb5OhomO
	 EUc3HGEMzNO4QEq6xOUgOY4Z2BCkcuiaQGD9LOZnQdfEcDoUr0tCc6nh6JY7MTmPvuxt2
	 nQfbV/WerwXw0X6zMABPizaqlcwCel7nGVNnh4enllb80WOmRHgd4NlekR2A5O8cAAZIY
	 wHimW9eqFwoY1SXmDDIYeHQ5XzCYXzTTWUdQHUPZsecwZk7TVToDUDFhojyrdBa8eyzJb
	 BBTm3QHxM/6IdJczeVTc1q50azH6aBw/HO6mVpM2j5TX8zM+25SI5p2LfFRb3+fJWdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=TCEHi3RO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.119
Received: from sender5-pp-f119.zoho.com (sender5-pp-f119.zoho.com [165.173.182.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D69606A31A;
	Wed, 23 Dec 2026 20:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41D69606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=TCEHi3RO
ARC-Seal: i=1; a=rsa-sha256; t=1798057824; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=cp6W0RmUeys9n7vQXX5VJwm7h67DfRErOKGlPG8y2XpIkcs5k2x5wPbRfY1nR9LYSa0if7aevbkcTmz6AJZ/DjxzC9ln899n84qSq51Lc7Aywze8mJARmTHSt7GwPjnf4Is82X2hmK3DY0X6gGPi3It7v7eXOlFQvkM9AJKfzEk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798057824; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=tRssV1heCeATiW0y66D+JO0mnEkyQDHRuJF8Ra6OL5E=; 
	b=iA+sEMFtPYMhWPEzHmpgo42N/dz66Ve9w+gEFGc39fhkVicAm4CXhq4jq9ejeOU2wGlslQYjiTPbQzTuoI9mas7dbgG6rayrYHAtIr3zdfFjlKP/EybgxrmZRzTC8wp1ty4JBxP0vFKkGtyZv2aazBk/g3hFi4X5eqkqBacFDFQ=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=TCEHi3RO+IJfYP4tF+TXsnQMloD9srHnD+kv1vSFyiwkT31+13G0yM+Cr7x5CQCBqrS1ISx6bfvXAj3wDAcPmmUGDpBE+/NdbyyOZ3/pe4ggFuTJa2Fmq0aL3YmALkzp5VoC1ROMlyJ41NYqWSTm61BSBhNTEtkltAkCJIGQl5A=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=tRssV1heCeATiW0y66D+JO0mnEkyQDHRuJF8Ra6OL5E=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798057822405564.0890755254876;
	Wed, 23 Dec 2026 12:30:22 -0800 (PST)
From: Brian Mak <brian@bmak.me>
To: Guenter Roeck <linux@roeck-us.net>,
	Jean Delvare <jdelvare@suse.com>
Cc: linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Frank Crawford <frank@crawford.emu.id.au>,
	Brian Mak <brian@bmak.me>
Subject: [PATCH v3 7/9] hwmon: (it87) Add limits and offsets for temp4 to temp6 on IT8696E
Date: Wed, 23 Dec 2026 12:29:20 -0800
Message-ID: <20261223202922.1968227-8-brian@bmak.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223202922.1968227-1-brian@bmak.me>
References: <20261223202922.1968227-1-brian@bmak.me>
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
X-ZohoMailClient: External

The driver only supports limits, alarms, beeping, and offsets for the first
three temperature inputs. The IT8696E supports them for all six inputs. The
limit and offset registers for temp4 to temp6 do not follow those of the
first three inputs, so use tables with the register addresses. The driver
uses the same beep enable bit for the first three temperature inputs, so
use it for temp4 to temp6 as well. Beeping itself was not tested, since
there is no beeper on the test system.

The alarm bits of temp4 and temp5 follow those of the first three inputs.
The alarm of temp6 is reported in bit 5 of the first alarm register.

Tests on a Gigabyte Z890 AORUS ELITE WIFI7 show that each high limit
triggers the alarm of its own input, and that each offset changes the
reading of its own input. Negative high limits do not work for temp5. With
a reading of about 30 C, limits of -1 C, -10 C, and -128 C did not trigger
an alarm, while they did for the other inputs. This would fit an unsigned
comparison, but this was not verified, so just document it.

Low limits did not trigger an alarm for any of the six inputs. No way to
enable them is known for temp5 and temp6, so do not create temp5_min and
temp6_min on IT8696E.

The out-of-tree driver uses different registers for temp4 to temp6 on some
other chips, and only the IT8696E was tested, so only enable this for the
IT8696E.

When replacing high limits of 255 at load time and on resume, skip
temperature inputs which are not enabled. This applies to all chips. The
pins of temp4 to temp6 can also be used as voltage inputs.

This is based on the limit support which Guenter Roeck wrote for the
out-of-tree version of this driver [1] [2] [3]. There is no public
datasheet for this chip. The limit and offset registers are the ones which
that driver now uses for the IT8696E. The alarm bit of temp6 was found by
testing and differs from the one used there.

[1] https://github.com/frankcrawford/it87/commit/416cfbcd4a62
[2] https://github.com/frankcrawford/it87/commit/57d4d8b8fae3
[3] https://github.com/frankcrawford/it87/commit/3ceb87c4263e

Signed-off-by: Brian Mak <brian@bmak.me>
---
 Documentation/hwmon/it87.rst |   6 +-
 drivers/hwmon/it87.c         | 141 ++++++++++++++++++++++++++++++-----
 2 files changed, 125 insertions(+), 22 deletions(-)

diff --git a/Documentation/hwmon/it87.rst b/Documentation/hwmon/it87.rst
index 490d0cb8cae3..1e75f15b3c44 100644
--- a/Documentation/hwmon/it87.rst
+++ b/Documentation/hwmon/it87.rst
@@ -351,7 +351,8 @@ The IT8732F supports a closed-loop mode for fan control, but this is not
 currently implemented by the driver.
 
 Temperatures are measured in degrees Celsius. An alarm is triggered once
-when the Overtemperature Shutdown limit is crossed.
+when the Overtemperature Shutdown limit is crossed. On the IT8696E, negative
+values do not work for temp5_max, and temp5 and temp6 have no minimum limits.
 
 Fan rotation speeds are reported in RPM (rotations per minute). An alarm is
 triggered if the rotation speed has dropped below a programmable limit. When
@@ -454,7 +455,8 @@ Temperature offset attributes
 -----------------------------
 
 The driver supports temp[1-3]_offset sysfs attributes to adjust the reported
-temperature for thermal diodes or diode-connected thermal transistors.
+temperature for thermal diodes or diode-connected thermal transistors. On the
+IT8696E, temp[4-6]_offset are supported as well.
 If a temperature sensor is configured for thermistors, the attribute values
 are ignored. If the thermal sensor type is Intel PECI, the temperature offset
 must be programmed to the critical CPU temperature.
diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
index bac660334460..76c429c48b52 100644
--- a/drivers/hwmon/it87.c
+++ b/drivers/hwmon/it87.c
@@ -271,7 +271,13 @@ static const u8 IT87_REG_FAN[]         = { 0x0d, 0x0e, 0x0f, 0x80, 0x82, 0x4c };
 static const u8 IT87_REG_FAN_MIN[]     = { 0x10, 0x11, 0x12, 0x84, 0x86, 0x4e };
 static const u8 IT87_REG_FANX[]        = { 0x18, 0x19, 0x1a, 0x81, 0x83, 0x4d };
 static const u8 IT87_REG_FANX_MIN[]    = { 0x1b, 0x1c, 0x1d, 0x85, 0x87, 0x4f };
-static const u8 IT87_REG_TEMP_OFFSET[] = { 0x56, 0x57, 0x59 };
+
+/*
+ * Only the first num_temp_limit entries are used. The registers for temp4 to
+ * temp6 differ between chips. IT8655E and IT8665E reportedly use 0x5a, 0x90,
+ * and 0x91.
+ */
+static const u8 IT87_REG_TEMP_OFFSET[] = { 0x56, 0x57, 0x59, 0x90, 0x91, 0x92 };
 
 #define IT87_REG_FAN_MAIN_CTRL 0x13
 #define IT87_REG_FAN_CTL       0x14
@@ -286,8 +292,19 @@ static const u8 IT87_REG_VIN[]	= { 0x20, 0x21, 0x22, 0x23, 0x24, 0x25, 0x26,
 
 #define IT87_REG_VIN_MAX(nr)   (0x30 + (nr) * 2)
 #define IT87_REG_VIN_MIN(nr)   (0x31 + (nr) * 2)
-#define IT87_REG_TEMP_HIGH(nr) (0x40 + (nr) * 2)
-#define IT87_REG_TEMP_LOW(nr)  (0x41 + (nr) * 2)
+
+/*
+ * Only the first num_temp_limit entries are used. The registers for temp4 to
+ * temp6 differ between chips. IT8655E and IT8665E reportedly use 0x46/0x47,
+ * 0xb4/0xb5, and 0xb6/0xb7. Such chips need separate tables.
+ *
+ * Negative high limits do not work for temp5 on IT8696E. Register values of
+ * 0x80, 0xf6, and 0xff did not trigger an alarm at 30 C, while they did for the
+ * other inputs. The chip may treat this limit as unsigned, but this was not
+ * verified.
+ */
+static const u8 IT87_REG_TEMP_HIGH[]   = { 0x40, 0x42, 0x44, 0xb4, 0xb6, 0xb8 };
+static const u8 IT87_REG_TEMP_LOW[]    = { 0x41, 0x43, 0x45, 0xb5, 0xb7, 0xb9 };
 
 #define IT87_REG_VIN_ENABLE    0x50
 #define IT87_REG_TEMP_ENABLE   0x51
@@ -306,8 +323,6 @@ static const u8 IT87_REG_AUTO_BASE[] = { 0x60, 0x68, 0x70, 0x78, 0xa0, 0xa8 };
 #define NUM_VIN			ARRAY_SIZE(IT87_REG_VIN)
 #define NUM_VIN_LIMIT		8
 #define NUM_TEMP		6
-#define NUM_TEMP_OFFSET		ARRAY_SIZE(IT87_REG_TEMP_OFFSET)
-#define NUM_TEMP_LIMIT		3
 #define IT87_PWM_OLD_NUM_TEMP	3
 #define NUM_FAN			ARRAY_SIZE(IT87_REG_FAN)
 #define NUM_FAN_DIV		3
@@ -320,6 +335,7 @@ struct it87_devices {
 	u32 features;
 	const u8 *reg_pwm;
 	u8 num_temp_map;
+	u8 num_temp_limit;	/* Number of temps with limits and offsets */
 	u8 peci_mask;
 	u8 old_peci_mask;
 	u8 smbus_bitmap;	/* SMBus enable bits in extra config register */
@@ -368,6 +384,7 @@ static const struct it87_devices it87_devices[] = {
 		/* may need to overwrite */
 		.reg_pwm = IT87_REG_PWM,
 		.num_temp_map = 3,
+		.num_temp_limit = 3,
 	},
 	[it8712] = {
 		.name = "it8712",
@@ -376,6 +393,7 @@ static const struct it87_devices it87_devices[] = {
 		/* may need to overwrite */
 		.reg_pwm = IT87_REG_PWM,
 		.num_temp_map = 3,
+		.num_temp_limit = 3,
 	},
 	[it8716] = {
 		.name = "it8716",
@@ -385,6 +403,7 @@ static const struct it87_devices it87_devices[] = {
 		  | FEAT_FANCTL_ONOFF,
 		.reg_pwm = IT87_REG_PWM,
 		.num_temp_map = 3,
+		.num_temp_limit = 3,
 	},
 	[it8718] = {
 		.name = "it8718",
@@ -394,6 +413,7 @@ static const struct it87_devices it87_devices[] = {
 		  | FEAT_PWM_FREQ2 | FEAT_FANCTL_ONOFF,
 		.reg_pwm = IT87_REG_PWM,
 		.num_temp_map = 3,
+		.num_temp_limit = 3,
 		.old_peci_mask = 0x4,
 	},
 	[it8720] = {
@@ -404,6 +424,7 @@ static const struct it87_devices it87_devices[] = {
 		  | FEAT_PWM_FREQ2 | FEAT_FANCTL_ONOFF,
 		.reg_pwm = IT87_REG_PWM,
 		.num_temp_map = 3,
+		.num_temp_limit = 3,
 		.old_peci_mask = 0x4,
 	},
 	[it8721] = {
@@ -415,6 +436,7 @@ static const struct it87_devices it87_devices[] = {
 		  | FEAT_PWM_FREQ2 | FEAT_FANCTL_ONOFF,
 		.reg_pwm = IT87_REG_PWM,
 		.num_temp_map = 3,
+		.num_temp_limit = 3,
 		.peci_mask = 0x05,
 		.old_peci_mask = 0x02,	/* Actually reports PCH */
 	},
@@ -427,6 +449,7 @@ static const struct it87_devices it87_devices[] = {
 		  | FEAT_FANCTL_ONOFF,
 		.reg_pwm = IT87_REG_PWM,
 		.num_temp_map = 3,
+		.num_temp_limit = 3,
 		.peci_mask = 0x07,
 	},
 	[it8732] = {
@@ -438,6 +461,7 @@ static const struct it87_devices it87_devices[] = {
 		  | FEAT_FOUR_PWM | FEAT_FANCTL_ONOFF,
 		.reg_pwm = IT87_REG_PWM,
 		.num_temp_map = 3,
+		.num_temp_limit = 3,
 		.peci_mask = 0x07,
 		.old_peci_mask = 0x02,	/* Actually reports PCH */
 	},
@@ -453,6 +477,7 @@ static const struct it87_devices it87_devices[] = {
 				/* three fans, always 16 bit (guesswork) */
 		.reg_pwm = IT87_REG_PWM,
 		.num_temp_map = 3,
+		.num_temp_limit = 3,
 		.peci_mask = 0x07,
 	},
 	[it8772] = {
@@ -467,6 +492,7 @@ static const struct it87_devices it87_devices[] = {
 				/* three fans, always 16 bit (datasheet) */
 		.reg_pwm = IT87_REG_PWM,
 		.num_temp_map = 3,
+		.num_temp_limit = 3,
 		.peci_mask = 0x07,
 	},
 	[it8781] = {
@@ -477,6 +503,7 @@ static const struct it87_devices it87_devices[] = {
 		  | FEAT_FANCTL_ONOFF,
 		.reg_pwm = IT87_REG_PWM,
 		.num_temp_map = 3,
+		.num_temp_limit = 3,
 		.old_peci_mask = 0x4,
 	},
 	[it8782] = {
@@ -487,6 +514,7 @@ static const struct it87_devices it87_devices[] = {
 		  | FEAT_FANCTL_ONOFF,
 		.reg_pwm = IT87_REG_PWM,
 		.num_temp_map = 3,
+		.num_temp_limit = 3,
 		.old_peci_mask = 0x4,
 	},
 	[it8783] = {
@@ -497,6 +525,7 @@ static const struct it87_devices it87_devices[] = {
 		  | FEAT_FANCTL_ONOFF,
 		.reg_pwm = IT87_REG_PWM,
 		.num_temp_map = 3,
+		.num_temp_limit = 3,
 		.old_peci_mask = 0x4,
 	},
 	[it8786] = {
@@ -507,6 +536,7 @@ static const struct it87_devices it87_devices[] = {
 		  | FEAT_PWM_FREQ2 | FEAT_FANCTL_ONOFF,
 		.reg_pwm = IT87_REG_PWM,
 		.num_temp_map = 3,
+		.num_temp_limit = 3,
 		.peci_mask = 0x07,
 	},
 	[it8790] = {
@@ -517,6 +547,7 @@ static const struct it87_devices it87_devices[] = {
 		  | FEAT_PWM_FREQ2 | FEAT_FANCTL_ONOFF | FEAT_NOCONF,
 		.reg_pwm = IT87_REG_PWM,
 		.num_temp_map = 3,
+		.num_temp_limit = 3,
 		.peci_mask = 0x07,
 	},
 	[it8792] = {
@@ -528,6 +559,7 @@ static const struct it87_devices it87_devices[] = {
 		  | FEAT_NOCONF,
 		.reg_pwm = IT87_REG_PWM,
 		.num_temp_map = 3,
+		.num_temp_limit = 3,
 		.peci_mask = 0x07,
 		.old_peci_mask = 0x02,	/* Actually reports PCH */
 	},
@@ -539,6 +571,7 @@ static const struct it87_devices it87_devices[] = {
 		  | FEAT_AVCC3 | FEAT_PWM_FREQ2,
 		.reg_pwm = IT87_REG_PWM,
 		.num_temp_map = 4,
+		.num_temp_limit = 3,
 		.peci_mask = 0x07,
 	},
 	[it8613] = {
@@ -551,6 +584,7 @@ static const struct it87_devices it87_devices[] = {
 		  | FEAT_AVCC3 | FEAT_NEW_TEMPMAP,
 		.reg_pwm = IT87_REG_PWM_8665,
 		.num_temp_map = 6,
+		.num_temp_limit = 3,
 		.peci_mask = 0x07,
 	},
 	[it8607] = {
@@ -561,6 +595,7 @@ static const struct it87_devices it87_devices[] = {
 		  | FEAT_AVCC3 | FEAT_PWM_FREQ2,
 		.reg_pwm = IT87_REG_PWM,
 		.num_temp_map = 4,
+		.num_temp_limit = 3,
 		.peci_mask = 0x07,
 	},
 	[it8620] = {
@@ -572,6 +607,7 @@ static const struct it87_devices it87_devices[] = {
 		  | FEAT_SIX_TEMP | FEAT_VIN3_5V | FEAT_FANCTL_ONOFF,
 		.reg_pwm = IT87_REG_PWM,
 		.num_temp_map = 3,
+		.num_temp_limit = 3,
 		.peci_mask = 0x07,
 	},
 	[it8622] = {
@@ -583,6 +619,7 @@ static const struct it87_devices it87_devices[] = {
 		  | FEAT_AVCC3 | FEAT_VIN3_5V | FEAT_FOUR_TEMP,
 		.reg_pwm = IT87_REG_PWM_8665,
 		.num_temp_map = 4,
+		.num_temp_limit = 3,
 		.peci_mask = 0x07,
 		.smbus_bitmap = BIT(1) | BIT(2),
 	},
@@ -595,6 +632,7 @@ static const struct it87_devices it87_devices[] = {
 		  | FEAT_SIX_TEMP | FEAT_VIN3_5V | FEAT_FANCTL_ONOFF,
 		.reg_pwm = IT87_REG_PWM,
 		.num_temp_map = 3,
+		.num_temp_limit = 3,
 		.peci_mask = 0x07,
 	},
 	[it8686] = {
@@ -606,6 +644,7 @@ static const struct it87_devices it87_devices[] = {
 		  | FEAT_FANCTL_ONOFF,
 		.reg_pwm = IT87_REG_PWM,
 		.num_temp_map = 3,
+		.num_temp_limit = 3,
 		.smbus_bitmap = BIT(1) | BIT(2),
 	},
 	[it8689] = {
@@ -617,6 +656,7 @@ static const struct it87_devices it87_devices[] = {
 		  | FEAT_FANCTL_ONOFF,
 		.reg_pwm = IT87_REG_PWM,
 		.num_temp_map = 3,
+		.num_temp_limit = 3,
 		.smbus_bitmap = BIT(1) | BIT(2),
 	},
 	[it8696] = {
@@ -628,6 +668,7 @@ static const struct it87_devices it87_devices[] = {
 		  | FEAT_NEW_TEMPMAP | FEAT_MMIO,
 		.reg_pwm = IT87_REG_PWM,
 		.num_temp_map = 7,
+		.num_temp_limit = 6,
 		.smbus_bitmap = BIT(1) | BIT(2),
 	},
 	[it87952] = {
@@ -639,6 +680,7 @@ static const struct it87_devices it87_devices[] = {
 		  | FEAT_NOCONF,
 		.reg_pwm = IT87_REG_PWM,
 		.num_temp_map = 3,
+		.num_temp_limit = 3,
 		.peci_mask = 0x07,
 		.old_peci_mask = 0x02,	/* Actually reports PCH */
 	},
@@ -715,6 +757,7 @@ struct it87_data {
 	u32 features;
 	const u8 *reg_pwm;
 	u8 num_temp_map;
+	u8 num_temp_limit;
 	u8 peci_mask;
 	u8 old_peci_mask;
 
@@ -829,6 +872,12 @@ static bool in_has_low_limit(const struct it87_data *data, int nr)
 	return !(data->type == it8696 && (nr == 5 || nr == 6));
 }
 
+/* On IT8696E, the low limits of temp5 and temp6 have no effect */
+static bool temp_has_low_limit(const struct it87_data *data, int nr)
+{
+	return !(data->type == it8696 && (nr == 4 || nr == 5));
+}
+
 static int in_from_reg(const struct it87_data *data, int nr, int val)
 {
 	return DIV_ROUND_CLOSEST(val * adc_lsb(data, nr), 10);
@@ -1241,18 +1290,18 @@ static struct it87_data *it87_update_device(struct device *dev)
 			data->temp[i][0] =
 				it87_read_value(data, IT87_REG_TEMP(i));
 
-			if (has_temp_offset(data) && i < NUM_TEMP_OFFSET)
+			if (i >= data->num_temp_limit)
+				continue;
+
+			if (has_temp_offset(data))
 				data->temp[i][3] =
 				  it87_read_value(data,
 						  IT87_REG_TEMP_OFFSET[i]);
 
-			if (i >= NUM_TEMP_LIMIT)
-				continue;
-
 			data->temp[i][1] =
-				it87_read_value(data, IT87_REG_TEMP_LOW(i));
+				it87_read_value(data, IT87_REG_TEMP_LOW[i]);
 			data->temp[i][2] =
-				it87_read_value(data, IT87_REG_TEMP_HIGH(i));
+				it87_read_value(data, IT87_REG_TEMP_HIGH[i]);
 		}
 
 		/* Newer chips don't have clock dividers */
@@ -1437,10 +1486,10 @@ static ssize_t set_temp(struct device *dev, struct device_attribute *attr,
 	switch (index) {
 	default:
 	case 1:
-		reg = IT87_REG_TEMP_LOW(nr);
+		reg = IT87_REG_TEMP_LOW[nr];
 		break;
 	case 2:
-		reg = IT87_REG_TEMP_HIGH(nr);
+		reg = IT87_REG_TEMP_HIGH[nr];
 		break;
 	case 3:
 		regval = it87_read_value(data, IT87_REG_BEEP_ENABLE);
@@ -1481,8 +1530,17 @@ static SENSOR_DEVICE_ATTR_2(temp3_max, S_IRUGO | S_IWUSR, show_temp, set_temp,
 static SENSOR_DEVICE_ATTR_2(temp3_offset, S_IRUGO | S_IWUSR, show_temp,
 			    set_temp, 2, 3);
 static SENSOR_DEVICE_ATTR_2(temp4_input, S_IRUGO, show_temp, NULL, 3, 0);
+static SENSOR_DEVICE_ATTR_2(temp4_min, 0644, show_temp, set_temp, 3, 1);
+static SENSOR_DEVICE_ATTR_2(temp4_max, 0644, show_temp, set_temp, 3, 2);
+static SENSOR_DEVICE_ATTR_2(temp4_offset, 0644, show_temp, set_temp, 3, 3);
 static SENSOR_DEVICE_ATTR_2(temp5_input, S_IRUGO, show_temp, NULL, 4, 0);
+static SENSOR_DEVICE_ATTR_2(temp5_min, 0644, show_temp, set_temp, 4, 1);
+static SENSOR_DEVICE_ATTR_2(temp5_max, 0644, show_temp, set_temp, 4, 2);
+static SENSOR_DEVICE_ATTR_2(temp5_offset, 0644, show_temp, set_temp, 4, 3);
 static SENSOR_DEVICE_ATTR_2(temp6_input, S_IRUGO, show_temp, NULL, 5, 0);
+static SENSOR_DEVICE_ATTR_2(temp6_min, 0644, show_temp, set_temp, 5, 1);
+static SENSOR_DEVICE_ATTR_2(temp6_max, 0644, show_temp, set_temp, 5, 2);
+static SENSOR_DEVICE_ATTR_2(temp6_offset, 0644, show_temp, set_temp, 5, 3);
 
 static int get_temp_type(struct it87_data *data, int index)
 {
@@ -2470,6 +2528,13 @@ static SENSOR_DEVICE_ATTR(fan6_alarm, S_IRUGO, show_alarm, NULL, 7);
 static SENSOR_DEVICE_ATTR(temp1_alarm, S_IRUGO, show_alarm, NULL, 16);
 static SENSOR_DEVICE_ATTR(temp2_alarm, S_IRUGO, show_alarm, NULL, 17);
 static SENSOR_DEVICE_ATTR(temp3_alarm, S_IRUGO, show_alarm, NULL, 18);
+static SENSOR_DEVICE_ATTR(temp4_alarm, 0444, show_alarm, NULL, 19);
+static SENSOR_DEVICE_ATTR(temp5_alarm, 0444, show_alarm, NULL, 20);
+/*
+ * Only verified on IT8696E. Other chips reportedly use bit 21 for temp6, but
+ * a temp6 alarm does not set this bit on IT8696E.
+ */
+static SENSOR_DEVICE_ATTR(temp6_alarm, 0444, show_alarm, NULL, 5);
 static SENSOR_DEVICE_ATTR(intrusion0_alarm, S_IRUGO | S_IWUSR,
 			  show_alarm, clear_intrusion, 4);
 
@@ -2530,6 +2595,9 @@ static SENSOR_DEVICE_ATTR(temp1_beep, S_IRUGO | S_IWUSR,
 			  show_beep, set_beep, 2);
 static SENSOR_DEVICE_ATTR(temp2_beep, S_IRUGO, show_beep, NULL, 2);
 static SENSOR_DEVICE_ATTR(temp3_beep, S_IRUGO, show_beep, NULL, 2);
+static SENSOR_DEVICE_ATTR(temp4_beep, 0444, show_beep, NULL, 2);
+static SENSOR_DEVICE_ATTR(temp5_beep, 0444, show_beep, NULL, 2);
+static SENSOR_DEVICE_ATTR(temp6_beep, 0444, show_beep, NULL, 2);
 
 static ssize_t vrm_show(struct device *dev, struct device_attribute *attr,
 			char *buf)
@@ -2695,14 +2763,27 @@ static umode_t it87_temp_is_visible(struct kobject *kobj,
 	int i = index / 7;	/* temperature index */
 	int a = index % 7;	/* attribute index */
 
+	/*
+	 * temp4 to temp6 start at index 21 and have 6 attributes each, since
+	 * they have no type attribute (a == 3). Skip that attribute index, so
+	 * that a means the same attribute for all temperature inputs.
+	 */
 	if (index >= 21) {
-		i = index - 21 + 3;
-		a = 0;
+		i = (index - 21) / 6 + 3;
+		a = (index - 21) % 6;
+		if (a >= 3)
+			a++;
 	}
 
 	if (!(data->has_temp & BIT(i)))
 		return 0;
 
+	if (a && i >= data->num_temp_limit)
+		return 0;
+
+	if (a == 2 && !temp_has_low_limit(data, i))
+		return 0;
+
 	if (a == 3)
 		return (data->has_temp_type & BIT(i)) ? attr->mode : 0;
 
@@ -2741,8 +2822,25 @@ static struct attribute *it87_attributes_temp[] = {
 	&sensor_dev_attr_temp3_beep.dev_attr.attr,
 
 	&sensor_dev_attr_temp4_input.dev_attr.attr,	/* 21 */
-	&sensor_dev_attr_temp5_input.dev_attr.attr,
-	&sensor_dev_attr_temp6_input.dev_attr.attr,
+	&sensor_dev_attr_temp4_max.dev_attr.attr,
+	&sensor_dev_attr_temp4_min.dev_attr.attr,
+	&sensor_dev_attr_temp4_alarm.dev_attr.attr,
+	&sensor_dev_attr_temp4_offset.dev_attr.attr,
+	&sensor_dev_attr_temp4_beep.dev_attr.attr,
+
+	&sensor_dev_attr_temp5_input.dev_attr.attr,	/* 27 */
+	&sensor_dev_attr_temp5_max.dev_attr.attr,
+	&sensor_dev_attr_temp5_min.dev_attr.attr,
+	&sensor_dev_attr_temp5_alarm.dev_attr.attr,
+	&sensor_dev_attr_temp5_offset.dev_attr.attr,
+	&sensor_dev_attr_temp5_beep.dev_attr.attr,
+
+	&sensor_dev_attr_temp6_input.dev_attr.attr,	/* 33 */
+	&sensor_dev_attr_temp6_max.dev_attr.attr,
+	&sensor_dev_attr_temp6_min.dev_attr.attr,
+	&sensor_dev_attr_temp6_alarm.dev_attr.attr,
+	&sensor_dev_attr_temp6_offset.dev_attr.attr,
+	&sensor_dev_attr_temp6_beep.dev_attr.attr,
 	NULL
 };
 
@@ -3727,10 +3825,12 @@ static void it87_check_limit_regs(struct it87_data *data)
 		if (reg > high_max)
 			it87_write_value(data, IT87_REG_VIN_MAX(i), high_max);
 	}
-	for (i = 0; i < NUM_TEMP_LIMIT; i++) {
-		reg = it87_read_value(data, IT87_REG_TEMP_HIGH(i));
+	for (i = 0; i < data->num_temp_limit; i++) {
+		if (!(data->has_temp & BIT(i)))
+			continue;
+		reg = it87_read_value(data, IT87_REG_TEMP_HIGH[i]);
 		if (reg == 0xff)
-			it87_write_value(data, IT87_REG_TEMP_HIGH(i), 127);
+			it87_write_value(data, IT87_REG_TEMP_HIGH[i], 127);
 	}
 }
 
@@ -3962,6 +4062,7 @@ static int it87_probe(struct platform_device *pdev)
 	data->peci_mask = chip->peci_mask;
 	data->old_peci_mask = chip->old_peci_mask;
 	data->num_temp_map = chip->num_temp_map;
+	data->num_temp_limit = chip->num_temp_limit;
 	if (has_new_tempmap(data)) {
 		data->pwm_temp_map_mask = 0x07;
 		data->pwm_temp_map_shift = 3;
-- 
2.56.1

