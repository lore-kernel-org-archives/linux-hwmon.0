Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894269;
	b=zjxrzhUFwvaJvJdwm+3fyLv8hnG3hxhmmi7+9PCzaw66DJloDNCwqFFB+gQ2CIzbEZk1
	 p8L/3qCNiZbAMmPd+IOpQIfFS/bPw7gezuecSdnMCADwA+30NYU8lO5eLRtqX4FLLSi8F
	 pAzj9fmYRTFuG8jgpes5iC2fQV+lTbaMnHSGNOHzmRDnhho4Z6KR0VXpC+6LhoSr2uyPZ
	 j7Sl26DM9v711n8Yq85eUaDo4/lsIC2emVG/L0NiEWiDQG0szVC8Z+ZVprHcER9nzVMG1
	 aE2iFKd1YrHnH10vA3cG//l4wOsw0GYEAjvlhGtOHXZmXRA4QHHKpLervw/ODuUWJ1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WnRmqjRexNwAJWwGZaYW+vK/qfOxHt6dw5Rf9UkiCRM=;
	b=bs83IXNLj7JLIwYfiTOi7whkEojwWocgqmP9bqAPZd9mEyqOLTD/K8JbtDgt8qvX3TJY
	 /PAt0RAbIk22ngut2dRn4BTPN2cemFn3pbamjyhUtbRY9V7iiqVokZ4cyUs5bKlvpGAHj
	 qhKovvaYHyiuuy55537Z+OnHVTd3cFMzuMCIxGCkT0hb2hQMuxQkDCKD9L8jG1j/p/X+z
	 Q5HF1t5ebta3NmDskKr7gEVqBZ7KLq7bo2ooEpMnc9LXgiagDUnprmcQpx+OUqWMz8lHT
	 ydUjV75c+KD5xwkehqd6c3FnpNDs1xwSygpNPb5GPaRVhQ3urJuxCGyH9YVXtV0Fc/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pG3WU2sF;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BECB606A687
	for <linux-hwmon@vger.kernel.org>; Sat,  2 Jan 2027 12:51:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BECB606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pG3WU2sF
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so76792855e9.2
        for <linux-hwmon@vger.kernel.org>; Sat, 02 Jan 2027 04:51:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798894268; x=1799499068; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WnRmqjRexNwAJWwGZaYW+vK/qfOxHt6dw5Rf9UkiCRM=;
        b=pG3WU2sFEQqyb8+vD9dBoWGF5yrq8HMmmD19GerQ8foRQShs26ICIRNZ8EEdTrzkxK
         SEzW+2aSqbXHLEeAJU52LMwU4CKYa+ecIa5TdmPiM8ouU9dzvyIBOkstwyBglYULFS8G
         Ek+ygf1px2bpIKDL4cDPHgGqeEYmkIQPYhhcFBD3YiymX48dzqEQAOZz7wyVCtHlU4FK
         nqDCqnRnq9vrAgtyy8cmLKwpwQmPsl2vlPZfZhjWkZNDTcyxC4WcZ6xzvEOSgaSFbenM
         nENj2fRePWsuKxnJiol5EcoWiAj1MJdEZ0cM3euGWk0KjNd/y8hVqebeSDUWN+VK/qSO
         dfJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798894268; x=1799499068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WnRmqjRexNwAJWwGZaYW+vK/qfOxHt6dw5Rf9UkiCRM=;
        b=vLHoEEnKI7kr4aBfxqdMQvpFlUd4kqDdRGvPoKbLAWVBJOHtJfaODpCU98li5T5TPv
         F22GnHn/DwTjjl7c+328jC/vOFXqcEasaTbbx+F6CZYSXXdnR71XGyYcKkGcA+PjrRRZ
         4Bk+FlnKervsopF75/bXe+xRuU7pcBcjCLiJi9/6l2b1/wBlGWZbr+cjTjS0NTXh692s
         AmvWVSoeTxdapucJV458k8+cb6kGzKYTBDaIJStspNfdD/hpoSHzBehay0YuWMPIrPAc
         /oJ9/YyxxP1BbX++0yFMInAWg0DWubo/pZ1nFyQL+lvX4xEzGuNZBNWLLnuuwYAEmoCo
         tCkA==
X-Forwarded-Encrypted: i=1; AL+hErFwq7+VM5fuFI2GeQ1WwhoxOIJA7MoyJBj02DMdfvEEXKjl5jDiYa8ovY4GBRtciTolx92dRlU7EpCLjA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ+zTllQ4rpmHcovNfkVJR/LIrLzVLKbppFIg378BVAGjwG5h/
	fvy//9abyv2buFUL/2tueFnHeLtCTe6YnAuuHAkotcG3rX0iFpI01KMP
X-Gm-Gg: AZFdTZeTf4jvYOKRy2q9mhg7eYmjCwV+8TLd7h7HopuXcZyyWtB3ocUV3bg9vlG3GKr
	aCpZW5/1RnGjHCF28J7p3ldTBA4gsclSnPZ+72q8l8YLzrnR107bCGYZ110TnNuJ8cKIg6nUHlq
	xfqqLZB8hD32yV/El0HEs9271lcL1K/irwu+9lLTw75nZ4vv3Ss/W+IzvuiK6FhK8BlsjZpMpCk
	uu2ZL4J624LjP46yRV3e8Bg4H6dVx/5up93152VQl9PffMTLC32X0igFXZr0pzI+U6DvOUqCiEd
	+xoklG+vv6pHvkJxknXdNsR7e45frpdpquqrJ7KxDXYdq/9o1hJbonYrPdhgA+EMrDpp8l7K3Op
	gFeH3zx/sG4GinO3XS6xC8fyhCdkjh29TIkWgGnfdpujZhl9orDW4endcIRT+q/hBf/o8RJCYGE
	DH+9Y5FeE5gFVGTIZ5aVclnEi/phBc/5z5BKLqo7svavSnF8lkA40B/TolirlyrssTFi6y4xa1P
	EhiH/HKmVDT2ZDYYhalaia+Xb7/p54f9Y3pu8Zlwf14h4RSGdsKfC8VMerZ1HPdpxHY0fQ0gjWc
	w3JRXrhTjczkhj56Zkn7bmMEooW/THj8S9zDqLp5/lyaDlnE0tHZhG8KXiR8tR2dFOn7YvlwJSY
	ewpSX6CfNXblExfNyVsttub5+cqfu1uk=
X-Received: by 2002:a05:600c:4e91:b0:4bd:b6b5:6a33 with SMTP id 5b1f17b1804b1-4bdcf8bd5f0mr564415785e9.7.1798894267561;
        Sat, 02 Jan 2027 04:51:07 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm1096087385e9.4.2027.01.02.04.51.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:51:07 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Darren Horrocks <killallthehumans@gmail.com>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH v2 3/9] hwmon: (sht21) Convert to hwmon_device_register_with_info()
Date: Sat,  2 Jan 2027 12:50:58 +0000
Message-ID: <20270102125104.2102959-4-killallthehumans@gmail.com>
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
    No changes in v2.
    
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

