Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894270;
	b=OuK1PZ5SROl6Bn0Qsx2/pMTLaBfXUpcl5BYi002FqTLpGgItUzwNYzJzH8Lb2HDOJ1/9
	 R14+f1dzSMdsJIgL7PSf4MvdRVpxC8LBFNQhuPtL5x3bVqy04eoheh5edIMBKDS3Arn6c
	 CO2MUsgpvQHANkRjK08NpRhq2Yz1GNs6QHrV6J7QR233nIoS0Qy9XZXPO7jWe5gKLmQ2C
	 qeKhSWV3rn/9ihXjpvPlbxcJrKcUYyp5OmH+zw1ni0XB9ljxz9wzdbrinxPmIdNFPxx81
	 1SFVp6vCu9u21AtJWlZ8Z1K/k93qvz7XXGOEqJXZga+wQP7Jv+1yZ8N4k1o6959qKHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N1k/IFuzA0eLIDkuE4ujXMbAXuUdgya2aRwPhUxqiFY=;
	b=THi5aD3jfvStvXb/N+VAzcoI/m11RXnk15h5BaMlW0I7JPbZlRowIvHHB/Rowejpl6ss
	 h20C+PCzHFAiicpz8pZsz6ahPO/mwX8qwPxoERR1GqUapqb39MKO2ApG59OpdwMyAlJfH
	 iOX2k1h2BjcvzaAnYqqpo6IV14xt7p3qJ56+vAB1T9AWw0+3EA45ZKHKyy+791fjKSmzC
	 4PMeJdCJqUCZYL4skCoD1cNOCfhVRrxi49dysYAzbY4iNdcpf3q7SjnkDwH9VgDDvbo3P
	 7Ra+zyexkcOHGWHSuvZDwrmFckOY0re4BcMT5mA7C57nid0rW5xuFIvfsPUqvAu1KjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bfe46Ch0;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D95F5606A687
	for <linux-hwmon@vger.kernel.org>; Sat,  2 Jan 2027 12:51:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D95F5606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bfe46Ch0
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bf555918ecso190395e9.3
        for <linux-hwmon@vger.kernel.org>; Sat, 02 Jan 2027 04:51:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798894268; x=1799499068; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N1k/IFuzA0eLIDkuE4ujXMbAXuUdgya2aRwPhUxqiFY=;
        b=Bfe46Ch0oswquBs8kVmWpAIWbbu6n4mMmRYKa2QuQ+azK4YABu+whM27lXJVxpo1IG
         2W3zhMsr0CFnDVtRHuJh554ZbXD4PKnXkGnU4mNYZCoH28u/ucjVk1/8PtVhHPiTV2hh
         wDYK2+Y/2xCGvZfgI4l9A1anWcaClkhx3PBzg+gmHSSZ8yU3M9jGPIp3N2h+T46hFWoA
         Y+5eOwvnxZMFj0ok41Q5nd1qfgDJXYim+LuLwGNsgFvsFmVXjRoeOdmDcQA6NLVhSINM
         HxZ2xlSGYPXE5qWhyx9CDnbkRp+DRKntN5YTZGwzn1A4V7eLNkXYKnJnNFA68KglRctm
         7gjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798894268; x=1799499068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N1k/IFuzA0eLIDkuE4ujXMbAXuUdgya2aRwPhUxqiFY=;
        b=lU2P66zS1CkeB1qVB3xfGFWEWNHMIQ62FfTDTSzakfNMw79j2nwtqrHkLAj7oveJ7s
         u7FWLymPpFPRsEiHXroeMp7ljo6+QSpoJf3+NOgc0N19g/VUxzEhyvomk6zvtnyNKZvQ
         /1pUt8I31d4zcX91vnYeJ+OVxKZRHekQt+oPDAMilsm6ImsOHkB6hLDA7EJW/HMkPDsn
         B6jINqlPl0PeXTOtJYuzfVUq9Wz60Sp8EN+b/aYuXL29mQDa6YUY6iNXe07+28/W5v9i
         MQg1ivIl0QpzhjvtnacZoLmio3DAYO5EXOFgVZQZD+KqY5ZGhovNljE47R9BfYdzLBC4
         vIFA==
X-Forwarded-Encrypted: i=1; AL+hErHGdcc+qsXt/wzV5R5oklAX0roAWKpfTuynAvTfoBNJOgmzr7FOsyH8soTOOsjG34OxfIZXIz2rCTMNQg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGd7gYV2Bbi2s/hMdEnkoesSZK6XAyeyrz8Qy6PrelP0iZKS1gy
	9d5xHBZS8c+TPUHg4YmAJy1YasLJ9R9YSvEZt/u6doLFqHtHgca8duFO
