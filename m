Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590315;
	b=y3roA75E+E8MY1yu+bBmhQL+UyYhjtGQVBJg4lArxUWlXNfAPMZ+xHBeU11c+1JvrwTb
	 E5jMHDKuFIAkp+Mm/hzGsZvQhDIR6XAICMQxyIpSTUR1Jnq341YOGOB4M5QwgYCj3qJDk
	 QBFQxXhXgPVKt+CHSEDDLRsQXvlUmhbyNmXcvY8qFZugZnrAqbO8a7obvZMeh0nFTv5Bm
	 lhE3FCyDx36G04PwwPfPZP8y0yXpRYLeg2jLQwKhYG/4JYg93rIWKZ3GLJEodc4Cj5GbY
	 buyVDr3XmGH44aVvv/REWWwqb2DBetSC9xN50YtoI0wDmeIJbgPfLQSgWG+lP5fHDDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vsnfbee6fPL31Tk3t2yJh+jjnjEYmJxuuv06Xj4suaM=;
	b=Le3CUpK8ufLVpPczdjrRjEeYh9Ob2+48BMyvHsdu2E248OT2PUmRuiN7r408xtd8uTTZ
	 FNdVMk7pbQoOHlgpy7luiZHwFBRWhqJ2av+0o/HZ/pzSWoN+7FiP5jdOzIHzlDFkOZY0M
	 IXn/Wr8dKK0j2ZUFso3k3t9TNQZhRwbwzug3Cr+bqQbHbENjEcBvWLZJdTl0ylavUKcFU
	 GvFbWVMbwhne4/teMmnnhgUDztAsHzVVf46sB2KxAsCN6+DTrY1XOix+VcF6iR5R7vdQg
	 DdwPGPBCTWdbVy+yj0zWInyC1NFdDLSRFk6Fn67hGitwK7r1Im1ppRPReuh8TmdU0IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g0VHxPCR;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 374C3606A32D
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 10:38:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 374C3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g0VHxPCR
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ebc89fc808so1198546f8f.3
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 02:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590313; x=1798195113; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vsnfbee6fPL31Tk3t2yJh+jjnjEYmJxuuv06Xj4suaM=;
        b=g0VHxPCRs9Ln2mHGe58if/P0HbXetS/RjqckndKt/8k+HyHt3nCth2pgCqoefdt7uB
         pqMWch+T1amWMSdYTRwarz7wH6ggls2fnzJgUDoLhJoIbddAaJgOuzM19VmYJFZfZr5D
         m7UeHcAFoO6bSo/iRMI/gfdVHibniWTWKiVDbf6Kmqx+gq1M9DaZNa1biXodzIABW58R
         adFyxHREJN7Swwtq62xlrGexXitGGKwDjKcYI4mMvR5+qqNeQj4SSSm0pmEKuXfJgQSX
         x1XNh4i84/uBocgUS2DEUIMvSzIfZ/HYz9TFjLbOBhjJH3aTW3edHoD+D7AQLQP+7ul8
         hggQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590313; x=1798195113;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vsnfbee6fPL31Tk3t2yJh+jjnjEYmJxuuv06Xj4suaM=;
        b=EXfFNASCyxUg4u7oFs3lRLnAp6D73S5D34qDUFgusRqe5N8svjRwIsF+f4WpUrEAtM
         1f4kPGrCOsaZaHwgRoOhEnMgKuTOpOiIRsbQBkzGhnBreMN9Bie7swxNTPh7FIc20U1a
         b0OYbtrqWCbonimNFZs8D4XZ0uC3WV0HcnwB81ZUGWBVRO1ShmgGSysfgJz2WcZoEErT
         Tmgnodkr6PE4TgYCMkXBN2k9O6q7K4nRBOLD9LTN3Lv81RLJz0xMcuSP9Fk7sekJIUWM
         lbzJ27H591XtwYF2QOgwJT3RIhF+8WWYt17czZ5S37gJNh2zcHIDh3g5iMk0j88sjIXp
         yBcA==
