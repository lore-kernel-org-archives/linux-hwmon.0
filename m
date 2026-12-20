Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797746726;
	b=nefjd9H2rCUJDPmiwDVOIZV8qvg+FRenB6ZoVbDJoi0THdEBzpvpWqN/dBzJWZDK2yIp
	 Jituxuu/SO/3AKzsjygVSLWJ1ie60Atx1Ej+loyfEBzQn0o7dirtSUr6Xa4AzdgREOO5m
	 CHzOyMdo4uqY9J0W+LISk4PaGl+EbMF7OIxdHUmaQO3nF+/QCb4K9Iu3L/hxwXZysp47s
	 Vqn4evakCvVKYIYe+hok5MEps7wGYroSIlvK4q91X5PSbpXtG59WpCzAEbKsM2iiJ5gvV
	 QTofMOmV7x2Ip/cGb8WGMFZGwlxN0NbdKZlHLGXvoqCI2hP/B2Vfq/dZsAJ/rQfj4/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797746726;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q6OuBPVn+7JpWEZPYQnprOVbMK42g5zIcBF8weR3sV4=;
	b=OPpfdby18WWQU8lICKdMcBQg9dEAltuLKH8zbr2QL2aTFrBy9wko8DM3ZpM2FZQV6B0L
	 Ml6JFmIyQ1Z7W1U05ozJh5m0AAV57mFeMmuRYSDfEABvCWj7VpoCQkukiU/QMr5gS/3tX
	 G006TUZIJVDO9IR5l0X3N4vjhlXrEzchAzOKqUlbYzulFi/z+rwj48wwC15rQnmIubW6O
	 nOEv7gtqGAr9MA0NrbgkOoa6CdNWkfe11dtw/lSDF/Allrsq5BfDDHtyBvw2i+o8jlICs
	 gRD3Pf/kfLZtmJpzT6JdNiAn0eZTcjnXrlpCpQFeVVFLaNCH2wryzIP+zwfHfefiw0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I/v8KvJ3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EB4D606A325;
	Sun, 20 Dec 2026 06:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I/v8KvJ3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797746726;
	b=ndxu4Lmq2kEtSKIaXg0tVNCxL1TbVj+pBYyW9RFTHZVrHvOVQLPs9VlR9UVu3xkAqeOT
	 q7cEzerSbu23M14Dz647w6XoODVgdoqNfEiElwA3N9dY7Q/c+fMUf0RVBAiqYtxYh4oRz
	 gXOo4VceonDLyqWHT/tDH+AHx5kPrgTMShwJXnpU6RV9s7O2dEttbNMnlgOBOsLiqYap+
	 RezJNdMrZpg9UaC3p9NaQ5gDt6Du34mw4MtGMrcBmGQiXLZJprqqvqOjAmkmBiH9HcywC
	 9QYXviRrHe1zZLmhEIlvWlkgWEEuDgVQIx1CVlHybaj1JSjLip7bU860QuKZ5nqhsTQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797746726;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q6OuBPVn+7JpWEZPYQnprOVbMK42g5zIcBF8weR3sV4=;
	b=U9x9yyN5kQwsMuXAGKkShDIIyVfQLWDlM/oGcpEaWQKzJpSRLJ7lwNwEU2OF8FDCXXAk
	 kVEQVcH6uXC51Ms4DgUJCyBl9xsiHRWTj7Q7emFZUouggHRzPOViefsY7XBA1h2RZeYyB
	 q9OvU5z0TEh3S5+kCxbZOxiJ8aaWjLtVbAy8HqnuH+cI11XpU8ybzpxkl4jG7ZnFuYSoj
	 qRdXK5o8Vdd+XbpyYECXh0D332X99mfndSMgZ/YkBYec1ecylHaJYJWxubGB4pl+/sgaO
	 YDL3w7TTbEOkYlyEafc4Waq7AL8nD4Bh0W23pVSErBar6CtFt9Ao8LZRptO4FyGK2Yw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C7B161F000E7;
	Sun, 20 Dec 2026 06:05:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797746726;
	bh=q6OuBPVn+7JpWEZPYQnprOVbMK42g5zIcBF8weR3sV4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=I/v8KvJ3muSC5p5nxBbFDnTnw6AqRKzLUpCCz3WDQth8bIrCEYxPzdQ54Py2xQFCb
	 984OveTV7vQeOK6aC9k9Hxz4aTipwT50Qu84OeLi9OBVjdOMJyriBc9q98TdtkZfHB
	 DvfX5npylHabd83AyRYhY3+uf8hvFFeylszBLUie75llvY4cjJev74+1stqmdDYUXu
	 AtTTBfRFzPPneuHuo7JLAmfVWiVCOXgvPu8uToHBZK6sV7t5lTCuB7VupVowkyPLP/
	 +6ZHoPC098YQJd+R5Q6HsUI9O4UrROWyutzhFc0z4qUDFZZaoTtl0WiEHQ48mNnIIp
	 3M1f5U0H6q+0g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 55D8155B3D;
	Sun, 20 Dec 2026 06:05:24 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Sun, 20 Dec 2026 14:05:31 +0800
Subject: [PATCH v5 4/6] hwmon: (ds1621) wait for nonvolatile writes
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
Message-Id: <20261220-ds1621-v1-v5-4-fedbd9ed7771@qq.com>
References: <20261220-ds1621-v1-v5-0-fedbd9ed7771@qq.com>
In-Reply-To: <20261220-ds1621-v1-v5-0-fedbd9ed7771@qq.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797746730; l=3699;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=8w/V38zvPVKvQAJxZJuh00H1XOmQ7ODLALhXxmcVPUo=;
 b=FNhPsyWtllbYOAuTGkKgVdTVr3GMBrR4JJDmtZwQqmx8zjaaRGPifMwVM5TFl/pmTaYtCpfji
 +PshmoKT5VrCR7rUXdl4dmDtyq8COVlDP/6y46KSWv1n4b5iLm5Pm6N
