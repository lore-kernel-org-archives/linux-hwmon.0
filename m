Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848554;
	b=CaYroYGaKtJTTE7cd0QfjixI0zeMywE/YuMjcM7MaBvaLyqktRolmTaMy80hw/CQfk55
	 5WGdOfVWlwJquT04/72vd92jkY4uAPJQ92oI7rWSGwr/b0mYd9I7FY3fFVAFniPcYo4Ex
	 xlNTVVHDdFE3USLgYF5LARAv3aw9cW/Ifg1/Vzaqm6rxPXpzq+t+sYvi4c02BZHF2QLOQ
	 kZtVPlbKGST16bw8MorVL6qO/t0o8ERuV2wkkP4zg6GOxUQtak+IU/snP7JmPYFWJUO23
	 MdMLR+aMkV2JJiaYPp8rY1n+dX8DFyjVGW0UE7KMXMeoRa9MIGVGBKd552JdYUjKkwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cTad/7Ke/U5EHcK9RWNMVt0NmXkESO4zDivYdI81/lE=;
	b=wzbJgxo3B8xweIvp6sHEBisYgGJRq9/il7M/a7tVGi1znfieXsiAv/+rxzI6d3uqYeMs
	 FsJMdJpc/9K98QDOstPjR1WjglRur9oSOOxHKrlI++wW1tMLhV0wZ1ZL+0A3uKXJ8vwrJ
	 P3TJXjUSTai3KqxjXl/EP+nJ23yclW2FZ/i+ksMzO+uyXIWY+hMXOR/xnAE6tC5iiMKgk
	 9VS2PP0NqlT4aqg5v4bwaBk/+InvyWROC3m6GK/u23J4yUwWjsd2aTtiYwalLJIQisZWy
	 nOcC+8oDhmJ+m+XsQbFqTq4wNa4BaHe4/ZdL9FVQRmn6eoO4G3xgwbsVhy+CKYzeixw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IRHU6I//";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D068606A31A
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 10:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D068606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IRHU6I//
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso38086335e9.1
        for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 02:22:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848553; x=1798453353; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cTad/7Ke/U5EHcK9RWNMVt0NmXkESO4zDivYdI81/lE=;
        b=IRHU6I//s/Y5ABewLHvNXHeQ1lD3MKYUNT/1Z5b0ao1MDzSdEBWI5cma3evEGbbOUL
         s1gOGMYKoqxgy/+6DzJhIvvcKy5FQk4eqRMO/ecNrrHi3mHsPVb0idyGBBXZAV3MR+u1
         BKT+bAhgChc3odBpbYMMJ4BzYmWC2s4TQhNuurkR/0xz8RQruZQBxLxDnO6mt+pO/0jI
         sowbr+yqX5o3MdEOraRaHmCYHUUOapYrT3thjUnFfW/C8/RVPvqbqtrR3waIvqaG/PJh
         iywQcW7DXyJxP46OcVu6lgMYumQIYAsvY/j5nM/5VRnCV6jXMnlVP4J/+lwmZ69IYofO
         5xKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848553; x=1798453353;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cTad/7Ke/U5EHcK9RWNMVt0NmXkESO4zDivYdI81/lE=;
        b=ST8ndB0GYyMyKV+URmpYugmCYoPxGcxj5u4IRiPcyZgkzhMSRxnHz1o8EItzSHIlIQ
         /aYphbLaM9CMs+aAuaOq2QiZkhcZ/Uzqq2gTjxa0EcQYq/ermx4+byDpWNkPjvHy1GF8
         Dc0+V8SfK/OTjkegDK5tvKS6dThLtSXYKsxiWuEx0ukB0Yp2NynxJ2ZgpgVDlmvHVI/6
         xH49dVo9hj+JBhbEWUye0lReSbbfD8uGOkS08p8LzAhEtptDkIqU9N1bPhDJWarpBLzA
         W5LnGmRwzeo+1P/+Vj9l8g2CC8cB3l+xLaSmbBqv8JmIRVWUhfi83AKAMiw5gDNnsyrs
         5Txg==
X-Gm-Message-State: AB4q+uHZh8xkAc6wUH8vNuAfokt9oRwi+xys7Pp40ys6QjVQjNjA+bim
	ROPf23WWi9Vn1qHhDNYBsA//TkHOC4Ro9qhhRVxm0EGCR0z/gM7J2CH/MPa0oM5p
