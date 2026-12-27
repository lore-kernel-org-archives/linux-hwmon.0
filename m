Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798408964;
	b=xofN8vIJLf7JjbkPqj6Vh/+P0de/rwwr9UM98ACoA44IKVGSZdCrCo+L1ij2kl9WxeUZ
	 JtvkOpUqhA8NM+nxVEeyjEMpmfJs3g76rcvdhQ172VaglobeNI3GOYbUlH79yD3FY8g5H
	 XmSRsZcvqPjcywl0RZ12PcmidYevUIlZIZwt5bdgvf+xYy08UMwLXh5sVevTupMYF58Hm
	 7wvjtUzlKS81Iiqmoyo9KYQ7NODiiO+2Y+2UvGYGNH3t34gNln/sZ5KdO7H71N3p0gg3b
	 B53enocnIOfw6aEna7PkxWHdZXw5VZE1L92UuJBuyW4LsxoX+Dt1XrqT3qNXMayYvMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798408964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=euo2COdWDHBQkguAA3/XeauZCqOVSa2/aEl5pWTWi0c=;
	b=rUHL86WBOimQ6cHTApqBeK+PUVghenE4EouDzXkJ5wbAj0GbSUNsPygjdH0wUnLiefR6
	 z1XVDLMyli9fC1gMqmQLcHndFCzOc8kyaXp5kxSv2V39SffSB8HJfg9Q0RmkAxfY0CoN+
	 TtEMWrspsIdy9Le+SdfMml4K4+XjkqtN06g+gmA89Reyexf2uGOB5aBRi/CruJa2BfXcy
	 epqimJ85rN4RhaK6qvaGFUsyti241XoXE7/uYQvc2IzmJfkuaoB9Fu3cz83DYirQB56LZ
	 PynbImGMZDpjeZcI7vc6UFFUdZqcC5RMHqyg2tIhIrtQZO5b2LjgAVi3fdtRK9g/tiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CPj0tCjl;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F27B7606A32C
	for <linux-hwmon@vger.kernel.org>; Sun, 27 Dec 2026 22:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F27B7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CPj0tCjl
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd84544573so32408205e9.0
        for <linux-hwmon@vger.kernel.org>; Sun, 27 Dec 2026 14:02:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798408962; x=1799013762; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=euo2COdWDHBQkguAA3/XeauZCqOVSa2/aEl5pWTWi0c=;
        b=CPj0tCjlyp76iAWisr1vTlr5jazLf0lzGil0h2MxO0dyrX8DV+jEdqfhk0z4cGS+tr
         gyrn/XpdCLZ6wb0xv2XokJ9CIcHD8GvAPtIh1ATTZcqkAToysoSDCX+B2eIlr7J2aV2u
         1K1ux0gvZt3iHPip1CaHlOv6htI/ayuZP0+ND4VOpPhaR6yfsqAIM3s+uRNM0RJjlqFe
         8cKw/KywsTiRzly8nkEQbX/OHR6CrtGrXMthu+Pf7Fv5HVUGfWAGEGCqrB0LRsuUUkS/
         v99QKifFWkZQMtvyanaOJfDUo1up56lqRHdVXXwjmiHI+WtAch5o9NFDrPx16GZQDxjc
         SjVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798408962; x=1799013762;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=euo2COdWDHBQkguAA3/XeauZCqOVSa2/aEl5pWTWi0c=;
        b=S6c2XEg9FK+T3yDsBH4AqKSnXAbZ1VGwdW9Ai+fhLZ8HqS1fyYhyKBlIKFCxTbrWkY
         8FpEOoMAYbQSKmoXjLeFG+oHT3uljdL1MWLR4dZI7PtGXpmLl7/tg+eW/bEC+uWSWC72
         Mksa0AKXtdQ3IlCmqM2hFv58qfIBicdC6zwd9j654qpq8kmSFVCmLiGsGYWd1p5DzkYt
         So6557MTovgG+sLiTprzTUvz51WMJDePAYsPTyagZm3+pYUSFCxU/L70vZK3uJKCS9tp
         jUnzWFQAt7lYN0ERb4ouIrVjXB1WoF9Kvw7wWyjXBV1VghTnmKC7VZX4uDpw6jPLZvjz
         DO8w==