X-Developer-Key: i=3514767322@qq.com; a=ed25519;
 pk=VaXiL+9MRiErF9XrJB+1t1IDrfFIVne11twJP7ImNgY=
X-Endpoint-Received: by B4 Relay for 3514767322@qq.com/default with
 auth_id=1791
X-Original-From: Miao Tianzhong <3514767322@qq.com>
Reply-To: 3514767322@qq.com
Content-Transfer-Encoding: 7bit

From: Miao Tianzhong <3514767322@qq.com>

TH, TL and the configuration register are stored in nonvolatile memory.
A write can take up to 10 ms, and a second write issued too early can be
lost. Wait for the NVB bit to clear before and after such writes.

The DS1721 has no NVB bit and is skipped.

Signed-off-by: Miao Tianzhong <3514767322@qq.com>
---
 drivers/hwmon/ds1621.c | 51 +++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 50 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/ds1621.c b/drivers/hwmon/ds1621.c
index 0af860545886..7fa16556b93b 100644
--- a/drivers/hwmon/ds1621.c
+++ b/drivers/hwmon/ds1621.c
@@ -29,6 +29,7 @@
 #include <linux/hwmon.h>
 #include <linux/hwmon-sysfs.h>
 #include <linux/err.h>
+#include <linux/delay.h>
 #include <linux/mutex.h>
 #include <linux/sysfs.h>
 #include <linux/kernel.h>
@@ -137,12 +138,36 @@ static inline u16 DS1621_TEMP_TO_REG(long temp, u8 zbits)
 	return temp;
 }
 
+static int ds1621_wait_nvb(struct ds1621_data *data)
+{
+	struct i2c_client *client = data->client;
+	int i, conf;
+
+	if (data->kind == ds1721)
+		return 0;
+
+	for (i = 0; i < 20; i++) {
+		conf = i2c_smbus_read_byte_data(client, DS1621_REG_CONF);
+		if (conf < 0)
+			return conf;
+		if (!(conf & DS1621_REG_CONFIG_NVB))
+			return 0;
+		usleep_range(1000, 1500);
+	}
+
+	return -ETIMEDOUT;
+}
+
 static int ds1621_init_client(struct ds1621_data *data,
 			      struct i2c_client *client)
 {
 	u8 conf, new_conf, sreg, resol;
 	int err;
 
+	err = ds1621_wait_nvb(data);
+	if (err)
+		return err;
+
 	err = i2c_smbus_read_byte_data(client, DS1621_REG_CONF);
 	if (err < 0)
 		return err;
@@ -161,6 +186,9 @@ static int ds1621_init_client(struct ds1621_data *data,
 						new_conf);
 		if (err)
 			return err;
+		err = ds1621_wait_nvb(data);
+		if (err)
+			return err;
 	}
 
 	switch (data->kind) {
@@ -251,11 +279,17 @@ static ssize_t temp_store(struct device *dev, struct device_attribute *da,
 		return err;
 
 	mutex_lock(&data->update_lock);
+	err = ds1621_wait_nvb(data);
+	if (err)
+		goto unlock;
 	reg = DS1621_TEMP_TO_REG(val, data->zbits);
 	err = i2c_smbus_write_word_swapped(data->client,
 					   DS1621_REG_TEMP[attr->index], reg);
-	if (!err)
+	if (!err) {
 		data->temp[attr->index] = reg;
+		err = ds1621_wait_nvb(data);
+	}
+unlock:
 	mutex_unlock(&data->update_lock);
 	return err < 0 ? err : count;
 }
@@ -270,6 +304,10 @@ static int ds1621_read_alarm_flags(struct device *dev, u8 mask)
 
 	mutex_lock(&data->update_lock);
 
+	err = ds1621_wait_nvb(data);
+	if (err < 0)
+		goto unlock;
+
 	err = i2c_smbus_read_byte_data(client, DS1621_REG_CONF);
 	if (err < 0)
 		goto unlock;
@@ -299,6 +337,11 @@ static int ds1621_read_alarm_flags(struct device *dev, u8 mask)
 							new_conf);
 			if (err < 0)
 				goto unlock;
+			err = ds1621_wait_nvb(data);
+			if (err < 0)
+				dev_dbg(&client->dev,
+					"NVB wait failed after clearing alarms: %d\n",
+					err);
 		}
 	}
 
@@ -360,6 +403,9 @@ static ssize_t update_interval_store(struct device *dev,
 		resol++;
 
 	mutex_lock(&data->update_lock);
+	err = ds1621_wait_nvb(data);
+	if (err < 0)
+		goto unlock;
 	err = i2c_smbus_read_byte_data(client, DS1621_REG_CONF);
 	if (err < 0)
 		goto unlock;
@@ -367,6 +413,9 @@ static ssize_t update_interval_store(struct device *dev,
 	conf &= ~DS1621_REG_CONFIG_RESOL;
 	conf |= (resol << DS1621_REG_CONFIG_RESOL_SHIFT);
 	err = i2c_smbus_write_byte_data(client, DS1621_REG_CONF, conf);
+	if (err < 0)
+		goto unlock;
+	err = ds1621_wait_nvb(data);
 	if (err < 0)
 		goto unlock;
 	data->update_interval = ds1721_convrates[resol];

-- 
2.56.1