X-Forwarded-Encrypted: i=1; AL+hErEH3TVPqEdO49KavQ9R5LW3jV54I/UDi4+5UKY0ICPTOxjk5oa+3JCKCfnXZmJRLvKQjE/VZfDC82ZhrA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEAlvZwaPgwt5MZfvd7Etarwl+qFDcsVUJ8UPC8J9G1HYf9fWCW
	q9RqEZ+OG6jFqcAytOlyEfGebt3l6aEtkSjjtLoApquWBYuHrjJ1P13u
X-Gm-Gg: AZFdTZci1Lzm7Yc057QLohtN0YCKNp7IuLGnBSumzitYFV6ThgogpiPmJtPsHuMnJUw
	1y1u2pCCovrIn+SLntMjBUmtR0euR5QdEBNhKfvd6UrS6srng0SrVlCWENz3d1s6nv7Uq8xGqw6
	ulo0H7f1zR1CxbSi1v0qvJuXlLwBs0TUV1tvWv2khuzgO/doOxeSvNKiCy46ZFiWYnZbGqIJ2xH
	XmOp00XzroDJ3S966cFJ/fZd5WaG0MXjamNYuAagcWHK+/e1ir0bFd+/37EF/P2GnMpYi2F0NeE
	vttjT79lldpw9X7D5/cpmItzFuYym5y0gJDdM1f/vskbpc6dvNC2c4VFJ/wmD1zBFMz1yKK7Vr5
	IYwwYqpdW9tLMjdbTS/g4d7atZU11XKJ/Phu7pfJ7uKxprEiLk3TpZZYuq8jiDHfDDe5u/ap16I
	E4atlFSrO8/Y5jm6p2ftFpS8aioWLsa/P4CvVO6EA2XFa4GyKnLmNnJ5Rm9p02+JTfhNZ9ZkcwH
	nkGtf16RlbQSLjcUmS35Uzhs0JEWXkEZ3lwni5dc4LOi0JN7ugvH61l2jwRSdOZAUM7FFgxUHyS
	XF1TVGhsxYNgGavstCyiPZuAWtgWq5iEeoQh+pH7RAHVwtHbbCe3dO7KcvmwJQ8bdvXk0MnCeb5
	xGaijFwWVgZmSLLEjNO7vx9ODKyBFse1y5NT96an7OJGZ6YNNYeYt
X-Received: by 2002:a05:6000:2307:b0:4ed:b3d4:4b4c with SMTP id ffacd0b85a97d-4edb3d44bdbmr1758923f8f.5.1797590313299;
        Fri, 18 Dec 2026 02:38:33 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb6d1e21fbsm14523501f8f.47.2026.12.18.02.38.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:38:32 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Guillaume Ligneul <guillaume.ligneul@gmail.com>,
	linux-hwmon@vger.kernel.org,
	Darren Horrocks <killallthehumans@gmail.com>
Subject: [PATCH] hwmon: (lm73) Convert to hwmon_device_register_with_info()
Date: Fri, 18 Dec 2026 10:38:31 +0000
Message-ID: <20261218103831.1492374-1-killallthehumans@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Register temp1_input, temp1_max, temp1_min, temp1_max_alarm,
temp1_min_alarm and update_interval through the
hwmon_device_register_with_info() API instead of the driver's own sysfs
attributes.

The hwmon core serializes the read and write callbacks, which covers the
read-modify-write of the cached control register that the driver's own
mutex protected, so drop the mutex.

The attribute names, permissions and values do not change. The hwmon
core parses all values with kstrtol(), where update_interval was parsed
with kstrtoul(): negative values are still rejected with -EINVAL, but
values above LONG_MAX now return -ERANGE instead of selecting the
slowest conversion rate.

Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---

