Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848552;
	b=a8y7+KYnfhN2INQGPHDJK8FlPp4JpsgMWjJkMnInhQD+UeUU7/YItz2fKaucqOWyYUcC
	 UT8u7QlcYT//vwPde6u3fEa6nnQs9Kt68CrVgbUVCCzOEh7J8ABT2w2z4ZsMA/u8mkMFM
	 JwzHFUCc8FELNlnOW1t2JjFfsJ4ST/EtJZXPo8ATj6+JO45TvyQAwD/hf+QfqNVnW+7d3
	 7gO4ZSUId910iSfof/pJ3CK4cjUxHAuoGWhTtKMiEFVrUaGPDtZWdk22Mrs0g+ksNvGej
	 Hd+0TAmnNV6U9gI3s/eCT8CFY8723RsrZrtaQToZRR+sgam/SPFtl2KDxH6Slw+tZ6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7KeAn+TwQVHPYWG8p7Qg1sIT1+R2t1pPwpmfhQkEbWg=;
	b=o7ylQZjb3Fy9ZzxewUPBNax24L1wGXq3EQhGFYojJfKx6e+IS1XEjWWkooe1n0yNukmz
	 Sc2KwM341LlhScBv3Xum6RlGzS0PkXbDHzfQKSar4W4Vkc3cQw9IGiKehwwag4FzHT7MN
	 zVFYGq/P4vapfKnkk9JaidX3Btb5D5raAkujoOywrumSsSMMXAbDjTNb9HVXSov0aNfDF
	 mnUJGHFW6CifrR6+Q/Y/axouH1eD5BDTXttgwEvTt20PFJvtKq+hI2JoQCYLPW/JhkLIY
	 FYC0eevfBMHu3mlSq3fWsVkH1+dxq/e3p3xLWMzXHcrzVQNy4e5oEaYrsiaQW5jyrcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JnP8626b;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DACB606A332
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 10:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DACB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JnP8626b
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd81927addso31336435e9.2
        for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 02:22:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848550; x=1798453350; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7KeAn+TwQVHPYWG8p7Qg1sIT1+R2t1pPwpmfhQkEbWg=;
        b=JnP8626bjnpgRqHilBKZNX+xSwRmWxTZPRWffXbrtJulDSEjpJx8hEudUkY8PAcnHE
         3l5Jlr/8H0FBYZgHk6BuJKcIFm3QBg+AZ18mRHCSuCvJbtr+4h7utgjVqpudU/7f2lV6
         uhCpEWQjMPlvRQqTjxGiB3XqFInE9kIkWb6M/nNKNIZ1EyxOFrpnlnLbTN9qklpc/AqQ
         r1H0HFB8poG48FCD5kmJmxmEffhAwAqyqjT2F6TitNLNanocOJ4G4FyCFH1QO6LFVd6+
         joHi+kMABw0pAGB377O/yxUoD94UPNfmNc9LBkPecr3UWY7b6ay6n/7g695B+7W6OG4b
         q6hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848550; x=1798453350;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7KeAn+TwQVHPYWG8p7Qg1sIT1+R2t1pPwpmfhQkEbWg=;
        b=G84Xwnfr9ZgMnHOul0M30oe7Yolla9l4Rdt2qyZ8224J6cJFgaxj97pZbm4jjxHXkh
         rL3bgOuGx7VltkiBfGZXYWWqpT2XjfHYwKgacQfxyJiCyMpx1vHTWr2IuR/WsnCro2E5
         atQFJJLDqiaPRYsSatIE88NGFG+W4c6XVQJbIpb6PeCTdbN2r8hnpOvIveVFyoh41Mdb
         r1BFkR+yaJAFPOYX3iR7H6g2jLJp/EAWdtaBHGPeTfdU48ZgHqyi/p1bZwwXYSgik8bD
         Dmd28/95lFNRCiCXLHdnRfmfCfH+6O2txTvNiOOLpkgQ5NZmRHXEV6JogSP8e6+0pQa9
         POiw==
X-Gm-Message-State: AB4q+uE2lhJOBBQmixoWo+eajabuqpll4vqSoUtEp2AOVj5yIdRq3hLR
	+NoxGDyZHwfw7e0XOgJp2e1cr0+44Q+/pNXdg6bQIRzZmjczoOjgLEuqe6xukQLq