X-Forwarded-Encrypted: i=1; AL+hErH1aM0XS9wViKbiJs/C4yFh9VBC61p/XyYjso/xx2ADAy+kql8w+mglG73CsKaQU3L2eFzhIDOTHSRs9Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uG0X07nnIle6Rao2ofAA56Kpc5eTmGiBoMYCdTEEuttTXwQiCf6
	LnSC1cZBdQwcAazMDbzczZwUm7jpwuQFi3FVqeQDqUYN5eM9TSS0L7yCthIT2RjGrHk=
X-Gm-Gg: AZFdTZcYILA7/Xr7vG7IokILSGLl7l6Yi1bth/n7MKy8iCZT8cnga2n1X20zbEnE1re
	We8kyvY0Zpakm/G1T+dNv/PICJ4QH0Vkxrn2/R/AD2+/EXKFLvR6ONfMC5dd11CDAMSnTD6+C1W
	Cj3RYeXivksl2ZiWzq/UBk7s7l7/b8FwWzq3rT6+O14OgAT5sTRajvABIvn3PGNLoasXtEKJHhA
	5RPExbHP/1Vh75Ror4GXQ77b60XCRBLp1VQ608AVWXwbaCjAls2tMBtpcC+KMWL5ec+CWdXf4pp
	xdQc602D8U4wT77fsvhWqiUzIzZ2+UzHymz36HMUvgvzURA4mpYlTn8PZUg65aZpR67DpzWp9Nq
	wdpGyvx/uvpqyh0WjYnfzlLV4dyTrX7qm2h69zIk5Lv17SZfgTl8rSw0s7M8gYPV44UqWgd0ktb
	+Uwd5B+LIHP7N1gcsgMm1rbpOLsx0l4uD4zXk/dO9CWgVbKhXfUeyjuHYybedLsBoroKJ5gOJ36
	02PWyytOJhCeMe2Oq8wsDa325lwpRFx2NOEiv0n5jDuQ0ZTuCJuBZxOWdBQbO1TLtq6A+ID73wv
	E6OAEQyw2CFTOAEyjZz1hP1ujRlnkOKaqQ+hDTdvNoq0/OhDG7BvEoWn40Tabn+JfunpHZcWrfD
	eiAqtOm4WvDKuCyL7ID4YqrY0UvjVFd0=
X-Received: by 2002:a05:600c:a00c:b0:4bd:97e8:ff39 with SMTP id 5b1f17b1804b1-4bdcf8b88bfmr290326825e9.27.1798408962440;
        Sun, 27 Dec 2026 14:02:42 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm249213425e9.9.2026.12.27.14.02.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:02:42 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Darren Horrocks <killallthehumans@gmail.com>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH 7/9] hwmon: (ltc2945) Convert to hwmon_device_register_with_info()
Date: Sun, 27 Dec 2026 22:02:34 +0000
Message-ID: <20261227220236.12980-8-killallthehumans@gmail.com>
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

Register the voltage, current and power attributes through the
hwmon_device_register_with_info() API instead of the driver's own sysfs
attributes.

The attribute names, permissions and values do not change on 64-bit
systems. The callbacks pass values as long, so on 32-bit systems a power
reading above LONG_MAX (2147 W) is now reported as LONG_MAX.

The hwmon core parses values with kstrtol(), where the limits were
parsed with kstrtouint() and the reset_history attributes with
kstrtoul(). Negative values are still rejected with -EINVAL. Limits
above UINT_MAX used to return -ERANGE. They are now clamped to the range
of the register like other large values, up to LONG_MAX, and return
-ERANGE above it. Writes of LONG_MAX + 1 to ULONG_MAX to reset_history
now return -ERANGE instead of -EINVAL.

Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---

Notes:
    Not tested on real hardware, I don't have an LTC2945.
    
    Tested in QEMU with i2c-stub:
    
    - module-test.sh ltc2945 passes before and after this patch. I wrote a
      script for it:
      https://github.com/groeck/module-tests/pull/4
    
    - I also dumped every attribute before and after the patch and wrote a
      set of values to each writable one. The only differences are the
      writes of values above UINT_MAX described above. The alarm clearing
      and the registers after a history reset are identical too.

 drivers/hwmon/ltc2945.c | 385 +++++++++++++++++++++++++---------------
 1 file changed, 239 insertions(+), 146 deletions(-)

