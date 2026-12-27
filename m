Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798408962;
	b=PkwhVnu35icdeiQATBkrTXtusxXRAORBdbwg3o8e3XpQKpOmcNKjp4K27qvCTT3xfUby
	 XvawswXX8KXfs9RzUoHEEdTgCsDYpydtuV0/ApH0sVvxTJnNpshCNkNyAWHxplk5XENZx
	 h5FJ47ASzO5Acr9EPtygPoKjpax0tHzaPzLxHA7fLaTNHi7yONlxJeqhtId9Fg3OUtXeP
	 y2kzsdYEr8EKZKZyjDbFXNrxAHdPL20vY4K7linlAp/lJt4yEtTJhm9FcT4X07lUcsIhf
	 HEvNvoRRxIG0BZwQNNC0M26QsIpRQBTD6Yd07QqVJ6XMtcw+FyksfJ8SpKSDg8soVVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798408962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=laEdwe9Ct4iqvwvELNEzmvc/qu2OiCrtN5ixT7T/NmQ=;
	b=cDnaSZbx8Mjl2H6pIT2/LsmHmQQsVV/Tursv4Fn/pRA2E3LfFC7CKHhUrU/yfe6roDuL
	 uH+gUZgpoayJbJfHZO+K+if8v1Rnq1Sd/+w+Fc+EkcG/xvWpxqsxJlqS6MxGTpcBqJ2Wb
	 jN1vbivL36B/Ik3wCT89R22sSNA4HUdubwYtvnFCbwG+OsxX6BMtTdkCIt+1adVTDoUiq
	 E6i0jnb67zHqO+2MLlcH+Xv/onAWnzqk2hvy5nhZgJ+nGOodoDyvf6ex4kkY9FNoleLAg
	 WPrCZOfkkXb2upFzrTPuB/6lCQITLDDjBPlW05SeRpUXUeIGrbnyS34mBajMf2hCOhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oeniT4is;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B395F606A31F
	for <linux-hwmon@vger.kernel.org>; Sun, 27 Dec 2026 22:02:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B395F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oeniT4is
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so44449175e9.1
        for <linux-hwmon@vger.kernel.org>; Sun, 27 Dec 2026 14:02:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798408960; x=1799013760; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=laEdwe9Ct4iqvwvELNEzmvc/qu2OiCrtN5ixT7T/NmQ=;
        b=oeniT4isB/X+fy8mrx9VbT7i9SvZedeM3kwqJpVYfHNBvbnJZCfS1N8lKdGRJgSugZ
         Rch3ry59Vzlw+y4VMGdrSD+QbYS3EJrfBwd5OUe3Pj+OGn0I9bKuLxiJVtHLizwjjQWt
         4J02k5mkESMY+RfLsJJmYwA2htZKPdWArV+me6CGtLaQ2gpWu4fs0j21Ig6aizYezt9p
         4dt6Og3ZJRrvIqqeKUgd1iioxYsWTm+I6k81FXy+Ao3EgfLNZC2Q2nBifjDGp5WzLSuE
         wjUBuGPMBBxrEwLtdwHoZih6JZqTEp0OJhzaC6uyRXKnlbJTP5pTkchcrDWrlbRIlAgG
         GCig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798408960; x=1799013760;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=laEdwe9Ct4iqvwvELNEzmvc/qu2OiCrtN5ixT7T/NmQ=;
        b=yMgi+MF2aVvdC8r3gkncuFSRf6NFZijR1wYPs2mrBbKW7ec3f+VN0BTP5Cy1YMPRL5
         6CdJeh/X1Jumd0aPcwLg/Nrpq3IjtJmmTCo8MTP78b62NXsDig8x2QqJtLhXAUsXaZLo
         D10dbiIdv+btU50vw8kcxCuX4OwzdGS3uRNXomIcZuEt7YfKEbwvkPwyEK0T7uMyDSQq
         E1rZWgqmZ6cjWyQtpSZZhhyrgzTwE2DyZv7qWtVpAHTe2yxjQV5IWkb3whRntzsnvpda
         5pOVFsTtQlngyVNvbe5JaM4Ph9c0Ut0+xI7IoNSRkyvgS1De8ygtuoNCITmgGh+ebk4r
         O/qg==
