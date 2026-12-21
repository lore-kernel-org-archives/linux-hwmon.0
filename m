Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848550;
	b=mAO40Ydt9V12LJ+h49KDLN2mT/aNxaD5A5z+D9Qh3j2WXk/kYbidRyVxwwb01vcWSh71
	 bDcyxO/NCnXitl8stgdeeXWlVkoF3ek0VH50LUmKJEJZLzvuEZM1zPQzvciqsqoyyBstd
	 7LxMxxdpviUwwq8wm8bODWEMzrozFiI+m9AS+gOcdW8Xhpp0Sj8OOymkaa0R1rEvu0idr
	 V60KERanb+p2uqft0QZ66u4pgjOf7ADET5A9cllqqFhvKCTLDIEVe8cRZbSQVAg6PuXxF
	 90QdKZ+wh27rbXWjQkfuE/pckvORPR9Z7l6Uuu9J09AGr36aluWqPPoIiCfxDJTclTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nfvLvo2OBfCXTsbgLa8haMtarHSubfmQO1QcGnAzWZc=;
	b=VqmV6j4BtzQjXi2txiQ0txFqsmBf5EvVpuNncKHTAZiRKCk3yKxmHYFJ56vyYsBNgOIj
	 kXgbSwgxY+VaRrm8muQhVZxdnzpoEjq0JE4+7hHWT2uiKHEa5MdsAF4OCDdgJxNU7vLkI
	 1FuFUoBLZmNfdyHqZQueKdy/OL4xE3X/N2WzLXNNxH47Zihl0xMVgJvMzVnaKhbQ2PcO7
	 P3Jm7Gdhk4oAlQ5fkNl79BIvmWJ7mL6v0u8Vh7jug+WloRl/LF0SssyyXVW806sFikkfO
	 ZJaNbpkP1Gg8mtKYXzj9+jUj794Rl7Orwbfi310TrRe1DU13hI3OZHvONFZ1/+SSsTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YC+268k2;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 258EC606A31A
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 10:22:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 258EC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YC+268k2
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso40324855e9.3
        for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 02:22:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848548; x=1798453348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nfvLvo2OBfCXTsbgLa8haMtarHSubfmQO1QcGnAzWZc=;
        b=YC+268k280habePqyy2edyWPiO/JivMXso6xgCCtcBJkq91c39jpN9HujvgsRqHie1
         6f2j04hFUie8Lu2O4+SLZhuMlrgGss+KgZTU8PYtWDGIbBRmRh4C6pYIHK9Sa27cK3p8
         HF4boK41d4IjVePRJHmNnMoLJsfS10FWtAUZTvtBchc6kYufDIB9dmoHeRcmN2m5k3JN
         UhuhOGB1unQrnJAqc0htRI/5fGVhY1gzRmg87SHPhZKIXqQUbPcXFcIZ8Hexq1NaDiwQ
         blKsPZ/MOeez215Jdd5rEC5pz0X0yRbRyG6M9RKz8SLsCugY+6dd+rrsUMXu5av76m1n
         QElA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848548; x=1798453348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nfvLvo2OBfCXTsbgLa8haMtarHSubfmQO1QcGnAzWZc=;
        b=WMDpSUZmdHrQoJ9IBF5cjkDlQmgpso9l4cbNvehMExKOm4EpmbMTk1n4/gE/P8AuDN
         hwBnzYaxb6YptQIrFVDgWVq9QW8jxqp148WOyn7lLrAtw4SDko6PgxmaYxfjdSsUzlQE
         pVNvUfwaw1gM6FSablcKQTeDWJCjwCDv0WLZvicPksbZBUMQ6pYB0c6q8Oxszh2JEIPC
         8arD/Qyt4Hp8HEIPsSYD/b6tgXqJ97CHN967ocfzjoG+g+p+MAegjc4dlz7G10VHCoLS
         7ihgQ3ZqJg49btu8d2xAibWaoPOxRvsPWDS4hNyIaNyfjpNK9AVfUojjKwzfFve3ytOY
         /sKA==
X-Gm-Message-State: AB4q+uEhNpxHMGc04qsvtEjdiNnCR18seaEv+gxBYOtD4AAzMWwJeINL
	MzseUvliALihxfe2gYP5IWM1+Iph0zY/TEnvdaEMMHa+13X6xOCmj5vA5ue5JWl2
