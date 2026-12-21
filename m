Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848552;
	b=Jai4ERRzvbHig9ikJy4RzxaOEpeafnwkkRYdRo+sGyzBYvjcD+cRsSlnZ/fiSJFN2sfe
	 flgIv5tI+2gLPPbUkveQ/fbfI+jC8hY/P8WVkajVHiHzw83TA07/v0Gfe2SKFw6bYqQFj
	 25+toOmt8bQHgfnXtThKCe0+Ggl9/ArNY86YgjlWQ/kPU91aMsIiRGK8tkeQb1jT+S8pK
	 firsfFdqXFnzjbs6HCrziFtrOzDJgNOlAPy3G6NE9omXWmCWBYcRnKU6+r7ccS4EdSoby
	 0mzCk+/Noxen2jwlRi0YMAWIhQu7ruwEprDzrDD/hzu/6WCiVNYgYX/MDVFEg4MZRNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/hbuC0gnRirBUMyZhyFtMYfrPs116rWHxLlXB0E9l/8=;
	b=wej6daos+tALL02y4F2p1ZX9lsLwsSIG2KlCm5Rh3NmWqaPa3LQX3O1OElTQEEkCExSb
	 fACcMR0x5GQPQQwMtVWZQK4T1RNmeZYJegANRvoLbVI/f3MdJn2o74eFrcsf65oHQCcBk
	 uMtamDSpUXNDudO/t/bg3eCBfDSj4xFURQ3uf7LiDTB5pImHuJ5TGjRpL61gSzA2kHV6n
	 hkmG44sVZvbrlRb8vYS26jaFoD+GhCRqqu8MRTPd1rZL8uTnrU5ofnoSlsQUv9wCfYWqL
	 go4EoUCR3vpzYOb/jcHYIdtbUUhiJvVs1ZQtdhHhJy3xp+oghEetMInObh9Nss83gdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="h/rCT1Mi";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 737A8606A335
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 10:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 737A8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h/rCT1Mi
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so35202535e9.2
        for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 02:22:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848551; x=1798453351; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/hbuC0gnRirBUMyZhyFtMYfrPs116rWHxLlXB0E9l/8=;
        b=h/rCT1Mi+RVestZGwWCtFxhUEX9S32CbEvelpapaOeVsei42qSsCS5cjC4cNrSiDDh
         aGegBRiprBMw9JNdI7wQyZNGEA0c/Tul3b4p6bupm46+srYFZ2ebpEBH0b61CA68VlEr
         AofMODfCIvHL7bI84YSdhysQ4+rDTdRaxSqvvxocbYq6mixakQCyJTd5OttbXilqjOmv
         9se2tqfFsfLfsx/VHqKyTs/GL5sXvqk3EAyHXxxC7ACl+GfESYbVwmpaZWPvlwj8L5+4
         AMLKOeHWCHxmakEoa2xiq07pk/QJ9063s2aCcIV0OovBxXunXFLwB8KQaRg3GRAYnIs9
         H0bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848551; x=1798453351;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/hbuC0gnRirBUMyZhyFtMYfrPs116rWHxLlXB0E9l/8=;
        b=QDKfuvdSTqmANxlZnrPdZ/XKePxtY29DydLaGo58MUQ2tabrtPdmx4ISJfc2S6gTUw
         +yWkUU65HSvyLAV10EEzj5/3LfpS3VYD2piIxu8BTAwYQONwzVJbuCRXGuCNJf7nNT6X
         TWLHdyh8dY7IgJDhB62/q3wlaBDuiYOcRMdWZXpKRZiNGU2CqU/cYA1QN1/OHRRK7nXN
         kLQdbzHW7umgPsWZ68qOnYe4lR5mQsFXfiWy+umh/ANQMCP9fQaQ+CZbMILmf7Fw4rvD
         ZxMJxKC8Wy+nQfiEorromHLwoxOm7I3vxYWO43w5M5I4TcN4cVZkoBIzdG0AWDZMJD8c
         nQKA==
X-Gm-Message-State: AB4q+uFc18wCjxOXdTbk0AUZz6DfyiaHDoCObybMexWQWvD8/eg7PoiX
	ouxdnS41GFJ5J0PmHv8YHSqohdrYxqCmU5r68cBm6Vl3m3MFfeS7Bh7w1n5xTpc2
