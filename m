Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848556;
	b=FaBmY8Xdq/PRDSECvpwBkzrbGqXDI+HOAYyPqxMqaYrppnBUtPO0aVuF4Q77XHoh5k6Q
	 alVm3T8Yc13PD8i5j8CdlrILs3MCc5LrbYVq7Z+d9+Y3sQcAeflMB5/uPefhX2qRCvQn5
	 xwZ6TFKJ7qa9ePQqkO2hQfuGV41d2X1bgLRYwETDxj3IGXejS4+6z23C8DfUiEwErrDVS
	 DOgmqZII5kb9CadS9cHKi4wH4fN4tKCWD8/GMIHx0Ro4t76cQE7xF+IuzfHKzR/TNhkfQ
	 T6GQRLT3to7NH2geDz2knvyxw/M4NB782wHGR9JRXAcTU6rQdsAz8nK8x6yxB0/h9vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mVwFwwuS0/j8V89ZQqn/397A1gbrPz5KvMLjdSFV+78=;
	b=tYTObZkvZNiE8fiYfaTXb8HoczuARt9WcCLDuvZujeQ0ScpvI1kzzvXxabLvB1fG1InC
	 BsnYXlIriNsH/UyJ+TIimhm3NmGCJ3zRnEPYzp0T4GAim+/wQjTNhci2czgckb2YhJi7z
	 RzLL99dmNVh4oC4MTU3BA4o4Ma1nwx0S0v3Xsd4a+NK3sWQUb3yeMI20w/3oma5BFfWRj
	 0YZpjo0GRXKtGAhDLvhe6irCYJeau38t8rq14cT0mzzIWxxltuvTz4AMSY8ly0VWbtQbt
	 hUzpegyyJcp/twLAeWI9SzGq4R3gQmyGwlpOtDdFxe1Kn2rJ0dv8SLU3kZqPhLPlNYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mUC+zUaF;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C41AE606A334
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 10:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C41AE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mUC+zUaF
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so19748315e9.0
        for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 02:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848554; x=1798453354; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mVwFwwuS0/j8V89ZQqn/397A1gbrPz5KvMLjdSFV+78=;
        b=mUC+zUaFHHEr2mBjFwqqYF+lsiYYU+67C99pr4kIK/u/QuvP4trraAHhfeR0kWglGN
         JqVfsIyTcy8T/V37kgNpMvrPKSVFk17Eb23iSmAsBVahSTuP10eaijdXqtrb8UsV3Zcs
         k8hK79ki94aXpHyONcEuJRPGzBxRrY1mfJI9iwovIQ6ODpVAtCkedg94hcmeUmO5aton
         pviX8MFkf8xCQw7/q0Lu9OjCouwxqNcDBUwQQSO862J1EzWcuH6P1HCzqIm+7zbLGu7Q
         1KUjKmWJbz4hJScGvhQ5o9AFb7nezFdkdwO5qf5AUAo46//uVUH5fVFwGdfz/Zs402dS
         DKRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848554; x=1798453354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mVwFwwuS0/j8V89ZQqn/397A1gbrPz5KvMLjdSFV+78=;
        b=LZmjnG9MGk/Fzf/f7OCml/C+rPCrXB6gDvusxOUhWm3eq1NbPQsqU+psbFHM7MThLN
         4XBGa4WT1wXwuVZwyACR/4AHndTXyqzXDo4hyLgViOqErK6FP5qlguGCGS6dPIqDcCjc
         d8kniCUHZSNJ3FuVHN9uXbQdY1SYrbFSTk3bJGEsd3WYLSMdrXPLtNBUYEYeP5v5vPaD
         ynXKookFpfNhIx8+m9dT/3eLsu9vDf/TNAPg11xNMyKcq5G8mNxYZQPyi5e0bVz7iXRF
         hy2Zfoqdwwvq7q9VzChPYFQQbbJFMh/NdJ98tGFZDzc73fMAqUEeX67oRr/NcGMAwAnu
         CnbA==
X-Gm-Message-State: AB4q+uHaTrD12qciOQxQA70ZNQ0JdSAYMOidO7LPo8H7tWXYDUVp9uTA
	jVO6WuelloSGjDxXqZJhxNZFyJM9JuYEgCX2Pp1z+el7eyjkRIzvKvcmH44kkWNR