X-Gm-Gg: AZFdTZdbbTZfEJjorpcdoWkMFPQumPP9CcoiKF7c4fhPGj8XhjlpyjXTLaXEhdeir3/
	Mju2710l9OMNt68hdn7r2MsMVkBmwLbg14n9EcjLghyG6QN47t4frX1B97VC09X82+xah1ljOA0
	xdD39oh6WPQgynqEvwwhY+FyCts712N3ELkRCQvYG80pxmfyziL3WIdjqIL9SJLlZX0Hyf0aPX8
	34TyL31nzbHM6USlyFcvPxid+VL2iYI+Vxc/88X3f/VuYmVr057Nu4Ufy2gRHwB+X/y04fv8JDj
	L3Amks9cvsNLNNFnYw8DcFJ7TbPcvfr9D3/Bnfswct3puYIc3CjgGkLUDBaMF4XQknspIJCKrX+
	mHvMeDtaHDYU1BMl5j1fOgmQiVx18gh0Vq/sPrpOtY4MXmdSLs4QRxqil+B/YL0+U8mz7UHpMRw
	2NmNAC7mNJOzpkRuytAqQqwYg2JBV2an2DsGqWWw9QnmICLOdjIJeJfHfF0OR/5lUgWyA145IZo
	6US2OC5AJAu63a8nqZYdFuA6zaE5x7s3xsv9OiH9tPC9dLsK+bmCDQWiOd5dMujfqKIB0V690tI
	MV4uvzpgRqOHujb857Gdp7S5c9XiyV5t0pgO6TURuqiiOhSahpzemiGX+kS0m6ToWkiiWJGglbl
	jc4n7d/zG3o4DwEOt5v83iHoXTDFK0FU=
X-Received: by 2002:a05:600c:e551:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bdb2590182mr83973905e9.27.1797848552770;
        Mon, 21 Dec 2026 02:22:32 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm97838085e9.10.2026.12.21.02.22.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:22:32 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org
Subject: [PATCH 08/14] hwmon: (ltc4261) Convert to hwmon_device_register_with_info()
Date: Mon, 21 Dec 2026 10:22:19 +0000
Message-ID: <20261221102225.3299763-9-killallthehumans@gmail.com>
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

Register in1_input, in2_input, curr1_input and their alarms through the
hwmon_device_register_with_info() API instead of the driver's own sysfs
attributes.

The hwmon core serializes the read callback, which covers the register
cache update that the driver's own mutex protected, so drop the mutex.

The attribute names, permissions and values do not change, and reading
an alarm still clears the reported fault in the chip.

Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---

Notes:
    Not tested on real hardware, I don't have a LTC4261.
    
    Tested in QEMU with i2c-stub:
    
    - module-test.sh ltc4261 passes before and after this patch. I fixed its existing script, which no longer ran:
      https://github.com/groeck/module-tests/pull/3
    
    - I also dumped every attribute before and after the patch and wrote a
      set of values to each writable one. The results are identical.

 drivers/hwmon/ltc4261.c | 214 +++++++++++++++++++++++-----------------
 1 file changed, 121 insertions(+), 93 deletions(-)

diff --git a/drivers/hwmon/ltc4261.c b/drivers/hwmon/ltc4261.c
index 6c0f5fd213..85d1d657fb 100644
--- a/drivers/hwmon/ltc4261.c
+++ b/drivers/hwmon/ltc4261.c
@@ -19,7 +19,6 @@
 #include <linux/slab.h>
 #include <linux/i2c.h>
 #include <linux/hwmon.h>
-#include <linux/hwmon-sysfs.h>
 #include <linux/ktime.h>
 
 /* chip registers */