Notes:
    Not tested on real hardware, I don't have an LM73.
    
    Tested in QEMU with i2c-stub, as discussed in
    https://lore.kernel.org/linux-hwmon/b3513b82-e8ba-45d7-9f78-dd490ac61597@roeck-us.net/
    
    - module-tests has no lm73 script, so I wrote one (attribute values and
      permissions, both alarm bits, temp1_max/temp1_min range, and the
      update_interval rounding). module-test.sh lm73 passes before and after
      this patch. The script is in
      https://github.com/groeck/module-tests/pull/1
    
    - I also dumped every attribute before and after the patch and wrote a
      set of values to each writable one (0, -1, LONG_MAX, ULONG_MAX,
      overflow, ...). The only difference is the ULONG_MAX write to
      update_interval, which now returns -ERANGE as described above.

 drivers/hwmon/lm73.c | 229 ++++++++++++++++++++++---------------------
 1 file changed, 117 insertions(+), 112 deletions(-)

diff --git a/drivers/hwmon/lm73.c b/drivers/hwmon/lm73.c
index 86090d17fd..0845d57cfa 100644
--- a/drivers/hwmon/lm73.c
+++ b/drivers/hwmon/lm73.c
@@ -16,7 +16,6 @@
 #include <linux/init.h>
 #include <linux/i2c.h>
 #include <linux/hwmon.h>
-#include <linux/hwmon-sysfs.h>
 #include <linux/err.h>
 
 
