Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797746726;
	b=ade0fv70G/m7SYT6lJ2C+2441YCM+X+KLT9QziWXy4tHDyftyrgav2lF5IACX6x+X158
	 e95i6oDbytRiTAX0aOogWMTPh0yfQJa2V00QEzn6ZRjF6yp/QZ0/S0lmBnaWoVTmbBK6v
	 wpltKlkX/4ilB+64/vtJWttFyPSqE3HQfS+DykdesG3CSVFBIG4GEgQffbhZz/5HfX6pa
	 KJmoRbbn/iVP2w4QH/LVoX0abKynn/Ongq6v13ppqJZUOWc2zmvfu3E+Ew+gHZvVEjufz
	 bmN4FGLtJpAZrLXRZ2tRdSNN+QPWFwy2rprzP81v7REdCNZ+r8EGS+K32hhZxZHCKjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797746726;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TTpVVK0LOvYys+ml+RKvZKwr6FvO9Nmf5G5gzBclmE4=;
	b=NcWiPhooiSgOoS5WVd9V0wF9y9Hok3QoDMgeS6uECPstuQ2bBxC236+rjQ25W7v6i3c1
	 m1uZ9xfy3spK2czHZ3+IHPnsEEggC11Nkuo4GCbHaJPzLNmHotQpZc9eyU91xsMr9clmz
	 uKDeeMPdDgSZkbbcahpeN/PwCxk29izncNn1vVcPm6vpuJct7sj2jHFVENCjicvd6b9ja
	 NiYvTt9vQhrcTySAwNTgfmO54n+wB8bNzyOHTUyzOGRFAvapZSbXemHml7UQxQI9PAkFV
	 L5fpNcOGEuID8QcI0GfqioASQP1GHVy6zSQLgstWSIGalTU/yVKuIdv51bGfp8tBOXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LpyjdStH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C4B6606A33C;
	Sun, 20 Dec 2026 06:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LpyjdStH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797746725;
	b=UsV9MWiofvuyt2dJBz9LRSZksSMKe7mTUcIaoazLDJ+rq3byIKiEGo8j1y1FrVMXegf/
	 i/mjiqsfzWRJC++ED4ZK8EtvgPkZc6vcPKi58QpaDseQFeCezCWx2XcuUPcGlFBEgS/0A
	 JPL0hw+/bBrgMBO86YmCfVWmDmy0jqu1XOVDraWvut6/uvZDH6DGAHmj8KD+cPC9HwzWo
	 cuNqyWmEID4NNKn1P6qCbu5Dmv9pO5l6gMhWA0B7qW9uOmKOyxJToT2XUaLOou912Irxy
	 +CtHYWsnamG+YC4htp7sanTGxxVzMVuP9J+EgH3LxjK+BvURT9ScOf/Axt258NxHu+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797746725;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TTpVVK0LOvYys+ml+RKvZKwr6FvO9Nmf5G5gzBclmE4=;
	b=ybWgJhYExZyTgdo56PD/wCzH20JFvhLr1tXnZ4jm+nW77+UvNIEL6hwnsRXLROxE71Xh
	 XW6Ffrkw6Ugjt6KmqO2yT32KQWsvXGhdhX7FSznzzZfkH1FF8fPnxowOzgqkccYEOKIV7
	 jsn3/4t2R5AOkPwkVaV8aQlABca83+UYbVcVamXlLRSRtGBnkd6lG47zDPodHDllLBHsd
	 9jEcBZs8+L43UzvYc9pcwvb3nzjGC1AZTiCrCbsiQIf5hhGcLUMJDWczaraGTS+I/edYS
	 l2TT6Af3tezJuAnmlmgQtj4XChKuunYJlUKN5ouokVIVRZuCD3rvx9x5pt2xDjl4fYA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8F1FC1F000DC;
	Sun, 20 Dec 2026 06:05:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797746725;
	bh=TTpVVK0LOvYys+ml+RKvZKwr6FvO9Nmf5G5gzBclmE4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LpyjdStHY9iUjhG6kKz94Q19o75/AMjjm/Wg5WEgv6kPZsTmlK8xZcX6Ge93qKJ2g
	 N42/F6uei+DR4bjyY1fmzZ/r+GkVn2eYUo62eZgllIk4MASBszxTnS6HgWIAfNXhRE
	 oZk1oesCI5eS92xJMjyFY9TzHh5gZRwn1ApNAtjK0q5cyx8NHJtn6dHUB7d1Vptx3I
	 Mk6fimHejlOY+ShZ8dp2x+1lnYKJu5FLLeStQZmpyaWGJSA+slBs9hw+cZqq4JABMt
	 1m/Qdaw2lNrJ7mqCvHorx98PBSSWQ1J+QHV/HujbRCL3y8cLgXBHUHDjmDkvKg0A1+
	 Jiuf/UACYvO2Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1F6F455B39;
	Sun, 20 Dec 2026 06:05:24 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Sun, 20 Dec 2026 14:05:30 +0800
Subject: [PATCH v5 3/6] hwmon: (ds1621) check I2C access errors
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
Message-Id: <20261220-ds1621-v1-v5-3-fedbd9ed7771@qq.com>
References: <20261220-ds1621-v1-v5-0-fedbd9ed7771@qq.com>
In-Reply-To: <20261220-ds1621-v1-v5-0-fedbd9ed7771@qq.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797746730; l=6266;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=RiTooLeIM8aLu1xJQ1dWuI6BbCSaxA8g/3jUdbLVLUc=;
 b=FzqXgM+0bMKfQHVn6b1H4CMcU/0vHdR3Esmn/+zWhOoG0rtpGnFGd2yANCujFv11LLkXYevo9
 oJTD8KzDia6CNIFdjSi4kEwAKj8Xe6cTnfi+z1Uyj9S1TSHviIn0LyV
