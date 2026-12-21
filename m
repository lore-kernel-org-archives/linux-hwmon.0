Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.108
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797845782;
	b=gBoAzwoyH/imyvkfb4KEn4mFZATGMZ/W3tQCncT3mrvKbtmfYZCrWVjG8rfGKfWZi6zB
	 yyph1/lUvzJPdRNoez1hAmjGnjvmMOUm2c/qrHQEep27L/H+5GNWOZ3ld8HOwbckadKWE
	 jlwWy+2RfbUdSJzzr8skootB6VMVYgCrOEosEVvE3P4YnDdjpo+KUgZPBz/RllDalvSAF
	 I02wHEhjmuImb7kUa+JFaIl29cQEJVtLNsLu63kggsVXlld6sTCCodJZb0U3CTBAgr4zW
	 9qlOyO3n/x1fSDNxs6G36DV/BeSDMv+G3N29rQtYs1FAaPm4UkaLIoFvossr3O0WWYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845782;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=/cQSTqyXcID/FjMHcAu91ltBwM6T/6+bfHGChOTww38=;
	b=mfi695oq+Uizfx/zaY3MxGG5g3I6VWi7FNXeNFwhGZiVrzlZ0ubDHGQ88MjbT2vyYTOz
	 ENke//qWuMgoXsddNw/geV3LqnWL0ac4nX4Xh2kVg0mmbXNqb3jvhLsC+yJkZfXy24X9a
	 1476EYK8joRKiirBqzAkUBStc/CbvsQ6sOzvKCT2P/ONZIXlX2Mn5656kP5Zg2dvhG5rV
	 Uw4T/SMlDg077bIQlaEGr+m/EpNZfR49tfthLhcgikQIFByWC7chX88yN3RY4X714ErPn
	 yJR8Fw5E8FlOkpGGlHxrSSu990pJ+1TEBqxjIm1MuxKn5PdtswktRUvZggA+qMSQrUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b="Dd/Ix0yv";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.108
