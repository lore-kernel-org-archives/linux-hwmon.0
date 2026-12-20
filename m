Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797746726;
	b=pqgNdyPWXwuNlTPSHQIP8YgaaGn5q4p/K6kJ7BOLQEjoftOxH7LpD3FRBadQvMOrv2Al
	 aI3SusjX4gVyLPxyqZYF3vuLkHN0Ouxka4sg1Lygs3beybg4EAklMiYlur8vIDCbKO4V+
	 OzHofHOlnehSf7zFaGYdkkv8JDiKjtn/UYas7oKS6NYkeXPAm06HDFYAnotUAdg0HuCmQ
	 L9y5kYmU+PsEjGFlodmqCDl+hUmFzZEGaPdeSBklms11F3bo8Sqqz0ClFR5I/9b35raBv
	 GN5ff8ALS3xgyq/9+QbvPD3g6gCkEU/M2WeZzn3ozmJyMuKE8WTCKYmQWTjOfWvQT4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797746726;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tTqoJYgvxTASj3GPFJ4Az2AHFZp1hhXYaJLVIk+4cr4=;
	b=isoPQpsEjeNkKJLQ2C150/Q4TaZIDSnRVzLOp/Njl67sCBoYYd46czyuwZGrrWBK/hHK
	 H5+ePAaRpKEsSMnPA0QQIFI2Lh1FV1kStp/rZoIXBAT4h7estrsqte6WduzF2mlDISRFu
	 UdmZqF9rQy8AH+TVBdYscW/x8Lt6SwMy0FW+gpmoAYs7/nAugXWLujSWf1SMIj12qjpeo
	 bUaY7r6slevQBGjxl8wWfBwlQmw9NVEhiXYsHZKHx8EEpISGMiRISKCDGdbYHv2EKJ0oc
	 yFsNl8ZFp6aG9nbVh9aXp4ViGjI9j/Bj0s5qiHTWZl2ElWikXLB1H865OIHPAPEuIQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bv1dc5nv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC09606A32F;
	Sun, 20 Dec 2026 06:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bv1dc5nv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797746726;
	b=p3yvQ3Sxvu4HnW/xG7ydarl8TONvjs9q1RqgO+TDhX535OSncNQkjSX8yAOSfVwH211I
	 k5ogHhQRjMHXOGq02eBTneHO4K508feZZ6K1U4Ox/Lbg/FLL3r42u5i5rYdEm5P0tVkYz
	 gkNsi3ufrXzYsEft2z+aIIjvFFph1MYZFKqqxD/PjAguCUk3Gelc8XTFDcN5A6AJqmAZb
	 EPO6LyIdj2Qjbsu2MW6NwgVvO1epVAMiYpEdkX8Z5dKzIfTVhmds/bsPGB8W6dqdrB0iZ
	 FT5IUcMSxEOw3o2m5nYs9b4PItUIyAyVxbOcUIxgCpKumXsy8vJdLHLm4mAz8VCaHbg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797746726;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tTqoJYgvxTASj3GPFJ4Az2AHFZp1hhXYaJLVIk+4cr4=;
	b=AQK7qe27UPb4UxMeoeb1RhKuB4UXnwmaSshH02xbuiEjpn7ETsHDPAzYLw678e0BQVHC
	 CQnape4ov1ZMxHBbej7q4zoLz2KLKkIJaw8KxwTQYoealdIzbsJsKRStaLL5iXKh8bIXb
	 SwfSR5nXUPydFQcSKqJnVyhNrHz+EryBozA8jVJjKUroHgeCUji8CPCuo8gg51O1DbwHN
	 gBbnhbLZ4lYpUYlRsZs9DBeLTWMsNxYWKIJ9iatzBEXX9NLTMRnfbHhKATRGNvLoUtGlY
	 NKU0Ta6A1qhaHepQBr791hCFLpBK6YL6C7Ih2E+APYr/u/0nwF3O16z7iyiB5hi5UGg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2BDEC1F000DD;
	Sun, 20 Dec 2026 06:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797746726;
	bh=tTqoJYgvxTASj3GPFJ4Az2AHFZp1hhXYaJLVIk+4cr4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bv1dc5nvTDNJAwgDphGGCki0XOyIgQO9oqtxuFX8YEPYfFZn22LHGqdWk8dY8io5t
	 JkOcVG6NnWlqkaJ9pdheWdRw/+hJPJBjXudhEuUBgamY2Z7YrSnHQ5tEQrJBk0WdRh
	 q5bhO195cMFF5y2RZkZO1Wask1gHrtXvt7TKjs20D+m2ojBQL+Ku0wx7MEBgJqgbN+
	 GaKYuPmIVZe0iKGkO6JOH+burkS2hC+Qlmu0+nsIxPZdUDqjLLx9g/IcM9tVzic8/P
	 Nn9A+9Tl2lpe2Wt0r2P1ifOsxDP8JZzCDJOX8qsRGUrHeBnXbEkrovLRuMn/KLw/Wl
	 VsSSFoFBS01lQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 96C7955B41;
	Sun, 20 Dec 2026 06:05:24 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Sun, 20 Dec 2026 14:05:32 +0800