X-Gm-Gg: AZFdTZcYdkKEA0gi8gV7UvB/Awu3XaS4A3d9olMTHXR2OECIj5J/A2LXQHUTS+zByho
	lU2+xj1PkppkmhaOCdrWRyVQp8SaytxegVa9UX/RYnB7Qa0Ctx1353ltd7CsAMzm/Z/LSamFI3Y
	6ioX4WPii5shOki3deWPMAF8DZY9+2CJCgyQqLybExvOy0HiPAIbcTCa+Pq362xGBkwmFzSNtiZ
	hVHLjwkKmmjfW8lzNjgJjBwlK52yD2RnjWyB67yJpktz82higGX0bbBMOpo6yVNLTOJXkgBa2AU
	Rwbvoi39aVlFCFakd01MSfMeXznDR3kK58yvFmE+wU7d3nFkMvLbcpQvPV6T3pnnWRQ0V1bnsau
	waRjw4wimbPynf1j8SzYnL3G4A+UKQUW3wz+il7GyAktzfrV/p3R1BDaUjGVzBEroRhhX3S6ai+
	hJUomCMDGGaRaVFjSYr4F/Or7Tarp4uK0cVvGE2CN18v8Wnlxj0woqWoiefCLx8bNGuBMCvfpSP
	h+tZsQ76Ti5D/UsR+vlFtjXtSMWCeqFGnVeCVVqMdQyOrmxF3uJZlLt/Z2Ua7dsXiPOlqAiS4kt
	eYpbQTXEv1yrLaUX/NarlaCDVpVr8Mb21StduzpFVcvHk2hFCTGhkrq8nvf4aOjcjKq3U04cAbn
	FU1kzpl0kRgcgC6mpJwE75o/MrijTBTnnxUYEJej5UClChV0ElcZg
X-Received: by 2002:a05:600c:8b22:b0:4bd:895e:519d with SMTP id 5b1f17b1804b1-4bdb258fff2mr107564975e9.17.1797848553857;
        Mon, 21 Dec 2026 02:22:33 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm97838085e9.10.2026.12.21.02.22.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:22:33 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org
Subject: [PATCH 10/14] hwmon: (hih6130) Convert to hwmon_device_register_with_info()
Date: Mon, 21 Dec 2026 10:22:21 +0000
Message-ID: <20261221102225.3299763-11-killallthehumans@gmail.com>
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

Register temp1_input and humidity1_input through the
hwmon_device_register_with_info() API instead of the driver's own sysfs
attributes.

The hwmon core serializes the read callback, which covers the
measurement update that the driver's own mutex protected, so drop the
mutex.

The attribute names, permissions and values do not change.

Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---

Notes:
    Not tested on real hardware, I don't have a HIH-6130.
    
    i2c-stub cannot do the plain I2C transfers this driver uses, so there
    is no module-tests script for it. Instead I tested it in QEMU with the
    chip instantiated on i2c-stub and a test-only stand-in that answers the
    driver's I2C transfers from an in-memory sensor. Attribute dumps are
    identical before and after this patch for several sensor values and
    for failing reads.

 drivers/hwmon/hih6130.c | 98 ++++++++++++++++++-----------------------
 1 file changed, 43 insertions(+), 55 deletions(-)

diff --git a/drivers/hwmon/hih6130.c b/drivers/hwmon/hih6130.c
index 809b58bdba..937bae4de3 100644
--- a/drivers/hwmon/hih6130.c
+++ b/drivers/hwmon/hih6130.c
@@ -15,9 +15,7 @@
 #include <linux/slab.h>
 #include <linux/i2c.h>
 #include <linux/hwmon.h>
-#include <linux/hwmon-sysfs.h>
 #include <linux/err.h>
-#include <linux/mutex.h>
 #include <linux/device.h>
 #include <linux/delay.h>
 #include <linux/jiffies.h>
@@ -25,7 +23,6 @@
 /**
  * struct hih6130 - HIH-6130 device specific data
  * @client: pointer to I2C client device
- * @lock: mutex to protect measurement values
  * @valid: only false before first measurement is taken
  * @last_update: time of last update (jiffies)
  * @temperature: cached temperature measurement value
@@ -34,7 +31,6 @@
  */
 struct hih6130 {
 	struct i2c_client *client;
-	struct mutex lock;
 	bool valid;
 	u64 last_update;
 	int temperature;
@@ -74,13 +70,12 @@ static inline int hih6130_rh_ticks_to_per_cent_mille(int ticks)
 
 /**
  * hih6130_update_measurements() - get updated measurements from device
- * @dev: device
+ * @hih6130: device specific data
  *
  * Returns 0 on success, else negative errno.
  */
-static int hih6130_update_measurements(struct device *dev)
+static int hih6130_update_measurements(struct hih6130 *hih6130)
 {
-	struct hih6130 *hih6130 = dev_get_drvdata(dev);
 	struct i2c_client *client = hih6130->client;
 	int ret = 0;
 	int t;
@@ -94,8 +89,6 @@ static int hih6130_update_measurements(struct device *dev)
 		}
 	};
 