X-Gm-Gg: AZFdTZdjYr7GyYeIA4iTSNPf4GB7iyQQwpjdHyYiSXhtPBp+I8RYS6ZeRqkxoXwQkGK
	cQGfOlD7lUOVIxRp+s9PHusCVLIOmVO6BOPRpwvOt/T7bhPce4oh3bvHfpruSjTlA5QMs0TWL7y
	NLVNL+/hnGI048QT9WdLDWxkwzI8ICCpMFiYlVYSUhqDkCOm/RknnY1Pc+x6bkQLeY5ZUErbK4U
	JpooGu3LiwhuIVyx+JBkt2vfCHU9Rj/2ffV9DMvX5TlgkcE2q4w3OcR3wxH5/2roEpmEzzIWvoH
	GN6qWVYVzxwEcXGtin7IpCqhWfgwKB8lXdUFcAiu8Z4K1NYHxCfp56fmBipCqCP90MaqVgXTUID
	uMRBV4gH12+2NeOF4xHg4BxT3ne6oojDmZlO+FTBz7MqbNLCyr19an2O1jhzgvWogR2OWbx6xdC
	qAc/k+zD7O0wTjEJ54edIzeyISB70G6PXz9aTIgx/yWvZx63HQX3BEUSUzyii02ManO40gGwdg6
	bPeqqul8V+QW/N/3wQ8uUQngvLMlbEyQeyGbQ5caq/1E62LFBweMXdXxreXLqWHJ5iaZXKXY4hM
	dWBwzrHBYtt+RRbgyS5PwdZT6fnHIGgofd9aSoM7HfBlnQTqfoKdmMbniGqT6EVWGUKoKFU+uG0
	ZeODxkYymlW/Tj8C1BMKL2IODp9WwuTwhq70JvaZe3NOnzrSImNIp
X-Received: by 2002:a05:600c:3b83:b0:4bd:bae4:b9cd with SMTP id 5b1f17b1804b1-4bdbae4bad5mr47767435e9.32.1797848547330;
        Mon, 21 Dec 2026 02:22:27 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm97838085e9.10.2026.12.21.02.22.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:22:27 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org
Subject: [PATCH 01/14] hwmon: (ad7414) Convert to hwmon_device_register_with_info()
Date: Mon, 21 Dec 2026 10:22:12 +0000
Message-ID: <20261221102225.3299763-2-killallthehumans@gmail.com>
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

Register temp1_input, temp1_max, temp1_min, temp1_max_alarm and
temp1_min_alarm through the hwmon_device_register_with_info() API
instead of the driver's own sysfs attributes.

The hwmon core serializes the read and write callbacks, which covers the
register cache update and the limit writes that the driver's own mutex
protected, so drop the mutex.

The attribute names, permissions and values do not change. A failed
limit write now returns the I2C error instead of being ignored, and
leaves the cached limit unchanged.

Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---

Notes:
    Not tested on real hardware, I don't have an AD7414.
    
    Tested in QEMU with i2c-stub, like the lm73 conversion:
    
    - module-test.sh ad7414 passes before and after this patch. The existing
      script no longer runs on current kernels (it looks for the adapter in
      /sys/class/i2c-adapter), so I ported it to the common.sh helpers and
      added checks for permissions, both alarm flags and a negative
      temperature. The script is in
      https://github.com/groeck/module-tests/pull/2
    
    - I also dumped every attribute before and after the patch and wrote a
      set of values to each writable one (clamp limits, rounding, -1,
      LONG_MAX, ULONG_MAX, overflow). The results are identical.

 drivers/hwmon/ad7414.c | 180 +++++++++++++++++++++++------------------
 1 file changed, 102 insertions(+), 78 deletions(-)

diff --git a/drivers/hwmon/ad7414.c b/drivers/hwmon/ad7414.c
index 55c3693ef7..dbcfca5548 100644
--- a/drivers/hwmon/ad7414.c
+++ b/drivers/hwmon/ad7414.c
@@ -19,10 +19,7 @@
 #include <linux/jiffies.h>
 #include <linux/i2c.h>
 #include <linux/hwmon.h>
-#include <linux/hwmon-sysfs.h>
 #include <linux/err.h>
-#include <linux/mutex.h>
-#include <linux/sysfs.h>
 #include <linux/slab.h>
 
 
@@ -36,7 +33,6 @@ static u8 AD7414_REG_LIMIT[] = { AD7414_REG_T_HIGH, AD7414_REG_T_LOW };
 
 struct ad7414_data {
 	struct i2c_client	*client;
-	struct mutex		lock;	/* atomic read data updates */
 	bool			valid;	/* true if following fields are valid */
 	u64			next_update;	/* In jiffies */
 	s16			temp_input;	/* Register values */
@@ -66,108 +62,137 @@ static inline int ad7414_write(struct i2c_client *client, u8 reg, u8 value)
 	return i2c_smbus_write_byte_data(client, reg, value);
 }
 
