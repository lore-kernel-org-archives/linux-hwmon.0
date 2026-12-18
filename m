Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797613898;
	b=rxsUAfmf+/Ep8osQ+b1Ezc6OwS2K01bb/XLeJRm/65T3SpJkSqrT2zz1zG7Skw1c0KHP
	 fa2IJUTGxlnLmUWlZnHLbV9jzHu3ACGfsHTo9dSNIWQaByLNl0oZVAz7dk+ZidofDmO8k
	 6ZUilLQTiWqd+/Kui35zULezwizSfjJ0vZVgZwovcAHMEWP2ZFmw3uoKoyXw2dE19bk0T
	 TWgApBisjm3myf2j/z3rTwSOL06A2aN9p/JQ5+n1b3EIFul/cjEq1T8RahA5r24RJA7Qd
	 27gL00HvW/JvQpi4N6kpxOMgzlOB61Fl96Wdo7DqGhS7u9zSpJXfyd54k5uHXSoNcIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613898;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TTpVVK0LOvYys+ml+RKvZKwr6FvO9Nmf5G5gzBclmE4=;
	b=DnUujg1UCSWSnBiMcYMOxAq4L81Spcjr55oNUBLfim2ig61faB4XhaVShWGKzDefMKBt
	 K9D9m2ZQZGgJaPQdHkhKxcP4/kpu9QjJtl6aYvw3SqnO6fnNdGqMX3whSmZVn7MaZ5tTy
	 a/6SHuMonlnhcqWc4EO57L6FJokcaXuS/wyT1F8OoLJQ9Pj/vKrzmhypvwManHVGjv+Tw
	 wbRvDDiB7tgzeoUW1VFwXFFDWYNjBMwajqHLRuMO2xijUct4+IxgP5NPl7BVY7lU1l9pU
	 Dlx6dooFfz2QxP6PMyyqx/3hrD3TcCaVnWJNqBzwTdllcYu5zOjAq33fJLcAPvuFJlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lyKwONXw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B7A606A33D;
	Fri, 18 Dec 2026 17:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lyKwONXw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797613898;
	b=izLDSJzo8YZ5jGO9oL7g1UpTcBjOv+QDzl8mLW4wHwZRCn1CVAi2JEPHGLcgyIw6xR8b
	 V+KgF26WXwCanGuBKagY1mFf/QMIaydXGPXyQTffYvLj1U+l2YZo5TxfpEr7r6T5SoHAB
	 k12K8zRsN98KaliFiEVRSqPrxmjL4SF71sR5cGJUN7xPqgINJodfBgh9lJ5tVE4TVwewG
	 82lygvAf9kVzgE28Cmvr3BaCGGJvCrtBWnUzDyRmsegk77Z33pMgCurtni+XZIE+qvp8x
	 +KuWUOck37eWj+bkeZLnOdtdLPdpbswmVtth/9G/f01IvvFR5x07p2xjBPsXT2bT2mg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797613898;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TTpVVK0LOvYys+ml+RKvZKwr6FvO9Nmf5G5gzBclmE4=;
	b=m8zgGgEHSw9Nm6CfBUb52d5tSSOEJmU+OFesWt930Z5QejzFzvOeOHJdo7b8HgYMafVL
	 PMe1SRr82oiqinvk5aVS66Sr7Bf1KnELKy+obAs8sSC0AJHYr+ElvED8tuKWcQdaYiBfD
	 UTDcKQ9waL/RQ3RcAFZKlRgjOSkuAt9PxB4irG9m27dg6c8W/Vho1710X8FU+YdHSnxur
	 YSN6Dmk8Eos6KEa8rEd0H7zfpDyCI0RYo8b4EPldhmwgeBNSP6hEi74L1pex3cge1FC1T
	 DPbjFqI23DJ4YKdJHPS4Loxf/lrYhetaZ84QHihi8OgFnemjKfiE6JJkaCty2v4si4Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4D76E1F000E8;
	Fri, 18 Dec 2026 17:11:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613898;
	bh=TTpVVK0LOvYys+ml+RKvZKwr6FvO9Nmf5G5gzBclmE4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lyKwONXwJOQAXZRi7SUcqnOkMIUtNzBjlEzCEWEtoEMOsjvCxFHu268GdPllCn50Y
	 1TSDG3NAXUymeSwi9tgthXfZiSdVX2btaChm71OpaFql2Sv4TANL0t0TUWmpwy7MHO
	 fnM5gDKkjtWV/nx9dbkuGQPFICnCrz+D3/P7UhR5Yl0XSHhgsC+Ta1hcOMWFP5OYpN
	 Av1ZtTMK9de5/ZLVdoy8wDKJZ62VWLvu6C217EzwdQGpmXOnr570089ZmG1m3G9uBu
	 YoWBDZ/57Jm8bEtU88Nk6l9oryY9DeVOSFRrYZvAXMExz8Hw723rMlghIAySjLiNnz
	 rXf3mkM/Tzrvg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CDC2755404;
	Fri, 18 Dec 2026 17:11:36 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Sat, 19 Dec 2026 01:11:39 +0800
Subject: [PATCH v4 3/6] hwmon: (ds1621) check I2C access errors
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
Message-Id: <20261219-ds1621-v1-v4-3-e85e803966fd@qq.com>
References: <20261219-ds1621-v1-v4-0-e85e803966fd@qq.com>
In-Reply-To: <20261219-ds1621-v1-v4-0-e85e803966fd@qq.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797613900; l=6266;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=RiTooLeIM8aLu1xJQ1dWuI6BbCSaxA8g/3jUdbLVLUc=;
 b=URNdcGqmtt0SHwAXfp/6YpsSb1KOQX8IPgx2K7T1btravc106quWF5WxLxh9IoDPv+KomtIcE
 WBnAYOKV6kEAwzvwu7M1k09UOPaBV/l7Vp988m+G7LaQhOs1MIa8q0c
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


