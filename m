Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848553;
	b=h7AZ18XtgE9DChsBUQFglU3EZ3J1G0UTLAVSNxWeQCXy4DtSWo1ECQZwpG649Cf/zLYt
	 +zZCm4VheGstzuku0lLvV0DtiTWA0N8L7tCPG6+DpltrdFHA1MMbYt02jrDwgrK6+LdWE
	 eIDrwIwQlwSoT8XT8oC1LUcUlwcQL6XuxWjQWhiW36rukLQ4hMNO4VfU2qR4RZBA9YjWW
	 hwu/Be3P16jXJDGsk8R8aakwBhDa8U8lY9UVgDYr4lxESf34Vzu7yrfp8RdHRq7YBaDDZ
	 nGNImqq0meoxZykD1mkKCJ6WNrdoqvfR0X2mtyqwT7O2pbG0iM2xyLH6aT2TJygaD6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ss1htv44qY0lLeEUIfSlV+hUGSpQ29gbBoh2pNXFH2I=;
	b=ImL/Ifoo0XLHs3oXkDK1oWIQaQDwJVe/MaVBD5dL6A8hWFgu9/E1WjEHGNj4GeeEnh1I
	 CBGHSYoIUjKPSixnkI3IABHdZjH3F1fRh/eZ+8ZGPBPuCLam5VCHtHRPoQyJVOwi1gzoy
	 y5xUTcj6o6Qf46L1GTNrfffDcy34UpLrh77jIU4UN4KvVNnsttZuBDPHzCpqkVjkXJadz
	 GMdFO/ugYkyGb5o2owJv5EFIKHzEnDzidgzdvNQrHlusmIKnsBeTU7sLHzBrNzo9StqNa
	 1/fo9C84vEsmHSz6CtMhshJHg0SNYuUrnbWqobJxLdauk8Io2zxZXLfb7OF/AUE/ECw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n8Tu+unh;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 152C4606A31A
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 10:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 152C4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n8Tu+unh
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso10384255e9.0
        for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 02:22:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848551; x=1798453351; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ss1htv44qY0lLeEUIfSlV+hUGSpQ29gbBoh2pNXFH2I=;
        b=n8Tu+unhd8WL6mNzaV0MzNH1dVSAAHH3bTzC8pgU+y5MnQD/B8kYlSURpJz7lyfyl5
         RXrOxIGhh63deHGXJnuqw9tS6DLvQO8R+S5d0CYL3OMxKDNZFgOvOqZ0zE42/pExLj5l
         O3AyaXwfcleerGLLuR4EzgJ5mSk2ta3ejGuusy4Iqt6tzc7nNGYZciYGlMH4vnlW1v+M
         pdwKtia/BKPbhdB11EKwvn5JZFN/UbJfrZAHM0yUgsLjcH6+vqw9JFeSFMUWDitzv4ie
         7tt2hm/vCxXZqsdwfOLFiiSUdsXvtzxMQVzz6WnONfkNfhWAYtcDbry6fd2XWiIvkHD+
         WyRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848551; x=1798453351;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ss1htv44qY0lLeEUIfSlV+hUGSpQ29gbBoh2pNXFH2I=;
        b=QcjAoRfXzwFMwNecx0vMpahkyG8AQ4ulPet+p4feNQR1RtH9JNbW5nQ6DqXhKsfe7I
         J1Yzi5A7H3RMKJdwXI3pZh6NRa/nk3gEonMPJtULPq+gqtgnARw7gMxiIeBRQGzqVmpL
         qKvaEk/gYrOVW4djwWKvBcEWDBFRjvUxieVk31bXDJCd1/USmObm/cZTYCgSOsTVjIAF
         0Pmn/44orVI/4FL5kvhYKB2y+bJyJxcMIFVN7mLm3syBc8oNjtC59zx0F3QRMHVAOn1L
         4YXdOB0eXzbqwFwaLSx2fwgSvQXNjx95PgRl3tm1AYNHitFv1/AHVPkqC42zZSjm8y4m
         1p3w==
X-Gm-Message-State: AB4q+uGMJS7DSokwsjVhAqHfNKe/GsfMsYKirzXmLpKmA3a17kfhQGg0
	wJUCpgUBWtfrBfdELHtP/wfQT0czuTjFHFGCk9qITJRWbOKVKkI8wgjW+Y6/T8XA
