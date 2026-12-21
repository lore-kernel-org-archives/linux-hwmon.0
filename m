Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848555;
	b=BhNjA/NOOshWDS/ibhU+38gHL9yMZsf+qoZPKdTpqljGHJwAxUpXaO0YzmBloUryEPDu
	 KS4XEM3MGMCeZflaSByIvwEbAX9+azo50eRBo3uR9a7w+VaL8XYe4wiHyM7bU1xpIA1LC
	 mYQOW7dkAPZC6mY8Ad8wNvTwhSBW1yt5u+XvOmSgXdG4DCN+fV96AN//x4s1oqYtNk6Tr
	 FL84t1VGJC2yMJbfWfc1PtTaGhhwXm3elUqmVIWwxvy5/MJvJJUb3f9fUmcG8MVuzgFBB
	 1lEkvIEgWoS7OIecV0bNrMpO9f2e7+ALIjxjeaovXXeo1Mh6MazJ3gGrYGmapFcA91g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B/bZ1KHviewK/Y07Rpzk3Jna0OhKT6dmxe4BmbqNACE=;
	b=3N/hJV/r/B8ke1l33JjpV6miV023ZB1/VAcum2A6WMdbLsbWX8iba5f8FKmKiJZv3TZL
	 WoUN1q+F2DjS0M7hdeTV0cos5Fd4J6C/uVBOp3ig3I4lCgxOYyJ11FImN51gDNznxevvX
	 eD+Z7KiglDO3fbxzgqU5MfsxhBrJXQEb3cPYE0zFYyr0LbpWct3dvYzIoUL2zC8+n2YMZ
	 pLQlrJlKP7ipuyjZaJ3rXqLL+k+pHpiFCOf/B03qvQIB5Sz7X39d/8xI7kuvm0T+k78qr
	 HFQOi8YyiUrAew5KQwXy0ZZA52G/19dAdjd0MoYMVFk3E/w+Nnv32TMyXk9rVjdSJ5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GZEwz8Z9;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E8D606A334
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 10:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17E8D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GZEwz8Z9
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd84544573so29985485e9.0
        for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 02:22:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848553; x=1798453353; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B/bZ1KHviewK/Y07Rpzk3Jna0OhKT6dmxe4BmbqNACE=;
        b=GZEwz8Z9DRWFFwLV3WKKi9tjKx4Oa4lO6+8qz+td9lu+oEtxBwig3IVKJ6M+i26QF8
         aWtB2dj/RjkhZLtmd0OZ7sqgl8U0TOmc7VMXAg+GU8dYRljJ96aat9v8wwEIxLjmB9eO
         TKZ+/P/h9owm8qeWsVx46rWQ5a9CpshUuoofja5mRPZjpSNBrU6rbEy2M+wNzNeMk6vV
         0U0ARaLOlwn0YscyZnIgFGbrXgJ7/UhGUkycy3c0XnK5lCk4B09OillpAKXftx2vWOGD
         aXpuYQTrpkax2esAyy1bXyARE03b/i3zc0MTpjOUhYCehxkAVfeIerpCZUIZ0IXHZFpN
         Fz1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848553; x=1798453353;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B/bZ1KHviewK/Y07Rpzk3Jna0OhKT6dmxe4BmbqNACE=;
        b=fQU3QfYm619ZH8IoPa6wWMelnxBzqBSa7qDFgNuQgNWi5IRXNoCnXNePEfKiKG3fKM
         lhnyT4EJMyXmA6H+A0kppG/sDXfvYW8X/N7pgcQ2eA9UZV2s3fkkWxsl+RL5iV7I2ieO
         tbG/KQW6+0tCaxQR/u1CV4Y5mYFPz00kxxlhLr52dYRWgK0stCsANJQ+SLu0DPtdl2Ld
         nqEaD5bvSlUngRnQ0zH4QI4B9rnpSlIGaATpZfN4HKtag1gemVJQT7KQqZ5/0ygL7Y8Q
         m6XBq3nfR5r5Ak5k1nOVTE6jKB1WYc+zTcUhjRUlpvjtsbXZuQNKAlskC0KRJKFENeam
         c1PQ==
