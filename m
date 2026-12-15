Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797312693;
	b=U7BoizWuftktfwyTt4Fux/+fIXzk9G6iIAudc9iTwDsUJrsVLGHyzowj1i8ZwpKkMpN9
	 ZikSC+8D5cPwrmGzYo8Af2tZe9X35nyeQVQeMh7a/XLFQnBprNAaqsR4rWBYEGTmsd4kR
	 ApzMxUfIhq70MaQKpLJhTs5CWItUPyOQndOHzJzEKbjJjxAam/ZcXuwVgTvyd62GD0sRe
	 uzDjrOO8J4zBdNFf+P3YZY70udDT25yTMEGMWH5gDWFad/0O25nGJeGuyI0DYblNweMh/
	 747WN+HGdTCk+YG7W+DvUgA6STF2uk6gEerM+djuPh4Djzqk9kwyNU4a+yxWGHe76KQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312693;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OmSDmAW+BX1OIoCwsTaCHp+R1taK1vYAy7dWrLBipsk=;
	b=qbGYAgXFYOyzxKTA0Ie0/cnuR1Er3mCfMvyQiXvJJnFUVtPOukRpZTb3GPCwWY7o3aiT
	 I20047Cyh/kCuOl3UYbt26otE6QgtkPKQ6ChQ21BEIxjdKb872URAlHAb255Y+3p19drB
	 kGrouubT8+zI/kg9V6ZPblv7jVIH5WeJAfSKCILb52lgJMWdbbX9hfCE1fX9HiA1/xTIl
	 Op2Bus3zlRdaHGDKmDTGvWrZuh6TP4jhBe+T0VMZtnp1r6HJLXBgfwd+lv4gMV99fc/IQ
	 uU1vGZMF5t843raYwWemao/0U0vkO5KX2RAii0ELB0St95V6Ot/dBQzZcbZsvqRuasg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMD2tNpK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D51606A32C;
	Tue, 15 Dec 2026 05:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMD2tNpK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797312693;
	b=FWI6zPWFNd763IBX16B4zOgXmAO79R75PNB/K1vBkQbKHj3dKIjgLh7uXgsge6xfQuU8
	 ObSgPCfxGXPI13vCfGJQlwuSrsPQnghm94VyjoygQLjJrud85qOMoe4xexvDxBOC6USp3
	 Pp1RVUXsTLO7vMkVHzraWe4vIidsLs8AW/ij4yAeYmXONGH48uDjpVP19pDEW+dK1Y5dD
	 DYKtAR4NMVC7RWwyQsMmkdg9oFbJMyKePA65dRgIKl6V2Wfz7k/gkvufosc9Fyg0AKggI
	 3Fsp56D8WkYmJ4IU6L405+yL0Un1GZitLJuoW28q7Jo4fOLEmXe1kPnYsVfW/HpnqFg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797312693;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OmSDmAW+BX1OIoCwsTaCHp+R1taK1vYAy7dWrLBipsk=;
	b=hQxwr2cvk2WxHCQxzauG8+HDdAdnMNwitlTDNZJntjNec4gOJ3vx4lnXGZzDThsxGM2n
	 zysue7piS+t9RhnFRPnTtylBF3fHpDO9Xpo41qQND8Jsxn5Hh/ELnKauqgAXyNjipZD/D
	 SzqEPKE5ItzcQ9f4C+DDWMZm+E8uMa7PEDgbTdLPYOV7OPKsayujZ6zdk8c6lT9e7htFF
	 EgKPT/augih4PLZgx4/FO4GSjr9jLrYndqjA50Y1d3zH5Ya3y/9UbIUSbnPxXxRCXR2Dp
	 ENyKazgob+be4rgodNg8cG2QXFt4QRt9x2nSKCXOorGq8QQg6U1mxJrrDPoaJ99h6IQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9DAF11F01566;
	Tue, 15 Dec 2026 05:31:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797312693;
	bh=OmSDmAW+BX1OIoCwsTaCHp+R1taK1vYAy7dWrLBipsk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QMD2tNpKMn5rPezNMO/DmosXjhlZtp/139XJAt8m4eJXLLUWJkVCsUh7Q+WEFA9GZ
	 slIzEuHEC6BOO9V8inV8cyhcnIG2Rn8v50cjauPeV3I8ve9s0n36SwGj6On0p36hBS
	 z8h0vvCjd+hpG4Gjx6Ubck27U9k45bX08izH4usyN2r8leuAyo6gY1Ej3+Ou+dyYuO
	 Xzyn7QpzyYuhueDy/AQNxdV4lxGG1P2KWQnxzWs+qy8jZQ0j6FQBzHQEv3xk1tQgZ8
	 Q9cTjVPPABh3lxPp04g9gp2D+OF7B71kQojITC6h5AQd5I3Pof6+nPJPtirJNql/Ic
	 Bb9ekCVvOh8ZA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 29F5A53FB9;
	Tue, 15 Dec 2026 05:31:32 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Tue, 15 Dec 2026 13:31:29 +0800