X-Gm-Gg: AZFdTZeb0S+WS0xmIzX/DFApPcjn5QYkYiap/IoMkwjtBZuWSFgzkvjzfGodEZII4Ql
	g4WWisWdJzLqtaHnkJOtgd0FzFiFQeVxHfyk9DUrqGjrTpvIZdnq5qAyv4I9yFVrlHoIeNTQGEx
	s8xbruaa/k18N1dJzj8bxt+qwtPqBk8X4eXxk7qQXul345nf9AEBoZPV0ewzkEfY5efHzK7Cybt
	Z4FaChbXZR/f1bjDPPYMQkY+FU749ox4VmenK5a6s82lBqkwj4iCIqBjO7GcX5BqiZh9aEDYQ9s
	JxUfns8a9G2ZH43wLNE4n4CHpNWJEbxCjmqOu3ksymOCMUEwLQSkXj4F0XdU/zm3yPjjkgfi5cV
	5Kv3yFoh1qh5r2P5Tsb5YLYblM9XlxUOS59iE5psjff8mbw+H6G7sAF2pb5IJJ8Dlss++pI4C4i
	XhULiwNID92Ai1nUaFR9BRHZX9cozaBvW71DYn45O4CG1pX53AW8GTqYK1Y4M5QwYvlnhdH5MkX
	a2km3JSuAqQUtfIDm1BUh6YNv4J3iDiQwXdpRcVonXE4Y3p3lTjTWSkGbuxAz2hRbqtntOnJmg2
	pocuNC5cZWsF5Mu3fEfww0gJP0yFsfV6XPMT2i/eE82XNUCv7sDIW+oAGwvIaj9GZ790l9Z2vBf
	6nSg2z7Qu4ofREaEBoeuj9+lRdlHSw7JzzSnXSkDS0HH61VDE7q7u
X-Received: by 2002:a05:600c:a010:b0:4a2:677:ad8e with SMTP id 5b1f17b1804b1-4bdb257db71mr106882445e9.34.1797848550239;
        Mon, 21 Dec 2026 02:22:30 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm97838085e9.10.2026.12.21.02.22.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:22:29 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org
Subject: [PATCH 05/14] hwmon: (ltc4151) Convert to hwmon_device_register_with_info()
Date: Mon, 21 Dec 2026 10:22:16 +0000
Message-ID: <20261221102225.3299763-6-killallthehumans@gmail.com>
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

Register in1_input, in2_input and curr1_input through the
hwmon_device_register_with_info() API instead of the driver's own sysfs
attributes.

The hwmon core serializes the read callback, which covers the register
cache update that the driver's own mutex protected, so drop the mutex.

The attribute names, permissions and values do not change.

Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---

Notes:
    Not tested on real hardware, I don't have a LTC4151.
    
    Tested in QEMU with i2c-stub:
    
    - module-test.sh ltc4151 passes before and after this patch. I wrote a script for it:
      https://github.com/groeck/module-tests/pull/3
    
    - I also dumped every attribute before and after the patch and wrote a
      set of values to each writable one. The results are identical.

 drivers/hwmon/ltc4151.c | 147 +++++++++++++++++++++++-----------------
 1 file changed, 84 insertions(+), 63 deletions(-)

diff --git a/drivers/hwmon/ltc4151.c b/drivers/hwmon/ltc4151.c
index 91eb7b1df8..db9407b1a1 100644
--- a/drivers/hwmon/ltc4151.c
+++ b/drivers/hwmon/ltc4151.c
@@ -22,7 +22,6 @@
 #include <linux/slab.h>
 #include <linux/i2c.h>
 #include <linux/hwmon.h>
-#include <linux/hwmon-sysfs.h>
 #include <linux/ktime.h>
 
 /* chip registers */