diff --git a/drivers/hwmon/ltc2945.c b/drivers/hwmon/ltc2945.c
index 6ba07a34dd..99e7b13275 100644
--- a/drivers/hwmon/ltc2945.c
+++ b/drivers/hwmon/ltc2945.c
@@ -10,8 +10,9 @@
 #include <linux/err.h>
 #include <linux/slab.h>
 #include <linux/i2c.h>
+#include <linux/limits.h>
+#include <linux/minmax.h>
 #include <linux/hwmon.h>
-#include <linux/hwmon-sysfs.h>
 #include <linux/jiffies.h>
 #include <linux/regmap.h>
 
@@ -239,35 +240,164 @@ static long long ltc2945_val_to_reg(struct device *dev, u8 reg,
 	return val;
 }
 
-static ssize_t ltc2945_value_show(struct device *dev,
-				  struct device_attribute *da, char *buf)
+/*
+ * Return the register for an attribute. For reset_history attributes, this is
+ * the register holding the minimum.
+ */
+static int ltc2945_in_reg(u32 attr, int channel)
+{
+	bool vin = channel == 1;	/* in1 is VIN, in2 is ADIN */
+
+	switch (attr) {
+	case hwmon_in_input:
+		return vin ? LTC2945_VIN_H : LTC2945_ADIN_H;
+	case hwmon_in_min:
+		return vin ? LTC2945_MIN_VIN_THRES_H : LTC2945_MIN_ADIN_THRES_H;
+	case hwmon_in_max:
+		return vin ? LTC2945_MAX_VIN_THRES_H : LTC2945_MAX_ADIN_THRES_H;
+	case hwmon_in_lowest:
+	case hwmon_in_reset_history:
+		return vin ? LTC2945_MIN_VIN_H : LTC2945_MIN_ADIN_H;
+	case hwmon_in_highest:
+		return vin ? LTC2945_MAX_VIN_H : LTC2945_MAX_ADIN_H;
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static int ltc2945_curr_reg(u32 attr)
+{
+	switch (attr) {
+	case hwmon_curr_input:
+		return LTC2945_SENSE_H;
+	case hwmon_curr_min:
+		return LTC2945_MIN_SENSE_THRES_H;
+	case hwmon_curr_max:
+		return LTC2945_MAX_SENSE_THRES_H;
+	case hwmon_curr_lowest:
+	case hwmon_curr_reset_history:
+		return LTC2945_MIN_SENSE_H;
+	case hwmon_curr_highest:
+		return LTC2945_MAX_SENSE_H;
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static int ltc2945_power_reg(u32 attr)
 {
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(da);
+	switch (attr) {
+	case hwmon_power_input:
+		return LTC2945_POWER_H;
+	case hwmon_power_min:
+		return LTC2945_MIN_POWER_THRES_H;
+	case hwmon_power_max:
+		return LTC2945_MAX_POWER_THRES_H;
+	case hwmon_power_input_lowest:
+	case hwmon_power_reset_history:
+		return LTC2945_MIN_POWER_H;
+	case hwmon_power_input_highest:
+		return LTC2945_MAX_POWER_H;
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static int ltc2945_get_reg(enum hwmon_sensor_types type, u32 attr, int channel)
+{
+	switch (type) {
+	case hwmon_in:
+		return ltc2945_in_reg(attr, channel);
+	case hwmon_curr:
+		return ltc2945_curr_reg(attr);
+	case hwmon_power:
+		return ltc2945_power_reg(attr);
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+/* Return the fault register bit for an alarm attribute, 0 for all others */
+static unsigned int ltc2945_fault_bit(enum hwmon_sensor_types type, u32 attr,
+				      int channel)
+{
+	switch (type) {
+	case hwmon_in:
+		if (attr == hwmon_in_min_alarm)
+			return channel == 1 ? FAULT_VIN_UV : FAULT_ADIN_UV;
+		if (attr == hwmon_in_max_alarm)
+			return channel == 1 ? FAULT_VIN_OV : FAULT_ADIN_OV;
+		return 0;
+	case hwmon_curr:
+		if (attr == hwmon_curr_min_alarm)
+			return FAULT_SENSE_UV;
+		if (attr == hwmon_curr_max_alarm)
+			return FAULT_SENSE_OV;
+		return 0;
+	case hwmon_power:
+		if (attr == hwmon_power_min_alarm)
+			return FAULT_POWER_UV;
+		if (attr == hwmon_power_max_alarm)
+			return FAULT_POWER_OV;
+		return 0;
+	default:
+		return 0;
+	}
+}
+
+static int ltc2945_read_fault(struct regmap *regmap, unsigned int mask,
+			      long *val)
+{
+	unsigned int fault;
+	int ret;
+
+	ret = regmap_read(regmap, LTC2945_FAULT, &fault);
+	if (ret < 0)
+		return ret;
+
+	fault &= mask;
+	if (fault)		/* Clear reported faults in chip register */
+		regmap_update_bits(regmap, LTC2945_FAULT, mask, 0);
+
+	*val = !!fault;
+	return 0;
+}
+
+static int ltc2945_read(struct device *dev, enum hwmon_sensor_types type,
+			u32 attr, int channel, long *val)
+{
+	struct ltc2945_data *data = dev_get_drvdata(dev);
+	unsigned int mask;
 	long long value;
+	int reg;
 
-	value = ltc2945_reg_to_val(dev, attr->index);
+	mask = ltc2945_fault_bit(type, attr, channel);
+	if (mask)
+		return ltc2945_read_fault(data->regmap, mask, val);
+
+	reg = ltc2945_get_reg(type, attr, channel);
+	if (reg < 0)
+		return reg;
+
+	value = ltc2945_reg_to_val(dev, reg);
 	if (value < 0)
 		return value;
-	return sysfs_emit(buf, "%lld\n", value);
+
+	/* The power in uW may not fit into 32 bits */
+	*val = min_t(long long, value, LONG_MAX);
+	return 0;
 }
 
-static ssize_t ltc2945_value_store(struct device *dev,
-				   struct device_attribute *da,
-				   const char *buf, size_t count)
+static int ltc2945_write_value(struct device *dev, u8 reg, long val)
 {
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(da);
 	struct ltc2945_data *data = dev_get_drvdata(dev);
 	struct regmap *regmap = data->regmap;
-	u8 reg = attr->index;
-	unsigned int val;
 	u8 regbuf[3];
 	int num_regs;
 	long long regval;
-	int ret;
 
-	ret = kstrtouint(buf, 10, &val);
-	if (ret)
-		return ret;
+	if (val < 0)
+		return -EINVAL;
 
 	/* convert to register value, then clamp and write result */
 	regval = ltc2945_val_to_reg(dev, reg, val);
@@ -285,27 +415,18 @@ static ssize_t ltc2945_value_store(struct device *dev,
 		regbuf[1] = regval & 0xff;
 		num_regs = 2;
 	}
-	ret = regmap_bulk_write(regmap, reg, regbuf, num_regs);
-	return ret < 0 ? ret : count;
+	return regmap_bulk_write(regmap, reg, regbuf, num_regs);
 }
 
-static ssize_t ltc2945_history_store(struct device *dev,
-				     struct device_attribute *da,
-				     const char *buf, size_t count)
+static int ltc2945_reset_history(struct device *dev, u8 reg, long val)
 {
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(da);
 	struct ltc2945_data *data = dev_get_drvdata(dev);
 	struct regmap *regmap = data->regmap;
-	u8 reg = attr->index;
 	int num_regs = is_power_reg(reg) ? 3 : 2;
 	u8 buf_min[3] = { 0xff, 0xff, 0xff };
 	u8 buf_max[3] = { 0, 0, 0 };
-	unsigned long val;
 	int ret;
 
-	ret = kstrtoul(buf, 10, &val);
-	if (ret)
-		return ret;
 	if (val != 1)
 		return -EINVAL;
 
@@ -340,131 +461,102 @@ static ssize_t ltc2945_history_store(struct device *dev,
 	/* Try resetting test mode even if there was an error */
 	regmap_update_bits(regmap, LTC2945_CONTROL, CONTROL_TEST_MODE, 0);
 
-	return ret ? : count;
+	return ret;
 }
 
-static ssize_t ltc2945_bool_show(struct device *dev,
-				 struct device_attribute *da, char *buf)
+static int ltc2945_write(struct device *dev, enum hwmon_sensor_types type,
+			 u32 attr, int channel, long val)
 {
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(da);
-	struct ltc2945_data *data = dev_get_drvdata(dev);
-	struct regmap *regmap = data->regmap;
-	unsigned int fault;
-	int ret;
+	int reg = ltc2945_get_reg(type, attr, channel);
 
-	ret = regmap_read(regmap, LTC2945_FAULT, &fault);
-	if (ret < 0)
-		return ret;
+	if (reg < 0)
+		return reg;
 
-	fault &= attr->index;
-	if (fault)		/* Clear reported faults in chip register */
-		regmap_update_bits(regmap, LTC2945_FAULT, attr->index, 0);
+	if ((type == hwmon_in && attr == hwmon_in_reset_history) ||
+	    (type == hwmon_curr && attr == hwmon_curr_reset_history) ||
+	    (type == hwmon_power && attr == hwmon_power_reset_history))
+		return ltc2945_reset_history(dev, reg, val);
 
-	return sysfs_emit(buf, "%d\n", !!fault);
+	return ltc2945_write_value(dev, reg, val);
 }
 
-/* Input voltages */
-
-static SENSOR_DEVICE_ATTR_RO(in1_input, ltc2945_value, LTC2945_VIN_H);
-static SENSOR_DEVICE_ATTR_RW(in1_min, ltc2945_value, LTC2945_MIN_VIN_THRES_H);
-static SENSOR_DEVICE_ATTR_RW(in1_max, ltc2945_value, LTC2945_MAX_VIN_THRES_H);
-static SENSOR_DEVICE_ATTR_RO(in1_lowest, ltc2945_value, LTC2945_MIN_VIN_H);
-static SENSOR_DEVICE_ATTR_RO(in1_highest, ltc2945_value, LTC2945_MAX_VIN_H);
-static SENSOR_DEVICE_ATTR_WO(in1_reset_history, ltc2945_history,
-			     LTC2945_MIN_VIN_H);
-
-static SENSOR_DEVICE_ATTR_RO(in2_input, ltc2945_value, LTC2945_ADIN_H);
-static SENSOR_DEVICE_ATTR_RW(in2_min, ltc2945_value, LTC2945_MIN_ADIN_THRES_H);
-static SENSOR_DEVICE_ATTR_RW(in2_max, ltc2945_value, LTC2945_MAX_ADIN_THRES_H);
-static SENSOR_DEVICE_ATTR_RO(in2_lowest, ltc2945_value, LTC2945_MIN_ADIN_H);
-static SENSOR_DEVICE_ATTR_RO(in2_highest, ltc2945_value, LTC2945_MAX_ADIN_H);
-static SENSOR_DEVICE_ATTR_WO(in2_reset_history, ltc2945_history,
-			     LTC2945_MIN_ADIN_H);
-
-/* Voltage alarms */
-
-static SENSOR_DEVICE_ATTR_RO(in1_min_alarm, ltc2945_bool, FAULT_VIN_UV);
-static SENSOR_DEVICE_ATTR_RO(in1_max_alarm, ltc2945_bool, FAULT_VIN_OV);
-static SENSOR_DEVICE_ATTR_RO(in2_min_alarm, ltc2945_bool, FAULT_ADIN_UV);
-static SENSOR_DEVICE_ATTR_RO(in2_max_alarm, ltc2945_bool, FAULT_ADIN_OV);
-
-/* Currents (via sense resistor) */
-
-static SENSOR_DEVICE_ATTR_RO(curr1_input, ltc2945_value, LTC2945_SENSE_H);
-static SENSOR_DEVICE_ATTR_RW(curr1_min, ltc2945_value,
-			     LTC2945_MIN_SENSE_THRES_H);
-static SENSOR_DEVICE_ATTR_RW(curr1_max, ltc2945_value,
-			     LTC2945_MAX_SENSE_THRES_H);
-static SENSOR_DEVICE_ATTR_RO(curr1_lowest, ltc2945_value, LTC2945_MIN_SENSE_H);
-static SENSOR_DEVICE_ATTR_RO(curr1_highest, ltc2945_value,
-			     LTC2945_MAX_SENSE_H);
-static SENSOR_DEVICE_ATTR_WO(curr1_reset_history, ltc2945_history,
-			     LTC2945_MIN_SENSE_H);
-
-/* Current alarms */
-
-static SENSOR_DEVICE_ATTR_RO(curr1_min_alarm, ltc2945_bool, FAULT_SENSE_UV);
-static SENSOR_DEVICE_ATTR_RO(curr1_max_alarm, ltc2945_bool, FAULT_SENSE_OV);
-
-/* Power */
-
-static SENSOR_DEVICE_ATTR_RO(power1_input, ltc2945_value, LTC2945_POWER_H);
-static SENSOR_DEVICE_ATTR_RW(power1_min, ltc2945_value,
-			     LTC2945_MIN_POWER_THRES_H);
-static SENSOR_DEVICE_ATTR_RW(power1_max, ltc2945_value,
-			     LTC2945_MAX_POWER_THRES_H);
-static SENSOR_DEVICE_ATTR_RO(power1_input_lowest, ltc2945_value,
-			     LTC2945_MIN_POWER_H);
-static SENSOR_DEVICE_ATTR_RO(power1_input_highest, ltc2945_value,
-			     LTC2945_MAX_POWER_H);
-static SENSOR_DEVICE_ATTR_WO(power1_reset_history, ltc2945_history,
-			     LTC2945_MIN_POWER_H);
-
-/* Power alarms */
-
-static SENSOR_DEVICE_ATTR_RO(power1_min_alarm, ltc2945_bool, FAULT_POWER_UV);
-static SENSOR_DEVICE_ATTR_RO(power1_max_alarm, ltc2945_bool, FAULT_POWER_OV);
-
-static struct attribute *ltc2945_attrs[] = {
-	&sensor_dev_attr_in1_input.dev_attr.attr,
-	&sensor_dev_attr_in1_min.dev_attr.attr,
-	&sensor_dev_attr_in1_max.dev_attr.attr,
-	&sensor_dev_attr_in1_lowest.dev_attr.attr,
-	&sensor_dev_attr_in1_highest.dev_attr.attr,
-	&sensor_dev_attr_in1_reset_history.dev_attr.attr,
-	&sensor_dev_attr_in1_min_alarm.dev_attr.attr,
-	&sensor_dev_attr_in1_max_alarm.dev_attr.attr,
-
-	&sensor_dev_attr_in2_input.dev_attr.attr,
-	&sensor_dev_attr_in2_min.dev_attr.attr,
-	&sensor_dev_attr_in2_max.dev_attr.attr,
-	&sensor_dev_attr_in2_lowest.dev_attr.attr,
-	&sensor_dev_attr_in2_highest.dev_attr.attr,
-	&sensor_dev_attr_in2_reset_history.dev_attr.attr,
-	&sensor_dev_attr_in2_min_alarm.dev_attr.attr,
-	&sensor_dev_attr_in2_max_alarm.dev_attr.attr,
-
-	&sensor_dev_attr_curr1_input.dev_attr.attr,
-	&sensor_dev_attr_curr1_min.dev_attr.attr,
-	&sensor_dev_attr_curr1_max.dev_attr.attr,
-	&sensor_dev_attr_curr1_lowest.dev_attr.attr,
-	&sensor_dev_attr_curr1_highest.dev_attr.attr,
-	&sensor_dev_attr_curr1_reset_history.dev_attr.attr,
-	&sensor_dev_attr_curr1_min_alarm.dev_attr.attr,
-	&sensor_dev_attr_curr1_max_alarm.dev_attr.attr,
-
-	&sensor_dev_attr_power1_input.dev_attr.attr,
-	&sensor_dev_attr_power1_min.dev_attr.attr,
-	&sensor_dev_attr_power1_max.dev_attr.attr,
-	&sensor_dev_attr_power1_input_lowest.dev_attr.attr,
-	&sensor_dev_attr_power1_input_highest.dev_attr.attr,
-	&sensor_dev_attr_power1_reset_history.dev_attr.attr,
-	&sensor_dev_attr_power1_min_alarm.dev_attr.attr,
-	&sensor_dev_attr_power1_max_alarm.dev_attr.attr,
-
-	NULL,
+static umode_t ltc2945_is_visible(const void *data,
+				  enum hwmon_sensor_types type,
+				  u32 attr, int channel)
+{
+	switch (type) {
+	case hwmon_in:
+		if (!channel)
+			return 0;
+		switch (attr) {
+		case hwmon_in_min:
+		case hwmon_in_max:
+			return 0644;
+		case hwmon_in_reset_history:
+			return 0200;
+		default:
+			return 0444;
+		}
+	case hwmon_curr:
+		switch (attr) {
+		case hwmon_curr_min:
+		case hwmon_curr_max:
+			return 0644;
+		case hwmon_curr_reset_history:
+			return 0200;
+		default:
+			return 0444;
+		}
+	case hwmon_power:
+		switch (attr) {
+		case hwmon_power_min:
+		case hwmon_power_max:
+			return 0644;
+		case hwmon_power_reset_history:
+			return 0200;
+		default:
+			return 0444;
+		}
+	default:
+		return 0;
+	}
+}
+
+static const struct hwmon_channel_info * const ltc2945_info[] = {
+	HWMON_CHANNEL_INFO(in,
+			   HWMON_I_INPUT,	/* dummy, skipped in is_visible */
+			   HWMON_I_INPUT | HWMON_I_MIN | HWMON_I_MAX |
+			   HWMON_I_LOWEST | HWMON_I_HIGHEST |
+			   HWMON_I_RESET_HISTORY |
+			   HWMON_I_MIN_ALARM | HWMON_I_MAX_ALARM,
+			   HWMON_I_INPUT | HWMON_I_MIN | HWMON_I_MAX |
+			   HWMON_I_LOWEST | HWMON_I_HIGHEST |
+			   HWMON_I_RESET_HISTORY |
+			   HWMON_I_MIN_ALARM | HWMON_I_MAX_ALARM),
+	/* Current, measured with the sense resistor */
+	HWMON_CHANNEL_INFO(curr,
+			   HWMON_C_INPUT | HWMON_C_MIN | HWMON_C_MAX |
+			   HWMON_C_LOWEST | HWMON_C_HIGHEST |
+			   HWMON_C_RESET_HISTORY |
+			   HWMON_C_MIN_ALARM | HWMON_C_MAX_ALARM),
+	HWMON_CHANNEL_INFO(power,
+			   HWMON_P_INPUT | HWMON_P_MIN | HWMON_P_MAX |
+			   HWMON_P_INPUT_LOWEST | HWMON_P_INPUT_HIGHEST |
+			   HWMON_P_RESET_HISTORY |
+			   HWMON_P_MIN_ALARM | HWMON_P_MAX_ALARM),
+	NULL
+};
+
+static const struct hwmon_ops ltc2945_hwmon_ops = {
+	.is_visible = ltc2945_is_visible,
+	.read = ltc2945_read,
+	.write = ltc2945_write,
+};
+
+static const struct hwmon_chip_info ltc2945_chip_info = {
+	.ops = &ltc2945_hwmon_ops,
+	.info = ltc2945_info,
 };
-ATTRIBUTE_GROUPS(ltc2945);
 
 static const struct regmap_config ltc2945_regmap_config = {
 	.reg_bits = 8,
@@ -501,9 +593,10 @@ static int ltc2945_probe(struct i2c_client *client)
 	/* Clear faults */
 	regmap_write(regmap, LTC2945_FAULT, 0x00);
 
-	hwmon_dev = devm_hwmon_device_register_with_groups(dev, client->name,
-							   data,
-							   ltc2945_groups);
+	hwmon_dev = devm_hwmon_device_register_with_info(dev, client->name,
+							 data,
+							 &ltc2945_chip_info,
+							 NULL);
 	return PTR_ERR_OR_ZERO(hwmon_dev);
 }
 
-- 
2.53.0