X-Gm-Gg: AZFdTZdsSGgKDEkVJHtw1AotBCWjPBl28gHAMyHzj0sb/whwhZ7HbsU60nxh4QmI/Hr
	V/k33OgJva0ykj4aa4kGD7dmwOWSLPHT4sHEsKU+lU/+OjO9Z1+guNb6/bjzF1nR/vb6rAHcQXd
	WnMnGRTX7x5hjY/wLAC92cql95RlY/7hVK7SHdmMfPhJZLsKWsKVYg2eqzKVKZTdnZK/a/ijTUL
	uCOlAqGhUMM1tOYjIG5ihgUnPAbITb9TBkrxITW4wZIuEq/ZhTM0dab713rAoJmzwYKphFDdcRj
	FZ3Z8SioaCVceswgMpMwV0Uuo/7LzWBNeZFAPmjtdcv8JlDQworBcd37JDAnZ2kbE21+/cp48hh
	k4qKmxM3KPbdC7dAu57K0aWz+e6lJy4UMaSOlz508I6CNjMDNDnxkXa5TKvv1AI0LT+EX6chiWj
	LaZ/Y017l94kS4ucs3l6D+sOr19d6OpEBIk9E3M2kzvD2jT7S8PgdbnfbLlLz12KOPzVtoUL23f
	AWbNYxNounH7z/HP6xI+FD7TWlWuNRjyiEN9mCVcydScqFnxcAda+oGzpxzTsyQQr6ZWj3gRcIx
	XbjTcgIghExTlOiUkJ0NOyhGVXHp2cSjG/AeU4q09PbfXxs1wfSU2agOwobtvPXZb0Ro79gneqZ
	K0l0teeXWEG5lGkURGPIMZZlU5jieNOY=
X-Received: by 2002:a05:600c:6287:b0:4bc:c059:a342 with SMTP id 5b1f17b1804b1-4bdcf891a69mr516271415e9.9.1798894268218;
        Sat, 02 Jan 2027 04:51:08 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm1096087385e9.4.2027.01.02.04.51.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:51:07 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Darren Horrocks <killallthehumans@gmail.com>,
	Corentin Labbe <clabbe.montjoie@gmail.com>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH v2 4/9] hwmon: (adm1029) Convert to hwmon_device_register_with_info()
Date: Sat,  2 Jan 2027 12:50:59 +0000
Message-ID: <20270102125104.2102959-5-killallthehumans@gmail.com>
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

Register the temperature and fan attributes through the
hwmon_device_register_with_info() API instead of the driver's own sysfs
attributes.

The hwmon core serializes the read and write callbacks, which covers
what the driver's own mutex protected, so drop the mutex.

The attribute names, permissions and values do not change. A failed
write of fan1_div or fan2_div now returns the I2C error instead of being
ignored, and no longer changes the cached value.

Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---

Notes:
    Changes in v2:
    - Update the cached divider only after the write succeeded.
    
    Not tested on real hardware, I don't have an ADM1029.
    
    Tested in QEMU with i2c-stub:
    
    - module-test.sh adm1029 passes before and after this patch. I ported
      its existing script to the common.sh helpers and extended it:
      https://github.com/groeck/module-tests/pull/4
    
    - I also dumped every attribute before and after the patch and wrote a
      set of values to each writable one. The results are identical.
    
    - I made the I2C writes fail in a test build. The write returns the
      error and the value read back does not change.

 drivers/hwmon/adm1029.c | 261 ++++++++++++++++++++--------------------
 1 file changed, 128 insertions(+), 133 deletions(-)

diff --git a/drivers/hwmon/adm1029.c b/drivers/hwmon/adm1029.c
index cf4ec1dc9d..3d6883aab8 100644
--- a/drivers/hwmon/adm1029.c
+++ b/drivers/hwmon/adm1029.c
@@ -17,10 +17,8 @@
 #include <linux/slab.h>
 #include <linux/jiffies.h>
 #include <linux/i2c.h>
-#include <linux/hwmon-sysfs.h>
 #include <linux/hwmon.h>
 #include <linux/err.h>
-#include <linux/mutex.h>
 
 /*
  * Addresses to scan
@@ -98,7 +96,6 @@ static const u8 ADM1029_REG_FAN_DIV[] = {
 
 struct adm1029_data {
 	struct i2c_client *client;
-	struct mutex update_lock; /* protect register access */
 	bool valid;		/* false until following fields are valid */
 	u64 last_updated;	/* in jiffies */
 
