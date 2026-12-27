Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798408962;
	b=ZY1/ybG8X6IkTrT+d7UjnSB8n4DB8dSyHt9GTFJmllgBVlASfxeOaKXf1f3Ig68IatED
	 dgo98ofQRMCMT78bMKDuyQLXNl1RLoZyIlacuSeU93GSEHf0jD0WylrJuAM1Qg8XEHXrf
	 mUnR1NLv3F1VmAViXvv1jsw/NyaQ0DVNmvZ9SIBfQTI2kY0YQA2b6zIGi0SEbwfpmP8V1
	 ReHyVwjqiqyZUcSdAE5RLxVIxDmAREHOvBUbp84LI7klksLC8mdcjQR6XhdBEiunT+Rto
	 5xkErjy0ptSOhlt/ciL43T1UimCT1NPQ2t3gcmNoyKsheYH5DbAqpiAt384R97e458A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798408962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bk2dpNMBqHAhxQ3szwe1THTp+WGFrJGHsiPe2XFmiAw=;
	b=tFA1u2RI9Zg35oJR/saXoZ4ebQzbdXGsbxK1v5dq6HqYrWMcyrXDsMGYEkpNips393RK
	 YsvLlrOxTVySU/L7UBs1IfQGDzYty3L0IkGBYCbH4mPJOD7J6LvltJ1N8UoUecV7I4CIk
	 ErUW+Y3jNyxYq7yUXPsrkM3+DA25szUmiUs7dAXeoPTTF8HoFHTWJ8YpcbmlGB0SJ2pwT
	 MUedJbMUFKKZTOzGAvWXe4eKbGHpvfq1rA1lOWuC+UeLAyCihkE6gnMxhyMuZIcLEENf1
	 eG5Zq4zibLu9l1nIWe1Xjvz15ssTXCe4yHBlWSMtzQbpOdE1OWp1t3nA/F39wriq77Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lPMwLhmC;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733E3606A31F
	for <linux-hwmon@vger.kernel.org>; Sun, 27 Dec 2026 22:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 733E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lPMwLhmC
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f1579078b9so1643873f8f.1
        for <linux-hwmon@vger.kernel.org>; Sun, 27 Dec 2026 14:02:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798408961; x=1799013761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bk2dpNMBqHAhxQ3szwe1THTp+WGFrJGHsiPe2XFmiAw=;
        b=lPMwLhmCNWcssOtuC13oEJBYcDAsqZ8lglFScS/xFTc8kmwdmGB+Hdr5t1k1BmidpN
         KPEQ9DeDQhOsrU3wuFb4cWYFKJpdnPBcILpYygvQCdhmv681pdjZwqy+yZFRmIhAIvRT
         L8wYeXU40Mcx7+7uwkNxc6ldljrHlfBuHMt1HOj5FiSuaOd4LcdgNPOdEEmu47vEe3hB
         nm9LapwE+oTtF2BaahgHsbyD+x09n2hz5zXa2z60a86BBknPDjMDURY1NLoMPmtOYQ9F
         orkgmAQIf+TwXOu3sRghFkUwt0xcruiL6wxoYhU8/Hlz9BlLkexQm5Lw635ktffemRl0
         UN9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798408961; x=1799013761;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bk2dpNMBqHAhxQ3szwe1THTp+WGFrJGHsiPe2XFmiAw=;
        b=hMuvfLm5ReRD4qIDsqbtQnWkXyJu24iNE9C3UQQpL/2fMNYbjCdJEdRyyylGiHpjV9
         TY4yCDM4MPrBGMbOmSVQVUhM4TQxJ6iiDnkd8gTHMuHTlG+s/ZjEUlJd0v78loFmVJbI
         444hPJaHI54vcc043qY5ZP2WXZQJH2BnNM5m9VL2sTD+KDjJvh4aSBVqJ/fCR7L0chPG
         lhrTtsykn9a0A6SHctySNSnDEh2Q1MyyLcTa0Y1jAaA9hI9JjLXUKG74DnqUG3F9VWL2
         HuKLVduZSzcN7R6647qHB8zN6dBLnE8z0ApUG6jqVrVUX/d2SauzZd3z8GyBPDKbuLDL
         x3Lw==
X-Forwarded-Encrypted: i=1; AL+hErEq7gJ87lN06vOraqFhT6aNJv2c9wW4VShiBTRo5KzSWfaf8As84Ob+aCj1ktf3PFTVRKvQS451RxaLiQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHoQOKW5c8B01eduHufeswCCkAIuEDRopT5iiterLo+IcHtyR4w
	t8bxouClXJ9L8g9CGLD3/MRv1lS+N50Y33+y44N79IbUV84f2TB3KtON
