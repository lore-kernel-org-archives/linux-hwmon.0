Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798408961;
	b=pMR5cMBjwjgP1PY+Jt5zXZh2ue2X+aA/T4h52tc2Y/hL4d6kptWBIdAHBIFEG0sslm+V
	 wk5RtNpTqEFegIEh3jMQM+HjvnRk3xT7toMk/bjGQQv9NYN8qTmL9ZqiLKnYUvXTMtoph
	 mYUE3YtOTktNxb1bdO1Tw5t8rKpPhty0jgtyWsxhep0nyis6LLHIrepA6f0c+9ZBHKP0A
	 ES3npXIE5ZCPICJyXhQEG0iLVRaBRbGxzT4DAzhXWvCxn8Zk6VeMA9o1wAcVfsen0SQui
	 H4dHQt/6shiKRQ5/zi+4DW1Mji2L9uGO9D8XRDW3qZpg3Jg4a9DffhV97eykugnfV8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798408961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i4JK93BBJpfzEwNTZfGHwqjw4xF1/jFdbxkBmXrNRMk=;
	b=rKzDXpZ9kYjrSnm42VjeBCpWv1qp/W146uvpjm/NTHY1avMlpN6wJGREBp96/YaV0Z1b
	 YlMAqylyqfB8gtSK1QXAk1H0iF+S+Ig408gmGeLxzIC/ccr1sYk8oTTgQl399SlI7V206
	 6nbfsAPaTQnagfxIgJf0nxE86c7oBuSI34p38a4EFLunj75d6+3ZhS3X+H11X5NKRDX3a
	 5khZ9n2ffdokc4T4/CKGqOWIjVjwkomOfSPFP0TDemzy2trGv58JkYouJNg/FaGEguYnd
	 NvdJ3b4g2TJL31kwuJlIQByhv/WvMjkN2eDYNrxaIwvhAOh87iJSLLc/BGIGVrcFQnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BTjcPRI2;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E600606A32C
	for <linux-hwmon@vger.kernel.org>; Sun, 27 Dec 2026 22:02:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E600606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BTjcPRI2
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so28258575e9.3
        for <linux-hwmon@vger.kernel.org>; Sun, 27 Dec 2026 14:02:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798408959; x=1799013759; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i4JK93BBJpfzEwNTZfGHwqjw4xF1/jFdbxkBmXrNRMk=;
        b=BTjcPRI2ICxuRYD06QW6T/D1WW7WumyccxQRQRj4FJQ0+96SiEiXNh9stkDoqm5ac1
         z4b5Cj8SVN3BZlj2hAUaru9DUKqZ133elClC2nx7BAb07WecMhRHRTgsnmpveYUVAv62
         G2hNFEWiWtZ53tDbnV1Hw6Ni4KDecGVWROOXUWXLSk+mC+RYwKZ+KL1Trc0JrOdD+uXK
         RcWV/ilyouD79LV/ib+WuOis+wt4gYILASbRtLfGw3BqNBVq6OR84E2W97B7tI0KdX0+
         PgbD+fFCtsG8dFfC39+4S3fXcJrH4KqVm7zG/A9NZaYoGOPnKxy4wCP/5vBWW3I5l8h4
         ZZXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798408959; x=1799013759;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i4JK93BBJpfzEwNTZfGHwqjw4xF1/jFdbxkBmXrNRMk=;
        b=VXX2mwQW/pPd4b1Bd1ryUHiTzyg6oLz18YbU67n5Ej2oLwuY3i65VLztPMH6B9v9HA
         ukw1qLF3sQ3OLhm/Q3F/dYTfZFFvVCe+z6YB04rY28AfcFDtt1cFyIKMyk8pjSD/LC2a
         T0X0qG597P4ziLRL7y0ZsC5vsFiDyU/ccEy4v4gH1ovZAKSf3Ao5L3SoZKriwT9exs+m
         embGrpvqb1736jj1XKZrc/ujjUVKKHNlxOwcZbhuOLC5nLlmoz2F7/io2SJfL1NzCtzD
         qe0+sBhrycqIv/qIXR2PaDt3qU0QkpknpwLczcRCsMBoSXuv5pxQXGQSL1WIzTlKNJ9R
         NjUw==