Subject: [PATCH 2/2] hwmon: (ds1621) convert to hwmon info API and add DT
 support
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
Message-Id: <20261215-ds1621-v1-v1-2-eefe242a5fb8@qq.com>
References: <20261215-ds1621-v1-v1-0-eefe242a5fb8@qq.com>
In-Reply-To: <20261215-ds1621-v1-v1-0-eefe242a5fb8@qq.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797312689; l=13256;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=V51Xqv4B7o8mLxQj476caj1RC4lzfeGk42dMOOU6GNE=;
 b=d8oA7Zs2DqCjIETfy5l3BMhZ3tMjLNDS/kwYmS1v5A3lvMwb1Fb2rYlW5dOAMg4/OJSFcD172
 wSTU2YFW4gHB5qF6fqQsqD/K+Yjc1R3a5w6f37ODVORrwbovlqC31nH
X-Developer-Key: i=3514767322@qq.com; a=ed25519;
 pk=VaXiL+9MRiErF9XrJB+1t1IDrfFIVne11twJP7ImNgY=
X-Endpoint-Received: by B4 Relay for 3514767322@qq.com/default with
 auth_id=1791
X-Original-From: Miao Tianzhong <3514767322@qq.com>
Reply-To: 3514767322@qq.com
Content-Transfer-Encoding: 7bit

From: Miao Tianzhong <3514767322@qq.com>

The ds1621 driver still uses the old hwmon registration API and creates
its attributes by hand. I converted it to
devm_hwmon_device_register_with_info(), so the hwmon core now creates the
temperature attributes. The custom alarms and update_interval attributes
are still exposed through an extra attribute group; update_interval
remains hidden on the DS1621 and DS1625, which do not support programmable
conversion rates.

The driver had no devicetree support either, so I added an of_match_table
for the supported chips and moved the hwmon name over to the chip type.
DT users now get the same name as the other instantiation methods.

While working on the conversion I fixed a few smaller issues. The cached
configuration register was not updated after the driver cleared alarm
flags, so the alarm attributes could report stale bits. I2C errors during
probe and in the read/write paths were ignored as well. Writing TH and TL
in quick succession could also lose the second value while the chip was
still busy with the EEPROM write; the driver now waits for that write
cycle to finish.

Signed-off-by: Miao Tianzhong <3514767322@qq.com>
---
 drivers/hwmon/ds1621.c | 259 ++++++++++++++++++++++++++++++++++++-------------
 1 file changed, 191 insertions(+), 68 deletions(-)

diff --git a/drivers/hwmon/ds1621.c b/drivers/hwmon/ds1621.c
index 9c4590efee7a..8c0f991534ac 100644
--- a/drivers/hwmon/ds1621.c
+++ b/drivers/hwmon/ds1621.c
@@ -27,15 +27,24 @@
 #include <linux/jiffies.h>
 #include <linux/i2c.h>
 #include <linux/hwmon.h>
-#include <linux/hwmon-sysfs.h>
 #include <linux/err.h>
 #include <linux/mutex.h>
 #include <linux/sysfs.h>
 #include <linux/kernel.h>
+#include <linux/delay.h>
+#include <linux/of.h>
 
 /* Supported devices */
 enum chips { ds1621, ds1625, ds1631, ds1721, ds1731 };
 
+static const char * const ds1621_names[] = {
+	[ds1621] = "ds1621",
+	[ds1625] = "ds1625",
+	[ds1631] = "ds1631",
+	[ds1721] = "ds1721",
+	[ds1731] = "ds1731",
+};
+
 /* Insmod parameters */
 static int polarity = -1;
 module_param(polarity, int, 0);
@@ -138,12 +147,16 @@ static inline u16 DS1621_TEMP_TO_REG(long temp, u8 zbits)
 	return temp;
 }
 