@@ -53,137 +52,143 @@ static const unsigned short lm73_convrates[] = {
 
 struct lm73_data {
 	struct i2c_client *client;
-	struct mutex lock;
 	u8 ctrl;			/* control register value */
 };
 
 /*-----------------------------------------------------------------------*/
 
-static ssize_t temp_store(struct device *dev, struct device_attribute *da,
-			  const char *buf, size_t count)
+static int lm73_temp_reg(u32 attr)
 {
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(da);
-	struct lm73_data *data = dev_get_drvdata(dev);
-	long temp;
-	short value;
-	s32 err;
-
-	int status = kstrtol(buf, 10, &temp);
-	if (status < 0)
-		return status;
-
-	/* Write value */
-	value = clamp_val(temp / 250, LM73_TEMP_MIN, LM73_TEMP_MAX) << 5;
-	err = i2c_smbus_write_word_swapped(data->client, attr->index, value);
-	return (err < 0) ? err : count;
+	switch (attr) {
+	case hwmon_temp_input:
+		return LM73_REG_INPUT;
+	case hwmon_temp_max:
+		return LM73_REG_MAX;
+	case hwmon_temp_min:
+		return LM73_REG_MIN;
+	default:
+		return -EOPNOTSUPP;
+	}
 }
 
-static ssize_t temp_show(struct device *dev, struct device_attribute *da,
-			 char *buf)
+static int lm73_read(struct device *dev, enum hwmon_sensor_types type,
+		     u32 attr, int channel, long *val)
 {
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(da);
 	struct lm73_data *data = dev_get_drvdata(dev);
-	int temp;
-
-	s32 err = i2c_smbus_read_word_swapped(data->client, attr->index);
-	if (err < 0)
-		return err;
-
-	/* use integer division instead of equivalent right shift to
-	   guarantee arithmetic shift and preserve the sign */
-	temp = (((s16) err) * 250) / 32;
-	return sysfs_emit(buf, "%d\n", temp);
+	int reg, res;
+	s32 ret;
+
+	if (type == hwmon_chip) {
+		if (attr != hwmon_chip_update_interval)
+			return -EOPNOTSUPP;
+		res = (data->ctrl & LM73_CTRL_RES_MASK) >> LM73_CTRL_RES_SHIFT;
+		*val = lm73_convrates[res];
+		return 0;
+	}
+
+	switch (attr) {
+	case hwmon_temp_max_alarm:
+	case hwmon_temp_min_alarm:
+		ret = i2c_smbus_read_byte_data(data->client, LM73_REG_CTRL);
+		if (ret < 0)
+			return ret;
+		data->ctrl = ret;
+		*val = (ret >> (attr == hwmon_temp_max_alarm ?
+				LM73_CTRL_HI_SHIFT : LM73_CTRL_LO_SHIFT)) & 1;
+		return 0;
+	default:
+		reg = lm73_temp_reg(attr);
+		if (reg < 0)
+			return reg;
+		ret = i2c_smbus_read_word_swapped(data->client, reg);
+		if (ret < 0)
+			return ret;
+		/*
+		 * use integer division instead of equivalent right shift to
+		 * guarantee arithmetic shift and preserve the sign
+		 */
+		*val = (((s16)ret) * 250) / 32;
+		return 0;
+	}
 }
 
-static ssize_t convrate_store(struct device *dev, struct device_attribute *da,
-			      const char *buf, size_t count)
+static int lm73_write(struct device *dev, enum hwmon_sensor_types type,
+		      u32 attr, int channel, long val)
 {
 	struct lm73_data *data = dev_get_drvdata(dev);
-	unsigned long convrate;
-	s32 err;
-	int res = 0;
-
-	err = kstrtoul(buf, 10, &convrate);
-	if (err < 0)
-		return err;
-
-	/*
-	 * Convert the desired conversion rate into register bits.
-	 * res is already initialized, and everything past the second-to-last
-	 * value in the array is treated as belonging to the last value
-	 * in the array.
-	 */
-	while (res < (ARRAY_SIZE(lm73_convrates) - 1) &&
-			convrate > lm73_convrates[res])
-		res++;
-
-	mutex_lock(&data->lock);
-	data->ctrl &= LM73_CTRL_TO_MASK;
-	data->ctrl |= res << LM73_CTRL_RES_SHIFT;
-	err = i2c_smbus_write_byte_data(data->client, LM73_REG_CTRL,
-					data->ctrl);
-	mutex_unlock(&data->lock);
-
-	if (err < 0)
-		return err;
+	int reg, res = 0;
+	short value;
 
-	return count;
+	if (type == hwmon_chip) {
+		if (attr != hwmon_chip_update_interval)
+			return -EOPNOTSUPP;
+		if (val < 0)
+			return -EINVAL;
+		/*
+		 * Convert the desired conversion rate into register bits.
+		 * res is already initialized, and everything past the
+		 * second-to-last value in the array is treated as belonging
+		 * to the last value in the array.
+		 */
+		while (res < (ARRAY_SIZE(lm73_convrates) - 1) &&
+		       val > lm73_convrates[res])
+			res++;
+
+		data->ctrl &= LM73_CTRL_TO_MASK;
+		data->ctrl |= res << LM73_CTRL_RES_SHIFT;
+		return i2c_smbus_write_byte_data(data->client, LM73_REG_CTRL,
+						 data->ctrl);
+	}
+
+	reg = lm73_temp_reg(attr);
+	if (reg < 0)
+		return reg;
+	value = clamp_val(val / 250, LM73_TEMP_MIN, LM73_TEMP_MAX) << 5;
+	return i2c_smbus_write_word_swapped(data->client, reg, value);
 }
 
-static ssize_t convrate_show(struct device *dev, struct device_attribute *da,
-			     char *buf)
+static umode_t lm73_is_visible(const void *data, enum hwmon_sensor_types type,
+			       u32 attr, int channel)
 {
-	struct lm73_data *data = dev_get_drvdata(dev);
-	int res;
-
-	res = (data->ctrl & LM73_CTRL_RES_MASK) >> LM73_CTRL_RES_SHIFT;
-	return sysfs_emit(buf, "%hu\n", lm73_convrates[res]);
+	switch (type) {
+	case hwmon_chip:
+		if (attr == hwmon_chip_update_interval)
+			return 0644;
+		break;
+	case hwmon_temp:
+		switch (attr) {
+		case hwmon_temp_input:
+		case hwmon_temp_max_alarm:
+		case hwmon_temp_min_alarm:
+			return 0444;
+		case hwmon_temp_max:
+		case hwmon_temp_min:
+			return 0644;
+		}
+		break;
+	default:
+		break;
+	}
+	return 0;
 }
 
-static ssize_t maxmin_alarm_show(struct device *dev,
-				 struct device_attribute *da, char *buf)
-{
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(da);
-	struct lm73_data *data = dev_get_drvdata(dev);
-	s32 ctrl;
-
-	mutex_lock(&data->lock);
-	ctrl = i2c_smbus_read_byte_data(data->client, LM73_REG_CTRL);
-	if (ctrl < 0)
-		goto abort;
-	data->ctrl = ctrl;
-	mutex_unlock(&data->lock);
-
-	return sysfs_emit(buf, "%d\n", (ctrl >> attr->index) & 1);
-
-abort:
-	mutex_unlock(&data->lock);
-	return ctrl;
-}
+static const struct hwmon_channel_info * const lm73_info[] = {
+	HWMON_CHANNEL_INFO(chip, HWMON_C_UPDATE_INTERVAL),
+	HWMON_CHANNEL_INFO(temp, HWMON_T_INPUT | HWMON_T_MAX | HWMON_T_MIN |
+			   HWMON_T_MAX_ALARM | HWMON_T_MIN_ALARM),
+	NULL
+};
 
-/*-----------------------------------------------------------------------*/
+static const struct hwmon_ops lm73_hwmon_ops = {
+	.is_visible = lm73_is_visible,
+	.read = lm73_read,
+	.write = lm73_write,
+};
 
-/* sysfs attributes for hwmon */
-
-static SENSOR_DEVICE_ATTR_RW(temp1_max, temp, LM73_REG_MAX);
-static SENSOR_DEVICE_ATTR_RW(temp1_min, temp, LM73_REG_MIN);
-static SENSOR_DEVICE_ATTR_RO(temp1_input, temp, LM73_REG_INPUT);
-static SENSOR_DEVICE_ATTR_RW(update_interval, convrate, 0);
-static SENSOR_DEVICE_ATTR_RO(temp1_max_alarm, maxmin_alarm,
-			     LM73_CTRL_HI_SHIFT);
-static SENSOR_DEVICE_ATTR_RO(temp1_min_alarm, maxmin_alarm,
-			     LM73_CTRL_LO_SHIFT);
-
-static struct attribute *lm73_attrs[] = {
-	&sensor_dev_attr_temp1_input.dev_attr.attr,
-	&sensor_dev_attr_temp1_max.dev_attr.attr,
-	&sensor_dev_attr_temp1_min.dev_attr.attr,
-	&sensor_dev_attr_update_interval.dev_attr.attr,
-	&sensor_dev_attr_temp1_max_alarm.dev_attr.attr,
-	&sensor_dev_attr_temp1_min_alarm.dev_attr.attr,
-	NULL
+static const struct hwmon_chip_info lm73_chip_info = {
+	.ops = &lm73_hwmon_ops,
+	.info = lm73_info,
 };
-ATTRIBUTE_GROUPS(lm73);
 
 /*-----------------------------------------------------------------------*/
 
@@ -202,15 +207,15 @@ lm73_probe(struct i2c_client *client)
 		return -ENOMEM;
 
 	data->client = client;
-	mutex_init(&data->lock);
 
 	ctrl = i2c_smbus_read_byte_data(client, LM73_REG_CTRL);
 	if (ctrl < 0)
 		return ctrl;
 	data->ctrl = ctrl;
 
-	hwmon_dev = devm_hwmon_device_register_with_groups(dev, client->name,
-							   data, lm73_groups);
+	hwmon_dev = devm_hwmon_device_register_with_info(dev, client->name,
+							 data, &lm73_chip_info,
+							 NULL);
 	if (IS_ERR(hwmon_dev))
 		return PTR_ERR(hwmon_dev);
 
-- 
2.53.0

