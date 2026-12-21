Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848551;
	b=Suz9OM1f8d+CtmHNcTBQ+Y7zJFBS4lYSW+IvHWnKvMsP8o+XQ+PSiITRwQrDGrwKsrCH
	 qLLer1FGHqyNxh6TMtkbG7F1ziC+ptuvIm7Hp3qan5GeBIRiADPgw98+78UBtQo3BBpPb
	 kFHT6C1UIbEGS9mfDU+ZHIvLbcyI/c1+NKu7cxbA8g9HFGRI47nh8QensszTnpdJWciCs
	 RGhg5pCu2WBeIkM+KiCiP64512ohUwDvS38QPAMRI8NpEAz0+umcPZc5NEfhOf80I5Q62
	 OTW81lH7GscbWsNaPH8ztvQ39pIkaY3vuMtW9m5h+v1yK44c1D/fSWxGHfRNRZ/Q5jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kaL6HWaWQy/66OuZTwzO4KagbvfDJcrcdClgbvOLmXo=;
	b=A5Gne08MJoypLSABozS59Yxmt2udmbZNViC8/4KNloXvTk/Jv5dR3iti52aIxj+tK1cd
	 9iM57Ey/OTzgUNCDku8NMcbl7S4H6DqVmPSmT0EzRe2jBv/ADGFYfpagf/BGGYo5+6oOj
	 lO3XMxtKppvb5PN+ZvBrZ12XHbYZk6pPB7fSckgpBPhOyuSHE+jxrxtQzuFxwaCJEGACW
	 I3T8bcL/myM6hwfSFP47nAPP4hz3am9Sv9ne2xf8M97+HlsB2TVDIYSr9eansMwYKHepN
	 5cI35qbU9ZGPHFrmsiMndKyZnDIREDb+GvDBuST6mtaqvUXxi7LK1cdu+yf32uCbJnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uNtAbKxw;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE064606A31A
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 10:22:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE064606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uNtAbKxw
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso38085425e9.1
        for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 02:22:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848549; x=1798453349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kaL6HWaWQy/66OuZTwzO4KagbvfDJcrcdClgbvOLmXo=;
        b=uNtAbKxw6KM559bWXuJhWDCIKOo9lzfTZPyjvC2PSWRjMlT02rw13Rd3NBaQ2pFnG8
         LgsfU2OYhRJ/O1TZ+amp9LPmtR/rfzMoQ2r/udpDU8Qqtx/9QYZho1n1CUyLHYZ4ozOX
         bDDzi0+x9PRwYJ7eB/W+irggKE+7NByxbzwKszKqfWva7vCsSm/QcBKpL6q4tlqNt/Gg
         60ppJ5HxebNCbMQNmkA03AIbeWXI84cAUDF2uDr3z9AI2lob8oJOzjNkv/J6nGW2oiY8
         v1wdHn2jcGUJGQuIIAz4ZscZdWVTvled5NO5Eadyj/7yXc8wfjRPAqftv51j/HKD4Oph
         akig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848549; x=1798453349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kaL6HWaWQy/66OuZTwzO4KagbvfDJcrcdClgbvOLmXo=;
        b=f27VTmX1o4pMR0U2XBewMr6QBxUIfIDDLHSs3RQIrXeDKhmo+jO4wG0j/W8jhr6x+v
         0gnmJvuHSeM3lQk26FSmKvyRZMKLIOiOIJ+zVtr6ba7VnDf6B6acpnQYQkGQuUW6RuRI
         ZHjX2dohHUhXhpCyFa8278psODWbeRlc1gZiLizBflAZyEh0U8vHTH88wy4YeNC5r561
         EgRjbktxZFIpt4u7B2AepDFMo+GReuR106mfUgSMkiUNOUrLUu5a7MYF93MOfMSJPezH
         Vrt2G6wTaGrtIbZoFUw5fcs84ZMnxesFvtStAgBYnvIdjB1htscYFkcaws/w4HOpJzM6
         Qfrw==
X-Gm-Message-State: AB4q+uFJv3JE4+6frHzlkh/PX9Q9O9rv2L8+tbJcaXYVm6WgXnqxRTP6
	bFta9Lu7NNHBWNbUERqNJXPrAA3sFj6AyfyOW+QK9+2ELQlJMHiEzP/Qn1DCDW9a
