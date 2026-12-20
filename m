Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797746725;
	b=YhfG0PaI/8vISAXLBnkREv9hx8608CuKUY0Vy24O7VrJjhzQvS0/f+p7jEVRCAXuuVpg
	 jGdYgQDwJep0MKLtzd4J4jDowF9st5CAomFxoDXOvt7zorsRvrt449P8Lgq50qUCD7/eJ
	 FkJxHH/5U6OuzV2v/PMpQ2aOKkW2rnApmYX11lBur8Z9pUqNdSw4os1sOdMNfE6wAfy97
	 aOc3/enQQXwqP4tZPu+PG7dP7uQMxCP4swniEXFcsUmXe8Jyd3BPt/np0Nb1z0qYudgIE
	 5tqIbaoQugHZs776E+Uxsod22RVXV8RGeA/C1PLrINsXmmtOkEy51kAF7JnddR7kojQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797746725;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XcML17UkBI5TBmjcTqSCaXuNBCyY+odnixfES8UKyFw=;
	b=rTkIi6GUODXvjBRkgcc6fQ6d15inZE+9Ew9e+zXkGZi3sVHkUQJNOTuodef1wT0d0x+i
	 EwLPnsDzlHo8r7fnFYQvttYRREeOa2HHJNqIY0rUCxo4iJ5kAbXLbR1Wom9n73oUehZVM
	 EtOSoXbAMMO52n5YOLyljaPKkff8j3zG8eg4r8jnHsa/RQKIDJc11mqTVlsul6Px63wA4
	 Qrh/iMcPjfo3XtJ+kw9an7/ZWY1IZFxDXTg6e1L26pumzHQZuexAuy6W3wmnAwzCOOfA5
	 3gyR3/H5B5Pr1iToBLdvsMADttzlwbhEDbj7xtZc5QWt4amoCrg2GTR3LX6vyHCF5pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GwBow1ur;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 702BF606A336;
	Sun, 20 Dec 2026 06:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GwBow1ur
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797746725;
	b=RIisIWfjLjThB7A/6rdbZOd2f/uyPlht5z904nd7XGXZj3PcQp6NbGjufmP3th5xDria
	 V1GDijfnHl3lSW5YZ4bXETdF1q5CYnFam+bYhq/AC0TW4DzCATcao4CElxS2yS79tJNcA
	 BqnhCHrHjXHLb8vNlJ04syuoqQ2UKF4sQaJPMJmHeqN78BRv9c8M8rMjaJvn5UEjni16j
	 iaSmym/8aII+jkLf0nSRtFzPQlDfuOcQ/o8OO3HvzomYtIRVY9AphNF5vBMKESxcsmaEZ
	 tPeX3Hqe6xe8XkmppGQkbM1RcAbWaO9EJoNOzKiDeQgs+RZ4YXNgnlRf9eaXd+tc9/g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797746725;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XcML17UkBI5TBmjcTqSCaXuNBCyY+odnixfES8UKyFw=;
	b=c1TwEdZEjeAOe+1s4t6Da7zG9NSL5HtdfmRYiqwZLA082V/c8mv5DqgfOcofro+5KiJJ
	 pv4XJ+c7PAMy7Wx1xaKh9K2DVmtTe5qXVUpSEGKzBAfDUuoDsORBfA4kwwZUbBEcYn59H
	 8/qaWDVa0mFEtmQTpoD07Su/QwCOYDcBx9B1MP4HQE8LZkv2VTbTaWNhG2cDlpzIvkHch
	 cNDPzBTpH7xQO1yWc06UtF2c0DYeU5jtgcp4JGlqC6fGsavZcOC7/tAqXvQ30qJqatCVt
	 Xnb3bPUQ1HKd8IR25VgqmHU6cqLQtjt4BiqFl9vZxM3MMD49LxLEdE05vQnG6+kt/UA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 58BDA1F000DB;
	Sun, 20 Dec 2026 06:05:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797746725;
	bh=XcML17UkBI5TBmjcTqSCaXuNBCyY+odnixfES8UKyFw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GwBow1urx3B5QzpL06WgUUEJfvTpZaj7YjJ+envSu2Il6L1/WkdR4vLDth5k0LSGB
	 KKuwnwkU446uYPJRZdYmEsY0/oeJ1DoalrX055UydiiCY+yPkgsON22ZYFtXB9M+XF
	 VwlPi8o8S9Tc61DzaRJ/Fkz23Os7jIJ58tuMBTtq94LvLGn/KPVY41e36LZ6yEzb0p
	 xhaPJC9cbozCd01V0jCSuHvdgh7BT67GD76Jb/4BcFX29mitCrsGhpHCnsTmTvWLdN
	 vE/ZAiwGbUxnCPFYQnzB4EAZq2G9m3JbGBm3j6DksKI3oD3w3I1hQI0jzpJpqsnkz/
	 nC6cxsXeYePZA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DD07655B35;
	Sun, 20 Dec 2026 06:05:23 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Sun, 20 Dec 2026 14:05:29 +0800
Subject: [PATCH v5 2/6] hwmon: (ds1621) fix alarm flag handling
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
Message-Id: <20261220-ds1621-v1-v5-2-fedbd9ed7771@qq.com>
References: <20261220-ds1621-v1-v5-0-fedbd9ed7771@qq.com>
In-Reply-To: <20261220-ds1621-v1-v5-0-fedbd9ed7771@qq.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797746730; l=5256;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=xY3j1SdMG678TA1ZQfFqIG/wuGnsslv2kS3o4yp5gM0=;
 b=z3wqQWeFBrn5ZE7kRhZ2Z2CqBKt/16XZjpFFG4UJCkY13+CtpT2qdHgyD6O1ylOgGo+ziJhxF
 hMSfDhvscyTC+qtVCEV/WTrPjfonNqLv0YpSWu1AHqIrBnW72VoJ2I2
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


