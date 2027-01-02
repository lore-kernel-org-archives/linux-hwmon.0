Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894268;
	b=mA+tY9b+StCAaE/QUZpvvDPSn2TV+NJow09VSpTuo4p0jkJ4HiQDa532ryVCbeJBmvPN
	 rAH8dQOiUTZrDQkVVWmn74wCNwppEovrMvq2arG9HvKVJiUvPh2VJjAEwnqt0300lOzgn
	 gfwgtkOrZmhNFqsAt4n5UtJEXlVThLBvSNKI9+07RTH2qw3w4N3UiBtk+u4nE6DLiPK06
	 S2if1g06Qqv7r/Mq0iXOqbGBA6cRXECp2+NpK9jejzhEj5o51o+f3vqIyZqC5VzEh9GOz
	 itzdoxKOD1Z+eAzSFoRHQLr4lJr1uv7hG4h9QJxQgmsm1lylwFeUN9n0RNljBjN31Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kGIh7VKUgy41G1xNpARsrtZdBRngqac5glCfH3li5WY=;
	b=AI8uZWGLPWjYBAAyg68DLDedRFte6FP1amzxcYtF0qJEIZ2hcwNfgXI0ePCkEjITaJ1t
	 9eJPXrUsJk8EuLKiTH3cfaQKpG8EqkkU8uCDG/aApbj1aVSXDQMPcmC12kfn5F/1h/uEN
	 hqs4/D4fQE7XQEdDL6EyBrF0EHp4eKbxWzt/+o2Is4UhwYVKZlLHFQEIK62eKFTivJoVR
	 HwbC6CcifnrnbS15/M1UH7JIpZOF1hxvNzVr0fQMwJrUZ6iJxbyjP7jp1JjKgku4r8+rh
	 MIFYbQXS3sr34YdeyfH3swBSvgKv1gqp6KxICOuIjJ6RxBfL654CR0if4awvlbGMPoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R7qOawvK;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 329EB606A31F
	for <linux-hwmon@vger.kernel.org>; Sat,  2 Jan 2027 12:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 329EB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R7qOawvK
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so19810735e9.0
        for <linux-hwmon@vger.kernel.org>; Sat, 02 Jan 2027 04:51:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798894266; x=1799499066; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kGIh7VKUgy41G1xNpARsrtZdBRngqac5glCfH3li5WY=;
        b=R7qOawvKIqIFX+4P7cN7j8ijMVpL8hlBD8w0lZaqD2eA4PXYALVhiVU+25N28Si8ds
         rXO6IRiyRvG9aYgrZ0kBxezX6eQ1W81MFOqR+ToRbxjjC/s0ODnQatCO12TS/6mz0TZd
         drKQSMGt5d48fJiBYPop9ZINQTsQ9LNL6vSkO7tyMQhhLDVpbjfbo4UUHaydK0p1myke
         khawvpf2BkQKYpVye6ToNuBS02qm30UDYumyDs3nfPuDp0bYHJg85P/jujm3ndcWJac1
         5CGwPCOw4zVnMpbDLyWV3aV3Z6zJIAwpZis5Xjpz57wWeEfJkr3IkmHBLJomn/S7cM0g
         VLEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798894266; x=1799499066;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kGIh7VKUgy41G1xNpARsrtZdBRngqac5glCfH3li5WY=;
        b=OX7ZJegknzmhPC1gESIwcEFgernO0zzIcJzL8u8D3KHm2xzimOYGNdaFFqar0/4Xos
         vKxsBnTqjQZo7TLMpwJpKX3RAW546xTmO0FUD3dTS3v3V9nR+YbGvOjplNEeFPgB3TlM
         t85UyNHDMXRHqjlK8kqZTiNbLioLx2zkx6w8sNvo5eyia2ZqZpjuNpjO6zbO0mr/3ac9
         QQLYrUAe3xvqXtg7Iyr+gnRuTxbkLE0h0LJiXl0ZYGUCzVMynzuCwY6xXfIF9iJg31Hv
         meha97Zh9oOYMAHE7lTJdWZrGXQ+LLRGFvWMXG2kHprlD2t+PFb/gwgoPy2UVz3JU/sH
         DqWA==
X-Forwarded-Encrypted: i=1; AL+hErH26ArOU9pmy4GtfZLJY4sQgospZ5LnAZSUnUvSezHzOWLa2EW51VCZpqHbpaURv2il80MxFyWKh68OrQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEVpx1VzwiL0czcwg0Ww0T1DUZL1RJZdY2VfvDlbWcj1TrFCj3h
	If5BgTRES8ClKaIuqLmvoWfD5IpbGsYZjOTIEeZ0ZroSq5eC+i5c+bLW