X-Gm-Gg: AZFdTZctb3jQ/OdWUv7e8ilgUcaMEj6XS8ctE8aaFlj00pFQxEsaZqRVctSxOADLb+r
	IRWQLgeAQXeT2fH9pUYdjXbNiM0Sznj5EQN9Y0FSAaqTMz0c3CcNKLRIxpA86nDNdo0bozLZSkG
	Aj36Fe/aX1q6Di6ojJri8SCbBukJH612fcimtV7cbfjp+o86q64e3UDuRh241Nm6k2ougP3C3vp
	qC09js+xkLhp+fK6m4irqI7AaVaa/v0c5SUnOjcqa+yTmy/kSX9syVApsGqEe5SDW6kuqCqaEEZ
	umq7Ta5AgDnv7AQ+VwzkSIBmqX4exXfNneLm4rngrAJONu2oMMTmgHOTXTAgSEyyaOqmQ0xYJG1
	9MOrI+31z7FOHPU0fidTwBHjdcyb7S99ZijRfgDyPLbIvxr/qQ7gmf5UzBg7KLQhTCISRkya+6t
	gKGJkWGx7IYRUzzbyBWCal8Gt2Lq1G8409bMZKomhnBUxv9Nw0c5fivzU0e5OAWIzcthZjihbAN
	74zdMLmlV105uj51ThSUEk6btObEBYB0UIqfIWCQPKfPyw2O29PwYPJdciUVNCJgKot520gdwQs
	JvksadMXJnTFJRd9qBbI2F+5Zi0JAt0Y2Tam0gt5nybbfV8v0q7ccRoAj5VIyGaj8xNrLZAfIm+
	gedJmTtFrKRi0H6/FqMQ1nMUH+hLrZtM=
X-Received: by 2002:a05:600c:a08:b0:4bd:b035:9cc4 with SMTP id 5b1f17b1804b1-4bdb24eee5fmr111179545e9.1.1797848549139;
        Mon, 21 Dec 2026 02:22:29 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm97838085e9.10.2026.12.21.02.22.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:22:28 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org
Subject: [PATCH 03/14] hwmon: (w83l785ts) Convert to hwmon_device_register_with_info()
Date: Mon, 21 Dec 2026 10:22:14 +0000
Message-ID: <20261221102225.3299763-4-killallthehumans@gmail.com>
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

The driver still uses the deprecated hwmon_device_register() and creates
temp1_input and temp1_max on the I2C client device. Register them
through the hwmon_device_register_with_info() API instead.

The attributes now live on the hwmon device, which also gains the
standard name attribute, like all drivers using the current API.
libsensors finds attributes in either place. The attribute names,
permissions and values do not change.

The hwmon core serializes the read callback, which covers the register
cache update that the driver's own mutex protected, so drop the mutex.
The remove callback is no longer needed.

Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---

Notes:
    Not tested on real hardware, I don't have a W83L785TS.
    
    Tested in QEMU with i2c-stub:
    
    - module-test.sh w83l785ts passes before and after this patch. I wrote a script for it:
      https://github.com/groeck/module-tests/pull/3
    
    - I also dumped every attribute before and after the patch and wrote a
      set of values to each writable one. Before the patch the attributes are on the I2C device without a
      name attribute, so this comparison only covers the converted driver;
      module-test.sh covers both.

 drivers/hwmon/w83l785ts.c | 228 +++++++++++++++++++-------------------
 1 file changed, 113 insertions(+), 115 deletions(-)

diff --git a/drivers/hwmon/w83l785ts.c b/drivers/hwmon/w83l785ts.c
index dd1ffdfc23..311135573d 100644
--- a/drivers/hwmon/w83l785ts.c
+++ b/drivers/hwmon/w83l785ts.c
@@ -24,9 +24,7 @@
 #include <linux/jiffies.h>
 #include <linux/i2c.h>
 #include <linux/hwmon.h>
-#include <linux/hwmon-sysfs.h>
 #include <linux/err.h>
-#include <linux/mutex.h>
 
 /* How many retries on register read error */
 #define MAX_RETRIES	5
@@ -65,9 +63,6 @@ static const unsigned short normal_i2c[] = { 0x2e, I2C_CLIENT_END };
 static int w83l785ts_probe(struct i2c_client *client);
 static int w83l785ts_detect(struct i2c_client *client,
 			    struct i2c_board_info *info);