@@ -44,7 +43,6 @@
 struct ltc4261_data {
 	struct i2c_client *client;
 
-	struct mutex update_lock;
 	bool valid;
 	ktime_t last_updated;
 
@@ -52,39 +50,32 @@ struct ltc4261_data {
 	u8 regs[10];
 };
 
-static struct ltc4261_data *ltc4261_update_device(struct device *dev)
+static int ltc4261_update_device(struct ltc4261_data *data)
 {
-	struct ltc4261_data *data = dev_get_drvdata(dev);
 	struct i2c_client *client = data->client;
-	struct ltc4261_data *ret = data;
-
-	mutex_lock(&data->update_lock);
-
-	if (ktime_after(ktime_get(), ktime_add_ms(data->last_updated, 250)) ||
-	    !data->valid) {
-		int i;
-
-		/* Read registers -- 0x00 to 0x09 */
-		for (i = 0; i < ARRAY_SIZE(data->regs); i++) {
-			int val;
-
-			val = i2c_smbus_read_byte_data(client, i);
-			if (unlikely(val < 0)) {
-				dev_dbg(dev,
-					"Failed to read ADC value: error %d\n",
-					val);
-				ret = ERR_PTR(val);
-				data->valid = false;
-				goto abort;
-			}
-			data->regs[i] = val;
+	int i;
+
+	if (data->valid &&
+	    !ktime_after(ktime_get(), ktime_add_ms(data->last_updated, 250)))
+		return 0;
+
+	/* Read registers -- 0x00 to 0x09 */
+	for (i = 0; i < ARRAY_SIZE(data->regs); i++) {
+		int val;
+
+		val = i2c_smbus_read_byte_data(client, i);
+		if (unlikely(val < 0)) {
+			dev_dbg(&client->dev,
+				"Failed to read ADC value: error %d\n", val);
+			data->valid = false;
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
 
 /* Return the voltage from the given register in mV or mA */
@@ -120,76 +111,113 @@ static int ltc4261_get_value(struct ltc4261_data *data, u8 reg)
 	return val;
 }
 
-static ssize_t ltc4261_value_show(struct device *dev,
-				  struct device_attribute *da, char *buf)
-{
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(da);
-	struct ltc4261_data *data = ltc4261_update_device(dev);
-	int value;
-
-	if (IS_ERR(data))
-		return PTR_ERR(data);
-
-	value = ltc4261_get_value(data, attr->index);
-	return sysfs_emit(buf, "%d\n", value);
-}
-
-static ssize_t ltc4261_bool_show(struct device *dev,
-				 struct device_attribute *da, char *buf)
+static int ltc4261_get_fault(struct ltc4261_data *data, u8 mask)
 {
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(da);
-	struct ltc4261_data *data = ltc4261_update_device(dev);
-	u8 fault;
-
-	if (IS_ERR(data))
-		return PTR_ERR(data);
+	u8 fault = data->regs[LTC4261_FAULT] & mask;
 
-	fault = data->regs[LTC4261_FAULT] & attr->index;
 	if (fault)		/* Clear reported faults in chip register */
 		i2c_smbus_write_byte_data(data->client, LTC4261_FAULT, ~fault);
 
-	return sysfs_emit(buf, "%d\n", fault ? 1 : 0);
+	return fault ? 1 : 0;
 }
 
-/*
- * Input voltages.
- */
-static SENSOR_DEVICE_ATTR_RO(in1_input, ltc4261_value, LTC4261_ADIN_H);
-static SENSOR_DEVICE_ATTR_RO(in2_input, ltc4261_value, LTC4261_ADIN2_H);
-
-/*
- * Voltage alarms. The chip has only one set of voltage alarm status bits,
- * triggered by input voltage alarms. In many designs, those alarms are
- * associated with the ADIN2 sensor, due to the proximity of the ADIN2 pin
- * to the OV pin. ADIN2 is, however, not available on all chip variants.
- * To ensure that the alarm condition is reported to the user, report it
- * with both voltage sensors.
- */
-static SENSOR_DEVICE_ATTR_RO(in1_min_alarm, ltc4261_bool, FAULT_UV);
-static SENSOR_DEVICE_ATTR_RO(in1_max_alarm, ltc4261_bool, FAULT_OV);
-static SENSOR_DEVICE_ATTR_RO(in2_min_alarm, ltc4261_bool, FAULT_UV);
-static SENSOR_DEVICE_ATTR_RO(in2_max_alarm, ltc4261_bool, FAULT_OV);
-
-/* Currents (via sense resistor) */
-static SENSOR_DEVICE_ATTR_RO(curr1_input, ltc4261_value, LTC4261_SENSE_H);
+static int ltc4261_read(struct device *dev, enum hwmon_sensor_types type,
+			u32 attr, int channel, long *val)
+{
+	struct ltc4261_data *data = dev_get_drvdata(dev);
+	int ret;
+
+	ret = ltc4261_update_device(data);
+	if (ret)
+		return ret;
+
+	switch (type) {
+	case hwmon_in:
+		switch (attr) {
+		case hwmon_in_input:
+			*val = (int)ltc4261_get_value(data, channel == 1 ?
+						      LTC4261_ADIN_H :
+						      LTC4261_ADIN2_H);
+			return 0;
+		/*
+		 * The chip has only one set of voltage alarm status bits,
+		 * triggered by input voltage alarms. In many designs, those
+		 * alarms are associated with the ADIN2 sensor, due to the
+		 * proximity of the ADIN2 pin to the OV pin. ADIN2 is, however,
+		 * not available on all chip variants. To ensure that the alarm
+		 * condition is reported to the user, report it with both
+		 * voltage sensors.
+		 */
+		case hwmon_in_min_alarm:
+			*val = ltc4261_get_fault(data, FAULT_UV);
+			return 0;
+		case hwmon_in_max_alarm:
+			*val = ltc4261_get_fault(data, FAULT_OV);
+			return 0;
+		default:
+			return -EOPNOTSUPP;
+		}
+	case hwmon_curr:
+		switch (attr) {
+		case hwmon_curr_input:
+			*val = (int)ltc4261_get_value(data, LTC4261_SENSE_H);
+			return 0;
+		case hwmon_curr_max_alarm:
+			*val = ltc4261_get_fault(data, FAULT_OC);
+			return 0;
+		default:
+			return -EOPNOTSUPP;
+		}
+	default:
+		return -EOPNOTSUPP;
+	}
+}
 
-/* Overcurrent alarm */
-static SENSOR_DEVICE_ATTR_RO(curr1_max_alarm, ltc4261_bool, FAULT_OC);
+static umode_t ltc4261_is_visible(const void *data,
+				  enum hwmon_sensor_types type,
+				  u32 attr, int channel)
+{
+	switch (type) {
+	case hwmon_in:
+		switch (attr) {
+		case hwmon_in_input:
+		case hwmon_in_min_alarm:
+		case hwmon_in_max_alarm:
+			return channel ? 0444 : 0;
+		default:
+			return 0;
+		}
+	case hwmon_curr:
+		switch (attr) {
+		case hwmon_curr_input:
+		case hwmon_curr_max_alarm:
+			return 0444;
+		default:
+			return 0;
+		}
+	default:
+		return 0;
+	}
+}
 
-static struct attribute *ltc4261_attrs[] = {
-	&sensor_dev_attr_in1_input.dev_attr.attr,
-	&sensor_dev_attr_in1_min_alarm.dev_attr.attr,
-	&sensor_dev_attr_in1_max_alarm.dev_attr.attr,
-	&sensor_dev_attr_in2_input.dev_attr.attr,
-	&sensor_dev_attr_in2_min_alarm.dev_attr.attr,
-	&sensor_dev_attr_in2_max_alarm.dev_attr.attr,
+static const struct hwmon_channel_info * const ltc4261_info[] = {
+	HWMON_CHANNEL_INFO(in,
+			   HWMON_I_INPUT,	/* dummy, skipped in is_visible */
+			   HWMON_I_INPUT | HWMON_I_MIN_ALARM | HWMON_I_MAX_ALARM,
+			   HWMON_I_INPUT | HWMON_I_MIN_ALARM | HWMON_I_MAX_ALARM),
+	HWMON_CHANNEL_INFO(curr, HWMON_C_INPUT | HWMON_C_MAX_ALARM),
+	NULL
+};
 
-	&sensor_dev_attr_curr1_input.dev_attr.attr,
-	&sensor_dev_attr_curr1_max_alarm.dev_attr.attr,
+static const struct hwmon_ops ltc4261_hwmon_ops = {
+	.is_visible = ltc4261_is_visible,
+	.read = ltc4261_read,
+};
 
-	NULL,
+static const struct hwmon_chip_info ltc4261_chip_info = {
+	.ops = &ltc4261_hwmon_ops,
+	.info = ltc4261_info,
 };
-ATTRIBUTE_GROUPS(ltc4261);
 
 static int ltc4261_probe(struct i2c_client *client)
 {
@@ -211,14 +239,14 @@ static int ltc4261_probe(struct i2c_client *client)
 		return -ENOMEM;
 
 	data->client = client;
-	mutex_init(&data->update_lock);
 
 	/* Clear faults */
 	i2c_smbus_write_byte_data(client, LTC4261_FAULT, 0x00);
 
-	hwmon_dev = devm_hwmon_device_register_with_groups(dev, client->name,
-							   data,
-							   ltc4261_groups);
+	hwmon_dev = devm_hwmon_device_register_with_info(dev, client->name,
+							 data,
+							 &ltc4261_chip_info,
+							 NULL);
 	return PTR_ERR_OR_ZERO(hwmon_dev);
 }
 
-- 
2.53.0

