Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797520278;
	b=sw21b4U1ExpgLBd7JuXzyrfxSH3h7Hrg2yExnmeVeYvfXennhATaMdI0G42/D4BtvVRz
	 DIIC1biwOKpFCZKaUdjCWATWWfyU19C5DJpSYT0mPrzlenEQMd/9X9dZoZAPab+AbcuSX
	 g+1+XNgE9uCmbTFJxr7kfgdEmCbjoPUFCDxZCUi7LSHOAb0iXvOao1PrAf0a89z1sOj0E
	 GAva6Jz6i0bECuxONnfs3lTDQxbVHYspJzeBAptFWxtq8LHzr1GPlhs6/cIX8SvbMST4M
	 mxOmLGG6vS3xSAzW1Ki/4mPEZ/UMWmDJcV9lSh/aUVUmENm0/3qJUAja2bNWFkIbxsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520278;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KGaNRSEwYVq9xIPg7nM0ycDa2KTOX6YHgsc8p7ahlSI=;
	b=GXJtB68+NwDdV04FCSXWBMsIserVswkKfVeh1b1NmqOPXsW36GEeO6bamDU775qhyV8i
	 KchwVQi1ZBwWB5qLS7ZDaizcmIsIYJxgTPFQ1J/h62m2NwlzANlVgYkEoZjKZKKjMETiD
	 9WeHWPjizu9RU3bExqpV1svqonevgPYYQIAXnIXnzv3o4we9AaM98rkDzIkBcn6wk0lyM
	 BSdxiXCZehnoM1Mxij3vMrimPMuw7ygI1vLzGqdJK0tLV6eEhg8NQC9KStGDOrRTqZOO1
	 6sYaM6vYZdL0G9JG1FUm/rVe+ZKKurOR6ZA8QofCa0kQkt/cBLJJHV9PUS1r8hLn8zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h1oJTECR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC800606A323;
	Thu, 17 Dec 2026 15:11:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h1oJTECR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797520278;
	b=VZ7cHveaKoAyNOJ6mFboJZARy+fiHvgBOW1mHT2XUJ24XIF3D9CqFXmkupHkmy0fgcA3
	 Q9q+QjPoHnn86ya2zzMPlbVT1SWxj4loa2os23Gd0+BPtMQV3/xM7ISU33Ef2LhrGgDW3
	 kAR0iQ/95aLpNZ2canE2aip8uDrdLOdIfXkIfMHqlcHfattv2yW+3DFsWOvcx5GbrB1t8
	 dtdS7N5Zq6TNaIe3uTW/Fo+R7dNucFFfh19uL4w7iV4QcuBcF963TMooJZwsppgwiXKRG
	 fnZWzKHH8Z/t1YV/lReQCWsC68FhSdzgoqj/2dXScBtamM6mo/ujqL+XqeeFJh4jqzA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797520278;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KGaNRSEwYVq9xIPg7nM0ycDa2KTOX6YHgsc8p7ahlSI=;
	b=dvHbMEKCo4DfaqDqY0jCmcJCx7u06mg+oGZ74OVAE7ZBlGiyi/gevrXgN/tzLMZPbkop
	 cOT79STYgdVAz4knnzCKlFk7U0BXNeIQNlOaCUM6oLcFsYyNnYLkcCsDz8PIdoeETIxFF
	 pPtR+BvbbX/uou2LQMiQkYe5P78SkXv4TE9EhGSevNrNw4ca+gLQr421ESo7SlzPYk3pT
	 tqKIGqxrcssDVDIQcNzZ78JCUXbmK9Dun05zO6iztzMuNqv1LK4QJ11DHNHorz6f3Fjl2
	 hh7qUPjtG5/Jsypnj2kGORmecOHLCSpNv0sHxt6uwyLVjn71VTO8dm8jzYlH36JRCBA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BEF691F000E4;
	Thu, 17 Dec 2026 15:11:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520278;
	bh=KGaNRSEwYVq9xIPg7nM0ycDa2KTOX6YHgsc8p7ahlSI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=h1oJTECRJhOyN7h7g+0oU5b0Ql7OZdd3UR614AsLCmx91BwFFdgHLwx73rGmL4KsB
	 PLG/R1VgIkIMPgZWkDL3fIplnk4T8ShdidTrIegx588/4Acp5UUAKMiHRdONGe22QW
	 Fkgw4O5HW476yi4LAdIZ559+Y001B3Q3NOWwrEB9aF5qeo3kP5kfxDFu0VqeKjYEqo
	 KzYtJGlVfUMUa2SkCPwml/CtrO+yiutmEhA/5/WKZd+R4gDIbwFYfZz/NuQDwYghpS
	 Hsfw1gTgVBkafZzIKY0K7XRN2zndTBrUMmk13m7ClK1F6O/ASRZ71pK6R4JAMFyQC2
	 2LVoXe0h3AHow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 50A0D54D75;
	Thu, 17 Dec 2026 15:11:16 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Thu, 17 Dec 2026 23:11:14 +0800
Subject: [PATCH v3 4/6] hwmon: (ds1621) wait for nonvolatile writes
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
Message-Id: <20261217-ds1621-v1-v3-4-f56f685d27f4@qq.com>
References: <20261217-ds1621-v1-v3-0-f56f685d27f4@qq.com>
In-Reply-To: <20261217-ds1621-v1-v3-0-f56f685d27f4@qq.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797520272; l=2708;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=h7qgNFV9vPrV64BmI7AujikEt8Rekf3WHCD1j4A2CAY=;
 b=h5TxNyZVrZ5kh4CLRMIKZR5sxQYnmFtAFCP65E7pCqAPD6nNWuXRCx/ZeKcYpXTgXt/KdxtYs
 gF0IsVZNDmICll618POMifqy2Zr65tilMjAypd2JS2aZz26YuoA3pdJ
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
lost. Poll the NVB bit after such writes instead of returning immediately.

The DS1721 has no NVB bit and is skipped.

Signed-off-by: Miao Tianzhong <3514767322@qq.com>
---
 drivers/hwmon/ds1621.c | 34 +++++++++++++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/ds1621.c b/drivers/hwmon/ds1621.c
index 0af860545886..a993ac7b6e43 100644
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
@@ -137,6 +138,26 @@ static inline u16 DS1621_TEMP_TO_REG(long temp, u8 zbits)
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
@@ -161,6 +182,9 @@ static int ds1621_init_client(struct ds1621_data *data,
 						new_conf);
 		if (err)
 			return err;
+		err = ds1621_wait_nvb(data);
+		if (err)
+			return err;
 	}
 
 	switch (data->kind) {
@@ -254,8 +278,10 @@ static ssize_t temp_store(struct device *dev, struct device_attribute *da,
 	reg = DS1621_TEMP_TO_REG(val, data->zbits);
 	err = i2c_smbus_write_word_swapped(data->client,
 					   DS1621_REG_TEMP[attr->index], reg);
-	if (!err)
+	if (!err) {
 		data->temp[attr->index] = reg;
+		err = ds1621_wait_nvb(data);
+	}
 	mutex_unlock(&data->update_lock);
 	return err < 0 ? err : count;
 }
@@ -299,6 +325,9 @@ static int ds1621_read_alarm_flags(struct device *dev, u8 mask)
 							new_conf);
 			if (err < 0)
 				goto unlock;
+			err = ds1621_wait_nvb(data);
+			if (err < 0)
+				goto unlock;
 		}
 	}
 
@@ -367,6 +396,9 @@ static ssize_t update_interval_store(struct device *dev,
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


