Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894269;
	b=1cb/wR1OrRdWfCcGC8eWPLZ9A9bcJw0iKLTcE2P1XMQCh2i/1ZIDEVMstjvm2vTHP9Gp
	 uQs09gjR4eJ9p3Xpq3/NuLbnoiX/06eAjT4epWjSqDI8ckeUAd3z0NB9dOF0DMjUpCGEZ
	 hQGU+SQc8TFPCwOm4H3oseeil+LTvydssTTMC/+Vq7axx5kzVwUMTowkM/Dt4tAhikf55
	 VZl7/Sd9oo+2BBqDdx8BP097XmZDgy4wu+bEdDauaAlcYp7+C/HMUPJqO/mfJyoTUZTlG
	 echr2f9uYgQVs4gQdkX5viNOZi19N2uVovA482ROE61mufqHOWxhlDEMfrsgLZHY3rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0Wr7RN/voL6fE37IKoUsfpnZnSKw+CLGKsjMk9586l8=;
	b=QrIEBypD1RiWaDHVN1737nIrsVCBLSOUn0TTtCfiVLIco/zWJCsi3GSN2cLA9RGrgCvi
	 IFuDYinZdDDb29CDFtYgfRulequTcmJ394RUuMqaJQH0hFnsWEUHr1beUTjvBuiJk6VVT
	 t6PvTWKQQb94bYgJiYa8Kkxb13AKPZ+rnDH6FeiTjBJdduOH5Y87EvcriWoH0SzSOwrLy
	 18Xd1ek6wHjKWWRRqvXAGwSply2mNpjKPDcX9+1bj9ZbffhROD1lNKxOEEg1uLCz5cYc+
	 vpX15Dd4GZtrcyYsBwu9DdPbEiVf6XX3NdsDgfM7fV+3Lt2xVfeCIjxnNMwTMLaGZtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KIw4uS2i;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 984D3606A698
	for <linux-hwmon@vger.kernel.org>; Sat,  2 Jan 2027 12:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 984D3606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KIw4uS2i
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso66640945e9.3
        for <linux-hwmon@vger.kernel.org>; Sat, 02 Jan 2027 04:51:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798894267; x=1799499067; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Wr7RN/voL6fE37IKoUsfpnZnSKw+CLGKsjMk9586l8=;
        b=KIw4uS2iLwH6XUAIeFyrmj7uWNB8XNFjKHzukAjEYml3lKzNuqPWV9D6vMNNgPQTD5
         aIn+F6KdGEdZD0kDIBm33iRKt84B/UPkn3eOs5qv1PJIhT8TvOZiMI89A2ir46bdcPpX
         1cbp3vrcOf2HDp8HSS50ly4J8Iy3rGOaCRwe2NpikuBZg4hmZockeF5TLUqrIl2XjS9T
         Dy5Uhw7SKdVymOyoRF924Y8lg310/1QkBfMy5SmPjvswCxyJ8kBpLjYSkmJ4K7amVn6G
         tmyGTEXxwOsj7H70XV+W4orBP6fqpOXK3zdHoW/Qjp7K4tGw0lF9EFJtCvw3VAPpxMW0
         zyEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798894267; x=1799499067;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Wr7RN/voL6fE37IKoUsfpnZnSKw+CLGKsjMk9586l8=;
        b=lDhIf8hsr4IEg5z/vz6Nbehzb+Vsj6wpLvLM2401lf6qS756pPwgsv5eoiT53BgRWa
         tKwyf0jpJmQy18JWVzoisbZrM0lr3zQMGEKNyYZvdaj5rgHbOM6wddhhV2QJoU9/lr0M
         MA8Phtp4RLJHDe76lDmLavlEs1pGmiLM4A3Uvpjfrcn1+yS9r+FDO7wom6cBQrg8CfUm
         cgC8WNcG3+aGo9Qw7+2/TAz5WVBGj5ey9arZCji8DRWOENIL5Ct8jTFqviLhwQpmn3jg
         /+ff4Cw2jiRR31cwDfb4uuJq5N4QoaAm/XntONEFriOG9et/ATiS1JKF7KsQEglp3T8B
         f6uw==
X-Forwarded-Encrypted: i=1; AL+hErG2IY2XieX5UcDAUHFeeLbcEnRz1c8Fc1a3ZC3qmFwmrAJLVCqLWTRSOdWIJO7WaSicRXSoSbHqqW4CaA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH9rX+jt/4qeoP06aIZxmOE8jHzPXRVGiOBonS6puYCA4plO9MH
	myOFQ/sV01hgoOhJNqmJjSKqfB7A4FHLmO2JjczveOLdHF+MsFhiI5tf7hSA232g