X-Gm-Message-State: AB4q+uHNAIpxS/oZCTNoEw/lGMvpqvPmGYrX4euCTTPnG0HrpD0XeDr6
	0PaZU47rIy5BtYpeCLtJ6oGSrTh8QEG3uybioTnefhu9WeJOadcCpLbBR1ghccZO
X-Gm-Gg: AZFdTZe1jNPfXt07gOURyT9DsRY3sn3BebyIyZnbzblTVApaEu2ZrBMaeTFe1g0hbiN
	1yjOYkg9beOkZoAD0NQQnOUVLWAjoDyPXdGACAx3NZiVhkgk6TBarfS4HmpOjiQ2jKBMuuQHCQz
	I0BT4gt5DqeBYCJ76qKHzKTiuIOUdbvP5s/WGihvDz3xtEdvvQd5lwao0N+jL0BchzYZ5aofeE6
	bnc750yY3GUNOXWjQ2l4qh6BFaUWxmnDdmwiLkYIXnPoV/d53MkYaAiiT0s/byOnIq3ZTBqFi3l
	m6m8K03UR8wGH/2/J/Ipfq7T364t/p+UvG1lGQq7eMEiU0BCSXpqOS+OHF7LSV6q7H8LmCvK1EJ
	ztNWrAMYZ+bHRNwhT+ST+EC0sZUIBgVfmZz7qMZFGx8wWAZx+YWFvoBR+Q+DNBbfSw3NXycRgXj
	qcthCQiYWharR7P7mvAoQGAMXa2u4ETzyM/jrUsmMb2oZiFS98rAKVqlmhyt70nGGCxSiIkRm/Y
	7aqoN4Io92SvJkoF4GdwAbTw9j74Sz8EBhsqwBO6qQpgEZZTRwS/I7f4x94dNE3FwxFsMbBgC7M
	dH0KHg30p86prTwR5pFVbhov6i5uZXWr1dO9aktTBIfHUXdhapc9aWq6KfXuTOs841KZP09QhJa
	X31Ze+lhv+mFEmUPQU18ghwdHvTurHfI=
X-Received: by 2002:a05:600c:4e54:b0:4bd:afed:266f with SMTP id 5b1f17b1804b1-4bdb2546ce7mr107728135e9.15.1797848553283;
        Mon, 21 Dec 2026 02:22:33 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm97838085e9.10.2026.12.21.02.22.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:22:33 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org
Subject: [PATCH 09/14] hwmon: (ltc4215) Convert to hwmon_device_register_with_info()
Date: Mon, 21 Dec 2026 10:22:20 +0000
Message-ID: <20261221102225.3299763-10-killallthehumans@gmail.com>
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

Register curr1_input, power1_input, in1_input, in2_input and their
alarms through the hwmon_device_register_with_info() API instead of the
driver's own sysfs attributes.

The hwmon core serializes the read callback, which covers the register
cache update that the driver's own mutex protected, so drop the mutex.
Each attribute read now updates the register cache once, where
power1_input updated it twice.

The attribute names, permissions and values do not change.

Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---

Notes:
    Not tested on real hardware, I don't have a LTC4215.
    
    Tested in QEMU with i2c-stub:
    
    - module-test.sh ltc4215 passes before and after this patch. I wrote a script for it:
      https://github.com/groeck/module-tests/pull/3
    
    - I also dumped every attribute before and after the patch and wrote a
      set of values to each writable one. The results are identical.

 drivers/hwmon/ltc4215.c | 226 +++++++++++++++++++++-------------------
 1 file changed, 117 insertions(+), 109 deletions(-)

