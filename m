Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.109
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797891643;
	b=vZy6TLfYdmtOp5EjSsFoxfCHeFpQ5Z77EUQYZNNLZh4sYrxoiB4GuvlywE0eothIPAOX
	 kSuGK7UBh/ngtFa2/J3tEDk0U1I85tCQlkcP1yRzH9UzPL8KmFfyecqCF4FKY6Mgd56Pi
	 Fc9/ypOUY/DRQCo6ooip/KjhnvcOD1nIkXboUVh/tohLLjQLYxHFVWFtQUWCcA7y3KFUs
	 ds57HjVlOiWO8/VU5MJUdUwTOqSl9Q8usywhH0BvIFKxgLgj73eBOrow3T8eA30oUyyD+
	 HI8VaS0kzx3jtixLwyNJhDot9c6C+XmuYfzQnFR8s1rarK73TWXDjwnmOgDcTiv0qHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891643;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=emcd/2gVAjICx8ZGmOIRpb+4QS8HN6Sf5j1SGDLs1zQ=;
	b=vw5C58QycdvLwUcrLPGW6RVEV5ss6ho46krtmQtiRNtYtxGNlFZH4bqPm/qBGTNPlrA4
	 ajqhpUsImfYKPmX5MlvvGY7peLsTK1jlVm66kOGH4DtzDXfkm3vGmEDJ7oskdDNKjlpKf
	 j8QTzXnimKFf174DLp5UVGJbQbCjf4mJ8leV2dCopO1nlJCWlsrxb3TP+ci7Sd6Rb1ecC
	 yFrs+SikmeqeFgA4Cn2meXDkbV8NxX7IcQgNuGLYvf17gSCeSC6CGBz1uGKqc+UM/iCah
	 MIq6xyi9pcOxZSc1Kuf46WsBg/4Fi8gMTIt2hG56dm+w0tt2eX1nNtYp8a82z2RTndQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=b6UY5x+q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.109