X-Gm-Gg: AZFdTZdaATdmTzIIyhBl2V+rK+83nlfvuMNapnz+rU1ijL6b11ldMDCt+RInFciXok7
	3BYsFB0eQNBA7Vl8XXprine/tTeScKC0Pn++OGPX/vMlIpXjQi//1mh4AAwvdYTnS9JXy9GisBA
	DEz1/QndYeAh7jtqUAnk8kRDf8kk+mvSc7I3XLpmKoRwbFOvl/jWNr3ZECjOd9fUN1uuXr+CHpb
	JXl1DTCPBfq3Bk83gEAIi6DsXRbHjTSvDpUPgo77VVznoM7kQ+TbBfjz9MsybMC7qHMwE0/TdP7
	+bHBUraTaM2DlucAu6LWC6c8A9Mauj+w8ShkAnNIjbNkkytgngXG1FEsk9H7FOFmRD2jwyECGaQ
	d+xfgzDlAQqBjbO2GJRbSv6Vxpw3moB2X2nuHMXkbB5LziqpYVukRCJsG8V1qUjoCvSRybzW7gW
	vKqA61XI0p7Jka9IIi9qP2uSuu0wqqtk4ILnsWB+ENZkVHiZA5619IFj9V2sENv+VFDmbU7BjkL
	S98nUb61K10AX3ZZLCR7DOxlMRADLGUyisl4UhSRovz6wJFiTfrv39dAZai3/dvRNh9g33bBNvj
	Jjjbafe+FMLLClfTlGC+snMyH4e+13b51VJGul0Mfd6cPjZNJ+sjCn32iv2ToNaq3Dye+04xxIR
	R0OoCwFZyFXo+L0Ib/+Yd5lWMvlxI774=
X-Received: by 2002:a05:600c:8881:b0:4bd:c0ee:2050 with SMTP id 5b1f17b1804b1-4bdc0ee2586mr39300225e9.28.1797848550806;
        Mon, 21 Dec 2026 02:22:30 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm97838085e9.10.2026.12.21.02.22.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:22:30 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org
Subject: [PATCH 06/14] hwmon: (ltc4260) Convert to hwmon_device_register_with_info()
Date: Mon, 21 Dec 2026 10:22:17 +0000
Message-ID: <20261221102225.3299763-7-killallthehumans@gmail.com>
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

Register in1_input, in1_min_alarm, in1_max_alarm, in2_input, in2_alarm,
curr1_input and curr1_max_alarm through the
hwmon_device_register_with_info() API instead of the driver's own sysfs
attributes.

The attribute names, permissions and values do not change, and reading
an alarm still clears the reported fault in the chip.

Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---

Notes:
    Not tested on real hardware, I don't have a LTC4260.
    
    Tested in QEMU with i2c-stub:
    
    - module-test.sh ltc4260 passes before and after this patch. I wrote a script for it:
      https://github.com/groeck/module-tests/pull/3
    
    - I also dumped every attribute before and after the patch and wrote a
      set of values to each writable one. The results are identical.

 drivers/hwmon/ltc4260.c | 156 +++++++++++++++++++++++++++-------------
 1 file changed, 105 insertions(+), 51 deletions(-)

diff --git a/drivers/hwmon/ltc4260.c b/drivers/hwmon/ltc4260.c
index 37a85125d6..a3600b04c7 100644
--- a/drivers/hwmon/ltc4260.c
+++ b/drivers/hwmon/ltc4260.c
@@ -11,7 +11,6 @@
 #include <linux/slab.h>
 #include <linux/i2c.h>
 #include <linux/hwmon.h>
-#include <linux/hwmon-sysfs.h>
 #include <linux/jiffies.h>
 #include <linux/regmap.h>
 
@@ -34,9 +33,8 @@
 #define FAULT_FET_SHORT	(1 << 5)
 
 /* Return the voltage from the given register in mV or mA */
-static int ltc4260_get_value(struct device *dev, u8 reg)
+static int ltc4260_get_value(struct regmap *regmap, u8 reg)
 {
-	struct regmap *regmap = dev_get_drvdata(dev);
 	unsigned int val;
 	int ret;
 
@@ -70,23 +68,8 @@ static int ltc4260_get_value(struct device *dev, u8 reg)
 	return val;
 }
 