X-Gm-Gg: AZFdTZdg4tVCWA0p7nZv4fOGAn6UEo0sheZkB7ddNrOpVEy8J98KSiI2LWKILUGiCGm
	RTwye3yBfiZMhVn1UujF6vkzRGUUjkicoTl2kiH+mFEOuCouoUrI5nnfJ+cGV+X+QOv15sKJFtj
	QKRKhp73rhORYPyQ76bffTvO++QkbE/RFpKx7G1cl10CT7FH2g6zUCO21S0ZNQa2YdVt2vYfCEM
	uN/7X7ancb2IBT4LnbArzce8OY3CXgmPrRZUvfw/kk88PLIE2A3C1pl+X0Nk4y32X2/b1POIStr
	wPdXfgkGgF16+wTP/Ms7KZUPFFkvL+762Vqes30DXM2NzvmwcOq17twO+lDSFAlCBY0WQ4n118Y
	8+oXxwgtKZb/SXbifYdJ1qbVch3GK3+G3cod8EH65ZDkHw8xZcO+I43UFDqhnqn83lijk7jBGRX
	xVLMSFo3ptg+PAlUfnAGWgCxjSMCph9qPm87i6IF4uo8U3XBch1pnLCgWQNndeF4utLE0r6GGwu
	K4EFz+FPHK8iLryWDtg+Lu0h3IjFyljF6l+gl94xJDW+jz586yIRyBR6pgVftrtkK/f0OQ3NWFE
	DMhShSzMPhZusw+aCt0aeY/on/DA8CUPkP1IcLY2S3ap9tUjxrkzjAoYZSk5xQ09EOt6EAz6VVk
	tbA2HNSURtycSVc0sMoP2BnCb1RZwmGtwB/JeHEswi3gMM/WySZGu
X-Received: by 2002:a05:600c:a016:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bdb2734050mr108098705e9.1.1797848551320;
        Mon, 21 Dec 2026 02:22:31 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm97838085e9.10.2026.12.21.02.22.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:22:31 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org
Subject: [PATCH 07/14] hwmon: (ltc4222) Convert to hwmon_device_register_with_info()
Date: Mon, 21 Dec 2026 10:22:18 +0000
Message-ID: <20261221102225.3299763-8-killallthehumans@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221102225.3299763-1-killallthehumans@gmail.com>
References: <20261221102225.3299763-1-killallthehumans@gmail.com>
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

Register in1_input to in4_input, curr1_input, curr2_input and their
alarms through the hwmon_device_register_with_info() API instead of the
driver's own sysfs attributes.

The attribute names, permissions and values do not change, and reading
an alarm still clears the reported fault in the chip.

Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---

Notes:
    Not tested on real hardware, I don't have a LTC4222.
    
    Tested in QEMU with i2c-stub:
    
    - module-test.sh ltc4222 passes before and after this patch. I wrote a script for it:
      https://github.com/groeck/module-tests/pull/3
    
    - I also dumped every attribute before and after the patch and wrote a
      set of values to each writable one. The results are identical.

 drivers/hwmon/ltc4222.c | 200 +++++++++++++++++++++++++---------------
 1 file changed, 124 insertions(+), 76 deletions(-)

diff --git a/drivers/hwmon/ltc4222.c b/drivers/hwmon/ltc4222.c
index 4fc69be5f2..9bccd96293 100644
--- a/drivers/hwmon/ltc4222.c
+++ b/drivers/hwmon/ltc4222.c
@@ -12,7 +12,6 @@
 #include <linux/bitops.h>
 #include <linux/i2c.h>
 #include <linux/hwmon.h>
-#include <linux/hwmon-sysfs.h>
 #include <linux/jiffies.h>
 #include <linux/regmap.h>
 
@@ -44,9 +43,8 @@
 #define FAULT_FET_BAD	BIT(5)
 
 /* Return the voltage from the given register in mV or mA */
-static int ltc4222_get_value(struct device *dev, u8 reg)
+static int ltc4222_get_value(struct regmap *regmap, u8 reg)
 {
-	struct regmap *regmap = dev_get_drvdata(dev);
 	unsigned int val;
 	u8 buf[2];
 	int ret;
@@ -85,91 +83,140 @@ static int ltc4222_get_value(struct device *dev, u8 reg)
 	return val;
 }
 
-static ssize_t ltc4222_value_show(struct device *dev,
-				  struct device_attribute *da, char *buf)
+static int ltc4222_get_fault(struct regmap *regmap, u8 reg, unsigned int mask)
 {
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(da);
-	int value;
+	unsigned int fault;
+	int ret;
+
+	ret = regmap_read(regmap, reg, &fault);
+	if (ret < 0)
+		return ret;
+	fault &= mask;
+	if (fault)		/* Clear reported faults in chip register */
+		regmap_update_bits(regmap, reg, mask, 0);
 
-	value = ltc4222_get_value(dev, attr->index);
-	if (value < 0)
-		return value;
-	return sysfs_emit(buf, "%d\n", value);
+	return !!fault;
 }
 
