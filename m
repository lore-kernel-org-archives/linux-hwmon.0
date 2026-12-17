Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797520277;
	b=48OlaPsQDkCjaO9TAV5HoUrpZwr4D8LpawfKWpPly4nvnNn7VmVX9MwuE4CIZICmMw7B
	 50VWRIMrm3Wz8vTJ0oP6Runc+8NE2ZUPNYGnppsAOqsaMjvIQs3Zy7KWl9JauKFLnOoPR
	 SCLCPyBqsFZTDyMoiqnmZoF3CK7HJj0EJtyCyZ1cqkwEnFNwYN4dTICbusjI6RqpRxPH2
	 TdrP/IzuYoTSWqKq1TZVqLQ4EqGVJVoAGozP64ysesXgCfFaiQ5Bpq1wyDtQ9fBqdeObd
	 MT5M8fY8aR9kkfh+1kBbslDthLDGnBkdi2QFUj3m5fgBMXg+4nScU+VWbYJrCEpUlng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520277;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XcML17UkBI5TBmjcTqSCaXuNBCyY+odnixfES8UKyFw=;
	b=Ow1+VNR0XXkQ6ZsDGB910ik5EkB0Sraw0DQohhE2a2H39dJqfXsKogfodATl98Ak2G/f
	 FinXjPyN7Q/ESgcT5RHFQpomo76FTZfTUPmsab3DZTfYyWMwy0nx6du/ks+s3S3AvnVEo
	 J43zxx8lhUDBVAXsEtRjTVDZz1hGtZi6o4e6mMQZXbZHQB1czvggnRTvNT2kx3QMiwa9z
	 GWIF4pOYgUYnX8nhHxXur8KUXUoBbiKxvfsN5rODZFnZWufJCsydzXTc5kTAjg9/rDUFy
	 3jIcJ6+XNJojVrQee9LgJZ186Ax3nT1n2ihg3UR4bViXIh5xKIcvkQ/f8Djo7H5W+iQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0fc0Yzk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5AEF606A332;
	Thu, 17 Dec 2026 15:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0fc0Yzk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797520277;
	b=s/JlYYS5BN9Mc+AXXuUODaduLguaDt2W8VDRM5TA0apGd5nWrSJcDAfVWRYr5My6MtmE
	 LKFisXmhOh4/Zdp8oGtbSECQwDQCqIi8dzoF8uLAXy3O0kWRvJXkxMgzy79y5hZcEhC9N
	 I2MvTDXkzcuxgNd6vRcN4Tnboa8NjYm1tlAs8iuquZIaBY8MjP3vx+9zUHvdMA6/TpaoP
	 pgJ7qE4ZVhQ7Efu6i3NbtkEQS8+vmCXWB/DSX4wlxZmPy66SSRBH2vSYhXcuJYoSfp15g
	 5k+ggi1AgMCwidng6+4q/karejob+hbN6TbZn4XgxMMUbWgGHI+dBbxcDKM4TsE8JZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797520277;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XcML17UkBI5TBmjcTqSCaXuNBCyY+odnixfES8UKyFw=;
	b=VYfday0n39JnFIYxxXmkHI/re4T2S7y3G84kOo51pHDeCmKStt3afearseobeEmRoRQM
	 JBG268681EWPUFrFdHsWGwixs8U1bk3P/PVp8TI2Pg4flV3Rh4kXNQowDQYCGarkbo+bn
	 6wkYqHqyoes1U0NYqj9sVB4IhQF8B9iZqtTW6jLnGOHau29klErjGNv4SbizkgPPAzRfd
	 8RrnE9zNTFvYXG4eKe8ikZrxwSpV5ZiOsjurBvRcDiGDToABPBKdPtI/n45YcDAIWawd5
	 rwsHt2a8tYUhCe3Mj+Aq7NyErfuxYMXi80MeS+7iFgGEbAcRAR5jH7iZBj5n1jKLjcg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5C4601F000D6;
	Thu, 17 Dec 2026 15:11:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520277;
	bh=XcML17UkBI5TBmjcTqSCaXuNBCyY+odnixfES8UKyFw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=H0fc0YzkaVZhY1gPZUkV6VmAodwcZm9EwA3ehsibvLVpuQDQvo+/ZXbKXON7ljZ5U
	 BFpH3SXlZNgM2jh3TZOZjSy2pP+ZtzGKX+fLHbbYhY0jL7skOazhOBXuBwu2s3Wj0t
	 ZIft4dtGslOt4WpBo3VOS/hXOrodl8IzWxyyj86wPI4DDtFrCZEfvP+9WKZIjml146
	 sKKVX3S0aMQn3Rpc3jg32YWnDon4zwhV8VFzLASCuP0gMO7NoA4xy4i4PcfF7snVI0
	 zxgSlGAnJA/xwDsa1MRL/rwRrCvIQACjyji5XM312RUg9d9VSdX8Qt1kCJ4tsv86e9
	 7Army4ddI6Ezw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D704954D6D;
	Thu, 17 Dec 2026 15:11:15 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Thu, 17 Dec 2026 23:11:12 +0800