X-Gm-Gg: AZFdTZd+G//VLkAdqsE96/nnZfWuKnPZ79Ec5cBI8Np1+nFxqXETiZK7LP+J4rPOMbQ
	66a8tObTDsfyh+igYZHxxtsdPgq5xJIH8VAx+zXpSBAqNvoqaA5qMNjVIccmD0dyYV6Nac3lPE3
	LWlctDp5+HkoSm7C2p19Lo+zt4cqUFYDW97sQ8wL8JpURfSNDpflBS1zHHKK9+ExeC1IumMvAta
	Hgn+IBQ7SeFKB7I+OKARaNl8XFqPjQAUkBMVVvpoxgQJ+rqj+GdfGGsnhWuL9cAn6gl+cCMGMry
	FTMoOgpdoIcpkgehyztXH8L4TspWstDS7w92kE8KoNgGOCMngq6NVLCwHNTHzeGYIlT8FQEdn3N
	Gbl0C1YUsnRuV7qmOu2UvEnyH2fX4jqIWPsBe7RHAUFsWiKqqc/6bHNzVjLZnqf/PJ/wwwYL7Zo
	JGgjNDQ3sFxQr/fBLMJAU6wx6ZzOvYiEViTICofVXYGl8L5IOvUcki/mCYAhTTjC9DdYkgKzD03
	0Eo1zllayRdfQcPmhWS9eB6t8lzxMNzCcMfwrqIAbChDNvro3PrK2npSBECOL9qiDBOmFvwkG8A
	1BmFbpn/ahN1Sl6b3GlG9r3xsTfekM2LclmuMCgT0WIonLL8Q0ohHTkEY3a6uq85y0uF/AfyPfi
	0U9JxOTzEHyoe2E4xToDsMH+JSs5ryuc=
X-Received: by 2002:a05:600c:34d6:b0:4bd:b775:74e8 with SMTP id 5b1f17b1804b1-4bdcf8bec9bmr541305145e9.12.1798894267043;
        Sat, 02 Jan 2027 04:51:07 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm1096087385e9.4.2027.01.02.04.51.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:51:06 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Darren Horrocks <killallthehumans@gmail.com>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH v2 2/9] hwmon: (ltc2990) Convert to hwmon_device_register_with_info()
Date: Sat,  2 Jan 2027 12:50:57 +0000
Message-ID: <20270102125104.2102959-3-killallthehumans@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102125104.2102959-1-killallthehumans@gmail.com>
References: <20270102125104.2102959-1-killallthehumans@gmail.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Register the temperature, current and voltage inputs through the
hwmon_device_register_with_info() API instead of the driver's own sysfs
attributes.

The LTC2990_* measurement bits are consecutive for each sensor type, so
derive the bit from the sensor type and channel. The measurement mode
still selects which attributes are visible.

The attribute names, permissions and values do not change.

Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---

Notes:
    No changes in v2.
    
    Not tested on real hardware, I don't have an LTC2990.
    
    Tested in QEMU with i2c-stub:
    
    - module-test.sh ltc2990 passes before and after this patch. I fixed its
      existing script, which did not add up the failures correctly:
      https://github.com/groeck/module-tests/pull/4
    
    - I also dumped every attribute before and after the patch in 15 of the
      measurement modes. The results are identical.

 drivers/hwmon/ltc2990.c | 101 +++++++++++++++++++++-------------------
 1 file changed, 54 insertions(+), 47 deletions(-)

diff --git a/drivers/hwmon/ltc2990.c b/drivers/hwmon/ltc2990.c
index bd915f8f96..d190324329 100644
--- a/drivers/hwmon/ltc2990.c
+++ b/drivers/hwmon/ltc2990.c
@@ -9,7 +9,6 @@
 #include <linux/bitops.h>
 #include <linux/err.h>
 #include <linux/hwmon.h>
-#include <linux/hwmon-sysfs.h>
 #include <linux/i2c.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
@@ -135,70 +134,78 @@ static int ltc2990_get_value(struct i2c_client *i2c, int index, int *result)
 	return 0;
 }
 
-static ssize_t ltc2990_value_show(struct device *dev,
-				  struct device_attribute *da, char *buf)
+/* Return the LTC2990_xxx measurement bit for a hwmon channel */
+static int ltc2990_channel_bit(enum hwmon_sensor_types type, int channel)
+{
+	switch (type) {
+	case hwmon_in:
+		return LTC2990_IN0 << channel;
+	case hwmon_curr:
+		return LTC2990_CURR1 << channel;
+	case hwmon_temp:
+		return LTC2990_TEMP1 << channel;
+	default:
+		return LTC2990_NONE;
+	}
+}
+
+static int ltc2990_read(struct device *dev, enum hwmon_sensor_types type,
+			u32 attr, int channel, long *val)
 {
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(da);
 	struct ltc2990_data *data = dev_get_drvdata(dev);
 	int value;
 	int ret;
 
-	ret = ltc2990_get_value(data->i2c, attr->index, &value);
+	ret = ltc2990_get_value(data->i2c, ltc2990_channel_bit(type, channel),
+				&value);
 	if (unlikely(ret < 0))
 		return ret;
 
-	return sysfs_emit(buf, "%d\n", value);
+	*val = value;
+	return 0;
 }
 
