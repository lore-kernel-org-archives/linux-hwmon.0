Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797613898;
	b=J9DIXkBczaryjgn3ASCvw6h2G36tIG1Ea1fig3zZQKBWXLG8cQDGpIUnPGwLPgP4S6KU
	 UL1nDqE9iDXcKLdXmh0kdTedkqGYyRV4uFopzgI/tU8txUfL1lkGT7hr6DOQLxiO15g0V
	 pq17EVmoPGZR2YCuZKnD1vqEV/n0xSvgH/5/24VoWzdAB+cJvrHvjvgKEXyGaTwLtAHXc
	 ngK3df1a8I+pUQuam58XTy0fic1KN9VFtAGVNGbei6NVF0tqsXMpd0eckTlL5y14Z37eL
	 4I1Rz+gobGQ2zcLPsehub0Ji7AgZUrfxpqV/LY7tT1oyeCk3ogC/jDTh3Rrh/lgKM7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613898;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3+3hy4ZczR7JAyurKA4sV/45tNpx12dfRGbb4ccrSko=;
	b=URcoFA3XqQFOoo/KvT/mh/aQ/j84GsY3jAc8rBAF4gtG8bQ2lGwNXvfFLWQz80aVLdc7
	 v9bhiuTzO/8wRzDI++vem7BcHMpKDC6ZYPsteGTp7NYmwvlsDjnf8hE3DPfDzt1yYqxNI
	 jd3fxI8Xu4Q7SkZLWg4hG8bjngugzty59GOlnkjhjheqSnrcAKRxC8Ry4tRjDC0Yqb655
	 IQ7UVefE5rV7/T7iXkj9QtIHF2qg1SCF7p2vrhVHZZQjtf1V/8IAQDo79PsiFQSrzvV9p
	 iLFXRsBUrotluJmt6XEPBdn3Hf35ijs3n/2PoRG/WWTk6z6wLTWmwa6KeKsC7YXPMwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQyrDkOr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92F28606A680;
	Fri, 18 Dec 2026 17:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQyrDkOr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797613898;
	b=B4u0e4UMGf36IGBM6mR/3NwvSAlOpDgCIShYSKYQukxquhXEioTU2ngTqCe7fTX0q2eH
	 CJ6DVnEsXKHYmNmbBSjUDDKnfv0KlEBYIouZ4hKLaTkkAVCaA9gDGC8pYVhc2olXCRL1r
	 J9DJeIMulcO97EKEAWVANFdRxfHoQR89nOmgWTQUMG5lEemfKe/V+7EuLi5i60waPCEPF
	 Kdt7ljtP4Q7ZSal/2jboNv9DH8a+uqiZNTBYzBLNe4u0/aTzhIwA7NLtX4O4q3k7PIoD4
	 5M4MTnNCUs1YZi0LVt+TcnDDNSaI9HCBKpXJo+1ULMIWvI383UtCGnjm/2mKq13oT4A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797613898;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3+3hy4ZczR7JAyurKA4sV/45tNpx12dfRGbb4ccrSko=;
	b=3oNKc93H6ZDNAZvrcFekInMccxM3zRxksb9XsTlelL2vzrbw4n8uYOIwklK8PqhRvB7y
	 tI2vSOH0MPAPvQbSAslSd1C4vCw9Ftko67Do2WQYs+lGsNhqwuPuqtNyA2Xv8SKjkf1ZG
	 6g7e3halyK1obJ9xzluG3uw+hvmcENTGlTfgWdmTk2oTZzkw6zHLg3UQCWodz6o5I6/u4
	 4YDPAMHwfns8BP7nzaNi2gX++RIghbRupq0KDc1HuWDZgpfzhBMQrhFcbvdaNrtMjKVzp
	 j8fD4YIA81fTPJLLxCXLYloYmTxXFK98ZopcV+P/2FB0IZeHio7itAESncxfYipKS7A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 856CA1F000DB;
	Fri, 18 Dec 2026 17:11:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613898;
	bh=3+3hy4ZczR7JAyurKA4sV/45tNpx12dfRGbb4ccrSko=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PQyrDkOr+d5ha1XF3Iaj7jACpFxYvqMuywE9g/3rt1d6c+yyRAgGkrxFF3KLgHXs6
	 azWVU8sRm7U+oCdY6XLAoo8lc/73K1EVYqjtHhgTQmu3oIcThjUWjLNSYy4EMSe0X5
	 M6T/sdgh+CLhI/PslU69EuquD/mbN0BOnDUr4CyReIo9u8tjLZ3Nrj2PFUK5EZnx7b
	 JumJJWKgTEJamhUVnYeMfuz+luSUrAYgnc+HFS1HSAthRXCON7dLrzviIOuO7RqBMX
	 56GG+dtUpZEF1Fyr0WZecFWpjwEPbWW2qldXXzaCKDhBdRYra/jCP0nmcWngaRtEsE
	 EHzn8xIonV9iA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0F4B055408;
	Fri, 18 Dec 2026 17:11:37 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Sat, 19 Dec 2026 01:11:40 +0800
Subject: [PATCH v4 4/6] hwmon: (ds1621) wait for nonvolatile writes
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
Message-Id: <20261219-ds1621-v1-v4-4-e85e803966fd@qq.com>
References: <20261219-ds1621-v1-v4-0-e85e803966fd@qq.com>
In-Reply-To: <20261219-ds1621-v1-v4-0-e85e803966fd@qq.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797613900; l=3621;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=dYbffwLydLexhlUBxDLvIf+H/H78L4oIFdhVUiuBQ7s=;
 b=E3T1kn799WtjbVJhjA3Hqjw1bPgcCFM05T3eQFzZW/0HcUuqg5M8GhLZilIwjSU85d1zDvgJm
 dob8MeAn6jgBL0VLFwkQzHP0raAxbPEUiH5PuJUOLDKKEXsvIBO9O4z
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
 drivers/hwmon/ds1621.c | 49 ++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 48 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/ds1621.c b/drivers/hwmon/ds1621.c
index 0af860545886..03341d290afc 100644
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
@@ -299,6 +337,9 @@ static int ds1621_read_alarm_flags(struct device *dev, u8 mask)
 							new_conf);
 			if (err < 0)
 				goto unlock;
+			err = ds1621_wait_nvb(data);
+			if (err < 0)
+				goto unlock;
 		}
 	}
 
@@ -360,6 +401,9 @@ static ssize_t update_interval_store(struct device *dev,
 		resol++;
 
 	mutex_lock(&data->update_lock);
+	err = ds1621_wait_nvb(data);
+	if (err < 0)
+		goto unlock;
 	err = i2c_smbus_read_byte_data(client, DS1621_REG_CONF);
 	if (err < 0)
 		goto unlock;
@@ -367,6 +411,9 @@ static ssize_t update_interval_store(struct device *dev,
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


