Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.108
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797891619;
	b=FzFbEzZ5v7jwSEL2TK0SiIW4TZyVV8pnO6EQ2OlBMK71l+fvdERIrSOQMGdXp2BB60CT
	 NHHtRf//2FSwTO1lC67WH1gpEi+LHdtE+KOb4DtqLlCavxy4AgGLAMVztRnETZNW09dbK
	 Tz6JzJAv4dV8+0kDW2UaNrVhOawtqtR/G4H1jtG3vZ45eXjESocUZOQBg7BwI8PifGS+o
	 L61Ko3Otoa8rH7iZGkwlE/J8VOcpKz7hx7VZ9cCi9cb+0ibK96kaY/gMvZzTYscVyQ9MJ
	 dtOIBCHu1aA8s8OA98v8edoNX+Mlu//ffTmyNT7vlfyN4N5oDcGHYtGrauWs7ljYxmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891619;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=q8XWnOUUQWFvjtD1saRjfQ7QGAi17jtnZ92q2/4S8Rc=;
	b=LMUzZyyNnl51Tt0s0/KD1Uyk8ThYZFSoyIRAWWApi3dceDbBU4ZmKd5vdY59I6bsM2N5
	 1R2+oCm7XND+kWnjlkQB9MLkn/bE7b1FqZ7DgoBWs7ePZr+P4jH3X3VxVlk39mFwwx89v
	 wgtJ9aZgiKrSXMnDhpP+azPhcKHNOukeMhePwmActI82ZUgKXw1RohMRp75LETkDKLofr
	 oT+TFUkCcZ3ekhaNS/Jncp5B6RHcy0g99xIQHdMPrRxtMbZAn64HtxKoL6oXHoj5Ny0At
	 +3CFzQ0Nz+twLppPH+mLoNZImYmyZuOCY18muSlSHp8CpT8tFHHbSoWGnaQPvHDVkFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=dgV6Pq+q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.108