Subject: [PATCH v5 5/6] hwmon: (ds1621) convert to hwmon info API and
 regmap
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-ds1621-v1-v5-5-fedbd9ed7771@qq.com>
References: <20261220-ds1621-v1-v5-0-fedbd9ed7771@qq.com>
In-Reply-To: <20261220-ds1621-v1-v5-0-fedbd9ed7771@qq.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797746730; l=22744;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=xud53G4Wm0Jiu2UQPYgUIpw0+/FQPM8o9EoVpJ9k5QY=;
 b=Ug6wPefoz0qFIvra/6QPj7V1rQj4nFHwOAVhJZzmaq0eFSLgjjmiHexhxXFw9Q/HkbgRB6tRu
 noqVIwD+pazAtcMZ4hNsootK4PFq+PCVRz8vM4COdh5Deoa/MhV5SP9
X-Developer-Key: i=3514767322@qq.com; a=ed25519;
 pk=VaXiL+9MRiErF9XrJB+1t1IDrfFIVne11twJP7ImNgY=
X-Endpoint-Received: by B4 Relay for 3514767322@qq.com/default with
 auth_id=1791
X-Original-From: Miao Tianzhong <3514767322@qq.com>
Reply-To: 3514767322@qq.com
Content-Transfer-Encoding: 7bit

From: Miao Tianzhong <3514767322@qq.com>

Convert the driver to devm_hwmon_device_register_with_info() and regmap.
The local register cache, the private mutex and the custom sysfs
attributes are removed; alarms and update_interval become standard hwmon
chip attributes, and update_interval is still hidden on the DS1621 and
DS1625.

The Kconfig entry selects REGMAP. The chip type is taken from the match
data, with a check for a missing match. Failed threshold writes drop the
cached register, and alarm reads propagate errors from clearing the
flags; a failed NVB wait after clearing does not lose the reported alarm.

Signed-off-by: Miao Tianzhong <3514767322@qq.com>
---
 drivers/hwmon/Kconfig  |   1 +
 drivers/hwmon/ds1621.c | 622 ++++++++++++++++++++++++++++---------------------
 2 files changed, 351 insertions(+), 272 deletions(-)

diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 37d8611932f1..97aa840c180f 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -578,6 +578,7 @@ config SENSORS_DS620
 config SENSORS_DS1621
 	tristate "Dallas Semiconductor DS1621 and compatibles"
 	depends on I2C
+	select REGMAP
 	help
 	  If you say yes here you get support for Dallas Semiconductor/Maxim
 	  Integrated DS1621 sensor chips and compatible models including:
diff --git a/drivers/hwmon/ds1621.c b/drivers/hwmon/ds1621.c
index 7fa16556b93b..2c12741982a6 100644
--- a/drivers/hwmon/ds1621.c
+++ b/drivers/hwmon/ds1621.c
@@ -22,20 +22,16 @@
  */
 
 #include <linux/module.h>
-#include <linux/init.h>
-#include <linux/slab.h>
-#include <linux/jiffies.h>
-#include <linux/i2c.h>
-#include <linux/hwmon.h>
-#include <linux/hwmon-sysfs.h>
 #include <linux/err.h>
-#include <linux/delay.h>
-#include <linux/mutex.h>
-#include <linux/sysfs.h>
+#include <linux/hwmon.h>
+#include <linux/i2c.h>
+#include <linux/init.h>
 #include <linux/kernel.h>
+#include <linux/regmap.h>
+#include <linux/slab.h>
 
 /* Supported devices */
-enum chips { ds1621, ds1625, ds1631, ds1721, ds1731 };
+enum chips { ds1621 = 1, ds1625, ds1631, ds1721, ds1731 };
 
 /* Insmod parameters */
 static int polarity = -1;
@@ -81,43 +77,25 @@ static const unsigned short ds1721_convrates[] = {
 	750,	/* 12-bits (0.0625, 750, RES[0..1] = 3 */
 };
 