Subject: [PATCH v3 2/6] hwmon: (ds1621) fix alarm flag handling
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
Message-Id: <20261217-ds1621-v1-v3-2-f56f685d27f4@qq.com>
References: <20261217-ds1621-v1-v3-0-f56f685d27f4@qq.com>
In-Reply-To: <20261217-ds1621-v1-v3-0-f56f685d27f4@qq.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797520272; l=5256;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=xY3j1SdMG678TA1ZQfFqIG/wuGnsslv2kS3o4yp5gM0=;
 b=MgZm+IfND05F5F83JjaL5n3lHMICAV25zjCIAnxfGd9T2Oa920k4CIF7rQ94rPN+eKk7GWp4Y
 4WDV9+xQ0HMB9coaLpBfVtoFca87UK6sjqp1qlwjQ9jL3JPHfFq/jwR
X-Developer-Key: i=3514767322@qq.com; a=ed25519;
 pk=VaXiL+9MRiErF9XrJB+1t1IDrfFIVne11twJP7ImNgY=
X-Endpoint-Received: by B4 Relay for 3514767322@qq.com/default with
 auth_id=1791
X-Original-From: Miao Tianzhong <3514767322@qq.com>
Reply-To: 3514767322@qq.com
Content-Transfer-Encoding: 7bit

From: Miao Tianzhong <3514767322@qq.com>

Alarm flags were cleared during the periodic refresh, so a transient
alarm could be missed if userspace did not read the alarm attributes
within one refresh interval. The raw register values were also compared
as unsigned integers, which is wrong for negative temperatures.

Read the configuration register when an alarm attribute is accessed,
report the latched flags, and clear only the flag that was reported, once
the temperature is back within the corresponding limit. Compare the
temperatures as signed values.

Signed-off-by: Miao Tianzhong <3514767322@qq.com>
---
 Documentation/hwmon/ds1621.rst |  7 ++--
 drivers/hwmon/ds1621.c         | 78 +++++++++++++++++++++++++++++++++---------
 2 files changed, 65 insertions(+), 20 deletions(-)

diff --git a/Documentation/hwmon/ds1621.rst b/Documentation/hwmon/ds1621.rst
index d0808720aa07..df353c779814 100644
--- a/Documentation/hwmon/ds1621.rst
+++ b/Documentation/hwmon/ds1621.rst
@@ -82,9 +82,10 @@ of up to +/- 0.5 degrees even when compared against precise temperature
 readings. Be sure to have a high vs. low temperature limit gap of al least
 1.0 degree Celsius to avoid Tout "bouncing", though!
 
-The alarm bits are set when the high or low limits are met or exceeded and
-are reset by the module as soon as the respective temperature ranges are
-left.
+The alarm bits are set when the high or low limits are met or exceeded.
+A bit is cleared by the module when the corresponding alarm attribute is
+read and the temperature has returned to the valid range, so a transient
+alarm is reported at least once.
 
 The alarm registers are in no way suitable to find out about the actual
 status of Tout. They will only tell you about its history, whether or not