Received: from sender5-pp-e108.zoho.com (sender5-pp-e108.zoho.com [165.173.182.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D441F606A31A;
	Mon, 21 Dec 2026 09:36:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D441F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=Dd/Ix0yv
ARC-Seal: i=1; a=rsa-sha256; t=1797845385; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=S6osOhuTQpUKACLvGfxzgD+xk3qDGskOX7wVZRQSCdlOBah1QWMUZFGDySRHiFUUwQYuoLKGaZKUs6LBnsK1jwK+7pplwmre9ws1PsJFBdhlnKKKUYY8WOT8NC4fDRAzCzz67No6eN06lcPjoCTLcGdPAbl5NrnLnm11tM2aZAQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797845385; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=/cQSTqyXcID/FjMHcAu91ltBwM6T/6+bfHGChOTww38=; 
	b=LmygdfaALc6liefzvdpcwFNjhJZrOdmr9g8J96pm3M16bL2wdwe/HUdFBtCPU1nAb8seYmcitksRi9OU+YynzBzOo8VVk75pQV8629OhOlYXpPXAmV9m6R4FZC4CuczCif8F6oWEOVyfU1ps4We6Xmt2icbT76leBF9TUBvE2xw=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=Dd/Ix0yvNZyR/9KzdHs+wkEJirtQ+FmtZGzlUcLSt3+ooKsxMQncxjQmX+7tl4Q+3j6gjsqeenBgw+OCqC/IRrwtU8GdGoCJ+mMyTaoMpwNpPK1Hy1j6b0oNJOR6vT5k/hLcqtn57/ixhVr4JRX6W6ttdKBETv/Ta1u6NjByU64=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=/cQSTqyXcID/FjMHcAu91ltBwM6T/6+bfHGChOTww38=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797845384931284.0382585960033;
	Mon, 21 Dec 2026 01:29:44 -0800 (PST)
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
Subject: [PATCH 7/9] hwmon: (it87) Add limits and offsets for temp4 to temp6 on IT8696E
Date: Mon, 21 Dec 2026 01:28:27 -0800
Message-ID: <20261221092829.1053733-8-brian@bmak.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221092829.1053733-1-brian@bmak.me>
References: <20261221092829.1053733-1-brian@bmak.me>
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
comparison, but this was not verified, so just document it. Low limits did
not trigger an alarm for any of the six inputs.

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
 drivers/hwmon/it87.c         | 132 +++++++++++++++++++++++++++++------
 2 files changed, 116 insertions(+), 22 deletions(-)

diff --git a/Documentation/hwmon/it87.rst b/Documentation/hwmon/it87.rst
index 28fec9f24d7a..9ff09ec5821c 100644
--- a/Documentation/hwmon/it87.rst
+++ b/Documentation/hwmon/it87.rst
@@ -350,7 +350,8 @@ The IT8732F supports a closed-loop mode for fan control, but this is not
 currently implemented by the driver.
 
 Temperatures are measured in degrees Celsius. An alarm is triggered once
-when the Overtemperature Shutdown limit is crossed.
+when the Overtemperature Shutdown limit is crossed. On the IT8696E, negative
+values do not work for temp5_max.
 
 Fan rotation speeds are reported in RPM (rotations per minute). An alarm is
 triggered if the rotation speed has dropped below a programmable limit. When
@@ -453,7 +454,8 @@ Temperature offset attributes
 -----------------------------
 
 The driver supports temp[1-3]_offset sysfs attributes to adjust the reported
-temperature for thermal diodes or diode-connected thermal transistors.
+temperature for thermal diodes or diode-connected thermal transistors. On the
+IT8696E, temp[4-6]_offset are supported as well.
 If a temperature sensor is configured for thermistors, the attribute values
 are ignored. If the thermal sensor type is Intel PECI, the temperature offset
 must be programmed to the critical CPU temperature.
diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
index 1defe216e7e2..5323bfda0bc2 100644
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
 
@@ -1243,18 +1286,18 @@ static struct it87_data *it87_update_device(struct device *dev)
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
@@ -1438,10 +1481,10 @@ static ssize_t set_temp(struct device *dev, struct device_attribute *attr,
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
@@ -1482,8 +1525,17 @@ static SENSOR_DEVICE_ATTR_2(temp3_max, S_IRUGO | S_IWUSR, show_temp, set_temp,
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
@@ -2472,6 +2524,13 @@ static SENSOR_DEVICE_ATTR(fan6_alarm, S_IRUGO, show_alarm, NULL, 7);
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
 
@@ -2532,6 +2591,9 @@ static SENSOR_DEVICE_ATTR(temp1_beep, S_IRUGO | S_IWUSR,
 			  show_beep, set_beep, 2);
 static SENSOR_DEVICE_ATTR(temp2_beep, S_IRUGO, show_beep, NULL, 2);
 static SENSOR_DEVICE_ATTR(temp3_beep, S_IRUGO, show_beep, NULL, 2);
+static SENSOR_DEVICE_ATTR(temp4_beep, 0444, show_beep, NULL, 2);
+static SENSOR_DEVICE_ATTR(temp5_beep, 0444, show_beep, NULL, 2);
+static SENSOR_DEVICE_ATTR(temp6_beep, 0444, show_beep, NULL, 2);
 
 static ssize_t vrm_show(struct device *dev, struct device_attribute *attr,
 			char *buf)
@@ -2694,14 +2756,24 @@ static umode_t it87_temp_is_visible(struct kobject *kobj,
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
 	if (a == 3)
 		return (data->has_temp_type & BIT(i)) ? attr->mode : 0;
 
@@ -2740,8 +2812,25 @@ static struct attribute *it87_attributes_temp[] = {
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
 
@@ -3717,10 +3806,12 @@ static void it87_check_limit_regs(struct it87_data *data)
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
 
@@ -3952,6 +4043,7 @@ static int it87_probe(struct platform_device *pdev)
 	data->peci_mask = chip->peci_mask;
 	data->old_peci_mask = chip->old_peci_mask;
 	data->num_temp_map = chip->num_temp_map;
+	data->num_temp_limit = chip->num_temp_limit;
 	if (has_new_tempmap(data)) {
 		data->pwm_temp_map_mask = 0x07;
 		data->pwm_temp_map_shift = 3;
-- 
2.56.1