-	mutex_lock(&hih6130->lock);
-
 	/*
 	 * While the measurement can be completed in ~40ms the sensor takes
 	 * much longer to react to a change in external conditions. How quickly
@@ -145,65 +138,60 @@ static int hih6130_update_measurements(struct device *dev)
 		hih6130->valid = true;
 	}
 out:
-	mutex_unlock(&hih6130->lock);
-
 	return ret >= 0 ? 0 : ret;
 }
 
-/**
- * hih6130_temperature_show() - show temperature measurement value in sysfs
- * @dev: device
- * @attr: device attribute
- * @buf: sysfs buffer (PAGE_SIZE) where measurement values are written to
- *
- * Will be called on read access to temp1_input sysfs attribute.
- * Returns number of bytes written into buffer, negative errno on error.
- */
-static ssize_t hih6130_temperature_show(struct device *dev,
-					struct device_attribute *attr,
-					char *buf)
+static int hih6130_read(struct device *dev, enum hwmon_sensor_types type,
+			u32 attr, int channel, long *val)
 {
 	struct hih6130 *hih6130 = dev_get_drvdata(dev);
 	int ret;
 
-	ret = hih6130_update_measurements(dev);
+	ret = hih6130_update_measurements(hih6130);
 	if (ret < 0)
 		return ret;
-	return sysfs_emit(buf, "%d\n", hih6130->temperature);
+
+	switch (type) {
+	case hwmon_temp:
+		*val = hih6130->temperature;
+		return 0;
+	case hwmon_humidity:
+		*val = hih6130->humidity;
+		return 0;
+	default:
+		return -EOPNOTSUPP;
+	}
 }
 
-/**
- * hih6130_humidity_show() - show humidity measurement value in sysfs
- * @dev: device
- * @attr: device attribute
- * @buf: sysfs buffer (PAGE_SIZE) where measurement values are written to
- *
- * Will be called on read access to humidity1_input sysfs attribute.
- * Returns number of bytes written into buffer, negative errno on error.
- */
-static ssize_t hih6130_humidity_show(struct device *dev,
-				     struct device_attribute *attr, char *buf)
+static umode_t hih6130_is_visible(const void *data,
+				  enum hwmon_sensor_types type,
+				  u32 attr, int channel)
 {
-	struct hih6130 *hih6130 = dev_get_drvdata(dev);
-	int ret;
-
-	ret = hih6130_update_measurements(dev);
-	if (ret < 0)
-		return ret;
-	return sysfs_emit(buf, "%d\n", hih6130->humidity);
+	switch (type) {
+	case hwmon_temp:
+		return attr == hwmon_temp_input ? 0444 : 0;
+	case hwmon_humidity:
+		return attr == hwmon_humidity_input ? 0444 : 0;
+	default:
+		return 0;
+	}
 }
 
-/* sysfs attributes */
-static SENSOR_DEVICE_ATTR_RO(temp1_input, hih6130_temperature, 0);
-static SENSOR_DEVICE_ATTR_RO(humidity1_input, hih6130_humidity, 0);
-
-static struct attribute *hih6130_attrs[] = {
-	&sensor_dev_attr_temp1_input.dev_attr.attr,
-	&sensor_dev_attr_humidity1_input.dev_attr.attr,
+static const struct hwmon_channel_info * const hih6130_info[] = {
+	HWMON_CHANNEL_INFO(temp, HWMON_T_INPUT),
+	HWMON_CHANNEL_INFO(humidity, HWMON_H_INPUT),
 	NULL
 };
 
-ATTRIBUTE_GROUPS(hih6130);
+static const struct hwmon_ops hih6130_hwmon_ops = {
+	.is_visible = hih6130_is_visible,
+	.read = hih6130_read,
+};
+
+static const struct hwmon_chip_info hih6130_chip_info = {
+	.ops = &hih6130_hwmon_ops,
+	.info = hih6130_info,
+};
 
 static int hih6130_probe(struct i2c_client *client)
 {
@@ -221,14 +209,14 @@ static int hih6130_probe(struct i2c_client *client)
 		return -ENOMEM;
 
 	hih6130->client = client;
-	mutex_init(&hih6130->lock);
 
 	if (!i2c_check_functionality(client->adapter, I2C_FUNC_SMBUS_QUICK))
 		hih6130->write_length = 1;
 
-	hwmon_dev = devm_hwmon_device_register_with_groups(dev, client->name,
-							   hih6130,
-							   hih6130_groups);
+	hwmon_dev = devm_hwmon_device_register_with_info(dev, client->name,
+							 hih6130,
+							 &hih6130_chip_info,
+							 NULL);
 	return PTR_ERR_OR_ZERO(hwmon_dev);
 }
 
-- 
2.53.0