-static struct ad7414_data *ad7414_update_device(struct device *dev)
+static void ad7414_update_device(struct ad7414_data *data)
 {
-	struct ad7414_data *data = dev_get_drvdata(dev);
 	struct i2c_client *client = data->client;
+	int value, i;
 
-	mutex_lock(&data->lock);
+	if (!time_after64(get_jiffies_64(), data->next_update) && data->valid)
+		return;
 
-	if (time_after64(get_jiffies_64(), data->next_update) || !data->valid) {
-		int value, i;
+	dev_dbg(&client->dev, "starting ad7414 update\n");
 
-		dev_dbg(&client->dev, "starting ad7414 update\n");
+	value = ad7414_read(client, AD7414_REG_TEMP);
+	if (value < 0)
+		dev_dbg(&client->dev, "AD7414_REG_TEMP err %d\n", value);
+	else
+		data->temp_input = value;
 
-		value = ad7414_read(client, AD7414_REG_TEMP);
+	for (i = 0; i < ARRAY_SIZE(AD7414_REG_LIMIT); ++i) {
+		value = ad7414_read(client, AD7414_REG_LIMIT[i]);
 		if (value < 0)
-			dev_dbg(&client->dev, "AD7414_REG_TEMP err %d\n",
-				value);
+			dev_dbg(&client->dev, "AD7414 reg %d err %d\n",
+				AD7414_REG_LIMIT[i], value);
 		else
-			data->temp_input = value;
-
-		for (i = 0; i < ARRAY_SIZE(AD7414_REG_LIMIT); ++i) {
-			value = ad7414_read(client, AD7414_REG_LIMIT[i]);
-			if (value < 0)
-				dev_dbg(&client->dev, "AD7414 reg %d err %d\n",
-					AD7414_REG_LIMIT[i], value);
-			else
-				data->temps[i] = value;
-		}
-
-		data->next_update = get_jiffies_64() + HZ + HZ / 2;
-		data->valid = true;
+			data->temps[i] = value;
 	}
 
-	mutex_unlock(&data->lock);
-
-	return data;
+	data->next_update = get_jiffies_64() + HZ + HZ / 2;
+	data->valid = true;
 }
 
-static ssize_t temp_input_show(struct device *dev,
-			       struct device_attribute *attr, char *buf)
+static int ad7414_read_temp(struct device *dev, u32 attr, long *val)
 {
-	struct ad7414_data *data = ad7414_update_device(dev);
-	return sprintf(buf, "%d\n", ad7414_temp_from_reg(data->temp_input));
+	struct ad7414_data *data = dev_get_drvdata(dev);
+
+	ad7414_update_device(data);
+
+	switch (attr) {
+	case hwmon_temp_input:
+		*val = ad7414_temp_from_reg(data->temp_input);
+		return 0;
+	case hwmon_temp_max:
+		*val = data->temps[0] * 1000;
+		return 0;
+	case hwmon_temp_min:
+		*val = data->temps[1] * 1000;
+		return 0;
+	case hwmon_temp_max_alarm:
+		*val = (data->temp_input >> 4) & 1;
+		return 0;
+	case hwmon_temp_min_alarm:
+		*val = (data->temp_input >> 3) & 1;
+		return 0;
+	default:
+		return -EOPNOTSUPP;
+	}
 }
-static SENSOR_DEVICE_ATTR_RO(temp1_input, temp_input, 0);
 
-static ssize_t max_min_show(struct device *dev, struct device_attribute *attr,
-			    char *buf)
+static int ad7414_read_hwmon(struct device *dev, enum hwmon_sensor_types type,
+			     u32 attr, int channel, long *val)
 {
-	int index = to_sensor_dev_attr(attr)->index;
-	struct ad7414_data *data = ad7414_update_device(dev);
-	return sprintf(buf, "%d\n", data->temps[index] * 1000);
+	if (type != hwmon_temp)
+		return -EOPNOTSUPP;
+
+	return ad7414_read_temp(dev, attr, val);
 }
 
-static ssize_t max_min_store(struct device *dev,
-			     struct device_attribute *attr, const char *buf,
-			     size_t count)
+static int ad7414_write_hwmon(struct device *dev, enum hwmon_sensor_types type,
+			      u32 attr, int channel, long val)
 {
 	struct ad7414_data *data = dev_get_drvdata(dev);
-	struct i2c_client *client = data->client;
-	int index = to_sensor_dev_attr(attr)->index;
-	u8 reg = AD7414_REG_LIMIT[index];
-	long temp;
-	int ret = kstrtol(buf, 10, &temp);
+	int index, ret;
+
+	if (type != hwmon_temp)
+		return -EOPNOTSUPP;
 
+	switch (attr) {
+	case hwmon_temp_max:
+		index = 0;
+		break;
+	case hwmon_temp_min:
+		index = 1;
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	val = clamp_val(val, -40000, 85000);
+	val = (val + (val < 0 ? -500 : 500)) / 1000;
+
+	ret = ad7414_write(data->client, AD7414_REG_LIMIT[index], val);
 	if (ret < 0)
 		return ret;
 
-	temp = clamp_val(temp, -40000, 85000);
-	temp = (temp + (temp < 0 ? -500 : 500)) / 1000;
-
-	mutex_lock(&data->lock);
-	data->temps[index] = temp;
-	ad7414_write(client, reg, temp);
-	mutex_unlock(&data->lock);
-	return count;
+	data->temps[index] = val;
+	return 0;
 }
 
-static SENSOR_DEVICE_ATTR_RW(temp1_max, max_min, 0);
-static SENSOR_DEVICE_ATTR_RW(temp1_min, max_min, 1);
-
-static ssize_t alarm_show(struct device *dev, struct device_attribute *attr,
-			  char *buf)
+static umode_t ad7414_is_visible(const void *data, enum hwmon_sensor_types type,
+				 u32 attr, int channel)
 {
-	int bitnr = to_sensor_dev_attr(attr)->index;
-	struct ad7414_data *data = ad7414_update_device(dev);
-	int value = (data->temp_input >> bitnr) & 1;
-	return sprintf(buf, "%d\n", value);
+	if (type != hwmon_temp)
+		return 0;
+
+	switch (attr) {
+	case hwmon_temp_input:
+	case hwmon_temp_max_alarm:
+	case hwmon_temp_min_alarm:
+		return 0444;
+	case hwmon_temp_max:
+	case hwmon_temp_min:
+		return 0644;
+	default:
+		return 0;
+	}
 }
 
-static SENSOR_DEVICE_ATTR_RO(temp1_min_alarm, alarm, 3);
-static SENSOR_DEVICE_ATTR_RO(temp1_max_alarm, alarm, 4);
-
-static struct attribute *ad7414_attrs[] = {
-	&sensor_dev_attr_temp1_input.dev_attr.attr,
-	&sensor_dev_attr_temp1_max.dev_attr.attr,
-	&sensor_dev_attr_temp1_min.dev_attr.attr,
-	&sensor_dev_attr_temp1_max_alarm.dev_attr.attr,
-	&sensor_dev_attr_temp1_min_alarm.dev_attr.attr,
+static const struct hwmon_channel_info * const ad7414_info[] = {
+	HWMON_CHANNEL_INFO(temp, HWMON_T_INPUT | HWMON_T_MAX | HWMON_T_MIN |
+			   HWMON_T_MAX_ALARM | HWMON_T_MIN_ALARM),
 	NULL
 };
 
-ATTRIBUTE_GROUPS(ad7414);
+static const struct hwmon_ops ad7414_hwmon_ops = {
+	.is_visible = ad7414_is_visible,
+	.read = ad7414_read_hwmon,
+	.write = ad7414_write_hwmon,
+};
+
+static const struct hwmon_chip_info ad7414_chip_info = {
+	.ops = &ad7414_hwmon_ops,
+	.info = ad7414_info,
+};
 
 static int ad7414_probe(struct i2c_client *client)
 {
@@ -185,7 +210,6 @@ static int ad7414_probe(struct i2c_client *client)
 		return -ENOMEM;
 
 	data->client = client;
-	mutex_init(&data->lock);
 
 	dev_info(&client->dev, "chip found\n");
 
@@ -198,9 +222,9 @@ static int ad7414_probe(struct i2c_client *client)
 		i2c_smbus_write_byte_data(client, AD7414_REG_CONF, conf);
 	}
 
-	hwmon_dev = devm_hwmon_device_register_with_groups(dev,
-							   client->name,
-							   data, ad7414_groups);
+	hwmon_dev = devm_hwmon_device_register_with_info(dev, client->name,
+							 data, &ad7414_chip_info,
+							 NULL);
 	return PTR_ERR_OR_ZERO(hwmon_dev);
 }
 
-- 
2.53.0