-static void ds1621_init_client(struct ds1621_data *data,
-			       struct i2c_client *client)
+static int ds1621_init_client(struct ds1621_data *data,
+			      struct i2c_client *client)
 {
 	u8 conf, new_conf, sreg, resol;
+	int err;
 
-	new_conf = conf = i2c_smbus_read_byte_data(client, DS1621_REG_CONF);
+	err = i2c_smbus_read_byte_data(client, DS1621_REG_CONF);
+	if (err < 0)
+		return err;
+	new_conf = conf = err;
 	/* switch to continuous conversion mode */
 	new_conf &= ~DS1621_REG_CONFIG_1SHOT;
 
@@ -153,8 +166,12 @@ static void ds1621_init_client(struct ds1621_data *data,
 	else if (polarity == 1)
 		new_conf |= DS1621_REG_CONFIG_POLARITY;
 
-	if (conf != new_conf)
-		i2c_smbus_write_byte_data(client, DS1621_REG_CONF, new_conf);
+	if (conf != new_conf) {
+		err = i2c_smbus_write_byte_data(client, DS1621_REG_CONF,
+						new_conf);
+		if (err)
+			return err;
+	}
 
 	switch (data->kind) {
 	case ds1625:
@@ -179,14 +196,15 @@ static void ds1621_init_client(struct ds1621_data *data,
 	}
 
 	/* start conversion */
-	i2c_smbus_write_byte(client, sreg);
+	return i2c_smbus_write_byte(client, sreg);
 }
 
-static struct ds1621_data *ds1621_update_client(struct device *dev)
+static int ds1621_update_client(struct device *dev)
 {
 	struct ds1621_data *data = dev_get_drvdata(dev);
 	struct i2c_client *client = data->client;
 	u8 new_conf;
+	int err = 0;
 
 	mutex_lock(&data->update_lock);
 
@@ -196,11 +214,18 @@ static struct ds1621_data *ds1621_update_client(struct device *dev)
 
 		dev_dbg(&client->dev, "Starting ds1621 update\n");
 
-		data->conf = i2c_smbus_read_byte_data(client, DS1621_REG_CONF);
+		err = i2c_smbus_read_byte_data(client, DS1621_REG_CONF);
+		if (err < 0)
+			goto unlock;
+		data->conf = err;
 
-		for (i = 0; i < ARRAY_SIZE(data->temp); i++)
-			data->temp[i] = i2c_smbus_read_word_swapped(client,
-							 DS1621_REG_TEMP[i]);
+		for (i = 0; i < ARRAY_SIZE(data->temp); i++) {
+			err = i2c_smbus_read_word_swapped(client,
+							  DS1621_REG_TEMP[i]);
+			if (err < 0)
+				goto unlock;
+			data->temp[i] = err;
+		}
 
 		/* reset alarms if necessary */
 		new_conf = data->conf;
@@ -208,67 +233,155 @@ static struct ds1621_data *ds1621_update_client(struct device *dev)
 			new_conf &= ~DS1621_ALARM_TEMP_LOW;
 		if (data->temp[0] < data->temp[2])	/* input < max */
 			new_conf &= ~DS1621_ALARM_TEMP_HIGH;
-		if (data->conf != new_conf)
-			i2c_smbus_write_byte_data(client, DS1621_REG_CONF,
-						  new_conf);
+		if (data->conf != new_conf) {
+			int ret;
+
+			ret = i2c_smbus_write_byte_data(client, DS1621_REG_CONF,
+							new_conf);
+			if (!ret)
+				data->conf = new_conf;
+		}
 
 		data->last_updated = jiffies;
 		data->valid = true;
 	}
 
+	err = 0;
+unlock:
 	mutex_unlock(&data->update_lock);
 
-	return data;
+	return err;
 }
 
-static ssize_t temp_show(struct device *dev, struct device_attribute *da,
-			 char *buf)
+static int ds1621_read(struct device *dev, enum hwmon_sensor_types type,
+		       u32 attr, int channel, long *val)
 {
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(da);
-	struct ds1621_data *data = ds1621_update_client(dev);
-	return sprintf(buf, "%d\n",
-		       DS1621_TEMP_FROM_REG(data->temp[attr->index]));
-}
-
-static ssize_t temp_store(struct device *dev, struct device_attribute *da,
-			  const char *buf, size_t count)
-{
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(da);
 	struct ds1621_data *data = dev_get_drvdata(dev);
-	long val;
 	int err;
 
-	err = kstrtol(buf, 10, &val);
+	if (type != hwmon_temp)
+		return -EOPNOTSUPP;
+
+	err = ds1621_update_client(dev);
 	if (err)
 		return err;
 
+	switch (attr) {
+	case hwmon_temp_input:
+		*val = DS1621_TEMP_FROM_REG(data->temp[0]);
+		return 0;
+	case hwmon_temp_min:
+		*val = DS1621_TEMP_FROM_REG(data->temp[1]);
+		return 0;
+	case hwmon_temp_max:
+		*val = DS1621_TEMP_FROM_REG(data->temp[2]);
+		return 0;
+	case hwmon_temp_min_alarm:
+		*val = !!(data->conf & DS1621_ALARM_TEMP_LOW);
+		return 0;
+	case hwmon_temp_max_alarm:
+		*val = !!(data->conf & DS1621_ALARM_TEMP_HIGH);
+		return 0;
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static int ds1621_write(struct device *dev, enum hwmon_sensor_types type,
+			u32 attr, int channel, long val)
+{
+	struct ds1621_data *data = dev_get_drvdata(dev);
+	u16 reg;
+	int index, err;
+
+	if (type != hwmon_temp)
+		return -EOPNOTSUPP;
+
+	switch (attr) {
+	case hwmon_temp_min:
+		index = 1;
+		break;
+	case hwmon_temp_max:
+		index = 2;
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	reg = DS1621_TEMP_TO_REG(val, data->zbits);
 	mutex_lock(&data->update_lock);
-	data->temp[attr->index] = DS1621_TEMP_TO_REG(val, data->zbits);
-	i2c_smbus_write_word_swapped(data->client, DS1621_REG_TEMP[attr->index],
-				     data->temp[attr->index]);
+	err = i2c_smbus_write_word_swapped(data->client,
+					   DS1621_REG_TEMP[index], reg);
+	if (!err) {
+		data->temp[index] = reg;
+		/*
+		 * TH and TL are backed by nonvolatile memory; wait for the
+		 * EEPROM write cycle (up to 10 ms) so that a following write
+		 * is not lost while the chip is busy.
+		 */
+		usleep_range(10000, 15000);
+	}
 	mutex_unlock(&data->update_lock);
-	return count;
+
+	return err;
 }
 
-static ssize_t alarms_show(struct device *dev, struct device_attribute *da,
-			   char *buf)
+static umode_t ds1621_is_visible(const void *drvdata,
+				 enum hwmon_sensor_types type,
+				 u32 attr, int channel)
 {
-	struct ds1621_data *data = ds1621_update_client(dev);
-	return sprintf(buf, "%d\n", ALARMS_FROM_REG(data->conf));
+	if (type != hwmon_temp)
+		return 0;
+
+	switch (attr) {
+	case hwmon_temp_input:
+	case hwmon_temp_min_alarm:
+	case hwmon_temp_max_alarm:
+		return 0444;
+	case hwmon_temp_min:
+	case hwmon_temp_max:
+		return 0644;
+	default:
+		return 0;
+	}
 }
 
-static ssize_t alarm_show(struct device *dev, struct device_attribute *da,
-			  char *buf)
+static const struct hwmon_ops ds1621_hwmon_ops = {
+	.is_visible = ds1621_is_visible,
+	.read = ds1621_read,
+	.write = ds1621_write,
+};
+
+static const struct hwmon_channel_info * const ds1621_channel_info[] = {
+	HWMON_CHANNEL_INFO(temp,
+			   HWMON_T_INPUT | HWMON_T_MIN | HWMON_T_MAX |
+			   HWMON_T_MIN_ALARM | HWMON_T_MAX_ALARM),
+	NULL
+};
+
+static const struct hwmon_chip_info ds1621_chip_info = {
+	.ops = &ds1621_hwmon_ops,
+	.info = ds1621_channel_info,
+};
+
+static ssize_t alarms_show(struct device *dev, struct device_attribute *da,
+			   char *buf)
 {
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(da);
-	struct ds1621_data *data = ds1621_update_client(dev);
-	return sprintf(buf, "%d\n", !!(data->conf & attr->index));
+	struct ds1621_data *data = dev_get_drvdata(dev);
+	int err;
+
+	err = ds1621_update_client(dev);
+	if (err)
+		return err;
+
+	return sysfs_emit(buf, "%d\n", ALARMS_FROM_REG(data->conf));
 }
 
 static ssize_t update_interval_show(struct device *dev,
 				    struct device_attribute *da, char *buf)
 {
 	struct ds1621_data *data = dev_get_drvdata(dev);
+
 	return sysfs_emit(buf, "%hu\n", data->update_interval);
 }
 
@@ -279,6 +392,7 @@ static ssize_t update_interval_store(struct device *dev,
 	struct ds1621_data *data = dev_get_drvdata(dev);
 	struct i2c_client *client = data->client;
 	unsigned long convrate;
+	u8 conf;
 	s32 err;
 	int resol = 0;
 
@@ -292,32 +406,28 @@ static ssize_t update_interval_store(struct device *dev,
 		resol++;
 
 	mutex_lock(&data->update_lock);
-	data->conf = i2c_smbus_read_byte_data(client, DS1621_REG_CONF);
-	data->conf &= ~DS1621_REG_CONFIG_RESOL;
-	data->conf |= (resol << DS1621_REG_CONFIG_RESOL_SHIFT);
-	i2c_smbus_write_byte_data(client, DS1621_REG_CONF, data->conf);
+	err = i2c_smbus_read_byte_data(client, DS1621_REG_CONF);
+	if (err < 0)
+		goto unlock;
+	conf = err;
+	conf &= ~DS1621_REG_CONFIG_RESOL;
+	conf |= (resol << DS1621_REG_CONFIG_RESOL_SHIFT);
+	err = i2c_smbus_write_byte_data(client, DS1621_REG_CONF, conf);
+	if (err < 0)
+		goto unlock;
+	data->conf = conf;
 	data->update_interval = ds1721_convrates[resol];
 	data->zbits = 7 - resol;
+unlock:
 	mutex_unlock(&data->update_lock);
 
-	return count;
+	return err < 0 ? err : count;
 }
 
 static DEVICE_ATTR_RO(alarms);
 static DEVICE_ATTR_RW(update_interval);
 
-static SENSOR_DEVICE_ATTR_RO(temp1_input, temp, 0);
-static SENSOR_DEVICE_ATTR_RW(temp1_min, temp, 1);
-static SENSOR_DEVICE_ATTR_RW(temp1_max, temp, 2);
-static SENSOR_DEVICE_ATTR_RO(temp1_min_alarm, alarm, DS1621_ALARM_TEMP_LOW);
-static SENSOR_DEVICE_ATTR_RO(temp1_max_alarm, alarm, DS1621_ALARM_TEMP_HIGH);
-
 static struct attribute *ds1621_attributes[] = {
-	&sensor_dev_attr_temp1_input.dev_attr.attr,
-	&sensor_dev_attr_temp1_min.dev_attr.attr,
-	&sensor_dev_attr_temp1_max.dev_attr.attr,
-	&sensor_dev_attr_temp1_min_alarm.dev_attr.attr,
-	&sensor_dev_attr_temp1_max_alarm.dev_attr.attr,
 	&dev_attr_alarms.attr,
 	&dev_attr_update_interval.attr,
 	NULL
@@ -345,24 +455,26 @@ __ATTRIBUTE_GROUPS(ds1621);
 static int ds1621_probe(struct i2c_client *client)
 {
 	struct ds1621_data *data;
-	struct device *hwmon_dev;
+	int ret;
 
 	data = devm_kzalloc_obj(&client->dev, struct ds1621_data);
 	if (!data)
 		return -ENOMEM;
 
 	mutex_init(&data->update_lock);
-
 	data->kind = (uintptr_t)i2c_get_match_data(client);
 	data->client = client;
 
 	/* Initialize the DS1621 chip */
-	ds1621_init_client(data, client);
-
-	hwmon_dev = devm_hwmon_device_register_with_groups(&client->dev,
-							   client->name, data,
-							   ds1621_groups);
-	return PTR_ERR_OR_ZERO(hwmon_dev);
+	ret = ds1621_init_client(data, client);
+	if (ret)
+		return dev_err_probe(&client->dev, ret, "failed to initialize chip\n");
+
+	return PTR_ERR_OR_ZERO(devm_hwmon_device_register_with_info(&client->dev,
+								   ds1621_names[data->kind],
+								   data,
+								   &ds1621_chip_info,
+								   ds1621_groups));
 }
 
 static const struct i2c_device_id ds1621_id[] = {
@@ -375,10 +487,21 @@ static const struct i2c_device_id ds1621_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, ds1621_id);
 
+static const struct of_device_id ds1621_of_match[] = {
+	{ .compatible = "dallas,ds1621", .data = (void *)ds1621 },
+	{ .compatible = "dallas,ds1625", .data = (void *)ds1625 },
+	{ .compatible = "dallas,ds1631", .data = (void *)ds1631 },
+	{ .compatible = "dallas,ds1721", .data = (void *)ds1721 },
+	{ .compatible = "dallas,ds1731", .data = (void *)ds1731 },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, ds1621_of_match);
+
 /* This is the driver that will be inserted */
 static struct i2c_driver ds1621_driver = {
 	.driver = {
-		.name	= "ds1621",
+		.name		= "ds1621",
+		.of_match_table	= ds1621_of_match,
 	},
 	.probe		= ds1621_probe,
 	.id_table	= ds1621_id,

-- 
2.56.1