X-Gm-Gg: AZFdTZeq0luvvWCgTlfijqJ1OOj3a1RDul0VBpkr6MQf4P7COqJoxmGapEphdfkwUXE
	+Q35uEBI5wKjGhaGr1ACjyRyhs9GBWRFQQQR0l9k/S++IAOKxkuqZ+f+Ra4Ow7i/kQQFN2axKw2
	iP5HcFL7pNZlmO8szlZ5s/UUYihEM/CikItABPpVnLcXba5Ph6X+ulNI/OwHPm59Z+FGCkDAHdI
	lIRL7Di+Bu7zxJcsYGC9kupQNf2xkk4r4R0WkqKmWXCciyMMggCILIbg3F2BAryyxwVR1ODQ4KV
	scqpxxTQaNoRQypCHRnKA482ZdJx0hUxts0+GSqm/GU/Pz5IKXCnC1aYaZujB/qcw2NAjAK8x11
	F8w650HTpKPJQsiJD6y3RGL7uLIJlFXAnRdXc4JO/YZjKC7Xddx0+89eF8AMkuCx6XEkhuoRvhY
	i/SMVTyBnwTWlyA1xeL1nekzGVEBJysnb0ZNqWk7cbBcv/qgRi0WYiiNbPNRIQgmbJfOAZ8IWhJ
	vEhzXD4aq3wgMfUKyZ8M9zbLw+TV1iTffMXC3qS7sV9lDWw3OKqkT8HKgFyzwKkAKl3unhs00eG
	DzipltgBzPkNfhgyEdSbmRi2a0rtrWo8OirravIQPFTbGxbBimmI2htC6ZdmLYoj3cPEYhSFSE+
	AH1rtflwLFS1mvKaem/6vvUoqO+CPV+Q=
X-Received: by 2002:a05:600d:82f1:b0:4bf:3937:a9e with SMTP id 5b1f17b1804b1-4bf39370c50mr253755625e9.3.1798894266449;
        Sat, 02 Jan 2027 04:51:06 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm1096087385e9.4.2027.01.02.04.51.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:51:06 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Darren Horrocks <killallthehumans@gmail.com>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH v2 1/9] hwmon: (ad7418) Convert to hwmon_device_register_with_info()
Date: Sat,  2 Jan 2027 12:50:56 +0000
Message-ID: <20270102125104.2102959-2-killallthehumans@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102125104.2102959-1-killallthehumans@gmail.com>
References: <20270102125104.2102959-1-killallthehumans@gmail.com>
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
of being ignored, and no longer changes the cached value.

Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---

Notes:
    Changes in v2:
    - Update the cached limit only after the write succeeded.
    
    Not tested on real hardware, I don't have an AD7416, AD7417 or AD7418.
    
    Tested in QEMU with i2c-stub:
    
    - module-test.sh ad7418 passes before and after this patch. I ported its
      existing script to the common.sh helpers and extended it:
      https://github.com/groeck/module-tests/pull/4
    
    - I also dumped every attribute before and after the patch and wrote a
      set of values to each writable one. The results are identical.
    
    - I made the I2C writes fail in a test build. The write returns the
      error and the value read back does not change.

 drivers/hwmon/ad7418.c | 250 +++++++++++++++++++++--------------------
 1 file changed, 130 insertions(+), 120 deletions(-)

diff --git a/drivers/hwmon/ad7418.c b/drivers/hwmon/ad7418.c
index b27e311c9d..97d352af87 100644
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
@@ -52,166 +49,183 @@ struct ad7418_data {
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
+	int index, ret;
+	s16 regval;
+
+	if (type != hwmon_temp)
+		return -EOPNOTSUPP;
+
+	index = ad7418_temp_index(attr);
+	if (index < 0)
+		return index;
 
+	regval = LM75_TEMP_TO_REG(val);
+	ret = i2c_smbus_write_word_swapped(data->client, AD7418_REG_TEMP[index],
+					   regval);
 	if (ret < 0)
 		return ret;
 
-	mutex_lock(&data->lock);
-	data->temp[attr->index] = LM75_TEMP_TO_REG(temp);
-	i2c_smbus_write_word_swapped(client,
-				     AD7418_REG_TEMP[attr->index],
-				     data->temp[attr->index]);
-	mutex_unlock(&data->lock);
-	return count;
+	data->temp[index] = regval;
+	return 0;
 }
 
-static SENSOR_DEVICE_ATTR_RO(temp1_input, temp, 0);
-static SENSOR_DEVICE_ATTR_RW(temp1_max_hyst, temp, 1);
-static SENSOR_DEVICE_ATTR_RW(temp1_max, temp, 2);
-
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
@@ -236,7 +250,6 @@ static int ad7418_probe(struct i2c_client *client)
 	struct i2c_adapter *adapter = client->adapter;
 	struct ad7418_data *data;
 	struct device *hwmon_dev;
-	const struct attribute_group **attr_groups = NULL;
 
 	if (!i2c_check_functionality(adapter, I2C_FUNC_SMBUS_BYTE_DATA |
 					I2C_FUNC_SMBUS_WORD_DATA))
@@ -248,24 +261,20 @@ static int ad7418_probe(struct i2c_client *client)
 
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
 
@@ -274,9 +283,10 @@ static int ad7418_probe(struct i2c_client *client)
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