-static umode_t ltc2990_attrs_visible(struct kobject *kobj,
-				     struct attribute *a, int n)
+static umode_t ltc2990_is_visible(const void *_data,
+				  enum hwmon_sensor_types type,
+				  u32 attr, int channel)
 {
-	struct device *dev = kobj_to_dev(kobj);
-	struct ltc2990_data *data = dev_get_drvdata(dev);
-	struct device_attribute *da =
-			container_of(a, struct device_attribute, attr);
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(da);
-
+	const struct ltc2990_data *data = _data;
 	int attrs_mask = LTC2990_IN0 | LTC2990_TEMP1 |
 			 (ltc2990_attrs_ena_0[data->mode[0]] &
 			  ltc2990_attrs_ena_1[data->mode[1]]);
 
-	if (attr->index & attrs_mask)
-		return a->mode;
+	if (ltc2990_channel_bit(type, channel) & attrs_mask)
+		return 0444;
 
 	return 0;
 }
 
-static SENSOR_DEVICE_ATTR_RO(temp1_input, ltc2990_value, LTC2990_TEMP1);
-static SENSOR_DEVICE_ATTR_RO(temp2_input, ltc2990_value, LTC2990_TEMP2);
-static SENSOR_DEVICE_ATTR_RO(temp3_input, ltc2990_value, LTC2990_TEMP3);
-static SENSOR_DEVICE_ATTR_RO(curr1_input, ltc2990_value, LTC2990_CURR1);
-static SENSOR_DEVICE_ATTR_RO(curr2_input, ltc2990_value, LTC2990_CURR2);
-static SENSOR_DEVICE_ATTR_RO(in0_input, ltc2990_value, LTC2990_IN0);
-static SENSOR_DEVICE_ATTR_RO(in1_input, ltc2990_value, LTC2990_IN1);
-static SENSOR_DEVICE_ATTR_RO(in2_input, ltc2990_value, LTC2990_IN2);
-static SENSOR_DEVICE_ATTR_RO(in3_input, ltc2990_value, LTC2990_IN3);
-static SENSOR_DEVICE_ATTR_RO(in4_input, ltc2990_value, LTC2990_IN4);
-
-static struct attribute *ltc2990_attrs[] = {
-	&sensor_dev_attr_temp1_input.dev_attr.attr,
-	&sensor_dev_attr_temp2_input.dev_attr.attr,
-	&sensor_dev_attr_temp3_input.dev_attr.attr,
-	&sensor_dev_attr_curr1_input.dev_attr.attr,
-	&sensor_dev_attr_curr2_input.dev_attr.attr,
-	&sensor_dev_attr_in0_input.dev_attr.attr,
-	&sensor_dev_attr_in1_input.dev_attr.attr,
-	&sensor_dev_attr_in2_input.dev_attr.attr,
-	&sensor_dev_attr_in3_input.dev_attr.attr,
-	&sensor_dev_attr_in4_input.dev_attr.attr,
-	NULL,
+static const struct hwmon_channel_info * const ltc2990_info[] = {
+	HWMON_CHANNEL_INFO(temp,
+			   HWMON_T_INPUT,
+			   HWMON_T_INPUT,
+			   HWMON_T_INPUT),
+	HWMON_CHANNEL_INFO(curr,
+			   HWMON_C_INPUT,
+			   HWMON_C_INPUT),
+	HWMON_CHANNEL_INFO(in,
+			   HWMON_I_INPUT,
+			   HWMON_I_INPUT,
+			   HWMON_I_INPUT,
+			   HWMON_I_INPUT,
+			   HWMON_I_INPUT),
+	NULL
+};
+
+static const struct hwmon_ops ltc2990_hwmon_ops = {
+	.is_visible = ltc2990_is_visible,
+	.read = ltc2990_read,
 };
 
-static const struct attribute_group ltc2990_group = {
-	.attrs = ltc2990_attrs,
-	.is_visible = ltc2990_attrs_visible,
+static const struct hwmon_chip_info ltc2990_chip_info = {
+	.ops = &ltc2990_hwmon_ops,
+	.info = ltc2990_info,
 };
-__ATTRIBUTE_GROUPS(ltc2990);
 
 static int ltc2990_i2c_probe(struct i2c_client *i2c)
 {
@@ -250,10 +257,10 @@ static int ltc2990_i2c_probe(struct i2c_client *i2c)
 		return ret;
 	}
 
-	hwmon_dev = devm_hwmon_device_register_with_groups(&i2c->dev,
-							   i2c->name,
-							   data,
-							   ltc2990_groups);
+	hwmon_dev = devm_hwmon_device_register_with_info(&i2c->dev, i2c->name,
+							 data,
+							 &ltc2990_chip_info,
+							 NULL);
 
 	return PTR_ERR_OR_ZERO(hwmon_dev);
 }
-- 
2.53.0