X-Developer-Key: i=3514767322@qq.com; a=ed25519;
 pk=VaXiL+9MRiErF9XrJB+1t1IDrfFIVne11twJP7ImNgY=
X-Endpoint-Received: by B4 Relay for 3514767322@qq.com/default with
 auth_id=1791
X-Original-From: Miao Tianzhong <3514767322@qq.com>
Reply-To: 3514767322@qq.com
Content-Transfer-Encoding: 7bit

From: Miao Tianzhong <3514767322@qq.com>

I2C errors were ignored in the initialization, refresh and write paths,
so the driver could cache invalid values or fail silently. Return errors
to the caller and only update cached values after a successful write.

Signed-off-by: Miao Tianzhong <3514767322@qq.com>
---
 drivers/hwmon/ds1621.c | 79 +++++++++++++++++++++++++++++++++++---------------
 1 file changed, 56 insertions(+), 23 deletions(-)

diff --git a/drivers/hwmon/ds1621.c b/drivers/hwmon/ds1621.c
index e5f00a641637..0af860545886 100644
--- a/drivers/hwmon/ds1621.c
+++ b/drivers/hwmon/ds1621.c
@@ -114,7 +114,6 @@ struct ds1621_data {
 	enum chips kind;		/* device type */
 
 	u16 temp[3];			/* Register values, word */
-	u8 conf;			/* Register encoding, combined */
 	u8 zbits;			/* Resolution encoded as number of
 					 * zero bits */
 	u16 update_interval;		/* Conversion rate in milliseconds */
@@ -138,12 +137,16 @@ static inline u16 DS1621_TEMP_TO_REG(long temp, u8 zbits)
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
 
@@ -153,8 +156,12 @@ static void ds1621_init_client(struct ds1621_data *data,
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
@@ -179,13 +186,14 @@ static void ds1621_init_client(struct ds1621_data *data,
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
+	int err = 0;
 
 	mutex_lock(&data->update_lock);
 
@@ -195,24 +203,36 @@ static struct ds1621_data *ds1621_update_client(struct device *dev)
 
 		dev_dbg(&client->dev, "Starting ds1621 update\n");
 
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
 
 		data->last_updated = jiffies;
 		data->valid = true;
 	}
 
+	err = 0;
+unlock:
 	mutex_unlock(&data->update_lock);
 
-	return data;
+	return err;
 }
 
 static ssize_t temp_show(struct device *dev, struct device_attribute *da,
 			 char *buf)
 {
 	struct sensor_device_attribute *attr = to_sensor_dev_attr(da);
-	struct ds1621_data *data = ds1621_update_client(dev);
+	struct ds1621_data *data = dev_get_drvdata(dev);
+	int err;
+
+	err = ds1621_update_client(dev);
+	if (err)
+		return err;
+
 	return sprintf(buf, "%d\n",
 		       DS1621_TEMP_FROM_REG(data->temp[attr->index]));
 }
@@ -222,6 +242,7 @@ static ssize_t temp_store(struct device *dev, struct device_attribute *da,
 {
 	struct sensor_device_attribute *attr = to_sensor_dev_attr(da);
 	struct ds1621_data *data = dev_get_drvdata(dev);
+	u16 reg;
 	long val;
 	int err;
 
@@ -230,11 +251,13 @@ static ssize_t temp_store(struct device *dev, struct device_attribute *da,
 		return err;
 
 	mutex_lock(&data->update_lock);
-	data->temp[attr->index] = DS1621_TEMP_TO_REG(val, data->zbits);
-	i2c_smbus_write_word_swapped(data->client, DS1621_REG_TEMP[attr->index],
-				     data->temp[attr->index]);
+	reg = DS1621_TEMP_TO_REG(val, data->zbits);
+	err = i2c_smbus_write_word_swapped(data->client,
+					   DS1621_REG_TEMP[attr->index], reg);
+	if (!err)
+		data->temp[attr->index] = reg;
 	mutex_unlock(&data->update_lock);
-	return count;
+	return err < 0 ? err : count;
 }
 
 static int ds1621_read_alarm_flags(struct device *dev, u8 mask)
@@ -323,6 +346,7 @@ static ssize_t update_interval_store(struct device *dev,
 	struct ds1621_data *data = dev_get_drvdata(dev);
 	struct i2c_client *client = data->client;
 	unsigned long convrate;
+	u8 conf;
 	s32 err;
 	int resol = 0;
 
@@ -336,15 +360,21 @@ static ssize_t update_interval_store(struct device *dev,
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
 	data->update_interval = ds1721_convrates[resol];
 	data->zbits = 7 - resol;
+unlock:
 	mutex_unlock(&data->update_lock);
 
-	return count;
+	return err < 0 ? err : count;
 }
 
 static DEVICE_ATTR_RO(alarms);
@@ -390,6 +420,7 @@ static int ds1621_probe(struct i2c_client *client)
 {
 	struct ds1621_data *data;
 	struct device *hwmon_dev;
+	int err;
 
 	data = devm_kzalloc_obj(&client->dev, struct ds1621_data);
 	if (!data)
@@ -401,7 +432,9 @@ static int ds1621_probe(struct i2c_client *client)
 	data->client = client;
 
 	/* Initialize the DS1621 chip */
-	ds1621_init_client(data, client);
+	err = ds1621_init_client(data, client);
+	if (err)
+		return dev_err_probe(&client->dev, err, "failed to initialize chip\n");
 
 	hwmon_dev = devm_hwmon_device_register_with_groups(&client->dev,
 							   client->name, data,

-- 
2.56.1