-static ssize_t ltc4222_bool_show(struct device *dev,
-				 struct device_attribute *da, char *buf)
+/* in1 and in2 belong to channel 1 of the chip, in3 and in4 to channel 2 */
+static const u8 ltc4222_in_reg[] = {
+	[1] = LTC4222_SOURCE1,
+	[2] = LTC4222_ADIN1,
+	[3] = LTC4222_SOURCE2,
+	[4] = LTC4222_ADIN2,
+};
+
+static int ltc4222_read(struct device *dev, enum hwmon_sensor_types type,
+			u32 attr, int channel, long *val)
 {
-	struct sensor_device_attribute_2 *attr = to_sensor_dev_attr_2(da);
 	struct regmap *regmap = dev_get_drvdata(dev);
-	unsigned int fault;
+	u8 fault_reg;
 	int ret;
 
-	ret = regmap_read(regmap, attr->nr, &fault);
+	switch (type) {
+	case hwmon_in:
+		fault_reg = channel <= 2 ? LTC4222_FAULT1 : LTC4222_FAULT2;
+		switch (attr) {
+		case hwmon_in_input:
+			ret = ltc4222_get_value(regmap, ltc4222_in_reg[channel]);
+			break;
+		/*
+		 * UV/OV faults are associated with the input voltage, and
+		 * power bad and fet faults are associated with the output
+		 * voltage.
+		 */
+		case hwmon_in_min_alarm:
+			ret = ltc4222_get_fault(regmap, fault_reg, FAULT_UV);
+			break;
+		case hwmon_in_max_alarm:
+			ret = ltc4222_get_fault(regmap, fault_reg, FAULT_OV);
+			break;
+		case hwmon_in_alarm:
+			ret = ltc4222_get_fault(regmap, fault_reg,
+						FAULT_POWER_BAD | FAULT_FET_BAD);
+			break;
+		default:
+			return -EOPNOTSUPP;
+		}
+		break;
+	case hwmon_curr:
+		switch (attr) {
+		case hwmon_curr_input:
+			ret = ltc4222_get_value(regmap, channel ?
+						LTC4222_SENSE2 : LTC4222_SENSE1);
+			break;
+		case hwmon_curr_max_alarm:
+			ret = ltc4222_get_fault(regmap, channel ?
+						LTC4222_FAULT2 : LTC4222_FAULT1,
+						FAULT_OC);
+			break;
+		default:
+			return -EOPNOTSUPP;
+		}
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
 	if (ret < 0)
 		return ret;
-	fault &= attr->index;
-	if (fault)		/* Clear reported faults in chip register */
-		regmap_update_bits(regmap, attr->nr, attr->index, 0);
 
-	return sysfs_emit(buf, "%d\n", !!fault);
+	*val = ret;
+	return 0;
+}
+
+static umode_t ltc4222_is_visible(const void *data,
+				  enum hwmon_sensor_types type,
+				  u32 attr, int channel)
+{
+	switch (type) {
+	case hwmon_in:
+		switch (attr) {
+		case hwmon_in_input:
+			return channel ? 0444 : 0;
+		case hwmon_in_min_alarm:
+		case hwmon_in_max_alarm:
+			return channel == 1 || channel == 3 ? 0444 : 0;
+		case hwmon_in_alarm:
+			return channel == 2 || channel == 4 ? 0444 : 0;
+		default:
+			return 0;
+		}
+	case hwmon_curr:
+		switch (attr) {
+		case hwmon_curr_input:
+		case hwmon_curr_max_alarm:
+			return 0444;
+		default:
+			return 0;
+		}
+	default:
+		return 0;
+	}
 }
 
-/* Voltages */
-static SENSOR_DEVICE_ATTR_RO(in1_input, ltc4222_value, LTC4222_SOURCE1);
-static SENSOR_DEVICE_ATTR_RO(in2_input, ltc4222_value, LTC4222_ADIN1);
-static SENSOR_DEVICE_ATTR_RO(in3_input, ltc4222_value, LTC4222_SOURCE2);
-static SENSOR_DEVICE_ATTR_RO(in4_input, ltc4222_value, LTC4222_ADIN2);
+static const struct hwmon_channel_info * const ltc4222_info[] = {
+	HWMON_CHANNEL_INFO(in,
+			   HWMON_I_INPUT,	/* dummy, skipped in is_visible */
+			   HWMON_I_INPUT | HWMON_I_MIN_ALARM | HWMON_I_MAX_ALARM,
+			   HWMON_I_INPUT | HWMON_I_ALARM,
+			   HWMON_I_INPUT | HWMON_I_MIN_ALARM | HWMON_I_MAX_ALARM,
+			   HWMON_I_INPUT | HWMON_I_ALARM),
+	HWMON_CHANNEL_INFO(curr,
+			   HWMON_C_INPUT | HWMON_C_MAX_ALARM,
+			   HWMON_C_INPUT | HWMON_C_MAX_ALARM),
+	NULL
+};
 
-/*
- * Voltage alarms
- * UV/OV faults are associated with the input voltage, and power bad and fet
- * faults are associated with the output voltage.
- */
-static SENSOR_DEVICE_ATTR_2_RO(in1_min_alarm, ltc4222_bool, LTC4222_FAULT1,
-			       FAULT_UV);
-static SENSOR_DEVICE_ATTR_2_RO(in1_max_alarm, ltc4222_bool, LTC4222_FAULT1,
-			       FAULT_OV);
-static SENSOR_DEVICE_ATTR_2_RO(in2_alarm, ltc4222_bool, LTC4222_FAULT1,
-			       FAULT_POWER_BAD | FAULT_FET_BAD);
-
-static SENSOR_DEVICE_ATTR_2_RO(in3_min_alarm, ltc4222_bool, LTC4222_FAULT2,
-			       FAULT_UV);
-static SENSOR_DEVICE_ATTR_2_RO(in3_max_alarm, ltc4222_bool, LTC4222_FAULT2,
-			       FAULT_OV);
-static SENSOR_DEVICE_ATTR_2_RO(in4_alarm, ltc4222_bool, LTC4222_FAULT2,
-			       FAULT_POWER_BAD | FAULT_FET_BAD);
-
-/* Current (via sense resistor) */
-static SENSOR_DEVICE_ATTR_RO(curr1_input, ltc4222_value, LTC4222_SENSE1);
-static SENSOR_DEVICE_ATTR_RO(curr2_input, ltc4222_value, LTC4222_SENSE2);
-
-/* Overcurrent alarm */
-static SENSOR_DEVICE_ATTR_2_RO(curr1_max_alarm, ltc4222_bool, LTC4222_FAULT1,
-			       FAULT_OC);
-static SENSOR_DEVICE_ATTR_2_RO(curr2_max_alarm, ltc4222_bool, LTC4222_FAULT2,
-			       FAULT_OC);
-
-static struct attribute *ltc4222_attrs[] = {
-	&sensor_dev_attr_in1_input.dev_attr.attr,
-	&sensor_dev_attr_in1_min_alarm.dev_attr.attr,
-	&sensor_dev_attr_in1_max_alarm.dev_attr.attr,
-	&sensor_dev_attr_in2_input.dev_attr.attr,
-	&sensor_dev_attr_in2_alarm.dev_attr.attr,
-	&sensor_dev_attr_in3_input.dev_attr.attr,
-	&sensor_dev_attr_in3_min_alarm.dev_attr.attr,
-	&sensor_dev_attr_in3_max_alarm.dev_attr.attr,
-	&sensor_dev_attr_in4_input.dev_attr.attr,
-	&sensor_dev_attr_in4_alarm.dev_attr.attr,
-
-	&sensor_dev_attr_curr1_input.dev_attr.attr,
-	&sensor_dev_attr_curr1_max_alarm.dev_attr.attr,
-	&sensor_dev_attr_curr2_input.dev_attr.attr,
-	&sensor_dev_attr_curr2_max_alarm.dev_attr.attr,
-
-	NULL,
+static const struct hwmon_ops ltc4222_hwmon_ops = {
+	.is_visible = ltc4222_is_visible,
+	.read = ltc4222_read,
+};
+
+static const struct hwmon_chip_info ltc4222_chip_info = {
+	.ops = &ltc4222_hwmon_ops,
+	.info = ltc4222_info,
 };
-ATTRIBUTE_GROUPS(ltc4222);
 
 static const struct regmap_config ltc4222_regmap_config = {
 	.reg_bits = 8,
@@ -193,9 +240,10 @@ static int ltc4222_probe(struct i2c_client *client)
 	regmap_write(regmap, LTC4222_FAULT1, 0x00);
 	regmap_write(regmap, LTC4222_FAULT2, 0x00);
 
-	hwmon_dev = devm_hwmon_device_register_with_groups(dev, client->name,
-							   regmap,
-							   ltc4222_groups);
+	hwmon_dev = devm_hwmon_device_register_with_info(dev, client->name,
+							 regmap,
+							 &ltc4222_chip_info,
+							 NULL);
 	return PTR_ERR_OR_ZERO(hwmon_dev);
 }
 
-- 
2.53.0