-static ssize_t ltc4260_value_show(struct device *dev,
-				  struct device_attribute *da, char *buf)
+static int ltc4260_get_fault(struct regmap *regmap, unsigned int mask)
 {
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(da);
-	int value;
-
-	value = ltc4260_get_value(dev, attr->index);
-	if (value < 0)
-		return value;
-	return sysfs_emit(buf, "%d\n", value);
-}
-
-static ssize_t ltc4260_bool_show(struct device *dev,
-				 struct device_attribute *da, char *buf)
-{
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(da);
-	struct regmap *regmap = dev_get_drvdata(dev);
 	unsigned int fault;
 	int ret;
 
@@ -94,46 +77,116 @@ static ssize_t ltc4260_bool_show(struct device *dev,
 	if (ret < 0)
 		return ret;
 
-	fault &= attr->index;
+	fault &= mask;
 	if (fault)		/* Clear reported faults in chip register */
-		regmap_update_bits(regmap, LTC4260_FAULT, attr->index, 0);
+		regmap_update_bits(regmap, LTC4260_FAULT, mask, 0);
 
-	return sysfs_emit(buf, "%d\n", !!fault);
+	return !!fault;
 }
 
-/* Voltages */
-static SENSOR_DEVICE_ATTR_RO(in1_input, ltc4260_value, LTC4260_SOURCE);
-static SENSOR_DEVICE_ATTR_RO(in2_input, ltc4260_value, LTC4260_ADIN);
+static int ltc4260_read(struct device *dev, enum hwmon_sensor_types type,
+			u32 attr, int channel, long *val)
+{
+	struct regmap *regmap = dev_get_drvdata(dev);
+	int ret;
 
-/*
- * Voltage alarms
- * UV/OV faults are associated with the input voltage, and the POWER BAD and
- * FET SHORT faults are associated with the output voltage.
- */
-static SENSOR_DEVICE_ATTR_RO(in1_min_alarm, ltc4260_bool, FAULT_UV);
-static SENSOR_DEVICE_ATTR_RO(in1_max_alarm, ltc4260_bool, FAULT_OV);
-static SENSOR_DEVICE_ATTR_RO(in2_alarm, ltc4260_bool,
-			     FAULT_POWER_BAD | FAULT_FET_SHORT);
+	switch (type) {
+	case hwmon_in:
+		switch (attr) {
+		case hwmon_in_input:
+			ret = ltc4260_get_value(regmap, channel == 1 ?
+						LTC4260_SOURCE : LTC4260_ADIN);
+			break;
+		/*
+		 * UV/OV faults are associated with the input voltage, and the
+		 * POWER BAD and FET SHORT faults are associated with the
+		 * output voltage.
+		 */
+		case hwmon_in_min_alarm:
+			ret = ltc4260_get_fault(regmap, FAULT_UV);
+			break;
+		case hwmon_in_max_alarm:
+			ret = ltc4260_get_fault(regmap, FAULT_OV);
+			break;
+		case hwmon_in_alarm:
+			ret = ltc4260_get_fault(regmap, FAULT_POWER_BAD |
+						FAULT_FET_SHORT);
+			break;
+		default:
+			return -EOPNOTSUPP;
+		}
+		break;
+	case hwmon_curr:
+		switch (attr) {
+		case hwmon_curr_input:
+			ret = ltc4260_get_value(regmap, LTC4260_SENSE);
+			break;
+		case hwmon_curr_max_alarm:
+			ret = ltc4260_get_fault(regmap, FAULT_OC);
+			break;
+		default:
+			return -EOPNOTSUPP;
+		}
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
 
-/* Current (via sense resistor) */
-static SENSOR_DEVICE_ATTR_RO(curr1_input, ltc4260_value, LTC4260_SENSE);
+	if (ret < 0)
+		return ret;
 
-/* Overcurrent alarm */
-static SENSOR_DEVICE_ATTR_RO(curr1_max_alarm, ltc4260_bool, FAULT_OC);
+	*val = ret;
+	return 0;
+}
 
-static struct attribute *ltc4260_attrs[] = {
-	&sensor_dev_attr_in1_input.dev_attr.attr,
-	&sensor_dev_attr_in1_min_alarm.dev_attr.attr,
-	&sensor_dev_attr_in1_max_alarm.dev_attr.attr,
-	&sensor_dev_attr_in2_input.dev_attr.attr,
-	&sensor_dev_attr_in2_alarm.dev_attr.attr,
+static umode_t ltc4260_is_visible(const void *data,
+				  enum hwmon_sensor_types type,
+				  u32 attr, int channel)
+{
+	switch (type) {
+	case hwmon_in:
+		switch (attr) {
+		case hwmon_in_input:
+			return channel ? 0444 : 0;
+		case hwmon_in_min_alarm:
+		case hwmon_in_max_alarm:
+			return channel == 1 ? 0444 : 0;
+		case hwmon_in_alarm:
+			return channel == 2 ? 0444 : 0;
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
 
-	&sensor_dev_attr_curr1_input.dev_attr.attr,
-	&sensor_dev_attr_curr1_max_alarm.dev_attr.attr,
+static const struct hwmon_channel_info * const ltc4260_info[] = {
+	HWMON_CHANNEL_INFO(in,
+			   HWMON_I_INPUT,	/* dummy, skipped in is_visible */
+			   HWMON_I_INPUT | HWMON_I_MIN_ALARM | HWMON_I_MAX_ALARM,
+			   HWMON_I_INPUT | HWMON_I_ALARM),
+	HWMON_CHANNEL_INFO(curr, HWMON_C_INPUT | HWMON_C_MAX_ALARM),
+	NULL
+};
+
+static const struct hwmon_ops ltc4260_hwmon_ops = {
+	.is_visible = ltc4260_is_visible,
+	.read = ltc4260_read,
+};
 
-	NULL,
+static const struct hwmon_chip_info ltc4260_chip_info = {
+	.ops = &ltc4260_hwmon_ops,
+	.info = ltc4260_info,
 };
-ATTRIBUTE_GROUPS(ltc4260);
 
 static const struct regmap_config ltc4260_regmap_config = {
 	.reg_bits = 8,
@@ -156,9 +209,10 @@ static int ltc4260_probe(struct i2c_client *client)
 	/* Clear faults */
 	regmap_write(regmap, LTC4260_FAULT, 0x00);
 
-	hwmon_dev = devm_hwmon_device_register_with_groups(dev, client->name,
-							   regmap,
-							   ltc4260_groups);
+	hwmon_dev = devm_hwmon_device_register_with_info(dev, client->name,
+							 regmap,
+							 &ltc4260_chip_info,
+							 NULL);
 	return PTR_ERR_OR_ZERO(hwmon_dev);
 }
 
-- 
2.53.0

