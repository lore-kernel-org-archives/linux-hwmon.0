Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848556;
	b=hzPlRdVwWqLJ0uvC6RCWqE8P7nAawznA7bSm3WRleWWnqLIQ2RAFMQy5f3gGlNiLuzuA
	 EnCnKh/DG663haWcqUPV4eQVG3jsuETguWD1jOPhIMCtNehQ++qwFIoOeubmAA/mdJhuu
	 PZ42UGaN2xEutiV08cby2SfjStX9kWn4oSJg8BHMgzVpg7bXTIuxwYKFDyLrHEiEXjCem
	 sW/sY/OXbMkxYmAXcpb+ed2APoYikpQvPIdytg5+HLzFUrBi9emD3bnNHxZk4qAcR7QEQ
	 m9xlRKe3cM/vGj1f4oelhKoezWWe3cPSqsR5FACJmKxL2fJyYJoozkFfUlwhAS8f+KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=40xET7+pe1Hi6bbznyxsk9IB0vyRNXoc9ynhfarpiO0=;
	b=C8j6anjZf3hvW9GTx21Dx8cROZevdjRsx9wIY0fLA5puzpRKQryRze7JPgcsHmo5AfQi
	 YG0sEdWSLQ5nYDvu9xbvtYJiv6MuWwUCp1DV+zi+q+8ZGBS26EuTpzXm1pwMewXYnZKSW
	 jPyQU5Cleb18S7dKr+sMxKtAQEpOtlyDNfWbFjWwlsirqPUmptKnzy+UrEgdYziQtwL8A
	 EKzQ8m+wsvsKAy9ilH3nil9fZFcOBN8fvl6xdMpz149UnPa4fNp4Y/Wzz1xRu5BlIJat+
	 WWS0w5pixRyM2ruwW4rVmjH7h1wUGMzHgA8Z8fZpwsfCQLXbdolSQwKmEInazWEVVhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n1KIEQNs;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A52606A335
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 10:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36A52606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n1KIEQNs
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so19113775e9.1
        for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 02:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848554; x=1798453354; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=40xET7+pe1Hi6bbznyxsk9IB0vyRNXoc9ynhfarpiO0=;
        b=n1KIEQNsBxA6Y/cqlwDf8g5FKnzN4AzJKjNcDQOIu6SztsIVxa9TJ8+eZkHFn5IPzg
         rJciQd5dSo/LPatUt1bixcauO3smG04BGurqD+rGj1Xs22UgDn9IdGgSXmMk2HsEm4uo
         ZfnFZUpd7f7cb51Kkm5iHtDPpGPVz4C0KoTSt0sEqqUhfA1upFP7ySpD8v3OR8paNrMJ
         OP2fhXxDuuZtx2/6S7hhmkyC+OsBheFR8AZK6v6oJ9L5waUyUxf5ibRVZ4AX1V9sxJXr
         QkQYWmD4390vT9xjGfZrIfnhW4Cokv/mdGnaMq5I/hQMV+vQbB0FNUMvGndZ8vBpfPcf
         oY1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848554; x=1798453354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=40xET7+pe1Hi6bbznyxsk9IB0vyRNXoc9ynhfarpiO0=;
        b=2XL9h+dH5P3yaEhLBGD+uazC4raP/amigAmETy0rfM8qVEDOkw8NfaMahUFfuyt2Pd
         42JJ5MB/G95aXijjGXBAxEXe/D5n39q3kRDtraZKsK+0dPAfWtRoO2OIXq5xhOWY/Dd2
         4GbY4oEdOMK+uK8xJBnYFxRR9o/UhEv2f4O6ZPRZG4KFSE3wQaqujdwnA0idNudEdToz
         LRZK7e7UhBOgiAZkE/pogSEv6ANOP17MpRJRO6pkwjaKrry93VHXR4DsrfOc3igxjw+a
         ePNv4yzhAWv0Bu+tVRYiyEw8/JKmc43aKmYhX5Ch1nSsaM9da982y8lLq5BENvqLKwOD
         hN8A==
X-Gm-Message-State: AB4q+uFnUJPmGT3dEVx75C4UedQeXjvcInNTzXHcJ7i6qPhxEkWgGrPA
	7kOyZBh0jwxj11XbI5wLJdBucA7MN9HJIdX4eLkUjjybi2UTKdy/6P29+Mx4+G67