@@ -111,113 +108,104 @@ struct adm1029_data {
 /*
  * function that update the status of the chips (temperature for example)
  */
-static struct adm1029_data *adm1029_update_device(struct device *dev)
+static void adm1029_update_device(struct adm1029_data *data)
 {
-	struct adm1029_data *data = dev_get_drvdata(dev);
 	struct i2c_client *client = data->client;
+	int nr;
 
-	mutex_lock(&data->update_lock);
 	/*
 	 * Use the "cache" Luke, don't recheck values
 	 * if there are already checked not a long time later
 	 */
-	if (time_after64(get_jiffies_64(), data->last_updated + HZ * 2) ||
-	    !data->valid) {
-		int nr;
-
-		dev_dbg(&client->dev, "Updating adm1029 data\n");
+	if (data->valid &&
+	    !time_after64(get_jiffies_64(), data->last_updated + HZ * 2))
+		return;
 
-		for (nr = 0; nr < ARRAY_SIZE(ADM1029_REG_TEMP); nr++) {
-			data->temp[nr] =
-			    i2c_smbus_read_byte_data(client,
-						     ADM1029_REG_TEMP[nr]);
-		}
-		for (nr = 0; nr < ARRAY_SIZE(ADM1029_REG_FAN); nr++) {
-			data->fan[nr] =
-			    i2c_smbus_read_byte_data(client,
-						     ADM1029_REG_FAN[nr]);
-		}
-		for (nr = 0; nr < ARRAY_SIZE(ADM1029_REG_FAN_DIV); nr++) {
-			data->fan_div[nr] =
-			    i2c_smbus_read_byte_data(client,
-						     ADM1029_REG_FAN_DIV[nr]);
-		}
+	dev_dbg(&client->dev, "Updating adm1029 data\n");
 
-		data->last_updated = get_jiffies_64();
-		data->valid = true;
+	for (nr = 0; nr < ARRAY_SIZE(ADM1029_REG_TEMP); nr++) {
+		data->temp[nr] =
+		    i2c_smbus_read_byte_data(client, ADM1029_REG_TEMP[nr]);
+	}
+	for (nr = 0; nr < ARRAY_SIZE(ADM1029_REG_FAN); nr++) {
+		data->fan[nr] =
+		    i2c_smbus_read_byte_data(client, ADM1029_REG_FAN[nr]);
+	}
+	for (nr = 0; nr < ARRAY_SIZE(ADM1029_REG_FAN_DIV); nr++) {
+		data->fan_div[nr] =
+		    i2c_smbus_read_byte_data(client, ADM1029_REG_FAN_DIV[nr]);
 	}
 
-	mutex_unlock(&data->update_lock);
-
-	return data;
+	data->last_updated = get_jiffies_64();
+	data->valid = true;
 }
 
-/*
- * Sysfs stuff
- */
-
-static ssize_t
-temp_show(struct device *dev, struct device_attribute *devattr, char *buf)
+static u16 adm1029_fan_from_reg(u8 reg, u8 div)
 {
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(devattr);
-	struct adm1029_data *data = adm1029_update_device(dev);
+	if (reg == 0 || (div & 0xC0) == 0 || reg == 255)
+		return 0;
 
-	return sprintf(buf, "%d\n", TEMP_FROM_REG(data->temp[attr->index]));
+	return 1880 * 120 / DIV_FROM_REG(div) / reg;
 }
 
-static ssize_t
-fan_show(struct device *dev, struct device_attribute *devattr, char *buf)
+static int adm1029_read(struct device *dev, enum hwmon_sensor_types type,
+			u32 attr, int channel, long *val)
 {
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(devattr);
-	struct adm1029_data *data = adm1029_update_device(dev);
-	/* fan1_min and fan2_min (index 2, 3) use the divisor of fan1 and fan2 */
-	int div = attr->index % ARRAY_SIZE(data->fan_div);
-	u16 val;
-
-	mutex_lock(&data->update_lock);
-	if (data->fan[attr->index] == 0 ||
-	    (data->fan_div[div] & 0xC0) == 0 ||
-	    data->fan[attr->index] == 255) {
-		mutex_unlock(&data->update_lock);
-		return sprintf(buf, "0\n");
+	struct adm1029_data *data = dev_get_drvdata(dev);
+	u8 div;
+
+	adm1029_update_device(data);
+
+	switch (type) {
+	case hwmon_temp:
+		/* data->temp[] has the inputs, then the maxima, then the minima */
+		switch (attr) {
+		case hwmon_temp_input:
+			*val = TEMP_FROM_REG(data->temp[channel]);
+			return 0;
+		case hwmon_temp_max:
+			*val = TEMP_FROM_REG(data->temp[channel + 3]);
+			return 0;
+		case hwmon_temp_min:
+			*val = TEMP_FROM_REG(data->temp[channel + 6]);
+			return 0;
+		default:
+			return -EOPNOTSUPP;
+		}
+	case hwmon_fan:
+		div = data->fan_div[channel];
+		/* data->fan[] has the inputs, then the minima */
+		switch (attr) {
+		case hwmon_fan_input:
+			*val = adm1029_fan_from_reg(data->fan[channel], div);
+			return 0;
+		case hwmon_fan_min:
+			*val = adm1029_fan_from_reg(data->fan[channel + 2], div);
+			return 0;
+		case hwmon_fan_div:
+			*val = (div & 0xC0) ? DIV_FROM_REG(div) : 0;
+			return 0;
+		default:
+			return -EOPNOTSUPP;
+		}
+	default:
+		return -EOPNOTSUPP;
 	}
-
-	val = 1880 * 120 / DIV_FROM_REG(data->fan_div[div])
-	    / data->fan[attr->index];
-	mutex_unlock(&data->update_lock);
-	return sprintf(buf, "%d\n", val);
-}
-
-static ssize_t
-fan_div_show(struct device *dev, struct device_attribute *devattr, char *buf)
-{
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(devattr);
-	struct adm1029_data *data = adm1029_update_device(dev);
-
-	if ((data->fan_div[attr->index] & 0xC0) == 0)
-		return sprintf(buf, "0\n");
-	return sprintf(buf, "%d\n", DIV_FROM_REG(data->fan_div[attr->index]));
 }
 
-static ssize_t fan_div_store(struct device *dev,
-			     struct device_attribute *devattr,
-			     const char *buf, size_t count)
+static int adm1029_write(struct device *dev, enum hwmon_sensor_types type,
+			 u32 attr, int channel, long val)
 {
 	struct adm1029_data *data = dev_get_drvdata(dev);
 	struct i2c_client *client = data->client;
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(devattr);
+	int ret;
 	u8 reg;
-	long val;
-	int ret = kstrtol(buf, 10, &val);
 
-	if (ret < 0)
-		return ret;
-
-	mutex_lock(&data->update_lock);
+	if (type != hwmon_fan || attr != hwmon_fan_div)
+		return -EOPNOTSUPP;
 
 	/*Read actual config */
-	reg = i2c_smbus_read_byte_data(client,
-				       ADM1029_REG_FAN_DIV[attr->index]);
+	reg = i2c_smbus_read_byte_data(client, ADM1029_REG_FAN_DIV[channel]);
 
 	switch (val) {
 	case 1:
@@ -230,7 +218,6 @@ static ssize_t fan_div_store(struct device *dev,
 		val = 3;
 		break;
 	default:
-		mutex_unlock(&data->update_lock);
 		dev_err(&client->dev,
 			"fan_div value %ld not supported. Choose one of 1, 2 or 4!\n",
 			val);
@@ -239,59 +226,67 @@ static ssize_t fan_div_store(struct device *dev,
 	/* Update the value */
 	reg = (reg & 0x3F) | (val << 6);
 
-	/* Update the cache */
-	data->fan_div[attr->index] = reg;
-
 	/* Write value */
-	i2c_smbus_write_byte_data(client,
-				  ADM1029_REG_FAN_DIV[attr->index], reg);
-	mutex_unlock(&data->update_lock);
+	ret = i2c_smbus_write_byte_data(client, ADM1029_REG_FAN_DIV[channel],
+					reg);
+	if (ret < 0)
+		return ret;
+
+	/* Update the cache */
+	data->fan_div[channel] = reg;
+	return 0;
+}
 
-	return count;
+static umode_t adm1029_is_visible(const void *data,
+				  enum hwmon_sensor_types type,
+				  u32 attr, int channel)
+{
+	switch (type) {
+	case hwmon_temp:
+		switch (attr) {
+		case hwmon_temp_input:
+		case hwmon_temp_min:
+		case hwmon_temp_max:
+			return 0444;
+		default:
+			return 0;
+		}
+	case hwmon_fan:
+		switch (attr) {
+		case hwmon_fan_input:
+		case hwmon_fan_min:
+			return 0444;
+		case hwmon_fan_div:
+			return 0644;
+		default:
+			return 0;
+		}
+	default:
+		return 0;
+	}
 }
 
-/* Access rights on sysfs. */
-static SENSOR_DEVICE_ATTR_RO(temp1_input, temp, 0);
-static SENSOR_DEVICE_ATTR_RO(temp2_input, temp, 1);
-static SENSOR_DEVICE_ATTR_RO(temp3_input, temp, 2);
-
-static SENSOR_DEVICE_ATTR_RO(temp1_max, temp, 3);
-static SENSOR_DEVICE_ATTR_RO(temp2_max, temp, 4);
-static SENSOR_DEVICE_ATTR_RO(temp3_max, temp, 5);
-
-static SENSOR_DEVICE_ATTR_RO(temp1_min, temp, 6);
-static SENSOR_DEVICE_ATTR_RO(temp2_min, temp, 7);
-static SENSOR_DEVICE_ATTR_RO(temp3_min, temp, 8);
-
-static SENSOR_DEVICE_ATTR_RO(fan1_input, fan, 0);
-static SENSOR_DEVICE_ATTR_RO(fan2_input, fan, 1);
-
-static SENSOR_DEVICE_ATTR_RO(fan1_min, fan, 2);
-static SENSOR_DEVICE_ATTR_RO(fan2_min, fan, 3);
-
-static SENSOR_DEVICE_ATTR_RW(fan1_div, fan_div, 0);
-static SENSOR_DEVICE_ATTR_RW(fan2_div, fan_div, 1);
-
-static struct attribute *adm1029_attrs[] = {
-	&sensor_dev_attr_temp1_input.dev_attr.attr,
-	&sensor_dev_attr_temp1_min.dev_attr.attr,
-	&sensor_dev_attr_temp1_max.dev_attr.attr,
-	&sensor_dev_attr_temp2_input.dev_attr.attr,
-	&sensor_dev_attr_temp2_min.dev_attr.attr,
-	&sensor_dev_attr_temp2_max.dev_attr.attr,
-	&sensor_dev_attr_temp3_input.dev_attr.attr,
-	&sensor_dev_attr_temp3_min.dev_attr.attr,
-	&sensor_dev_attr_temp3_max.dev_attr.attr,
-	&sensor_dev_attr_fan1_input.dev_attr.attr,
-	&sensor_dev_attr_fan2_input.dev_attr.attr,
-	&sensor_dev_attr_fan1_min.dev_attr.attr,
-	&sensor_dev_attr_fan2_min.dev_attr.attr,
-	&sensor_dev_attr_fan1_div.dev_attr.attr,
-	&sensor_dev_attr_fan2_div.dev_attr.attr,
+static const struct hwmon_channel_info * const adm1029_info[] = {
+	HWMON_CHANNEL_INFO(temp,
+			   HWMON_T_INPUT | HWMON_T_MIN | HWMON_T_MAX,
+			   HWMON_T_INPUT | HWMON_T_MIN | HWMON_T_MAX,
+			   HWMON_T_INPUT | HWMON_T_MIN | HWMON_T_MAX),
+	HWMON_CHANNEL_INFO(fan,
+			   HWMON_F_INPUT | HWMON_F_MIN | HWMON_F_DIV,
+			   HWMON_F_INPUT | HWMON_F_MIN | HWMON_F_DIV),
 	NULL
 };
 
-ATTRIBUTE_GROUPS(adm1029);
+static const struct hwmon_ops adm1029_hwmon_ops = {
+	.is_visible = adm1029_is_visible,
+	.read = adm1029_read,
+	.write = adm1029_write,
+};
+
+static const struct hwmon_chip_info adm1029_chip_info = {
+	.ops = &adm1029_hwmon_ops,
+	.info = adm1029_info,
+};
 
 /*
  * Real code
@@ -369,7 +364,6 @@ static int adm1029_probe(struct i2c_client *client)
 		return -ENOMEM;
 
 	data->client = client;
-	mutex_init(&data->update_lock);
 
 	/*
 	 * Initialize the ADM1029 chip
@@ -378,9 +372,10 @@ static int adm1029_probe(struct i2c_client *client)
 	if (adm1029_init_client(client) == 0)
 		return -ENODEV;
 
-	hwmon_dev = devm_hwmon_device_register_with_groups(dev, client->name,
-							   data,
-							   adm1029_groups);
+	hwmon_dev = devm_hwmon_device_register_with_info(dev, client->name,
+							 data,
+							 &adm1029_chip_info,
+							 NULL);
 	return PTR_ERR_OR_ZERO(hwmon_dev);
 }
 
-- 
2.53.0