X-Gm-Gg: AZFdTZdztivyDM9GV6ENEP/+Ci1ODeZ/6z/K2TD0j5i7QyRqvXlmQGr2Wm1WTdyL5yV
	qeWhU80MWqrYK2yEIfuxEVW+AMo9vEq9cEHhpNfyIXxvMJoORcxtAkroh5ifHh7yrv2TPL2OH44
	LEj2dVje2swlQtnHoAGTknBcP2ycINptRAZOTQ2w9oKdgltOnrivhG31uOJgpZ3bp06nIuNxksV
	/XM7yOlmERsfJEiGiou5jagRjFYB8iG0mSr9kkzlPB07cC6dCI7CVPiezEQCJgPoQ84b45Y5NIq
	A4GtbmnRg6VMpo9jWQwFfLUJCYLzO3TCJVM015lwCfutb1gRF/qCt1KzdSaGOfV4V0VZJe2s2EY
	AQsLGi1mpdb3A9AcYQA99VGcTqROd+rWPF2uovqrni5Fm07zegRyGgAzfmZeLFdFJpEM1KVJX1f
	TdxDKnM4afkVQUPaKpFV/cjmpgeEdmu4TxVYogxTbtGxdKuPb+sEO1FMNQ8zZaP37NdVTf2eAPo
	40F73Ozf3vTcSYlr/290lOKla97NoSVOv22f5LEJqKxjJlM6nEUH5IY/kVKwqxg04EJqD3lXcSD
	4I2BLznHiYeBqkPZvDp1jblF98BNXSAQxfrn8tWu2W7aY/OrIoNvAqQe311rBmYaCjaPSKFpNh6
	8YNBJ2FRX+jgnKCRn8EipKryeSFARZk8=
X-Received: by 2002:a05:600d:6002:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bdcf8c0407mr273869505e9.34.1798408960674;
        Sun, 27 Dec 2026 14:02:40 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm249213425e9.9.2026.12.27.14.02.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:02:40 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Darren Horrocks <killallthehumans@gmail.com>,
	Corentin Labbe <clabbe.montjoie@gmail.com>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH 4/9] hwmon: (adm1029) Convert to hwmon_device_register_with_info()
Date: Sun, 27 Dec 2026 22:02:31 +0000
Message-ID: <20261227220236.12980-5-killallthehumans@gmail.com>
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

Register the temperature and fan attributes through the
hwmon_device_register_with_info() API instead of the driver's own sysfs
attributes.

The hwmon core serializes the read and write callbacks, which covers
what the driver's own mutex protected, so drop the mutex.

The attribute names, permissions and values do not change. A failed
write of fan1_div or fan2_div now returns the I2C error instead of being
ignored.

Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---

Notes:
    Not tested on real hardware, I don't have an ADM1029.
    
    Tested in QEMU with i2c-stub:
    
    - module-test.sh adm1029 passes before and after this patch. I ported
      its existing script to the common.sh helpers and extended it:
      https://github.com/groeck/module-tests/pull/4
    
    - I also dumped every attribute before and after the patch and wrote a
      set of values to each writable one. The results are identical.

 drivers/hwmon/adm1029.c | 253 +++++++++++++++++++---------------------
 1 file changed, 122 insertions(+), 131 deletions(-)

diff --git a/drivers/hwmon/adm1029.c b/drivers/hwmon/adm1029.c
index cf4ec1dc9d..f5975af926 100644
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
 
@@ -111,113 +108,103 @@ struct adm1029_data {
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
 	u8 reg;
-	long val;
-	int ret = kstrtol(buf, 10, &val);
-
-	if (ret < 0)
-		return ret;
 
-	mutex_lock(&data->update_lock);
+	if (type != hwmon_fan || attr != hwmon_fan_div)
+		return -EOPNOTSUPP;
 
 	/*Read actual config */
-	reg = i2c_smbus_read_byte_data(client,
-				       ADM1029_REG_FAN_DIV[attr->index]);
+	reg = i2c_smbus_read_byte_data(client, ADM1029_REG_FAN_DIV[channel]);
 
 	switch (val) {
 	case 1:
@@ -230,7 +217,6 @@ static ssize_t fan_div_store(struct device *dev,
 		val = 3;
 		break;
 	default:
-		mutex_unlock(&data->update_lock);
 		dev_err(&client->dev,
 			"fan_div value %ld not supported. Choose one of 1, 2 or 4!\n",
 			val);
@@ -240,58 +226,63 @@ static ssize_t fan_div_store(struct device *dev,
 	reg = (reg & 0x3F) | (val << 6);
 
 	/* Update the cache */
-	data->fan_div[attr->index] = reg;
+	data->fan_div[channel] = reg;
 
 	/* Write value */
-	i2c_smbus_write_byte_data(client,
-				  ADM1029_REG_FAN_DIV[attr->index], reg);
-	mutex_unlock(&data->update_lock);
+	return i2c_smbus_write_byte_data(client, ADM1029_REG_FAN_DIV[channel],
+					 reg);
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
@@ -369,7 +360,6 @@ static int adm1029_probe(struct i2c_client *client)
 		return -ENOMEM;
 
 	data->client = client;
-	mutex_init(&data->update_lock);
 
 	/*
 	 * Initialize the ADM1029 chip
@@ -378,9 +368,10 @@ static int adm1029_probe(struct i2c_client *client)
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

