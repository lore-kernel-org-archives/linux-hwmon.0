Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.109
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797845892;
	b=QDGtO/ffHExd0XiQjRVA3N4QRqd4PLeIuw+HQeF11Fds2zpif0NTqnJrWXYuTcccgaaf
	 bcbh507HD7iL0eo9OyegOo69rp1uNiPlfajK+REDmXSO3STnQXp6a/yOwStI9d8dxe/bU
	 owBJ9VyPSLS3oWgcbOV493W/9pUc53yvhlxHeUZuouRDiUZRaW1sDvTRk0hMYZ9aQQOoo
	 BTlEBIFjptnNCORA7+wElFoSZ3EaBQZ93UObNQpKxHP/YncnWUWviGAFggKcX965feRm+
	 U/5G3x1pRs9/I8enY9cMSsbAOLEgFeG+wtPV6yxJcTSWZjNoqK5jZ8sv05ng2VVEjqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845892;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=wrHOIYE6yYDEdpUna5FVW8+ipHvkmtvC1oYoEl9l1H0=;
	b=lK9r7DGE8aITxpdoPIgu7VgO39znE1s9irIdafT7x7hwpV79oOo7kjApDSrVgCJOZSeU
	 2EEOV4YWqsWU4eaChUGkKAsTXO5HoSPyXAbnKVtJp64nYKmqJXd9B2wYf60saruXqiZc+
	 Cgh+9r/Fg5gNRoPgA+JUroBR3AHI1Jr27ZuijfQN2hqddGxoCXfFd7+myT0YEtRNOEIuv
	 IiYMnq0bBYgrQF14WkRdxnwKDw+ckbHNabtn/T8aNp3m+gnVliBy4s3KQzHic7V3WGO5a
	 /iTlnrNNZteVZtkrnesBaKosQ+ew8E9U2IcyRkJWh2QAWp/ENm3Xl5XhGvM4BzsZgLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=eO+c9022;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.109
Received: from sender5-pp-e109.zoho.com (sender5-pp-e109.zoho.com [165.173.182.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE2F606A31A;
	Mon, 21 Dec 2026 09:38:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FE2F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=eO+c9022
ARC-Seal: i=1; a=rsa-sha256; t=1797845387; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=OyZJHvsCAknEfxnt6emOyH8K4fBScooJ0rnOfQHDpQnJMUjzovpBoFWwt3UoKzhd/qOBFAxcEZg31vjuSyxx1JoLmnn/hwbL7adr3k4zCewQP6NOEr5zE2TA/llkxUf7nldNOmrgveNGrjaFjEiZqXsJ5185XBko1qVGqZPI1tE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797845387; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=wrHOIYE6yYDEdpUna5FVW8+ipHvkmtvC1oYoEl9l1H0=; 
	b=eCfqqawJWy420guxQn0+eKYXuKy2hdkKqBcPSFtKoyDsVJ5755pmSEy3u3Nx+wasSocEjimaE6fyS9klKSne4seRc7o+9G+sKOasDKb6ssxdrWivIDEQMM20nKIQKInQtxKL29zL5nc+CGExsrikUosl7ISuh3lrliLPRFOyNmQ=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=eO+c90225GDwS1y2fFnu/T5LIwcvhroarzMXR90al9TTAAv4zNMfxje8kFfJ/ziXeI+codkyVxOFBEGCZPCJIC+/6RqjcrbeKmAFYvXKZm9uErQNXMdV3fuioCgGWQIqppKvHph4aHxMx5mkzKxo5DnveHWCaPPgklZt+oF7Y7I=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=wrHOIYE6yYDEdpUna5FVW8+ipHvkmtvC1oYoEl9l1H0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797845385720698.3499621756433;
	Mon, 21 Dec 2026 01:29:45 -0800 (PST)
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
Subject: [PATCH 8/9] hwmon: (it87) Enable low limits of temp1 to temp4 on IT8696E
Date: Mon, 21 Dec 2026 01:28:28 -0800
Message-ID: <20261221092829.1053733-9-brian@bmak.me>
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

Signed-off-by: Brian Mak <brian@bmak.me>
---
 Documentation/hwmon/it87.rst |  5 ++++-
 drivers/hwmon/it87.c         | 38 +++++++++++++++++++++++++++++++++++-
 2 files changed, 41 insertions(+), 2 deletions(-)

diff --git a/Documentation/hwmon/it87.rst b/Documentation/hwmon/it87.rst
index 9ff09ec5821c..15520559834e 100644
--- a/Documentation/hwmon/it87.rst
+++ b/Documentation/hwmon/it87.rst
@@ -351,7 +351,10 @@ currently implemented by the driver.
 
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
index 5323bfda0bc2..ecb22f9b0f52 100644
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
@@ -3815,6 +3825,30 @@ static void it87_check_limit_regs(struct it87_data *data)
 	}
 }
 
+/*
+ * On some chips, low temperature limits only trigger alarms if this is enabled.
+ * The limits default to 127 C, which would then always trigger an alarm. Change
+ * such limits to -128 C, which no reading can be below, before enabling them.
+ */
+static void it87_enable_temp_low_limits(struct it87_data *data)
+{
+	int i, reg;
+	u8 enable = 0;
+
+	if (!has_temp_low_enable(data))
+		return;
+
+	for (i = 0; i < ARRAY_SIZE(IT87_TEMP_LOW_ENABLE); i++) {
+		reg = it87_read_value(data, IT87_REG_TEMP_LOW[i]);
+		if (reg == 0x7f)
+			it87_write_value(data, IT87_REG_TEMP_LOW[i], 0x80);
+		enable |= IT87_TEMP_LOW_ENABLE[i];
+	}
+
+	reg = it87_read_value(data, IT87_REG_FAN_16BIT);
+	it87_write_value(data, IT87_REG_FAN_16BIT, reg | enable);
+}
+
 /* Check if voltage monitors are reset manually or by some reason */
 static void it87_check_voltage_monitors_reset(struct it87_data *data)
 {
@@ -3899,6 +3933,7 @@ static void it87_init_device(struct platform_device *pdev)
 	}
 
 	it87_check_limit_regs(data);
+	it87_enable_temp_low_limits(data);
 
 	/*
 	 * Temperature channels are not forcibly enabled, as they can be
@@ -4235,6 +4270,7 @@ static int it87_resume(struct device *dev)
 
 	it87_check_pwm(dev);
 	it87_check_limit_regs(data);
+	it87_enable_temp_low_limits(data);
 	it87_check_voltage_monitors_reset(data);
 	it87_check_tachometers_reset(pdev);
 	it87_check_tachometers_16bit_mode(pdev);
-- 
2.56.1