@@ -36,7 +35,6 @@
 struct ltc4151_data {
 	struct i2c_client *client;
 
-	struct mutex update_lock;
 	bool valid;
 	ktime_t last_updated;
 	unsigned int shunt; /* in micro ohms */
@@ -45,45 +43,38 @@ struct ltc4151_data {
 	u8 regs[6];
 };
 
-static struct ltc4151_data *ltc4151_update_device(struct device *dev)
+static int ltc4151_update_device(struct ltc4151_data *data)
 {
-	struct ltc4151_data *data = dev_get_drvdata(dev);
 	struct i2c_client *client = data->client;
-	struct ltc4151_data *ret = data;
-
-	mutex_lock(&data->update_lock);
+	int i;
 
 	/*
 	 * The chip's A/D updates 6 times per second
 	 * (Conversion Rate 6 - 9 Hz)
 	 */
-	if (ktime_after(ktime_get(),
-			ktime_add_ns(data->last_updated, NSEC_PER_SEC / 6)) ||
-	    !data->valid) {
-		int i;
-
-		dev_dbg(&client->dev, "Starting ltc4151 update\n");
-
-		/* Read all registers */
-		for (i = 0; i < ARRAY_SIZE(data->regs); i++) {
-			int val;
-
-			val = i2c_smbus_read_byte_data(client, i);
-			if (unlikely(val < 0)) {
-				dev_dbg(dev,
-					"Failed to read ADC value: error %d\n",
-					val);
-				ret = ERR_PTR(val);
-				goto abort;
-			}
-			data->regs[i] = val;
+	if (data->valid &&
+	    !ktime_after(ktime_get(),
+			 ktime_add_ns(data->last_updated, NSEC_PER_SEC / 6)))
+		return 0;
+
+	dev_dbg(&client->dev, "Starting ltc4151 update\n");
+
+	/* Read all registers */
+	for (i = 0; i < ARRAY_SIZE(data->regs); i++) {
+		int val;
+
+		val = i2c_smbus_read_byte_data(client, i);
+		if (unlikely(val < 0)) {
+			dev_dbg(&client->dev,
+				"Failed to read ADC value: error %d\n", val);
+			return val;
 		}
-		data->last_updated = ktime_get();
-		data->valid = true;
+		data->regs[i] = val;
 	}
-abort:
-	mutex_unlock(&data->update_lock);
-	return ret;
+	data->last_updated = ktime_get();
+	data->valid = true;
+
+	return 0;
 }
 
 /* Return the voltage from the given register in mV */
@@ -119,42 +110,72 @@ static int ltc4151_get_value(struct ltc4151_data *data, u8 reg)
 	return val;
 }
 
-static ssize_t ltc4151_value_show(struct device *dev,
-				  struct device_attribute *da, char *buf)
+static int ltc4151_read(struct device *dev, enum hwmon_sensor_types type,
+			u32 attr, int channel, long *val)
 {
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(da);
-	struct ltc4151_data *data = ltc4151_update_device(dev);
-	int value;
+	struct ltc4151_data *data = dev_get_drvdata(dev);
+	u8 reg;
+	int ret;
+
+	switch (type) {
+	case hwmon_in:
+		if (attr != hwmon_in_input)
+			return -EOPNOTSUPP;
+		reg = channel == 1 ? LTC4151_VIN_H : LTC4151_ADIN_H;
+		break;
+	case hwmon_curr:
+		if (attr != hwmon_curr_input)
+			return -EOPNOTSUPP;
+		reg = LTC4151_SENSE_H;
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
 
-	if (IS_ERR(data))
-		return PTR_ERR(data);
+	ret = ltc4151_update_device(data);
+	if (ret)
+		return ret;
 
-	value = ltc4151_get_value(data, attr->index);
-	return sysfs_emit(buf, "%d\n", value);
+	*val = (int)ltc4151_get_value(data, reg);
+	return 0;
 }
 
-/*
- * Input voltages.
- */
-static SENSOR_DEVICE_ATTR_RO(in1_input, ltc4151_value, LTC4151_VIN_H);
-static SENSOR_DEVICE_ATTR_RO(in2_input, ltc4151_value, LTC4151_ADIN_H);
-
-/* Currents (via sense resistor) */
-static SENSOR_DEVICE_ATTR_RO(curr1_input, ltc4151_value, LTC4151_SENSE_H);
+static umode_t ltc4151_is_visible(const void *data,
+				  enum hwmon_sensor_types type,
+				  u32 attr, int channel)
+{
+	switch (type) {
+	case hwmon_in:
+		if (attr == hwmon_in_input && channel > 0)
+			return 0444;
+		return 0;
+	case hwmon_curr:
+		if (attr == hwmon_curr_input)
+			return 0444;
+		return 0;
+	default:
+		return 0;
+	}
+}
 
-/*
- * Finally, construct an array of pointers to members of the above objects,
- * as required for sysfs_create_group()
- */
-static struct attribute *ltc4151_attrs[] = {
-	&sensor_dev_attr_in1_input.dev_attr.attr,
-	&sensor_dev_attr_in2_input.dev_attr.attr,
+static const struct hwmon_channel_info * const ltc4151_info[] = {
+	HWMON_CHANNEL_INFO(in,
+			   HWMON_I_INPUT,	/* dummy, skipped in is_visible */
+			   HWMON_I_INPUT,
+			   HWMON_I_INPUT),
+	HWMON_CHANNEL_INFO(curr, HWMON_C_INPUT),
+	NULL
+};
 
-	&sensor_dev_attr_curr1_input.dev_attr.attr,
+static const struct hwmon_ops ltc4151_hwmon_ops = {
+	.is_visible = ltc4151_is_visible,
+	.read = ltc4151_read,
+};
 
-	NULL,
+static const struct hwmon_chip_info ltc4151_chip_info = {
+	.ops = &ltc4151_hwmon_ops,
+	.info = ltc4151_info,
 };
-ATTRIBUTE_GROUPS(ltc4151);
 
 static int ltc4151_probe(struct i2c_client *client)
 {
@@ -181,11 +202,11 @@ static int ltc4151_probe(struct i2c_client *client)
 	data->shunt = shunt;
 
 	data->client = client;
-	mutex_init(&data->update_lock);
 
-	hwmon_dev = devm_hwmon_device_register_with_groups(dev, client->name,
-							   data,
-							   ltc4151_groups);
+	hwmon_dev = devm_hwmon_device_register_with_info(dev, client->name,
+							 data,
+							 &ltc4151_chip_info,
+							 NULL);
 	return PTR_ERR_OR_ZERO(hwmon_dev);
 }
 
-- 
2.53.0

