Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798058109;
	b=GK7soCS3cZM40rv+bJmvlZAxKfra5Z1BIdR2sWxW1wVasde3tePZnV/Ea/AObK6nI6zW
	 Gn7DGjs7twdDIUynsnIyyRKII5freBkh19RFC/Dez6imK0T+6w3d0KvaapDsGLVUzg/ry
	 hCGGDnev6CGdiYbR1ik5rlF964b/4ADa26BMofgaPdq2ruuBKO3omGV2DPmZq4H4UT6dX
	 AXYhQQjprDVTAQLWbwSF6NwtpmgDwC2aZsiwpapajJvsZP35fK2Mg8trwfjnHf3/C4Dop
	 0LgKlx/KYSJSO2NlwzBAxyVjc5gh+IWrG3nGRD7nZmDV71hJZvhhyGTCD107MBSfwPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798058109;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=pxP9dj3FnhL9r5KEkWHlcBNEFb0z/ce7Rm/0EZvGeBE=;
	b=U78jDg38D4ZGMioy9Ck7YFv8NpUm8Gm9QCmWdxOQz2ptzxozAOycUoCY2MYh7bG8u/qo
	 DlL2Iv+8g0nnSW51QUsxfbWzaCPCwhTd3ZRViWyJMZ2W4EQmkJhp+RTzRbUSYtv2C9fEl
	 jsz3BtvrqxhMj/RbbtpD64PpEWmtIJSiQGViSRZOB26raI12xD2CbJttE8hviIjdn0Ak+
	 uduPHG2ALLmOtQmaoq1VsurUPF2MDAAa4bShL5fyMZy6OnHPBfQZJwFf/MaEw87lg4fXp
	 bSVcQJNl3gOsAGejIKlVG4wDEFmOXGuMZqSzJNGVEHl2ce8CE2uwK3DPIjWqJYur3uA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=VnCO6dKv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.50
Received: from sender5-of-o50.zoho.com (sender5-of-o50.zoho.com [165.173.182.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0553606A334;
	Wed, 23 Dec 2026 20:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0553606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=VnCO6dKv
ARC-Seal: i=1; a=rsa-sha256; t=1798057826; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=GpBD+AkG7qShQIeLW/6EyC5xDtXJMzLYZ+IJSVGIXI0gSD17Dvg3z8GpSAfDJlRbFBpdzbxozM80gkc4QUyqBu/+F6SJXUN51+AHE62ch1ERUrehCpomTDhZzyDME4e28o1Ew6im363le3zIKiunlPAuteo0I1K9WqJoZ68DybY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798057826; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=pxP9dj3FnhL9r5KEkWHlcBNEFb0z/ce7Rm/0EZvGeBE=; 
	b=du3k/moasLW1B41l54JF5Th7vtx4MpaCE+u1Q95DKR/LYQzZVIfSiqArwG0uHhIoI+g6KYchs63C2AuAQhmHsP+I8YQWGC4JiODXcqSQYvLbNvFEe5mgS4PsWYn/uGJbXRtFCMntrCi6lJWbjmNFO1FACJzshMtPl+kA8XPpOTs=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=VnCO6dKvqlGZOdHb93C5td8DGtCMilqc1hBkGs8PF8qq0MdmW7fcJrmkyJqvLgNEGZbs7Rj8OCr2tQYa2NZ/PIIe4h7mvfjUPJ3I0G1N+dAcUlEC12s4NhAQFoKm72+589SOtRzCEulJIzkCJkZTDuiyBRRowzVozjm5z4VCzjE=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=pxP9dj3FnhL9r5KEkWHlcBNEFb0z/ce7Rm/0EZvGeBE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798057824206186.5271981088216;
	Wed, 23 Dec 2026 12:30:24 -0800 (PST)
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
Subject: [PATCH v3 9/9] hwmon: (it87) Restore limits and settings after resume
Date: Wed, 23 Dec 2026 12:29:22 -0800
Message-ID: <20261223202922.1968227-10-brian@bmak.me>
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
 drivers/hwmon/it87.c | 87 +++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 77 insertions(+), 10 deletions(-)

diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
index 382f10e29a45..0ee06fd95519 100644
--- a/drivers/hwmon/it87.c
+++ b/drivers/hwmon/it87.c
@@ -1832,6 +1832,18 @@ static ssize_t set_fan(struct device *dev, struct device_attribute *attr,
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
@@ -1840,7 +1852,6 @@ static ssize_t set_fan_div(struct device *dev, struct device_attribute *attr,
 	int nr = sensor_attr->index;
 	unsigned long val;
 	int min, err;
-	u8 old;
 
 	if (kstrtoul(buf, 10, &val) < 0)
 		return -EINVAL;
@@ -1849,8 +1860,6 @@ static ssize_t set_fan_div(struct device *dev, struct device_attribute *attr,
 	if (err)
 		return err;
 
-	old = it87_read_value(data, IT87_REG_FAN_DIV);
-
 	/* Save fan min limit */
 	min = FAN_FROM_REG(data->fan[nr][1], DIV_FROM_REG(data->fan_div[nr]));
 
@@ -1865,12 +1874,7 @@ static ssize_t set_fan_div(struct device *dev, struct device_attribute *attr,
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
@@ -4279,6 +4283,65 @@ static void it87_resume_sio(struct platform_device *pdev)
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
+		if (temp_has_low_limit(data, i))
+			it87_write_value(data, IT87_REG_TEMP_LOW[i],
+					 data->temp[i][1]);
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
@@ -4298,6 +4361,10 @@ static int it87_resume(struct device *dev)
 	it87_check_tachometers_reset(pdev);
 	it87_check_tachometers_16bit_mode(pdev);
 
+	/* Without valid data, there is nothing to restore */
+	if (data->valid)
+		it87_restore_settings(data);
+
 	it87_start_monitoring(data);
 
 	/* force update */
@@ -4310,7 +4377,7 @@ static int it87_resume(struct device *dev)
 	return 0;
 }
 
-static DEFINE_SIMPLE_DEV_PM_OPS(it87_dev_pm_ops, NULL, it87_resume);
+static DEFINE_SIMPLE_DEV_PM_OPS(it87_dev_pm_ops, it87_suspend, it87_resume);
 
 static struct platform_driver it87_driver = {
 	.driver = {
-- 
2.56.1