Received: from sender6-pp-e108.zoho.com (sender6-pp-e108.zoho.com [165.173.180.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A64606A33A;
	Mon, 21 Dec 2026 22:20:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0A64606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=dgV6Pq+q
ARC-Seal: i=1; a=rsa-sha256; t=1797891371; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=aqWZuWyGLb647vCsz1OBdoFVMvb+4CLhvrsgY9PzMRFYIOxsrmIMkzst62NXUXcs7INlbVO8AoT6+p5qMb+xPCHerQfAAx3GgIpmRYily05vm2Sw8GZfqtudQwDB39naiOR4dLFXp76OBr5Nepbh2CcY5xiFGd5qlU9PmCWnrFo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797891371; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=q8XWnOUUQWFvjtD1saRjfQ7QGAi17jtnZ92q2/4S8Rc=; 
	b=QY+XrPwkAQ7wTx4OqNj9dfQveQYyEvRGXeRqaSgByt0e8EOBNr/pbbMoAzNZbMu/XuicCuW8rv6t9bW9pnOoQgR+YUULMlvCEbRg8+UAEHfJZ6P2e8sQIlrh6+/N+m+RufcBFj9Do20h+h4kGk6+82eR5ZFSwDSBE9Bx5/wfCUw=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=dgV6Pq+qGUN8r36GjI//Dy32tgtxO4sLfX+ON/9MIbY6rIofRHO/lD62yttcuRcqO+7SVc1LfOptZBLlfd9kFDVlGFLPpGPlGj/b7PzUsRkyW8vlrF1OL4qpCL43mULuP9ORYpVF7s+mnshEgbFhWXRGN87b/zAnq8kSwPVVfqc=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=q8XWnOUUQWFvjtD1saRjfQ7QGAi17jtnZ92q2/4S8Rc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797891369538656.4506110203911;
	Mon, 21 Dec 2026 14:16:09 -0800 (PST)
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
Subject: [PATCH v2 9/9] hwmon: (it87) Restore limits and settings after resume
Date: Mon, 21 Dec 2026 14:15:42 -0800
Message-ID: <20261221221542.12374-10-brian@bmak.me>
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

Some systems reset the chip during suspend, which loses the limits and beep
settings set by the user. This was seen with IT8696E on a Gigabyte Z890
AORUS ELITE WIFI7, where the limits and beep settings are back at their
defaults after resume from S3.

Refresh the cached register values before suspend, and write the voltage,
fan, and temperature limits, the temperature offsets, and the beep settings
back on resume. On chips with fan clock dividers, restore those as well,
since the fan limits depend on them.

Do not restore the fan control settings, since the BIOS can set its own
values. On this board, it sets its own fan curves again before the driver
resumes. The nct6775 and w83627ehf drivers do not restore fan control
either.

This applies to all chips supported by the driver, but has only been tested
on IT8696E. If the chip was not reset, the same values are written again.

Signed-off-by: Brian Mak <brian@bmak.me>
---
 drivers/hwmon/it87.c | 85 ++++++++++++++++++++++++++++++++++++++------
 1 file changed, 75 insertions(+), 10 deletions(-)

diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
index 972ddebccbe1..c1e3202317e7 100644
--- a/drivers/hwmon/it87.c
+++ b/drivers/hwmon/it87.c
@@ -1826,6 +1826,18 @@ static ssize_t set_fan(struct device *dev, struct device_attribute *attr,
 	return count;
 }
 
+static void it87_write_fan_div(struct it87_data *data)
+{
+	u8 val;
+
+	val = it87_read_value(data, IT87_REG_FAN_DIV) & 0x80;
+	val |= (data->fan_div[0] & 0x07);
+	val |= (data->fan_div[1] & 0x07) << 3;
+	if (data->fan_div[2] == 3)
+		val |= 0x1 << 6;
+	it87_write_value(data, IT87_REG_FAN_DIV, val);
+}
+
 static ssize_t set_fan_div(struct device *dev, struct device_attribute *attr,
 			   const char *buf, size_t count)
 {
@@ -1834,7 +1846,6 @@ static ssize_t set_fan_div(struct device *dev, struct device_attribute *attr,
 	int nr = sensor_attr->index;
 	unsigned long val;
 	int min, err;
-	u8 old;
 
 	if (kstrtoul(buf, 10, &val) < 0)
 		return -EINVAL;
@@ -1843,8 +1854,6 @@ static ssize_t set_fan_div(struct device *dev, struct device_attribute *attr,
 	if (err)
 		return err;
 
-	old = it87_read_value(data, IT87_REG_FAN_DIV);
-
 	/* Save fan min limit */
 	min = FAN_FROM_REG(data->fan[nr][1], DIV_FROM_REG(data->fan_div[nr]));
 
@@ -1859,12 +1868,7 @@ static ssize_t set_fan_div(struct device *dev, struct device_attribute *attr,
 		else
 			data->fan_div[nr] = 3;
 	}
-	val = old & 0x80;
-	val |= (data->fan_div[0] & 0x07);
-	val |= (data->fan_div[1] & 0x07) << 3;
-	if (data->fan_div[2] == 3)
-		val |= 0x1 << 6;
-	it87_write_value(data, IT87_REG_FAN_DIV, val);
+	it87_write_fan_div(data);
 
 	/* Restore fan min limit */
 	data->fan[nr][1] = FAN_TO_REG(min, DIV_FROM_REG(data->fan_div[nr]));
@@ -4271,6 +4275,63 @@ static void it87_resume_sio(struct platform_device *pdev)
 	superio_exit(data->sioaddr, has_noconf(data));
 }
 
+/*
+ * The chip can be reset during suspend. Restore the limits, temperature
+ * offsets, and beep settings from before. Do not restore the fan control
+ * settings, since the BIOS can set its own values before the driver resumes.
+ */
+static void it87_restore_settings(struct it87_data *data)
+{
+	int i;
+	u8 reg;
+
+	for (i = 0; i < NUM_VIN_LIMIT; i++) {
+		if (!(data->has_in & BIT(i)))
+			continue;
+		if (in_has_low_limit(data, i))
+			it87_write_value(data, IT87_REG_VIN_MIN(i),
+					 data->in[i][1]);
+		it87_write_value(data, IT87_REG_VIN_MAX(i), data->in[i][2]);
+	}
+
+	/* The fan limits depend on the clock dividers of older chips */
+	if ((data->has_fan & 0x07) && !has_16bit_fans(data))
+		it87_write_fan_div(data);
+
+	for (i = 0; i < NUM_FAN; i++) {
+		if (!(data->has_fan & BIT(i)))
+			continue;
+		it87_write_value(data, IT87_REG_FAN_MIN[i],
+				 data->fan[i][1] & 0xff);
+		if (has_16bit_fans(data))
+			it87_write_value(data, IT87_REG_FANX_MIN[i],
+					 data->fan[i][1] >> 8);
+	}
+
+	/* Bit 7 enables writing the temperature offsets */
+	reg = it87_read_value(data, IT87_REG_BEEP_ENABLE) & ~0x87;
+	it87_write_value(data, IT87_REG_BEEP_ENABLE,
+			 reg | (data->beeps & 0x87));
+
+	for (i = 0; i < data->num_temp_limit; i++) {
+		if (!(data->has_temp & BIT(i)))
+			continue;
+		it87_write_value(data, IT87_REG_TEMP_LOW[i], data->temp[i][1]);
+		it87_write_value(data, IT87_REG_TEMP_HIGH[i], data->temp[i][2]);
+		if (has_temp_offset(data) && (data->beeps & 0x80))
+			it87_write_value(data, IT87_REG_TEMP_OFFSET[i],
+					 data->temp[i][3]);
+	}
+}
+
+static int it87_suspend(struct device *dev)
+{
+	/* Update the settings to restore on resume, see it87_resume() */
+	it87_update_device(dev);
+
+	return 0;
+}
+
 static int it87_resume(struct device *dev)
 {
 	struct platform_device *pdev = to_platform_device(dev);
@@ -4290,6 +4351,10 @@ static int it87_resume(struct device *dev)
 	it87_check_tachometers_reset(pdev);
 	it87_check_tachometers_16bit_mode(pdev);
 
+	/* Without valid data, there is nothing to restore */
+	if (data->valid)
+		it87_restore_settings(data);
+
 	it87_start_monitoring(data);
 
 	/* force update */
@@ -4302,7 +4367,7 @@ static int it87_resume(struct device *dev)
 	return 0;
 }
 
-static DEFINE_SIMPLE_DEV_PM_OPS(it87_dev_pm_ops, NULL, it87_resume);
+static DEFINE_SIMPLE_DEV_PM_OPS(it87_dev_pm_ops, it87_suspend, it87_resume);
 
 static struct platform_driver it87_driver = {
 	.driver = {
-- 
2.56.1