Received: from sender5-pp-e109.zoho.com (sender5-pp-e109.zoho.com [165.173.182.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53437606A31A;
	Mon, 21 Dec 2026 22:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53437606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=b6UY5x+q
ARC-Seal: i=1; a=rsa-sha256; t=1797891371; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Ey/9sThgxal9VIhv8RKM0Gz4r3aPiDV8DiFmMmSmDHH3xFelzL7YNMNVSjVO1EDOZCNiulyyI9swiTabv/cdp8hprLss/ZXctplY8We/1b8lysIbkaE+4pp9LdrEaXjf2Byab0Mw0TS9DPIU5Oq7BwiNmmg1LZoVZi/KqjmJkuc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797891371; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=emcd/2gVAjICx8ZGmOIRpb+4QS8HN6Sf5j1SGDLs1zQ=; 
	b=g/wsLENKjcQ5YVYCgrqo+itJpEbf8EHtWmdc0s4CCRO510hV0tl8mcetA+tcKup9hh2rezH2G6dOQyCUBl4HIJL5aAGxH4w+lVHKdfb8rfW3ar1ypeAB7e0ErA0xojEPjMGEeITmjAt8uOshBHNNAzvfzVQZUF/7aRajufSd2gM=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=b6UY5x+q1Qd7KLO8PovYtFBkgRaLJ0SrVzVqSEyaQB51bXugV8EjLe3piQYw1Wr86Qjt/qXyB3miDHV8p/vwcyUqeT0HIBrsUY1Qu9j9dRvJ2yT9I9Kvye8dYJCt3DLqHF/csfndEZf2V16r0f52b/nVxTguFty6IClw0ic5HSc=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=emcd/2gVAjICx8ZGmOIRpb+4QS8HN6Sf5j1SGDLs1zQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797891368943303.40182037448994;
	Mon, 21 Dec 2026 14:16:08 -0800 (PST)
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
Subject: [PATCH v2 8/9] hwmon: (it87) Enable low limits of temp1 to temp4 on IT8696E
Date: Mon, 21 Dec 2026 14:15:41 -0800
Message-ID: <20261221221542.12374-9-brian@bmak.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221221542.12374-1-brian@bmak.me>
References: <20261221221542.12374-1-brian@bmak.me>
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

Low temperature limits do not trigger alarms on the IT8696E unless they
are enabled in register 0x0c. Bits 3, 6, and 7 enable the low limits of
temp1, temp2, and temp3. The datasheets of older chips, such as the
IT8728F, describe these bits as "Enhanced Interrupt Mode Enable". With
these bits set, an alarm is triggered if a temperature is above its high
limit or below its low limit. Bit 0 does the same for temp4.

There is no datasheet for the IT8696E. This was found by setting each bit
on a Gigabyte Z890 AORUS ELITE WIFI7, where none of them is set by default.
No such bit is known for temp5 and temp6.

Add a feature flag for chips which need this, and set the bits when the
driver is loaded and on resume. Only set the flag for the IT8696E, since
this was not verified on other chips.

The low limits default to 127 C, which would trigger constant alarms once
the bits are set. Change such limits to -128 C first, so there is no alarm
until the user sets a limit. Do not use 0 C, since disconnected sensors can
report negative temperatures, such as -55 C, and would trigger constant
alarms.

Skip sensors which are not present, and limits which are already enabled.
This keeps a low limit of 127 C set by the user when the driver is
reloaded.

Signed-off-by: Brian Mak <brian@bmak.me>
---
 Documentation/hwmon/it87.rst |  5 ++++-
 drivers/hwmon/it87.c         | 42 +++++++++++++++++++++++++++++++++++-
 2 files changed, 45 insertions(+), 2 deletions(-)

diff --git a/Documentation/hwmon/it87.rst b/Documentation/hwmon/it87.rst
index 144453359ae1..9c32c148f2b4 100644
--- a/Documentation/hwmon/it87.rst
+++ b/Documentation/hwmon/it87.rst
@@ -352,7 +352,10 @@ currently implemented by the driver.
 
 Temperatures are measured in degrees Celsius. An alarm is triggered once
 when the Overtemperature Shutdown limit is crossed. On the IT8696E, negative
-values do not work for temp5_max.
+values do not work for temp5_max. On this chip, an alarm is also triggered if
+temp1, temp2, temp3, or temp4 is below its minimum limit. The driver changes
+the default of these limits to -128 C, which effectively disables them. The
+minimum limits of temp5 and temp6 have no effect.
 
 Fan rotation speeds are reported in RPM (rotations per minute). An alarm is
 triggered if the rotation speed has dropped below a programmable limit. When
diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
index 6de653c4f837..972ddebccbe1 100644
--- a/drivers/hwmon/it87.c
+++ b/drivers/hwmon/it87.c
@@ -260,6 +260,13 @@ static bool fix_pwm_polarity;
 #define IT87_REG_FAN_DIV       0x0b
 #define IT87_REG_FAN_16BIT     0x0c
 
+/*
+ * IT87_REG_FAN_16BIT bits which enable the low limits of temp1 to temp4 on
+ * IT8696E. Older chips do not use bit 0 for temp4. On them, bits 0 to 2 are
+ * reserved, or select 16-bit mode for fan1 to fan3.
+ */
+static const u8 IT87_TEMP_LOW_ENABLE[] = { BIT(3), BIT(6), BIT(7), BIT(0) };
+
 /*
  * Monitors:
  * - up to 13 voltage (0 to 7, battery, avcc, 10 to 12)
@@ -375,6 +382,7 @@ struct it87_devices {
 #define FEAT_NEW_TEMPMAP	BIT(24)	/* PWM uses extended temp map */
 #define FEAT_11MV_ADC		BIT(25)
 #define FEAT_MMIO		BIT(26)	/* Chip supports MMIO */
+#define FEAT_TEMP_LOW_ENABLE	BIT(27)	/* Low limits of temp1-4 need enable */
 
 static const struct it87_devices it87_devices[] = {
 	[it87] = {
@@ -665,7 +673,7 @@ static const struct it87_devices it87_devices[] = {
 		.features = FEAT_NEWER_AUTOPWM | FEAT_12MV_ADC | FEAT_16BIT_FANS
 		  | FEAT_TEMP_OFFSET | FEAT_SIX_FANS | FEAT_IN7_INTERNAL
 		  | FEAT_SIX_PWM | FEAT_PWM_FREQ2 | FEAT_SIX_TEMP | FEAT_AVCC3
-		  | FEAT_NEW_TEMPMAP | FEAT_MMIO,
+		  | FEAT_NEW_TEMPMAP | FEAT_MMIO | FEAT_TEMP_LOW_ENABLE,
 		.reg_pwm = IT87_REG_PWM,
 		.num_temp_map = 7,
 		.num_temp_limit = 6,
@@ -725,6 +733,8 @@ static const struct it87_devices it87_devices[] = {
 #define has_fanctl_onoff(data)	((data)->features & FEAT_FANCTL_ONOFF)
 #define has_new_tempmap(data)	((data)->features & FEAT_NEW_TEMPMAP)
 #define has_mmio(data)		((data)->features & FEAT_MMIO)
+#define has_temp_low_enable(data) \
+				((data)->features & FEAT_TEMP_LOW_ENABLE)
 
 struct it87_sio_data {
 	int sioaddr;
@@ -3826,6 +3836,34 @@ static void it87_check_limit_regs(struct it87_data *data)
 	}
 }
 
+/*
+ * On some chips, low temperature limits only trigger alarms if this is enabled.
+ * The limits default to 127 C, which would then always trigger an alarm. Change
+ * such limits to -128 C, which no reading can be below, before enabling them.
+ * Limits which are already enabled are not changed.
+ */
+static void it87_enable_temp_low_limits(struct it87_data *data)
+{
+	int i, reg;
+	u8 enable = 0;
+
+	if (!has_temp_low_enable(data))
+		return;
+
+	reg = it87_read_value(data, IT87_REG_FAN_16BIT);
+	for (i = 0; i < ARRAY_SIZE(IT87_TEMP_LOW_ENABLE); i++) {
+		if (!(data->has_temp & BIT(i)) ||
+		    (reg & IT87_TEMP_LOW_ENABLE[i]))
+			continue;
+		if (it87_read_value(data, IT87_REG_TEMP_LOW[i]) == 0x7f)
+			it87_write_value(data, IT87_REG_TEMP_LOW[i], 0x80);
+		enable |= IT87_TEMP_LOW_ENABLE[i];
+	}
+
+	if (enable)
+		it87_write_value(data, IT87_REG_FAN_16BIT, reg | enable);
+}
+
 /* Check if voltage monitors are reset manually or by some reason */
 static void it87_check_voltage_monitors_reset(struct it87_data *data)
 {
@@ -3910,6 +3948,7 @@ static void it87_init_device(struct platform_device *pdev)
 	}
 
 	it87_check_limit_regs(data);
+	it87_enable_temp_low_limits(data);
 
 	/*
 	 * Temperature channels are not forcibly enabled, as they can be
@@ -4246,6 +4285,7 @@ static int it87_resume(struct device *dev)
 
 	it87_check_pwm(dev);
 	it87_check_limit_regs(data);
+	it87_enable_temp_low_limits(data);
 	it87_check_voltage_monitors_reset(data);
 	it87_check_tachometers_reset(pdev);
 	it87_check_tachometers_16bit_mode(pdev);
-- 
2.56.1