-#define DS1621_CONVERSION_MAX	750
-#define DS1625_CONVERSION_MAX	500
-
 #define DS1621_TEMP_MAX	125000
 #define DS1621_TEMP_MIN	(-55000)
 
 /* The DS1621 temperature registers */
-static const u8 DS1621_REG_TEMP[3] = {
-	0xAA,		/* input, word, RO */
-	0xA2,		/* min, word, RW */
-	0xA1,		/* max, word, RW */
-};
-#define DS1621_REG_CONF			0xAC /* byte, RW */
-#define DS1621_COM_START		0xEE /* no data */
-#define DS1721_COM_START		0x51 /* no data */
-#define DS1621_COM_STOP			0x22 /* no data */
+#define DS1621_REG_TEMP		0xAA	/* input, word, RO */
+#define DS1621_REG_TL		0xA2	/* min, word, RW */
+#define DS1621_REG_TH		0xA1	/* max, word, RW */
+#define DS1621_REG_CONF		0xAC	/* byte, RW */
+#define DS1621_COM_START	0xEE	/* no data */
+#define DS1721_COM_START	0x51	/* no data */
 
 /* The DS1621 configuration register */
 #define DS1621_ALARM_TEMP_HIGH		0x40
 #define DS1621_ALARM_TEMP_LOW		0x20
 
-/* Conversions */
-#define ALARMS_FROM_REG(val) ((val) & \
-			(DS1621_ALARM_TEMP_HIGH | DS1621_ALARM_TEMP_LOW))
-
-/* Each client has this additional data */
 struct ds1621_data {
 	struct i2c_client *client;
-	struct mutex update_lock;
-	bool valid;			/* true if following fields are valid */
-	unsigned long last_updated;	/* In jiffies */
+	struct regmap *regmap;
 	enum chips kind;		/* device type */
-
-	u16 temp[3];			/* Register values, word */
-	u8 zbits;			/* Resolution encoded as number of
-					 * zero bits */
-	u16 update_interval;		/* Conversion rate in milliseconds */
 };
 
 static inline int DS1621_TEMP_FROM_REG(u16 reg)
@@ -138,42 +116,112 @@ static inline u16 DS1621_TEMP_TO_REG(long temp, u8 zbits)
 	return temp;
 }
 
+static int ds1621_reg_read(void *context, unsigned int reg, unsigned int *val)
+{
+	struct i2c_client *client = context;
+	int ret;
+
+	if (reg == DS1621_REG_CONF)
+		ret = i2c_smbus_read_byte_data(client, reg);
+	else
+		ret = i2c_smbus_read_word_swapped(client, reg);
+	if (ret < 0)
+		return ret;
+
+	*val = ret;
+	return 0;
+}
+
+static int ds1621_reg_write(void *context, unsigned int reg, unsigned int val)
+{
+	struct i2c_client *client = context;
+
+	if (reg == DS1621_REG_CONF)
+		return i2c_smbus_write_byte_data(client, reg, val);
+
+	return i2c_smbus_write_word_swapped(client, reg, val);
+}
+
+static const struct regmap_bus ds1621_regmap_bus = {
+	.reg_read = ds1621_reg_read,
+	.reg_write = ds1621_reg_write,
+};
+
+static bool ds1621_reg_readable(struct device *dev, unsigned int reg)
+{
+	switch (reg) {
+	case DS1621_REG_TEMP:
+	case DS1621_REG_TL:
+	case DS1621_REG_TH:
+	case DS1621_REG_CONF:
+		return true;
+	default:
+		return false;
+	}
+}
+
+static bool ds1621_reg_writeable(struct device *dev, unsigned int reg)
+{
+	switch (reg) {
+	case DS1621_REG_TL:
+	case DS1621_REG_TH:
+	case DS1621_REG_CONF:
+		return true;
+	default:
+		return false;
+	}
+}
+
+static bool ds1621_reg_volatile(struct device *dev, unsigned int reg)
+{
+	switch (reg) {
+	case DS1621_REG_TEMP:
+	case DS1621_REG_CONF:
+		return true;
+	default:
+		return false;
+	}
+}
+
+static const struct regmap_config ds1621_regmap_config = {
+	.reg_bits = 8,
+	.val_bits = 16,
+	.max_register = DS1621_REG_CONF,
+	.readable_reg = ds1621_reg_readable,
+	.writeable_reg = ds1621_reg_writeable,
+	.volatile_reg = ds1621_reg_volatile,
+	.cache_type = REGCACHE_MAPLE,
+	.use_single_read = true,
+	.use_single_write = true,
+};
+
 static int ds1621_wait_nvb(struct ds1621_data *data)
 {
-	struct i2c_client *client = data->client;
-	int i, conf;
+	unsigned int conf;
 
 	if (data->kind == ds1721)
 		return 0;
 
-	for (i = 0; i < 20; i++) {
-		conf = i2c_smbus_read_byte_data(client, DS1621_REG_CONF);
-		if (conf < 0)
-			return conf;
-		if (!(conf & DS1621_REG_CONFIG_NVB))
-			return 0;
-		usleep_range(1000, 1500);
-	}
-
-	return -ETIMEDOUT;
+	return regmap_read_poll_timeout(data->regmap, DS1621_REG_CONF, conf,
+					!(conf & DS1621_REG_CONFIG_NVB),
+					1000, 20000);
 }
 
