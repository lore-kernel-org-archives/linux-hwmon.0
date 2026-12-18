Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797613897;
	b=CI5LHAE1/dteVVIz/8aKiNFjXuOjG1RV4/nzGXoOcEMhDINQMmn+aiGN21P0RIu+CmpT
	 GP3XsKzrkOk6+Kbyaw6du3+AeUKEaswur4IidrRC9PB03jKnuCtlxDee08OBEhlfloMB1
	 ICVlCvg6p7+l2F6UVi+lMwDcyC69YtlDSWmrYdBkQRmwYUK7h4ZDSCfn0M3lJoh3LPpPG
	 R06jBrUOGkxCbGdxYoVtTQk9EvkNBlZ5LonZz8dGPeOqCxyz0qDWokpEEt5VDYp/pzt+D
	 umZzq+ql07I59AW3lGAN1h2Orf4XnVIbxtYdcFwFB10aPSAvrjo/UgYPrRUmbkIulQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613897;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XcML17UkBI5TBmjcTqSCaXuNBCyY+odnixfES8UKyFw=;
	b=CefH5HslcloIGJ0/UH4tEWSzIrbDX6ieCR+LlGalPQL9Z+JfFYHhvKJMlWysackb6noU
	 0xXnuAxMUbukEuF+AAEvLUZSkd2sMO3Wi/ObMkwjeXt9vo42eWCWbfMvk1E9Ph1TWKR7u
	 Lp0uF1aid4/PhJFOYtPDghU7q3I0phpsbV5gut+0aUXQx0B8eWl0Xum68m47kCrnsc73w
	 VKsHCWggqy2DiF83JCwzGvMK2cyzSodUnPIDsldW1Z5aRn9jvncqzaTL/A1XfRcDVWRpI
	 x7qfv10bCuNKZ1jHA29yTOCmz3LaE2Z7N5XtaQKkPS7FM/lWT+o+1d0eDMHhmqobJoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N1FkZFeg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D59CE606A336;
	Fri, 18 Dec 2026 17:11:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N1FkZFeg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797613897;
	b=vOfRBTwBzHE3pAjKUJhCdb3gKEW+xila6L2NS7kl1T9BlAtuv9zElPw0dGfNAr3999iD
	 GwHDerCD9ElSGPskMFvt/giKljoKRMrh56mgnj+HkqgyNS8cxzWZusuoHZ79eUHXd6bZ3
	 /lSXKF/YrtG4fYnj+Tprp9ark+hu6cWHSbDbaNV83iq4GwIfaV+kttSIlhwFtIwwECDF/
	 LVT4WUJbKJc4Fr9MnWsg6KxbtlEwu8kNjj3JGMjU/4JOZXxj7+w8zJOCQj356oNqyv5Li
	 w09rVDDv/5nUZFSi2wPA/gsbfdXWRbQBOsYs6t32MtLVlfLfyROt7xOb9lgsN9BFDag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797613897;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XcML17UkBI5TBmjcTqSCaXuNBCyY+odnixfES8UKyFw=;
	b=LLd0GPmY40hS3bovGTKPAyGfgTUzrQ0iE0m+WOFOQMEKYYWIfGFpqvT4y4+t0/inpTTT
	 bDeIyhI7B5zk/+7gy+9bO4W1AjPB6gvvHLUvVfE/iGQh3TjK+ML45TVbyDPtYUvD0GTHv
	 UMDuRwNu4IQz/oPFvJ8c/u8O+B7z5cYF5HaEOuH8eX60R7zsOgpJ8qd7+JWPZpQRr6hBx
	 kTbfpq+Kghu1P2ABRT+ldEuiXJqPYjzUF7adB18UkLTc8hRFCXuMJscxemogRxSxFxViB
	 g6FKDeMqcLYBbIoRZIzYhb7YnnMbZSgGvhkCko/FZ+Bzsyw8EG9e5izuP3PEuFAuiEQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 18B901F000DE;
	Fri, 18 Dec 2026 17:11:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613897;
	bh=XcML17UkBI5TBmjcTqSCaXuNBCyY+odnixfES8UKyFw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=N1FkZFegEhPtN9NE3hyIIXnu5QPpWBQjKA44vmjInYIQW2mNTEBH045b5P2TQ5LQc
	 xmo1tLrXfA3vbvuaTNnHu5bfKImJwpZO9luAca6LOBLKA8VFN2NVjEySgYDga6CVeL
	 U+lm646V90l3YfK4QRRkLhFckD0g77v4Hwhwqh+D73FTLOSpIxRSW9S02gtkPY2xCj
	 AxdYu3sfOzIrdcIM3Quuzhyj/tZyV5J9EtKU3Vzd4bs6KIrHWeMDlQ+RPi9UD3F6ER
	 g2d41xHZsZFRjhqXxz3AfdDfvgWxJWAC60rKhwBmM3I10neVqG2+xpMvQaQUvQYT3r
	 AgoKy91beJOwQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 98D7355400;
	Fri, 18 Dec 2026 17:11:36 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Sat, 19 Dec 2026 01:11:38 +0800
Subject: [PATCH v4 2/6] hwmon: (ds1621) fix alarm flag handling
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
Message-Id: <20261219-ds1621-v1-v4-2-e85e803966fd@qq.com>
References: <20261219-ds1621-v1-v4-0-e85e803966fd@qq.com>
In-Reply-To: <20261219-ds1621-v1-v4-0-e85e803966fd@qq.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797613900; l=5256;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=xY3j1SdMG678TA1ZQfFqIG/wuGnsslv2kS3o4yp5gM0=;
 b=8+e/oAgcz/fSsNfdGBHQUG0Q8eZppDGPRs+MxguoblcPkH+4BeuOhAoCSs4jXQxmRyy/VJX8m
 745ew3PAw4IDC9x0/Fx7e/05n3w5oDjJb8fMOj8sG4WNywx60o6luGg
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