X-Gm-Gg: AZFdTZdw5yqBwO6Mz4n0V220bYL1peC39m3lAYfhZ7ibGhEd2ila0ESrGx0T/vsQTeN
	sjEn+IGkzD6rKkTC0D1PoiIqixCsqpW/ygOC4ffaGe9vjY9FKmmA7+emWyfxQu/XyBd1trxCKNg
	Ow+8Xfnpj4gTnBBnBdTK/fPa7CaJHNY+tUNpHacdPX7Y4dgRsU4uiTTFOuV0rfrWJ3GM1t2N/Zn
	6gHJpd11zxPmWMGEFFMBPM6uIJgSOhsSE32X8REhZi686OpxDcQMCqfcZPwLn+nOcdVQHM1IhCU
	F20pvu8N/gq/GMnRu/R/d4pWByqvdHg3HLyXgXlOd/IdqlXhtnIjCirQ9B/wJAzSUtqPSn4cKQ0
	kMW6GAKsoOzFIFPpmCjUDxiQUOw0T/KLHp6v8fMuGxAn3gSPykGL1P942blWvub/Y1GZRbof+hQ
	Yub0Cfrtso5A6tTEGDL9DeRV7o5/2jPn2ZSRECOyHQ1ib/TH8M8GtqPzFZTIRVNZHd/v+ALQrKK
	b2Lu5Nn14pYNovy0FmfqwGnrRrEm/FWSMYb0PvyoXOeSHigarf7o4eAOQmOI0ZQVaBSo+s1o+rY
	zwVjwbPmZ50KL//fufpQYMuqfsqxFVfSglUViIxrZ+739wsFvAZiy4DVoW3MopaPw5qst4OvdWG
	o1yVgoXjCkky1buifckHSj8XAi929F+4=
X-Received: by 2002:a05:600c:3b29:b0:4bd:9136:4190 with SMTP id 5b1f17b1804b1-4bdb2581150mr111023425e9.11.1797848554484;
        Mon, 21 Dec 2026 02:22:34 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm97838085e9.10.2026.12.21.02.22.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:22:34 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org
Subject: [PATCH 11/14] hwmon: (shtc1) Convert to hwmon_device_register_with_info()
Date: Mon, 21 Dec 2026 10:22:22 +0000
Message-ID: <20261221102225.3299763-12-killallthehumans@gmail.com>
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
    Not tested on real hardware, I don't have a SHTC1 or SHTC3.
    
    i2c-stub cannot do the plain I2C transfers this driver uses, so there
    is no module-tests script for it. Instead I tested it in QEMU with the
    chip instantiated on i2c-stub and a test-only stand-in that answers the
    driver's I2C transfers from an in-memory sensor. Attribute dumps are
    identical before and after this patch for several sensor values and
    for failing reads.

 drivers/hwmon/shtc1.c | 127 ++++++++++++++++++++++--------------------
 1 file changed, 68 insertions(+), 59 deletions(-)

diff --git a/drivers/hwmon/shtc1.c b/drivers/hwmon/shtc1.c
index b68431d9b2..5f7d4a9ca9 100644
--- a/drivers/hwmon/shtc1.c
+++ b/drivers/hwmon/shtc1.c
@@ -10,7 +10,6 @@
 #include <linux/slab.h>
 #include <linux/i2c.h>
 #include <linux/hwmon.h>
-#include <linux/hwmon-sysfs.h>
 #include <linux/err.h>
 #include <linux/delay.h>
 #include <linux/ktime.h>