-static void w83l785ts_remove(struct i2c_client *client);
-static u8 w83l785ts_read_value(struct i2c_client *client, u8 reg, u8 defval);
-static struct w83l785ts_data *w83l785ts_update_device(struct device *dev);
 
 /*
  * Driver data (common to all clients)
@@ -85,7 +80,6 @@ static struct i2c_driver w83l785ts_driver = {
 		.name	= "w83l785ts",
 	},
 	.probe		= w83l785ts_probe,
-	.remove		= w83l785ts_remove,
 	.id_table	= w83l785ts_id,
 	.detect		= w83l785ts_detect,
 	.address_list	= normal_i2c,
@@ -96,8 +90,7 @@ static struct i2c_driver w83l785ts_driver = {
  */
 
 struct w83l785ts_data {
-	struct device *hwmon_dev;
-	struct mutex update_lock;
+	struct i2c_client *client;
 	bool valid; /* false until following fields are valid */
 	u64 last_updated; /* in jiffies */
 
@@ -105,20 +98,115 @@ struct w83l785ts_data {
 	s8 temp[2]; /* 0: input, 1: critical limit */
 };
 
-/*
- * Sysfs stuff
- */
+static u8 w83l785ts_read_value(struct i2c_client *client, u8 reg, u8 defval)
+{
+	int value, i;
+	struct device *dev;
+	const char *prefix;
+
+	/*
+	 * We might be called during detection, at which point the client
+	 * isn't yet fully initialized, so we can't use dev_dbg on it
+	 */
+	if (i2c_get_clientdata(client)) {
+		dev = &client->dev;
+		prefix = "";
+	} else {
+		dev = &client->adapter->dev;
+		prefix = "w83l785ts: ";
+	}
+
+	/*
+	 * Frequent read errors have been reported on Asus boards, so we
+	 * retry on read errors. If it still fails (unlikely), return the
+	 * default value requested by the caller.
+	 */
+	for (i = 1; i <= MAX_RETRIES; i++) {
+		value = i2c_smbus_read_byte_data(client, reg);
+		if (value >= 0) {
+			dev_dbg(dev, "%sRead 0x%02x from register 0x%02x.\n",
+				prefix, value, reg);
+			return value;
+		}
+		dev_dbg(dev, "%sRead failed, will retry in %d.\n", prefix, i);
+		msleep(i);
+	}
 
-static ssize_t show_temp(struct device *dev, struct device_attribute *devattr,
-	char *buf)
+	dev_err(dev, "%sCouldn't read value from register 0x%02x.\n", prefix,
+		reg);
+	return defval;
+}
+
+static void w83l785ts_update_device(struct w83l785ts_data *data)
 {
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(devattr);
-	struct w83l785ts_data *data = w83l785ts_update_device(dev);
-	return sprintf(buf, "%d\n", TEMP_FROM_REG(data->temp[attr->index]));
+	struct i2c_client *client = data->client;
+
+	if (data->valid &&
+	    !time_after64(get_jiffies_64(), data->last_updated + HZ * 2))
+		return;
+
+	dev_dbg(&client->dev, "Updating w83l785ts data.\n");
+	data->temp[0] = w83l785ts_read_value(client, W83L785TS_REG_TEMP,
+					     data->temp[0]);
+	data->temp[1] = w83l785ts_read_value(client, W83L785TS_REG_TEMP_OVER,
+					     data->temp[1]);
+
+	data->last_updated = get_jiffies_64();
+	data->valid = true;
 }
 
-static SENSOR_DEVICE_ATTR(temp1_input, S_IRUGO, show_temp, NULL, 0);
-static SENSOR_DEVICE_ATTR(temp1_max, S_IRUGO, show_temp, NULL, 1);
+static int w83l785ts_read(struct device *dev, enum hwmon_sensor_types type,
+			  u32 attr, int channel, long *val)
+{
+	struct w83l785ts_data *data = dev_get_drvdata(dev);
+
+	if (type != hwmon_temp)
+		return -EOPNOTSUPP;
+
+	w83l785ts_update_device(data);
+
+	switch (attr) {
+	case hwmon_temp_input:
+		*val = TEMP_FROM_REG(data->temp[0]);
+		return 0;
+	case hwmon_temp_max:
+		*val = TEMP_FROM_REG(data->temp[1]);
+		return 0;
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static umode_t w83l785ts_is_visible(const void *data,
+				    enum hwmon_sensor_types type,
+				    u32 attr, int channel)
+{
+	if (type != hwmon_temp)
+		return 0;
+
+	switch (attr) {
+	case hwmon_temp_input:
+	case hwmon_temp_max:
+		return 0444;
+	default:
+		return 0;
+	}
+}
+
+static const struct hwmon_channel_info * const w83l785ts_info[] = {
+	HWMON_CHANNEL_INFO(temp, HWMON_T_INPUT | HWMON_T_MAX),
+	NULL
+};
+
+static const struct hwmon_ops w83l785ts_hwmon_ops = {
+	.is_visible = w83l785ts_is_visible,
+	.read = w83l785ts_read,
+};
+
+static const struct hwmon_chip_info w83l785ts_chip_info = {
+	.ops = &w83l785ts_hwmon_ops,
+	.info = w83l785ts_info,
+};
 
 /*
  * Real code
@@ -166,115 +254,25 @@ static int w83l785ts_probe(struct i2c_client *client)
 {
 	struct w83l785ts_data *data;
 	struct device *dev = &client->dev;
-	int err;
+	struct device *hwmon_dev;
 
 	data = devm_kzalloc_obj(dev, struct w83l785ts_data);
 	if (!data)
 		return -ENOMEM;
 
+	data->client = client;
 	i2c_set_clientdata(client, data);
-	mutex_init(&data->update_lock);
 
 	/*
 	 * Initialize the W83L785TS chip
 	 * Nothing yet, assume it is already started.
 	 */
 
-	err = device_create_file(dev, &sensor_dev_attr_temp1_input.dev_attr);
-	if (err)
-		return err;
-
-	err = device_create_file(dev, &sensor_dev_attr_temp1_max.dev_attr);
-	if (err)
-		goto exit_remove;
-
-	/* Register sysfs hooks */
-	data->hwmon_dev = hwmon_device_register(dev);
-	if (IS_ERR(data->hwmon_dev)) {
-		err = PTR_ERR(data->hwmon_dev);
-		goto exit_remove;
-	}
-
-	return 0;
-
-exit_remove:
-	device_remove_file(dev, &sensor_dev_attr_temp1_input.dev_attr);
-	device_remove_file(dev, &sensor_dev_attr_temp1_max.dev_attr);
-	return err;
-}
-
-static void w83l785ts_remove(struct i2c_client *client)
-{
-	struct w83l785ts_data *data = i2c_get_clientdata(client);
-
-	hwmon_device_unregister(data->hwmon_dev);
-	device_remove_file(&client->dev,
-			   &sensor_dev_attr_temp1_input.dev_attr);
-	device_remove_file(&client->dev,
-			   &sensor_dev_attr_temp1_max.dev_attr);
-}
-
-static u8 w83l785ts_read_value(struct i2c_client *client, u8 reg, u8 defval)
-{
-	int value, i;
-	struct device *dev;
-	const char *prefix;
-
-	/*
-	 * We might be called during detection, at which point the client
-	 * isn't yet fully initialized, so we can't use dev_dbg on it
-	 */
-	if (i2c_get_clientdata(client)) {
-		dev = &client->dev;
-		prefix = "";
-	} else {
-		dev = &client->adapter->dev;
-		prefix = "w83l785ts: ";
-	}
-
-	/*
-	 * Frequent read errors have been reported on Asus boards, so we
-	 * retry on read errors. If it still fails (unlikely), return the
-	 * default value requested by the caller.
-	 */
-	for (i = 1; i <= MAX_RETRIES; i++) {
-		value = i2c_smbus_read_byte_data(client, reg);
-		if (value >= 0) {
-			dev_dbg(dev, "%sRead 0x%02x from register 0x%02x.\n",
-				prefix, value, reg);
-			return value;
-		}
-		dev_dbg(dev, "%sRead failed, will retry in %d.\n", prefix, i);
-		msleep(i);
-	}
-
-	dev_err(dev, "%sCouldn't read value from register 0x%02x.\n", prefix,
-		reg);
-	return defval;
-}
-
-static struct w83l785ts_data *w83l785ts_update_device(struct device *dev)
-{
-	struct i2c_client *client = to_i2c_client(dev);
-	struct w83l785ts_data *data = i2c_get_clientdata(client);
-
-	mutex_lock(&data->update_lock);
-
-	if (!data->valid ||
-	    time_after64(get_jiffies_64(), data->last_updated + HZ * 2)) {
-		dev_dbg(&client->dev, "Updating w83l785ts data.\n");
-		data->temp[0] = w83l785ts_read_value(client,
-				W83L785TS_REG_TEMP, data->temp[0]);
-		data->temp[1] = w83l785ts_read_value(client,
-				W83L785TS_REG_TEMP_OVER, data->temp[1]);
-
-		data->last_updated = get_jiffies_64();
-		data->valid = true;
-	}
-
-	mutex_unlock(&data->update_lock);
-
-	return data;
+	hwmon_dev = devm_hwmon_device_register_with_info(dev, client->name,
+							 data,
+							 &w83l785ts_chip_info,
+							 NULL);
+	return PTR_ERR_OR_ZERO(hwmon_dev);
 }
 
 module_i2c_driver(w83l785ts_driver);
-- 
2.53.0