X-Forwarded-Encrypted: i=1; AL+hErGe+2ukWQd+rr+ZA+OMkSZD9YvvG2tlpfXsG8WK1XXiXGKhVB8Ds4a5FtRNKmStENkQjHmZh0ZS2zNdaQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEAtRTlkN9CM70emGvvnYxi6+bNN1BKXec3bwPBHjgZzfW7Fg5J
	7K6gMyla6zB2E/4+Gx9zpVDzS0XJe7U8ys7U7vLDq8mumd4fNWzAcjq0bOmaFIDc6v8=
X-Gm-Gg: AZFdTZeQg7VuCRu95L5MVUB/n4uD51ss68u9ACU14rVyjrwFnKR7KIegmM6c5G4xDEZ
	79a4T1zwv+lGwKap7kW69K+9e16ishSSFVkdIv7d1EdWB//XiZ+RQhwPLeMUI/JG7NsSWU4M1mp
	yk4MgV5ufnktpchqdATyW2HtCxl0c8MMYwRa5QpT6VFLYTzhhtkLfE9Nb8AfMKifp0qiG69iskB
	g2kqiw3YVR7aRP3o0zXLuvPiQYx762lKFMz7LVxR3IuPwRohU1suPJYNJGhBWDJGwAUwkgwa0gQ
	yavKuC7POD/UEuEZ54u8eTTnzGX3Hw00SOwrITE/v5+bOuj2IXeOOL5XCjhbf5ARGMpbNNktDq3
	iBSuh6W1VjrjenRtPq31HVShmEypPSgiR7MBQZC+2ih0G3Mfspzqbso9k31fy4legyr6k72iifg
	nppDfq3kIk8ItgMPuzAuMlP7mi+LmqX2hLAtwBAF09BgLylyE9X5X1JyBullhFmUUFPKvrzqVEN
	ETW1RWB/DGVH7wejUZ57st/gd4SODhZV8dJ/C2M2ZUApyKUtaPFG+tQjEkwpE7RGpjjL0qZ3rwm
	7NJGk2jVhrehEoqpCkddxqJzJDCPWmnGrxgK49eBF+eUvEqBzQKZ/ehS9/WjNmFTdBYCfVpNxPN
	DS/xndiwoiGUdZ4hFI0zZ5rvy29o9VUC9ll/ZLYOil+jOCJaAWrH4
X-Received: by 2002:a05:600d:2:b0:4bd:cbbf:ef26 with SMTP id 5b1f17b1804b1-4bdcf8b1e9emr211804795e9.25.1798408959880;
        Sun, 27 Dec 2026 14:02:39 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm249213425e9.9.2026.12.27.14.02.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:02:39 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Darren Horrocks <killallthehumans@gmail.com>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH 3/9] hwmon: (sht21) Convert to hwmon_device_register_with_info()
Date: Sun, 27 Dec 2026 22:02:30 +0000
Message-ID: <20261227220236.12980-4-killallthehumans@gmail.com>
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

Register temp1_input and humidity1_input through the
hwmon_device_register_with_info() API instead of the driver's own sysfs
attributes. The eic attribute is not a standard hwmon attribute, so keep
it and pass it as an extra group.

The hwmon core serializes the read callback, which covers the
measurement cache update that the driver's own mutex protected. eic does
not go through the callbacks, so take the hwmon core's lock there with
guard(hwmon_lock) and drop the mutex.

The attribute names, permissions and values do not change.

Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---

Notes:
    Not tested on real hardware, I don't have an SHT21.
    
    Tested in QEMU with i2c-stub:
    
    - module-test.sh sht21 passes before and after this patch. I extended
      its existing script, which failed because it did not expect eic:
      https://github.com/groeck/module-tests/pull/4
    
    - I also dumped every attribute before and after the patch. The results
      are identical.
    
    - i2c-stub does not support plain I2C transfers, so I tested eic with a
      test build that answers them with fixed data. The results are
      identical.

 drivers/hwmon/sht21.c | 124 ++++++++++++++++++------------------------
 1 file changed, 53 insertions(+), 71 deletions(-)