X-Forwarded-Encrypted: i=1; AL+hErFk2ujdzUzY8AS70nkwMl9HHW9AepS3va1mBAMT98/a3+0mBUVHDKdICepi/WF0Utt7RlW1iSdoJ5/e2Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEp8MWsfN5sQoCW4FPNMGXdQVgrUqfCTbDO/FlG3X4G/4hcgDtQ
	PN4PFxuUHwlrWhQXdLQApuZnNmIAf2mVnP99FDj8HBpcYHjy4IAlVL/8
X-Gm-Gg: AZFdTZc9EdTawW7c2xy6lByxms48H/CtJ/i1IUK89Kz/+/Rmz9egYiAaNITpf7V5Qpn
	wVcRTAhEZetyVFHu50qIhseyACBqwrADMeFg/TMLRyKI1tpte+p9+gb6MdUVIo+sSsauxYQoujj
	vquM575fG1dKPQCSkZV10aqKZLrRytXYw+Z5pdcOcz4zRy9Ahf3gbD+zZEVJpG21DOlURh5MxjA
	WV7mcO9AKNNgeqsELcQqb9rk5WTw3fyKU36pgTEOU+LkqNzDKfCC+R2SCVTGZP7DZVIz8d87c3C
	j6yJ8DjRhWNf3kO5Juge1kYHnHF489CR7nt+fQ2G9FeXgjrS67OYf3D6ByYr0A+47tGrMuQNlVW
	5sdL2No4Pu68XrIzOLOt2tFuQx6KyZPqF77BDmWxdlokEWAyFBVrcihJvA1A9t7H3MEFpTSdRIM
	wD/HAFpiwPLJx/qFL5bJQoFLCRCIeo1iyc2exkSH8N1Jim2msl+shpg/5g2Pc0HgxC4sI9650bd
	4sCE9vEZylO6wstu/UCeqjH3z9XGtRIDekym7e4ZpXL14uVeDhNF+3aliy9BwI8PiemjB9malXp
	7yrgbMGIvDHpSu1Rkf5LDPyCFk0HGIw2gBur79bzmHPtDDc7bIHZSAuKZNtD8ESdPl3ZJxYo8F7
	baD/RY71b4T8NSrYZczJuaednAiSROMX4
X-Received: by 2002:a05:600c:3e11:b0:4bd:c5d1:e11f with SMTP id 5b1f17b1804b1-4bdcf8ed148mr284248435e9.34.1798408958778;
        Sun, 27 Dec 2026 14:02:38 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm249213425e9.9.2026.12.27.14.02.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:02:38 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Darren Horrocks <killallthehumans@gmail.com>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH 1/9] hwmon: (ad7418) Convert to hwmon_device_register_with_info()
Date: Sun, 27 Dec 2026 22:02:28 +0000
Message-ID: <20261227220236.12980-2-killallthehumans@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227220236.12980-1-killallthehumans@gmail.com>
References: <20261227220236.12980-1-killallthehumans@gmail.com>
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

Register temp1_input, temp1_max, temp1_max_hyst and in[1-4]_input
through the hwmon_device_register_with_info() API instead of the
driver's own sysfs attributes.

The hwmon core serializes the read and write callbacks, which covers
what the driver's own mutex protected, so drop the mutex.

The attribute names, permissions and values do not change. A failed
write of temp1_max or temp1_max_hyst now returns the I2C error instead
of being ignored.

Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---

Notes:
    Not tested on real hardware, I don't have an AD7416, AD7417 or AD7418.
    
    Tested in QEMU with i2c-stub:
    
    - module-test.sh ad7418 passes before and after this patch. I ported its
      existing script to the common.sh helpers and extended it:
      https://github.com/groeck/module-tests/pull/4
    
    - I also dumped every attribute before and after the patch and wrote a
      set of values to each writable one. The results are identical.

 drivers/hwmon/ad7418.c | 249 +++++++++++++++++++++--------------------
 1 file changed, 127 insertions(+), 122 deletions(-)

diff --git a/drivers/hwmon/ad7418.c b/drivers/hwmon/ad7418.c
index b27e311c9d..c160040dbb 100644
--- a/drivers/hwmon/ad7418.c
+++ b/drivers/hwmon/ad7418.c
@@ -13,9 +13,7 @@
 #include <linux/jiffies.h>
 #include <linux/i2c.h>
 #include <linux/hwmon.h>