diff --git a/drivers/hwmon/ltc4215.c b/drivers/hwmon/ltc4215.c
index 29f08a172d..a79464a394 100644
--- a/drivers/hwmon/ltc4215.c
+++ b/drivers/hwmon/ltc4215.c
@@ -11,11 +11,11 @@
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/init.h>
+#include <linux/bitops.h>
 #include <linux/err.h>
 #include <linux/slab.h>
 #include <linux/i2c.h>
 #include <linux/hwmon.h>
-#include <linux/hwmon-sysfs.h>
 #include <linux/ktime.h>
 
 /* Here are names of the chip's registers (a.k.a. commands) */
@@ -32,7 +32,6 @@ enum ltc4215_cmd {
 struct ltc4215_data {
 	struct i2c_client *client;
 
-	struct mutex update_lock;
 	bool valid;
 	ktime_t last_updated;
 
@@ -40,43 +39,35 @@ struct ltc4215_data {
 	u8 regs[7];
 };
 
-static struct ltc4215_data *ltc4215_update_device(struct device *dev)
+static void ltc4215_update_device(struct ltc4215_data *data)
 {
-	struct ltc4215_data *data = dev_get_drvdata(dev);
 	struct i2c_client *client = data->client;
 	s32 val;
 	int i;
 
-	mutex_lock(&data->update_lock);
-
 	/* The chip's A/D updates 10 times per second */
-	if (ktime_after(ktime_get(), ktime_add_ms(data->last_updated, 100)) ||
-	    !data->valid) {
-
-		dev_dbg(&client->dev, "Starting ltc4215 update\n");
-
-		/* Read all registers */
-		for (i = 0; i < ARRAY_SIZE(data->regs); i++) {
-			val = i2c_smbus_read_byte_data(client, i);
-			if (unlikely(val < 0))
-				data->regs[i] = 0;
-			else
-				data->regs[i] = val;
-		}
-
-		data->last_updated = ktime_get();
-		data->valid = true;
+	if (data->valid &&
+	    !ktime_after(ktime_get(), ktime_add_ms(data->last_updated, 100)))
+		return;
+
+	dev_dbg(&client->dev, "Starting ltc4215 update\n");
+
+	/* Read all registers */
+	for (i = 0; i < ARRAY_SIZE(data->regs); i++) {
+		val = i2c_smbus_read_byte_data(client, i);
+		if (unlikely(val < 0))
+			data->regs[i] = 0;
+		else
+			data->regs[i] = val;
 	}
 
-	mutex_unlock(&data->update_lock);
-
-	return data;
+	data->last_updated = ktime_get();
+	data->valid = true;
 }
 
 /* Return the voltage from the given register in millivolts */
-static int ltc4215_get_voltage(struct device *dev, u8 reg)
+static int ltc4215_get_voltage(struct ltc4215_data *data, u8 reg)
 {
-	struct ltc4215_data *data = ltc4215_update_device(dev);
 	const u8 regval = data->regs[reg];
 	u32 voltage = 0;
 
@@ -106,10 +97,8 @@ static int ltc4215_get_voltage(struct device *dev, u8 reg)
 }
 
 /* Return the current from the sense resistor in mA */
-static unsigned int ltc4215_get_current(struct device *dev)
+static unsigned int ltc4215_get_current(struct ltc4215_data *data)
 {
-	struct ltc4215_data *data = ltc4215_update_device(dev);
-
 	/*
 	 * The strange looking conversions that follow are fixed-point
 	 * math, since we cannot do floating point in the kernel.
@@ -134,90 +123,109 @@ static unsigned int ltc4215_get_current(struct device *dev)
 	return curr;
 }
 
-static ssize_t ltc4215_voltage_show(struct device *dev,
-				    struct device_attribute *da, char *buf)
-{
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(da);
-	const int voltage = ltc4215_get_voltage(dev, attr->index);
-
-	return sysfs_emit(buf, "%d\n", voltage);
-}
-
-static ssize_t ltc4215_current_show(struct device *dev,
-				    struct device_attribute *da, char *buf)
+static int ltc4215_read(struct device *dev, enum hwmon_sensor_types type,
+			u32 attr, int channel, long *val)
 {
-	const unsigned int curr = ltc4215_get_current(dev);
-
-	return sysfs_emit(buf, "%u\n", curr);
-}
-
-static ssize_t ltc4215_power_show(struct device *dev,
-				  struct device_attribute *da, char *buf)
-{
-	const unsigned int curr = ltc4215_get_current(dev);
-	const int output_voltage = ltc4215_get_voltage(dev, LTC4215_ADIN);
-
-	/* current in mA * voltage in mV == power in uW */
-	const unsigned int power = abs(output_voltage * curr);
-
-	return sysfs_emit(buf, "%u\n", power);
+	struct ltc4215_data *data = dev_get_drvdata(dev);
+	unsigned int curr, power;
+	int output_voltage;
+	u8 status;
+
+	ltc4215_update_device(data);
+	status = data->regs[LTC4215_STATUS];
+
+	switch (type) {
+	case hwmon_curr:
+		switch (attr) {
+		case hwmon_curr_input:
+			*val = ltc4215_get_current(data);
+			return 0;
+		case hwmon_curr_max_alarm:
+			*val = !!(status & BIT(2));
+			return 0;
+		default:
+			return -EOPNOTSUPP;
+		}
+	case hwmon_power:
+		if (attr != hwmon_power_input)
+			return -EOPNOTSUPP;
+		curr = ltc4215_get_current(data);
+		output_voltage = ltc4215_get_voltage(data, LTC4215_ADIN);
+		/* current in mA * voltage in mV == power in uW */
+		power = abs(output_voltage * curr);
+		*val = power;
+		return 0;
+	case hwmon_in:
+		switch (attr) {
+		case hwmon_in_input:
+			*val = ltc4215_get_voltage(data, channel == 1 ?
+						   LTC4215_ADIN :
+						   LTC4215_SOURCE);
+			return 0;
+		case hwmon_in_max_alarm:
+			*val = !!(status & BIT(0));
+			return 0;
+		case hwmon_in_min_alarm:
+			*val = !!(status & (channel == 1 ? BIT(1) : BIT(3)));
+			return 0;
+		default:
+			return -EOPNOTSUPP;
+		}
+	default:
+		return -EOPNOTSUPP;
+	}
 }
 
-static ssize_t ltc4215_alarm_show(struct device *dev,
-				  struct device_attribute *da, char *buf)
+static umode_t ltc4215_is_visible(const void *data,
+				  enum hwmon_sensor_types type,
+				  u32 attr, int channel)
 {
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(da);
-	struct ltc4215_data *data = ltc4215_update_device(dev);
-	const u8 reg = data->regs[LTC4215_STATUS];
-	const u32 mask = attr->index;
-
-	return sysfs_emit(buf, "%u\n", !!(reg & mask));
+	switch (type) {
+	case hwmon_curr:
+		switch (attr) {
+		case hwmon_curr_input:
+		case hwmon_curr_max_alarm:
+			return 0444;
+		default:
+			return 0;
+		}
+	case hwmon_power:
+		return attr == hwmon_power_input ? 0444 : 0;
+	case hwmon_in:
+		switch (attr) {
+		case hwmon_in_input:
+		case hwmon_in_min_alarm:
+			return channel ? 0444 : 0;
+		case hwmon_in_max_alarm:
+			return channel == 1 ? 0444 : 0;
+		default:
+			return 0;
+		}
+	default:
+		return 0;
+	}
 }
 
-/*
- * These macros are used below in constructing device attribute objects
- * for use with sysfs_create_group() to make a sysfs device file
- * for each register.
- */
-
-/* Construct a sensor_device_attribute structure for each register */
-
-/* Current */
-static SENSOR_DEVICE_ATTR_RO(curr1_input, ltc4215_current, 0);
-static SENSOR_DEVICE_ATTR_RO(curr1_max_alarm, ltc4215_alarm, 1 << 2);
-
-/* Power (virtual) */
-static SENSOR_DEVICE_ATTR_RO(power1_input, ltc4215_power, 0);
-
-/* Input Voltage */
-static SENSOR_DEVICE_ATTR_RO(in1_input, ltc4215_voltage, LTC4215_ADIN);
-static SENSOR_DEVICE_ATTR_RO(in1_max_alarm, ltc4215_alarm, 1 << 0);
-static SENSOR_DEVICE_ATTR_RO(in1_min_alarm, ltc4215_alarm, 1 << 1);
-
-/* Output Voltage */
-static SENSOR_DEVICE_ATTR_RO(in2_input, ltc4215_voltage, LTC4215_SOURCE);
-static SENSOR_DEVICE_ATTR_RO(in2_min_alarm, ltc4215_alarm, 1 << 3);
-
-/*
- * Finally, construct an array of pointers to members of the above objects,
- * as required for sysfs_create_group()
- */
-static struct attribute *ltc4215_attrs[] = {
-	&sensor_dev_attr_curr1_input.dev_attr.attr,
-	&sensor_dev_attr_curr1_max_alarm.dev_attr.attr,
-
-	&sensor_dev_attr_power1_input.dev_attr.attr,
-
-	&sensor_dev_attr_in1_input.dev_attr.attr,
-	&sensor_dev_attr_in1_max_alarm.dev_attr.attr,
-	&sensor_dev_attr_in1_min_alarm.dev_attr.attr,
+static const struct hwmon_channel_info * const ltc4215_info[] = {
+	HWMON_CHANNEL_INFO(curr, HWMON_C_INPUT | HWMON_C_MAX_ALARM),
+	HWMON_CHANNEL_INFO(power, HWMON_P_INPUT),
+	/* in1 is the input voltage (ADIN), in2 the output voltage (SOURCE) */
+	HWMON_CHANNEL_INFO(in,
+			   HWMON_I_INPUT,	/* dummy, skipped in is_visible */
+			   HWMON_I_INPUT | HWMON_I_MIN_ALARM | HWMON_I_MAX_ALARM,
+			   HWMON_I_INPUT | HWMON_I_MIN_ALARM),
+	NULL
+};
 
-	&sensor_dev_attr_in2_input.dev_attr.attr,
-	&sensor_dev_attr_in2_min_alarm.dev_attr.attr,
+static const struct hwmon_ops ltc4215_hwmon_ops = {
+	.is_visible = ltc4215_is_visible,
+	.read = ltc4215_read,
+};
 
-	NULL,
+static const struct hwmon_chip_info ltc4215_chip_info = {
+	.ops = &ltc4215_hwmon_ops,
+	.info = ltc4215_info,
 };
-ATTRIBUTE_GROUPS(ltc4215);
 
 static int ltc4215_probe(struct i2c_client *client)
 {
@@ -234,14 +242,14 @@ static int ltc4215_probe(struct i2c_client *client)
 		return -ENOMEM;
 
 	data->client = client;
-	mutex_init(&data->update_lock);
 
 	/* Initialize the LTC4215 chip */
 	i2c_smbus_write_byte_data(client, LTC4215_FAULT, 0x00);
 
-	hwmon_dev = devm_hwmon_device_register_with_groups(dev, client->name,
-							   data,
-							   ltc4215_groups);
+	hwmon_dev = devm_hwmon_device_register_with_info(dev, client->name,
+							 data,
+							 &ltc4215_chip_info,
+							 NULL);
 	return PTR_ERR_OR_ZERO(hwmon_dev);
 }
 
-- 
2.53.0