diff --git a/drivers/hwmon/ds1621.c b/drivers/hwmon/ds1621.c
index 9c4590efee7a..e5f00a641637 100644
--- a/drivers/hwmon/ds1621.c
+++ b/drivers/hwmon/ds1621.c
@@ -186,7 +186,6 @@ static struct ds1621_data *ds1621_update_client(struct device *dev)
 {
 	struct ds1621_data *data = dev_get_drvdata(dev);
 	struct i2c_client *client = data->client;
-	u8 new_conf;
 
 	mutex_lock(&data->update_lock);
 
@@ -196,22 +195,10 @@ static struct ds1621_data *ds1621_update_client(struct device *dev)
 
 		dev_dbg(&client->dev, "Starting ds1621 update\n");
 
-		data->conf = i2c_smbus_read_byte_data(client, DS1621_REG_CONF);
-
 		for (i = 0; i < ARRAY_SIZE(data->temp); i++)
 			data->temp[i] = i2c_smbus_read_word_swapped(client,
 							 DS1621_REG_TEMP[i]);
 
-		/* reset alarms if necessary */
-		new_conf = data->conf;
-		if (data->temp[0] > data->temp[1])	/* input > min */
-			new_conf &= ~DS1621_ALARM_TEMP_LOW;
-		if (data->temp[0] < data->temp[2])	/* input < max */
-			new_conf &= ~DS1621_ALARM_TEMP_HIGH;
-		if (data->conf != new_conf)
-			i2c_smbus_write_byte_data(client, DS1621_REG_CONF,
-						  new_conf);
-
 		data->last_updated = jiffies;
 		data->valid = true;
 	}
@@ -250,19 +237,76 @@ static ssize_t temp_store(struct device *dev, struct device_attribute *da,
 	return count;
 }
 
+static int ds1621_read_alarm_flags(struct device *dev, u8 mask)
+{
+	struct ds1621_data *data = dev_get_drvdata(dev);
+	struct i2c_client *client = data->client;
+	u16 in, min, max;
+	u8 conf, new_conf;
+	int err;
+
+	mutex_lock(&data->update_lock);
+
+	err = i2c_smbus_read_byte_data(client, DS1621_REG_CONF);
+	if (err < 0)
+		goto unlock;
+	conf = err;
+
+	if (conf & mask) {
+		err = i2c_smbus_read_word_swapped(client, DS1621_REG_TEMP[0]);
+		if (err < 0)
+			goto unlock;
+		in = err;
+		err = i2c_smbus_read_word_swapped(client, DS1621_REG_TEMP[1]);
+		if (err < 0)
+			goto unlock;
+		min = err;
+		err = i2c_smbus_read_word_swapped(client, DS1621_REG_TEMP[2]);
+		if (err < 0)
+			goto unlock;
+		max = err;
+
+		new_conf = conf;
+		if ((mask & DS1621_ALARM_TEMP_LOW) && (s16)in > (s16)min)
+			new_conf &= ~DS1621_ALARM_TEMP_LOW;
+		if ((mask & DS1621_ALARM_TEMP_HIGH) && (s16)in < (s16)max)
+			new_conf &= ~DS1621_ALARM_TEMP_HIGH;
+		if (new_conf != conf) {
+			err = i2c_smbus_write_byte_data(client, DS1621_REG_CONF,
+							new_conf);
+			if (err < 0)
+				goto unlock;
+		}
+	}
+
+	err = conf;
+unlock:
+	mutex_unlock(&data->update_lock);
+	return err;
+}
+
 static ssize_t alarms_show(struct device *dev, struct device_attribute *da,
 			   char *buf)
 {
-	struct ds1621_data *data = ds1621_update_client(dev);
-	return sprintf(buf, "%d\n", ALARMS_FROM_REG(data->conf));
+	int conf = ds1621_read_alarm_flags(dev, DS1621_ALARM_TEMP_LOW |
+					   DS1621_ALARM_TEMP_HIGH);
+
+	if (conf < 0)
+		return conf;
+
+	return sysfs_emit(buf, "%d\n", ALARMS_FROM_REG(conf));
 }
 
 static ssize_t alarm_show(struct device *dev, struct device_attribute *da,
 			  char *buf)
 {
 	struct sensor_device_attribute *attr = to_sensor_dev_attr(da);
-	struct ds1621_data *data = ds1621_update_client(dev);
-	return sprintf(buf, "%d\n", !!(data->conf & attr->index));
+	int conf = ds1621_read_alarm_flags(dev, attr->index);
+
+	if (conf < 0)
+		return conf;
+
+	return sysfs_emit(buf, "%d\n", !!(conf & attr->index));
 }
 
 static ssize_t update_interval_show(struct device *dev,

-- 
2.56.1