diff --git a/drivers/hwmon/sht21.c b/drivers/hwmon/sht21.c
index 02a4cb3686..e8d57ded77 100644
--- a/drivers/hwmon/sht21.c
+++ b/drivers/hwmon/sht21.c
@@ -11,9 +11,7 @@
 #include <linux/slab.h>
 #include <linux/i2c.h>
 #include <linux/hwmon.h>
-#include <linux/hwmon-sysfs.h>
 #include <linux/err.h>
-#include <linux/mutex.h>
 #include <linux/device.h>
 #include <linux/ktime.h>
 
@@ -28,7 +26,6 @@
 /**
  * struct sht21 - SHT21 device specific data
  * @client: I2C client device
- * @lock: mutex to protect measurement values
  * @last_update: time of last update
  * @temperature: cached temperature measurement value
  * @humidity: cached humidity measurement value
@@ -37,7 +34,6 @@
  */
 struct sht21 {
 	struct i2c_client *client;
-	struct mutex lock;
 	ktime_t last_update;
 	int temperature;
 	int humidity;
@@ -77,84 +73,58 @@ static inline int sht21_rh_ticks_to_per_cent_mille(int ticks)
 
 /**
  * sht21_update_measurements() - get updated measurements from device
- * @dev: device
+ * @sht21: SHT21 device specific data
  *
  * Returns 0 on success, else negative errno.
  */
-static int sht21_update_measurements(struct device *dev)
+static int sht21_update_measurements(struct sht21 *sht21)
 {
-	int ret = 0;
-	struct sht21 *sht21 = dev_get_drvdata(dev);
 	struct i2c_client *client = sht21->client;
+	int ret;
 
-	mutex_lock(&sht21->lock);
 	/*
 	 * Data sheet 2.4:
 	 * SHT2x should not be active for more than 10% of the time - e.g.
 	 * maximum two measurements per second at 12bit accuracy shall be made.
 	 */
-	if (!sht21->valid ||
-	    ktime_after(ktime_get(), ktime_add_ms(sht21->last_update, 500))) {
-		ret = i2c_smbus_read_word_swapped(client,
-						  SHT21_TRIG_T_MEASUREMENT_HM);
-		if (ret < 0)
-			goto out;
-		sht21->temperature = sht21_temp_ticks_to_millicelsius(ret);
-		ret = i2c_smbus_read_word_swapped(client,
-						  SHT21_TRIG_RH_MEASUREMENT_HM);
-		if (ret < 0)
-			goto out;
-		sht21->humidity = sht21_rh_ticks_to_per_cent_mille(ret);
-		sht21->last_update = ktime_get();
-		sht21->valid = true;
-	}
-out:
-	mutex_unlock(&sht21->lock);
+	if (sht21->valid &&
+	    !ktime_after(ktime_get(), ktime_add_ms(sht21->last_update, 500)))
+		return 0;
 
-	return ret >= 0 ? 0 : ret;
-}
-
-/**
- * sht21_temperature_show() - show temperature measurement value in sysfs
- * @dev: device
- * @attr: device attribute
- * @buf: sysfs buffer (PAGE_SIZE) where measurement values are written to
- *
- * Will be called on read access to temp1_input sysfs attribute.
- * Returns number of bytes written into buffer, negative errno on error.
- */
-static ssize_t sht21_temperature_show(struct device *dev,
-				      struct device_attribute *attr,
-				      char *buf)
-{
-	struct sht21 *sht21 = dev_get_drvdata(dev);
-	int ret;
-
-	ret = sht21_update_measurements(dev);
+	ret = i2c_smbus_read_word_swapped(client, SHT21_TRIG_T_MEASUREMENT_HM);
+	if (ret < 0)
+		return ret;
+	sht21->temperature = sht21_temp_ticks_to_millicelsius(ret);
+	ret = i2c_smbus_read_word_swapped(client, SHT21_TRIG_RH_MEASUREMENT_HM);
 	if (ret < 0)
 		return ret;
-	return sprintf(buf, "%d\n", sht21->temperature);
+	sht21->humidity = sht21_rh_ticks_to_per_cent_mille(ret);
+	sht21->last_update = ktime_get();
+	sht21->valid = true;
+
+	return 0;
 }
 
-/**
- * sht21_humidity_show() - show humidity measurement value in sysfs
- * @dev: device
- * @attr: device attribute
- * @buf: sysfs buffer (PAGE_SIZE) where measurement values are written to
- *
- * Will be called on read access to humidity1_input sysfs attribute.
- * Returns number of bytes written into buffer, negative errno on error.
- */
-static ssize_t sht21_humidity_show(struct device *dev,
-				   struct device_attribute *attr, char *buf)
+static int sht21_read(struct device *dev, enum hwmon_sensor_types type,
+		      u32 attr, int channel, long *val)
 {
 	struct sht21 *sht21 = dev_get_drvdata(dev);
 	int ret;
 
-	ret = sht21_update_measurements(dev);
+	ret = sht21_update_measurements(sht21);
 	if (ret < 0)
 		return ret;
-	return sprintf(buf, "%d\n", sht21->humidity);
+
+	switch (type) {
+	case hwmon_temp:
+		*val = sht21->temperature;
+		return 0;
+	case hwmon_humidity:
+		*val = sht21->humidity;
+		return 0;
+	default:
+		return -EOPNOTSUPP;
+	}
 }
 
 static ssize_t eic_read(struct sht21 *sht21)
@@ -224,30 +194,42 @@ static ssize_t eic_show(struct device *dev,
 	struct sht21 *sht21 = dev_get_drvdata(dev);
 	int ret;
 
+	/* Not a hwmon core attribute, so take the core's lock here */
+	guard(hwmon_lock)(dev);
+
 	ret = sizeof(sht21->eic) - 1;
-	mutex_lock(&sht21->lock);
 	if (!sht21->eic[0])
 		ret = eic_read(sht21);
 	if (ret > 0)
 		memcpy(buf, sht21->eic, ret);
-	mutex_unlock(&sht21->lock);
 	return ret;
 }
 
-/* sysfs attributes */
-static SENSOR_DEVICE_ATTR_RO(temp1_input, sht21_temperature, 0);
-static SENSOR_DEVICE_ATTR_RO(humidity1_input, sht21_humidity, 0);
 static DEVICE_ATTR_RO(eic);
 
 static struct attribute *sht21_attrs[] = {
-	&sensor_dev_attr_temp1_input.dev_attr.attr,
-	&sensor_dev_attr_humidity1_input.dev_attr.attr,
 	&dev_attr_eic.attr,
 	NULL
 };
 
 ATTRIBUTE_GROUPS(sht21);
 
+static const struct hwmon_channel_info * const sht21_info[] = {
+	HWMON_CHANNEL_INFO(temp, HWMON_T_INPUT),
+	HWMON_CHANNEL_INFO(humidity, HWMON_H_INPUT),
+	NULL
+};
+
+static const struct hwmon_ops sht21_hwmon_ops = {
+	.visible = 0444,
+	.read = sht21_read,
+};
+
+static const struct hwmon_chip_info sht21_chip_info = {
+	.ops = &sht21_hwmon_ops,
+	.info = sht21_info,
+};
+
 static int sht21_probe(struct i2c_client *client)
 {
 	struct device *dev = &client->dev;
@@ -267,10 +249,10 @@ static int sht21_probe(struct i2c_client *client)
 
 	sht21->client = client;
 
-	mutex_init(&sht21->lock);
-
-	hwmon_dev = devm_hwmon_device_register_with_groups(dev, client->name,
-							   sht21, sht21_groups);
+	hwmon_dev = devm_hwmon_device_register_with_info(dev, client->name,
+							 sht21,
+							 &sht21_chip_info,
+							 sht21_groups);
 	return PTR_ERR_OR_ZERO(hwmon_dev);
 }
 
-- 
2.53.0