-static int ds1621_init_client(struct ds1621_data *data,
-			      struct i2c_client *client)
+static int ds1621_init_client(struct ds1621_data *data)
 {
-	u8 conf, new_conf, sreg, resol;
+	unsigned int conf, new_conf;
+	u8 sreg;
 	int err;
 
 	err = ds1621_wait_nvb(data);
 	if (err)
 		return err;
 
-	err = i2c_smbus_read_byte_data(client, DS1621_REG_CONF);
-	if (err < 0)
+	err = regmap_read(data->regmap, DS1621_REG_CONF, &conf);
+	if (err)
 		return err;
-	new_conf = conf = err;
-	/* switch to continuous conversion mode */
-	new_conf &= ~DS1621_REG_CONFIG_1SHOT;
+
+	new_conf = conf & ~DS1621_REG_CONFIG_1SHOT;
 
 	/* setup output polarity */
 	if (polarity == 0)
@@ -182,8 +230,7 @@ static int ds1621_init_client(struct ds1621_data *data,
 		new_conf |= DS1621_REG_CONFIG_POLARITY;
 
 	if (conf != new_conf) {
-		err = i2c_smbus_write_byte_data(client, DS1621_REG_CONF,
-						new_conf);
+		err = regmap_write(data->regmap, DS1621_REG_CONF, new_conf);
 		if (err)
 			return err;
 		err = ds1621_wait_nvb(data);
@@ -192,303 +239,334 @@ static int ds1621_init_client(struct ds1621_data *data,
 	}
 
 	switch (data->kind) {
-	case ds1625:
-		data->update_interval = DS1625_CONVERSION_MAX;
-		data->zbits = 7;
-		sreg = DS1621_COM_START;
-		break;
 	case ds1631:
 	case ds1721:
 	case ds1731:
-		resol = (new_conf & DS1621_REG_CONFIG_RESOL) >>
-			 DS1621_REG_CONFIG_RESOL_SHIFT;
-		data->update_interval = ds1721_convrates[resol];
-		data->zbits = 7 - resol;
 		sreg = DS1721_COM_START;
 		break;
 	default:
-		data->update_interval = DS1621_CONVERSION_MAX;
-		data->zbits = 7;
 		sreg = DS1621_COM_START;
 		break;
 	}
 
 	/* start conversion */
-	return i2c_smbus_write_byte(client, sreg);
+	return i2c_smbus_write_byte(data->client, sreg);
 }
 
-static int ds1621_update_client(struct device *dev)
+static int ds1621_clear_alarms(struct ds1621_data *data, unsigned int conf,
+			       unsigned int mask)
 {
-	struct ds1621_data *data = dev_get_drvdata(dev);
-	struct i2c_client *client = data->client;
-	int err = 0;
-
-	mutex_lock(&data->update_lock);
-
-	if (time_after(jiffies, data->last_updated + data->update_interval) ||
-	    !data->valid) {
-		int i;
-
-		dev_dbg(&client->dev, "Starting ds1621 update\n");
-
-		for (i = 0; i < ARRAY_SIZE(data->temp); i++) {
-			err = i2c_smbus_read_word_swapped(client,
-							  DS1621_REG_TEMP[i]);
-			if (err < 0)
-				goto unlock;
-			data->temp[i] = err;
-		}
+	unsigned int in, min, max, new_conf;
+	int err;
 
-		data->last_updated = jiffies;
-		data->valid = true;
-	}
+	if (!(conf & mask))
+		return 0;
 
-	err = 0;
-unlock:
-	mutex_unlock(&data->update_lock);
+	err = regmap_read(data->regmap, DS1621_REG_TEMP, &in);
+	if (err)
+		return err;
+	err = regmap_read(data->regmap, DS1621_REG_TL, &min);
+	if (err)
+		return err;
+	err = regmap_read(data->regmap, DS1621_REG_TH, &max);
+	if (err)
+		return err;
 
-	return err;
-}
+	new_conf = conf;
+	if ((mask & DS1621_ALARM_TEMP_LOW) && (s16)in > (s16)min)
+		new_conf &= ~DS1621_ALARM_TEMP_LOW;
+	if ((mask & DS1621_ALARM_TEMP_HIGH) && (s16)in < (s16)max)
+		new_conf &= ~DS1621_ALARM_TEMP_HIGH;
+	if (new_conf == conf)
+		return 0;
 
-static ssize_t temp_show(struct device *dev, struct device_attribute *da,
-			 char *buf)
-{
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(da);
-	struct ds1621_data *data = dev_get_drvdata(dev);
-	int err;
+	err = ds1621_wait_nvb(data);
+	if (err)
+		return err;
 
-	err = ds1621_update_client(dev);
+	err = regmap_clear_bits(data->regmap, DS1621_REG_CONF,
+				conf ^ new_conf);
 	if (err)
 		return err;
 
-	return sprintf(buf, "%d\n",
-		       DS1621_TEMP_FROM_REG(data->temp[attr->index]));
+	err = ds1621_wait_nvb(data);
+	if (err)
+		dev_dbg(&data->client->dev,
+			"NVB wait failed after clearing alarms: %d\n", err);
+
+	return 0;
 }
 
-static ssize_t temp_store(struct device *dev, struct device_attribute *da,
-			  const char *buf, size_t count)
+static int ds1621_read_alarms(struct ds1621_data *data,
+			      enum hwmon_sensor_types type, u32 attr, long *val)
 {
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(da);
-	struct ds1621_data *data = dev_get_drvdata(dev);
-	u16 reg;
-	long val;
+	unsigned int conf, mask;
 	int err;
 
-	err = kstrtol(buf, 10, &val);
+	err = regmap_read(data->regmap, DS1621_REG_CONF, &conf);
 	if (err)
 		return err;
 
-	mutex_lock(&data->update_lock);
-	err = ds1621_wait_nvb(data);
-	if (err)
-		goto unlock;
-	reg = DS1621_TEMP_TO_REG(val, data->zbits);
-	err = i2c_smbus_write_word_swapped(data->client,
-					   DS1621_REG_TEMP[attr->index], reg);
-	if (!err) {
-		data->temp[attr->index] = reg;
-		err = ds1621_wait_nvb(data);
+	switch (type) {
+	case hwmon_chip:
+		if (attr != hwmon_chip_alarms)
+			return -EOPNOTSUPP;
+		*val = conf & (DS1621_ALARM_TEMP_HIGH | DS1621_ALARM_TEMP_LOW);
+		mask = DS1621_ALARM_TEMP_HIGH | DS1621_ALARM_TEMP_LOW;
+		break;
+	case hwmon_temp:
+		switch (attr) {
+		case hwmon_temp_min_alarm:
+			*val = !!(conf & DS1621_ALARM_TEMP_LOW);
+			mask = DS1621_ALARM_TEMP_LOW;
+			break;
+		case hwmon_temp_max_alarm:
+			*val = !!(conf & DS1621_ALARM_TEMP_HIGH);
+			mask = DS1621_ALARM_TEMP_HIGH;
+			break;
+		default:
+			return -EOPNOTSUPP;
+		}
+		break;
+	default:
+		return -EOPNOTSUPP;
 	}
-unlock:
-	mutex_unlock(&data->update_lock);
-	return err < 0 ? err : count;
+
+	return ds1621_clear_alarms(data, conf, mask);
 }
 
-static int ds1621_read_alarm_flags(struct device *dev, u8 mask)
+static int ds1621_read(struct device *dev, enum hwmon_sensor_types type,
+		       u32 attr, int channel, long *val)
 {
 	struct ds1621_data *data = dev_get_drvdata(dev);
-	struct i2c_client *client = data->client;
-	u16 in, min, max;
-	u8 conf, new_conf;
+	unsigned int reg, conf;
 	int err;
 
-	mutex_lock(&data->update_lock);
+	switch (type) {
+	case hwmon_temp:
+		switch (attr) {
+		case hwmon_temp_input:
+			reg = DS1621_REG_TEMP;
+			break;
+		case hwmon_temp_min:
+			reg = DS1621_REG_TL;
+			break;
+		case hwmon_temp_max:
+			reg = DS1621_REG_TH;
+			break;
+		case hwmon_temp_min_alarm:
+		case hwmon_temp_max_alarm:
+			return ds1621_read_alarms(data, type, attr, val);
+		default:
+			return -EOPNOTSUPP;
+		}
 
-	err = ds1621_wait_nvb(data);
-	if (err < 0)
-		goto unlock;
-
-	err = i2c_smbus_read_byte_data(client, DS1621_REG_CONF);
-	if (err < 0)
-		goto unlock;
-	conf = err;
-
-	if (conf & mask) {
-		err = i2c_smbus_read_word_swapped(client, DS1621_REG_TEMP[0]);
-		if (err < 0)
-			goto unlock;
-		in = err;
-		err = i2c_smbus_read_word_swapped(client, DS1621_REG_TEMP[1]);
-		if (err < 0)
-			goto unlock;
-		min = err;
-		err = i2c_smbus_read_word_swapped(client, DS1621_REG_TEMP[2]);
-		if (err < 0)
-			goto unlock;
-		max = err;
-
-		new_conf = conf;
-		if ((mask & DS1621_ALARM_TEMP_LOW) && (s16)in > (s16)min)
-			new_conf &= ~DS1621_ALARM_TEMP_LOW;
-		if ((mask & DS1621_ALARM_TEMP_HIGH) && (s16)in < (s16)max)
-			new_conf &= ~DS1621_ALARM_TEMP_HIGH;
-		if (new_conf != conf) {
-			err = i2c_smbus_write_byte_data(client, DS1621_REG_CONF,
-							new_conf);
-			if (err < 0)
-				goto unlock;
-			err = ds1621_wait_nvb(data);
-			if (err < 0)
-				dev_dbg(&client->dev,
-					"NVB wait failed after clearing alarms: %d\n",
-					err);
+		err = regmap_read(data->regmap, reg, &conf);
+		if (err)
+			return err;
+		*val = DS1621_TEMP_FROM_REG(conf);
+		return 0;
+	case hwmon_chip:
+		switch (attr) {
+		case hwmon_chip_alarms:
+			return ds1621_read_alarms(data, type, attr, val);
+		case hwmon_chip_update_interval:
+			if (data->kind == ds1621 || data->kind == ds1625)
+				return -EOPNOTSUPP;
+			err = regmap_read(data->regmap, DS1621_REG_CONF, &conf);
+			if (err)
+				return err;
+			*val = ds1721_convrates[(conf & DS1621_REG_CONFIG_RESOL) >>
+						DS1621_REG_CONFIG_RESOL_SHIFT];
+			return 0;
+		default:
+			return -EOPNOTSUPP;
 		}
+	default:
+		return -EOPNOTSUPP;
 	}
-
-	err = conf;
-unlock:
-	mutex_unlock(&data->update_lock);
-	return err;
 }
 
-static ssize_t alarms_show(struct device *dev, struct device_attribute *da,
-			   char *buf)
+static int ds1621_write_temp(struct ds1621_data *data, u32 attr, long val)
 {
-	int conf = ds1621_read_alarm_flags(dev, DS1621_ALARM_TEMP_LOW |
-					   DS1621_ALARM_TEMP_HIGH);
+	unsigned int addr, conf, reg;
+	u8 zbits;
+	int err;
 
-	if (conf < 0)
-		return conf;
+	addr = attr == hwmon_temp_min ? DS1621_REG_TL : DS1621_REG_TH;
 
-	return sysfs_emit(buf, "%d\n", ALARMS_FROM_REG(conf));
-}
+	err = ds1621_wait_nvb(data);
+	if (err)
+		return err;
 
-static ssize_t alarm_show(struct device *dev, struct device_attribute *da,
-			  char *buf)
-{
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(da);
-	int conf = ds1621_read_alarm_flags(dev, attr->index);
+	if (data->kind == ds1621 || data->kind == ds1625) {
+		zbits = 7;
+	} else {
+		err = regmap_read(data->regmap, DS1621_REG_CONF, &conf);
+		if (err)
+			return err;
+		zbits = 7 - ((conf & DS1621_REG_CONFIG_RESOL) >>
+			     DS1621_REG_CONFIG_RESOL_SHIFT);
+	}
 
-	if (conf < 0)
-		return conf;
+	reg = DS1621_TEMP_TO_REG(val, zbits);
+	err = regmap_write(data->regmap, addr, reg);
+	if (err)
+		goto drop_cache;
 
-	return sysfs_emit(buf, "%d\n", !!(conf & attr->index));
-}
+	err = ds1621_wait_nvb(data);
+	if (err)
+		goto drop_cache;
 
-static ssize_t update_interval_show(struct device *dev,
-				    struct device_attribute *da, char *buf)
-{
-	struct ds1621_data *data = dev_get_drvdata(dev);
-	return sysfs_emit(buf, "%hu\n", data->update_interval);
+	return 0;
+
+drop_cache:
+	regcache_drop_region(data->regmap, addr, addr);
+	return err;
 }
 
-static ssize_t update_interval_store(struct device *dev,
-				     struct device_attribute *da,
-				     const char *buf, size_t count)
+static int ds1621_write_update_interval(struct ds1621_data *data, long val)
 {
-	struct ds1621_data *data = dev_get_drvdata(dev);
-	struct i2c_client *client = data->client;
 	unsigned long convrate;
-	u8 conf;
-	s32 err;
-	int resol = 0;
+	int resol = 0, err;
 
-	err = kstrtoul(buf, 10, &convrate);
-	if (err)
-		return err;
+	if (data->kind == ds1621 || data->kind == ds1625)
+		return -EOPNOTSUPP;
+	if (val < 0)
+		return -EINVAL;
+
+	convrate = val;
 
 	/* Convert rate into resolution bits */
 	while (resol < (ARRAY_SIZE(ds1721_convrates) - 1) &&
 	       convrate > ds1721_convrates[resol])
 		resol++;
 
-	mutex_lock(&data->update_lock);
 	err = ds1621_wait_nvb(data);
-	if (err < 0)
-		goto unlock;
-	err = i2c_smbus_read_byte_data(client, DS1621_REG_CONF);
-	if (err < 0)
-		goto unlock;
-	conf = err;
-	conf &= ~DS1621_REG_CONFIG_RESOL;
-	conf |= (resol << DS1621_REG_CONFIG_RESOL_SHIFT);
-	err = i2c_smbus_write_byte_data(client, DS1621_REG_CONF, conf);
-	if (err < 0)
-		goto unlock;
-	err = ds1621_wait_nvb(data);
-	if (err < 0)
-		goto unlock;
-	data->update_interval = ds1721_convrates[resol];
-	data->zbits = 7 - resol;
-unlock:
-	mutex_unlock(&data->update_lock);
-
-	return err < 0 ? err : count;
-}
+	if (err)
+		return err;
 
-static DEVICE_ATTR_RO(alarms);
-static DEVICE_ATTR_RW(update_interval);
-
-static SENSOR_DEVICE_ATTR_RO(temp1_input, temp, 0);
-static SENSOR_DEVICE_ATTR_RW(temp1_min, temp, 1);
-static SENSOR_DEVICE_ATTR_RW(temp1_max, temp, 2);
-static SENSOR_DEVICE_ATTR_RO(temp1_min_alarm, alarm, DS1621_ALARM_TEMP_LOW);
-static SENSOR_DEVICE_ATTR_RO(temp1_max_alarm, alarm, DS1621_ALARM_TEMP_HIGH);
-
-static struct attribute *ds1621_attributes[] = {
-	&sensor_dev_attr_temp1_input.dev_attr.attr,
-	&sensor_dev_attr_temp1_min.dev_attr.attr,
-	&sensor_dev_attr_temp1_max.dev_attr.attr,
-	&sensor_dev_attr_temp1_min_alarm.dev_attr.attr,
-	&sensor_dev_attr_temp1_max_alarm.dev_attr.attr,
-	&dev_attr_alarms.attr,
-	&dev_attr_update_interval.attr,
-	NULL
-};
+	err = regmap_update_bits(data->regmap, DS1621_REG_CONF,
+				 DS1621_REG_CONFIG_RESOL,
+				 resol << DS1621_REG_CONFIG_RESOL_SHIFT);
+	if (err)
+		return err;
 
-static umode_t ds1621_attribute_visible(struct kobject *kobj,
-					struct attribute *attr, int index)
+	return ds1621_wait_nvb(data);
+}
+
+static int ds1621_write(struct device *dev, enum hwmon_sensor_types type,
+			u32 attr, int channel, long val)
 {
-	struct device *dev = kobj_to_dev(kobj);
 	struct ds1621_data *data = dev_get_drvdata(dev);
 
-	if (attr == &dev_attr_update_interval.attr)
-		if (data->kind == ds1621 || data->kind == ds1625)
-			/* shhh, we're hiding update_interval */
+	switch (type) {
+	case hwmon_temp:
+		switch (attr) {
+		case hwmon_temp_min:
+		case hwmon_temp_max:
+			return ds1621_write_temp(data, attr, val);
+		default:
+			return -EOPNOTSUPP;
+		}
+	case hwmon_chip:
+		switch (attr) {
+		case hwmon_chip_update_interval:
+			return ds1621_write_update_interval(data, val);
+		default:
+			return -EOPNOTSUPP;
+		}
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static umode_t ds1621_is_visible(const void *drvdata,
+				 enum hwmon_sensor_types type,
+				 u32 attr, int channel)
+{
+	const struct ds1621_data *data = drvdata;
+
+	switch (type) {
+	case hwmon_chip:
+		switch (attr) {
+		case hwmon_chip_alarms:
+			return 0444;
+		case hwmon_chip_update_interval:
+			if (data->kind == ds1621 || data->kind == ds1625)
+				return 0;
+			return 0644;
+		default:
 			return 0;
-	return attr->mode;
+		}
+	case hwmon_temp:
+		switch (attr) {
+		case hwmon_temp_input:
+		case hwmon_temp_min_alarm:
+		case hwmon_temp_max_alarm:
+			return 0444;
+		case hwmon_temp_min:
+		case hwmon_temp_max:
+			return 0644;
+		default:
+			return 0;
+		}
+	default:
+		return 0;
+	}
 }
 
-static const struct attribute_group ds1621_group = {
-	.attrs = ds1621_attributes,
-	.is_visible = ds1621_attribute_visible
+static const struct hwmon_ops ds1621_hwmon_ops = {
+	.is_visible = ds1621_is_visible,
+	.read = ds1621_read,
+	.write = ds1621_write,
+};
+
+static const struct hwmon_channel_info * const ds1621_channel_info[] = {
+	HWMON_CHANNEL_INFO(chip,
+			   HWMON_C_ALARMS | HWMON_C_UPDATE_INTERVAL),
+	HWMON_CHANNEL_INFO(temp,
+			   HWMON_T_INPUT | HWMON_T_MIN | HWMON_T_MAX |
+			   HWMON_T_MIN_ALARM | HWMON_T_MAX_ALARM),
+	NULL
+};
+
+static const struct hwmon_chip_info ds1621_chip_info = {
+	.ops = &ds1621_hwmon_ops,
+	.info = ds1621_channel_info,
 };
-__ATTRIBUTE_GROUPS(ds1621);
 
 static int ds1621_probe(struct i2c_client *client)
 {
+	struct device *dev = &client->dev;
 	struct ds1621_data *data;
-	struct device *hwmon_dev;
+	const void *match;
 	int err;
 
-	data = devm_kzalloc_obj(&client->dev, struct ds1621_data);
+	data = devm_kzalloc_obj(dev, struct ds1621_data);
 	if (!data)
 		return -ENOMEM;
 
-	mutex_init(&data->update_lock);
-
-	data->kind = (uintptr_t)i2c_get_match_data(client);
 	data->client = client;
+	match = i2c_get_match_data(client);
+	if (!match)
+		return -ENODEV;
+	data->kind = (uintptr_t)match;
+
+	data->regmap = devm_regmap_init(dev, &ds1621_regmap_bus, client,
+					&ds1621_regmap_config);
+	if (IS_ERR(data->regmap))
+		return PTR_ERR(data->regmap);
 
-	/* Initialize the DS1621 chip */
-	err = ds1621_init_client(data, client);
+	err = ds1621_init_client(data);
 	if (err)
-		return dev_err_probe(&client->dev, err, "failed to initialize chip\n");
+		return dev_err_probe(dev, err, "failed to initialize chip\n");
 
-	hwmon_dev = devm_hwmon_device_register_with_groups(&client->dev,
-							   client->name, data,
-							   ds1621_groups);
-	return PTR_ERR_OR_ZERO(hwmon_dev);
+	return PTR_ERR_OR_ZERO(devm_hwmon_device_register_with_info(dev,
+								   client->name,
+								   data,
+								   &ds1621_chip_info,
+								   NULL));
 }
 
 static const struct i2c_device_id ds1621_id[] = {
@@ -504,7 +582,7 @@ MODULE_DEVICE_TABLE(i2c, ds1621_id);
 /* This is the driver that will be inserted */
 static struct i2c_driver ds1621_driver = {
 	.driver = {
-		.name	= "ds1621",
+		.name		= "ds1621",
 	},
 	.probe		= ds1621_probe,
 	.id_table	= ds1621_id,

-- 
2.56.1