-#include <linux/hwmon-sysfs.h>
 #include <linux/err.h>
-#include <linux/mutex.h>
 #include <linux/of.h>
 #include <linux/delay.h>
 #include <linux/slab.h>
@@ -44,7 +42,6 @@ static const u8 AD7418_REG_TEMP[] = { AD7418_REG_TEMP_IN,
 struct ad7418_data {
 	struct i2c_client	*client;
 	enum chips		type;
-	struct mutex		lock;
 	int			adc_max;	/* number of ADC channels */
 	bool			valid;
 	u64			last_updated;	/* In jiffies */
@@ -52,166 +49,178 @@ struct ad7418_data {
 	u16			in[4];
 };
 
-static int ad7418_update_device(struct device *dev)
+static int ad7418_update_device(struct ad7418_data *data)
 {
-	struct ad7418_data *data = dev_get_drvdata(dev);
 	struct i2c_client *client = data->client;
+	int i, ch;
 	s32 val;
+	u8 cfg;
+
+	if (data->valid &&
+	    !time_after64(get_jiffies_64(), data->last_updated + HZ + HZ / 2))
+		return 0;
+
+	/* read config register and clear channel bits */
+	val = i2c_smbus_read_byte_data(client, AD7418_REG_CONF);
+	if (val < 0)
+		goto abort;
 
-	mutex_lock(&data->lock);
+	cfg = val;
+	cfg &= 0x1F;
 
-	if (time_after64(get_jiffies_64(), data->last_updated + HZ + HZ / 2) ||
-	    !data->valid) {
-		u8 cfg;
-		int i, ch;
+	val = i2c_smbus_write_byte_data(client, AD7418_REG_CONF,
+					cfg | AD7418_CH_TEMP);
+	if (val < 0)
+		goto abort;
 
-		/* read config register and clear channel bits */
-		val = i2c_smbus_read_byte_data(client, AD7418_REG_CONF);
+	udelay(30);
+
+	for (i = 0; i < 3; i++) {
+		val = i2c_smbus_read_word_swapped(client, AD7418_REG_TEMP[i]);
 		if (val < 0)
 			goto abort;
 
-		cfg = val;
-		cfg &= 0x1F;
+		data->temp[i] = val;
+	}
 
+	for (i = 0, ch = 4; i < data->adc_max; i++, ch--) {
 		val = i2c_smbus_write_byte_data(client, AD7418_REG_CONF,
-						cfg | AD7418_CH_TEMP);
+						cfg | AD7418_REG_ADC_CH(ch));
 		if (val < 0)
 			goto abort;
 
-		udelay(30);
-
-		for (i = 0; i < 3; i++) {
-			val = i2c_smbus_read_word_swapped(client,
-							  AD7418_REG_TEMP[i]);
-			if (val < 0)
-				goto abort;
-
-			data->temp[i] = val;
-		}
-
-		for (i = 0, ch = 4; i < data->adc_max; i++, ch--) {
-			val = i2c_smbus_write_byte_data(client, AD7418_REG_CONF,
-					cfg | AD7418_REG_ADC_CH(ch));
-			if (val < 0)
-				goto abort;
-
-			udelay(15);
-			val = i2c_smbus_read_word_swapped(client,
-							  AD7418_REG_ADC);
-			if (val < 0)
-				goto abort;
-
-			data->in[data->adc_max - 1 - i] = val;
-		}
-
-		/* restore old configuration value */
-		val = i2c_smbus_write_word_swapped(client, AD7418_REG_CONF,
-						   cfg);
+		udelay(15);
+		val = i2c_smbus_read_word_swapped(client, AD7418_REG_ADC);
 		if (val < 0)
 			goto abort;
 
-		data->last_updated = get_jiffies_64();
-		data->valid = true;
+		data->in[data->adc_max - 1 - i] = val;
 	}
 
-	mutex_unlock(&data->lock);
+	/* restore old configuration value */
+	val = i2c_smbus_write_word_swapped(client, AD7418_REG_CONF, cfg);
+	if (val < 0)
+		goto abort;
+
+	data->last_updated = get_jiffies_64();
+	data->valid = true;
 	return 0;
 
 abort:
 	data->valid = false;
-	mutex_unlock(&data->lock);
 	return val;
 }
 
-static ssize_t temp_show(struct device *dev, struct device_attribute *devattr,
-			 char *buf)
+/* Return the index into AD7418_REG_TEMP[] and data->temp[] */
+static int ad7418_temp_index(u32 attr)
 {
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(devattr);
-	struct ad7418_data *data = dev_get_drvdata(dev);
-	int ret;
-
-	ret = ad7418_update_device(dev);
-	if (ret < 0)
-		return ret;
-
-	return sprintf(buf, "%d\n",
-		LM75_TEMP_FROM_REG(data->temp[attr->index]));
+	switch (attr) {
+	case hwmon_temp_input:
+		return 0;
+	case hwmon_temp_max_hyst:
+		return 1;
+	case hwmon_temp_max:
+		return 2;
+	default:
+		return -EOPNOTSUPP;
+	}
 }
 
-static ssize_t adc_show(struct device *dev, struct device_attribute *devattr,
-			char *buf)
+static int ad7418_read(struct device *dev, enum hwmon_sensor_types type,
+		       u32 attr, int channel, long *val)
 {
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(devattr);
 	struct ad7418_data *data = dev_get_drvdata(dev);
-	int ret;
+	int index, ret;
 
-	ret = ad7418_update_device(dev);
+	ret = ad7418_update_device(data);
 	if (ret < 0)
 		return ret;
 
-	return sprintf(buf, "%d\n",
-		((data->in[attr->index] >> 6) * 2500 + 512) / 1024);
+	switch (type) {
+	case hwmon_temp:
+		index = ad7418_temp_index(attr);
+		if (index < 0)
+			return index;
+		*val = LM75_TEMP_FROM_REG(data->temp[index]);
+		return 0;
+	case hwmon_in:
+		if (attr != hwmon_in_input)
+			return -EOPNOTSUPP;
+		*val = ((data->in[channel - 1] >> 6) * 2500 + 512) / 1024;
+		return 0;
+	default:
+		return -EOPNOTSUPP;
+	}
 }
 
-static ssize_t temp_store(struct device *dev,
-			  struct device_attribute *devattr, const char *buf,
-			  size_t count)
+static int ad7418_write(struct device *dev, enum hwmon_sensor_types type,
+			u32 attr, int channel, long val)
 {
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(devattr);
 	struct ad7418_data *data = dev_get_drvdata(dev);
-	struct i2c_client *client = data->client;
-	long temp;
-	int ret = kstrtol(buf, 10, &temp);
+	int index;
 
-	if (ret < 0)
-		return ret;
+	if (type != hwmon_temp)
+		return -EOPNOTSUPP;
 
-	mutex_lock(&data->lock);
-	data->temp[attr->index] = LM75_TEMP_TO_REG(temp);
-	i2c_smbus_write_word_swapped(client,
-				     AD7418_REG_TEMP[attr->index],
-				     data->temp[attr->index]);
-	mutex_unlock(&data->lock);
-	return count;
-}
+	index = ad7418_temp_index(attr);
+	if (index < 0)
+		return index;
 
-static SENSOR_DEVICE_ATTR_RO(temp1_input, temp, 0);
-static SENSOR_DEVICE_ATTR_RW(temp1_max_hyst, temp, 1);
-static SENSOR_DEVICE_ATTR_RW(temp1_max, temp, 2);
+	data->temp[index] = LM75_TEMP_TO_REG(val);
+	return i2c_smbus_write_word_swapped(data->client,
+					    AD7418_REG_TEMP[index],
+					    data->temp[index]);
+}
 
-static SENSOR_DEVICE_ATTR_RO(in1_input, adc, 0);
-static SENSOR_DEVICE_ATTR_RO(in2_input, adc, 1);
-static SENSOR_DEVICE_ATTR_RO(in3_input, adc, 2);
-static SENSOR_DEVICE_ATTR_RO(in4_input, adc, 3);
+static umode_t ad7418_is_visible(const void *_data,
+				 enum hwmon_sensor_types type,
+				 u32 attr, int channel)
+{
+	const struct ad7418_data *data = _data;
+
+	switch (type) {
+	case hwmon_temp:
+		switch (attr) {
+		case hwmon_temp_input:
+			return 0444;
+		case hwmon_temp_max:
+		case hwmon_temp_max_hyst:
+			return 0644;
+		default:
+			return 0;
+		}
+	case hwmon_in:
+		if (attr == hwmon_in_input && channel &&
+		    channel <= data->adc_max)
+			return 0444;
+		return 0;
+	default:
+		return 0;
+	}
+}
 
-static struct attribute *ad7416_attrs[] = {
-	&sensor_dev_attr_temp1_max.dev_attr.attr,
-	&sensor_dev_attr_temp1_max_hyst.dev_attr.attr,
-	&sensor_dev_attr_temp1_input.dev_attr.attr,
+static const struct hwmon_channel_info * const ad7418_info[] = {
+	HWMON_CHANNEL_INFO(temp,
+			   HWMON_T_INPUT | HWMON_T_MAX | HWMON_T_MAX_HYST),
+	HWMON_CHANNEL_INFO(in,
+			   HWMON_I_INPUT,	/* dummy, skipped in is_visible */
+			   HWMON_I_INPUT,
+			   HWMON_I_INPUT,
+			   HWMON_I_INPUT,
+			   HWMON_I_INPUT),
 	NULL
 };
-ATTRIBUTE_GROUPS(ad7416);
-
-static struct attribute *ad7417_attrs[] = {
-	&sensor_dev_attr_temp1_max.dev_attr.attr,
-	&sensor_dev_attr_temp1_max_hyst.dev_attr.attr,
-	&sensor_dev_attr_temp1_input.dev_attr.attr,
-	&sensor_dev_attr_in1_input.dev_attr.attr,
-	&sensor_dev_attr_in2_input.dev_attr.attr,
-	&sensor_dev_attr_in3_input.dev_attr.attr,
-	&sensor_dev_attr_in4_input.dev_attr.attr,
-	NULL
+
+static const struct hwmon_ops ad7418_hwmon_ops = {
+	.is_visible = ad7418_is_visible,
+	.read = ad7418_read,
+	.write = ad7418_write,
 };
-ATTRIBUTE_GROUPS(ad7417);
 
-static struct attribute *ad7418_attrs[] = {
-	&sensor_dev_attr_temp1_max.dev_attr.attr,
-	&sensor_dev_attr_temp1_max_hyst.dev_attr.attr,
-	&sensor_dev_attr_temp1_input.dev_attr.attr,
-	&sensor_dev_attr_in1_input.dev_attr.attr,
-	NULL
+static const struct hwmon_chip_info ad7418_chip_info = {
+	.ops = &ad7418_hwmon_ops,
+	.info = ad7418_info,
 };
-ATTRIBUTE_GROUPS(ad7418);
 
 static void ad7418_init_client(struct i2c_client *client)
 {
@@ -236,7 +245,6 @@ static int ad7418_probe(struct i2c_client *client)
 	struct i2c_adapter *adapter = client->adapter;
 	struct ad7418_data *data;
 	struct device *hwmon_dev;
-	const struct attribute_group **attr_groups = NULL;
 
 	if (!i2c_check_functionality(adapter, I2C_FUNC_SMBUS_BYTE_DATA |
 					I2C_FUNC_SMBUS_WORD_DATA))
@@ -248,24 +256,20 @@ static int ad7418_probe(struct i2c_client *client)
 
 	i2c_set_clientdata(client, data);
 
-	mutex_init(&data->lock);
 	data->client = client;
 	data->type = (uintptr_t)i2c_get_match_data(client);
 
 	switch (data->type) {
 	case ad7416:
 		data->adc_max = 0;
-		attr_groups = ad7416_groups;
 		break;
 
 	case ad7417:
 		data->adc_max = 4;
-		attr_groups = ad7417_groups;
 		break;
 
 	case ad7418:
 		data->adc_max = 1;
-		attr_groups = ad7418_groups;
 		break;
 	}
 
@@ -274,9 +278,10 @@ static int ad7418_probe(struct i2c_client *client)
 	/* Initialize the AD7418 chip */
 	ad7418_init_client(client);
 
-	hwmon_dev = devm_hwmon_device_register_with_groups(dev,
-							   client->name,
-							   data, attr_groups);
+	hwmon_dev = devm_hwmon_device_register_with_info(dev, client->name,
+							 data,
+							 &ad7418_chip_info,
+							 NULL);
 	return PTR_ERR_OR_ZERO(hwmon_dev);
 }
 
-- 
2.53.0