@@ -54,7 +53,6 @@ enum shtcx_chips {
 
 struct shtc1_data {
 	struct i2c_client *client;
-	struct mutex update_lock;
 	bool valid;
 	ktime_t last_updated;
 
@@ -98,76 +96,89 @@ static int shtc1_update_values(struct i2c_client *client,
 	return 0;
 }
 
-/* sysfs attributes */
-static struct shtc1_data *shtc1_update_client(struct device *dev)
+static int shtc1_update_client(struct shtc1_data *data)
 {
-	struct shtc1_data *data = dev_get_drvdata(dev);
 	struct i2c_client *client = data->client;
 	unsigned char buf[SHTC1_RESPONSE_LENGTH];
 	int val;
-	int ret = 0;
-
-	mutex_lock(&data->update_lock);
-
-	if (!data->valid ||
-	    ktime_after(ktime_get(), ktime_add_ms(data->last_updated, 100))) {
-		ret = shtc1_update_values(client, data, buf, sizeof(buf));
-		if (ret)
-			goto out;
-
-		/*
-		 * From datasheet:
-		 * T = -45 + 175 * ST / 2^16
-		 * RH = 100 * SRH / 2^16
-		 *
-		 * Adapted for integer fixed point (3 digit) arithmetic.
-		 */
-		val = be16_to_cpup((__be16 *)buf);
-		data->temperature = ((21875 * val) >> 13) - 45000;
-		val = be16_to_cpup((__be16 *)(buf + 3));
-		data->humidity = ((12500 * val) >> 13);
-
-		data->last_updated = ktime_get();
-		data->valid = true;
-	}
+	int ret;
 
-out:
-	mutex_unlock(&data->update_lock);
+	if (data->valid &&
+	    !ktime_after(ktime_get(), ktime_add_ms(data->last_updated, 100)))
+		return 0;
 
-	return ret == 0 ? data : ERR_PTR(ret);
-}
+	ret = shtc1_update_values(client, data, buf, sizeof(buf));
+	if (ret)
+		return ret;
 
-static ssize_t temp1_input_show(struct device *dev,
-				struct device_attribute *attr,
-				char *buf)
-{
-	struct shtc1_data *data = shtc1_update_client(dev);
-	if (IS_ERR(data))
-		return PTR_ERR(data);
+	/*
+	 * From datasheet:
+	 * T = -45 + 175 * ST / 2^16
+	 * RH = 100 * SRH / 2^16
+	 *
+	 * Adapted for integer fixed point (3 digit) arithmetic.
+	 */
+	val = be16_to_cpup((__be16 *)buf);
+	data->temperature = ((21875 * val) >> 13) - 45000;
+	val = be16_to_cpup((__be16 *)(buf + 3));
+	data->humidity = ((12500 * val) >> 13);
 
-	return sprintf(buf, "%d\n", data->temperature);
+	data->last_updated = ktime_get();
+	data->valid = true;
+
+	return 0;
 }
 
-static ssize_t humidity1_input_show(struct device *dev,
-				    struct device_attribute *attr, char *buf)
+static int shtc1_read(struct device *dev, enum hwmon_sensor_types type,
+		      u32 attr, int channel, long *val)
 {
-	struct shtc1_data *data = shtc1_update_client(dev);
-	if (IS_ERR(data))
-		return PTR_ERR(data);
+	struct shtc1_data *data = dev_get_drvdata(dev);
+	int ret;
 
-	return sprintf(buf, "%d\n", data->humidity);
+	ret = shtc1_update_client(data);
+	if (ret)
+		return ret;
+
+	switch (type) {
+	case hwmon_temp:
+		*val = data->temperature;
+		return 0;
+	case hwmon_humidity:
+		*val = data->humidity;
+		return 0;
+	default:
+		return -EOPNOTSUPP;
+	}
 }
 
-static DEVICE_ATTR_RO(temp1_input);
-static DEVICE_ATTR_RO(humidity1_input);
+static umode_t shtc1_is_visible(const void *data, enum hwmon_sensor_types type,
+				u32 attr, int channel)
+{
+	switch (type) {
+	case hwmon_temp:
+		return attr == hwmon_temp_input ? 0444 : 0;
+	case hwmon_humidity:
+		return attr == hwmon_humidity_input ? 0444 : 0;
+	default:
+		return 0;
+	}
+}
 
-static struct attribute *shtc1_attrs[] = {
-	&dev_attr_temp1_input.attr,
-	&dev_attr_humidity1_input.attr,
+static const struct hwmon_channel_info * const shtc1_info[] = {
+	HWMON_CHANNEL_INFO(temp, HWMON_T_INPUT),
+	HWMON_CHANNEL_INFO(humidity, HWMON_H_INPUT),
 	NULL
 };
 
-ATTRIBUTE_GROUPS(shtc1);
+static const struct hwmon_ops shtc1_hwmon_ops = {
+	.is_visible = shtc1_is_visible,
+	.read = shtc1_read,
+};
+
+static const struct hwmon_chip_info shtc1_chip_info = {
+	.ops = &shtc1_hwmon_ops,
+	.info = shtc1_info,
+};
 
 static void shtc1_select_command(struct shtc1_data *data)
 {
@@ -237,12 +248,10 @@ static int shtc1_probe(struct i2c_client *client)
 	data->high_precision = !of_property_read_bool(np, "sensirion,low-precision");
 
 	shtc1_select_command(data);
-	mutex_init(&data->update_lock);
 
-	hwmon_dev = devm_hwmon_device_register_with_groups(dev,
-							   client->name,
-							   data,
-							   shtc1_groups);
+	hwmon_dev = devm_hwmon_device_register_with_info(dev, client->name,
+							 data, &shtc1_chip_info,
+							 NULL);
 	if (IS_ERR(hwmon_dev))
 		dev_dbg(dev, "unable to register hwmon device\n");
 
-- 
2.53.0

