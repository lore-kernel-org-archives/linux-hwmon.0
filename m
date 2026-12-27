Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798408961;
	b=gz1FO1gThXcYgxfdaJQa7pUGbK+LwY11tN7hrfV2SSjWioHLpITrb3SSKlNFC6Y4uA/1
	 Jw1/wjI32GnPJOOHFwR0DF7eTQfhdJzGtTqmrtmk2iLDv10giMBonkZuLvX1wP2V0u4MM
	 T3kPf/ikSPH++9MPXxrN393UalOz2xzDHj4ZSHpilNW532c2M0qkRbGZ6/24lD6C1N+c+
	 6bgUCD2/4/WIVQU2YDzBn2iccWAmy9f++eEqUA7+4CLb/ngW/NKzOWX9TrPYJgLp6bkqd
	 CY84BiMMcCY+2wfnYwpvth0UMQLdHCUo9xMUJ+/NB0ZsV/Tn6EcDtvpC9Z4TGlLGsCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798408961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CxSDpzKYcJF+M4Y/HEHTaXsSmY2tSL/r5hCXuraw3Sg=;
	b=cxixhAHqhvCBLzQcZa8yeAuv1xz/lV+t9Ifq9/owW8wuBg+0ZYZNUFMzLOz6S9i62Aog
	 9ZWKcodBz/gtjrqZcxRvxdBrRl3PI84dlAFy8mTPGY2rFtQbjXOBzVOuSqKCqQLaU7va8
	 U++qNVAtXT7SSa+yTr2uwP/lsnoDlJyhkvwWub08vwcEYfSYXH3OlShEDZRd6UKqaVz9v
	 HzcmUuNhWpJITpcxbDFH1vekCWgQr1EXnp5p3qPrCplv7PpgvasKim89uNoK37s8MOIyw
	 7dXfItQlwN7AbQpnPXwM5y2n2oEOXJ8bHWYE/QTwdx3pz/YQZI/pp5PPgY2XAKPGBHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I0Gk3VxX;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5BCB606A31F
	for <linux-hwmon@vger.kernel.org>; Sun, 27 Dec 2026 22:02:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5BCB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I0Gk3VxX
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so28995035e9.2
        for <linux-hwmon@vger.kernel.org>; Sun, 27 Dec 2026 14:02:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798408959; x=1799013759; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CxSDpzKYcJF+M4Y/HEHTaXsSmY2tSL/r5hCXuraw3Sg=;
        b=I0Gk3VxXonWZCq5KULreumlgHCykYcrrkA5afGSR8Q7f92MhZyLtnYHTt8TVwCeETF
         8qT6WkW05CNs+lM0fomQkoSUcOXWFGX/fzOYGJSXbkSHHA0RGX95H+qpobRqxRXCVKJx
         n/zBV2DproY7Q8Dmipr3d2jxHtpIefLAok6uQMWTphxJpPNDIEZU3cRW5IWcOme3ucT5
         70+9askFZ627zhCTqjdtVbwy/ha1m2LarCtu4PCo6UvcYqw9yA8qZHkRJikw7I6FaKjj
         I2YLquo0/wIsC5N6bIrMDsE/5ek6j8Az2Ofv4VoYRc8faJ8becwflRnReBdv7tuFK1Fb
         yYoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798408959; x=1799013759;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CxSDpzKYcJF+M4Y/HEHTaXsSmY2tSL/r5hCXuraw3Sg=;
        b=slNtBjqKxhGQ3fV1qeBDxDdMeaS8tUF9VpMIGb2FyyLnmsknkp6NFv8mXF9RtzrOKN
         U4nJ3DOmRdEXrZ2cbp9kQO9T6O549dNEBxk1sUX7qxm+gUctpZZu2kvlFlEpeF/xrRBa
         v7LwNUPfXWFB5oMULTlRDG8IP528eNK9tWi17z1mY515QJu8MvqTSpmyMzWf+r8XwNo7
         kY3DO401Ad6GidGXzXwfT9ZFdZsiYTGiaPY33+l2MnI8/qRNMeyn3CHTkvovnoxL5dPt
         L8XNjnocmsKwR60dqfBdWl7fGTeEYkBLKbrH5Yc2nxn83eUtKYfskQKgPhkt7TfjfGGk
         Ve0g==
X-Forwarded-Encrypted: i=1; AL+hErEzgdILDheQdxxCGCv9hvtT+XtHNmnyuKnxJxEu7Z1OftKx+5U4td9zwa8xvSYo8HmnuHXLXeHDAdcQ2Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHIx6rZWx54UTIese2xekt3y8j/Sz03Bx+78Wfaa/xxu6Fc8Qqs
	A9vZDkErb9JRVnwaFUpFTG+eqmELW0qko1KieXWkGSpQF8+BHNWhtp7fmjezYvItbHc=
X-Gm-Gg: AZFdTZeJALQS4EPuGJv3ZXa2vPg4QpHvapYjw3wqmKI6M0M+cTvBqc4pv/F+2zJg2nx
	Lsv5e1r3R+XDshUKLdIAESV0KEA7XoAaQ24IV3DYJFOvGV2hjTchy+m5kucAKMDPip09r5WLsuw
	nBd+fvvt8Ie9SH26uA8KfJMl/yoDczTUPgLMOaNtr6gxqG/ol9vF5C1wzjmdMMf1l8spUPiLnZS
	wSFVA06qn9f1oIJBDTHSG4GyJQL2ia0F2JPmgQx8LXbQRhMH2IfEPsmbTkKjAWDD9pMwbyOAXZ+
	GIfnD7Bj4e5iYnZZsoc0uJPKHQ7M7YXypTIjCNSvWyAJKzdlCrmyX7LcPX7FI8D5pog+JrDP5Ca
	28cxqLbo6ysPvbsTci0bXhXuoCGVIjJ3qtHDFIHgRU6CBHIM98+dIM67pjtfe/tJ5Pn/VNNu8Hr
	4OUXaI16N/POeBdy5xdqI2t+nuQFaDdyKcXRFZZKZV9Me4cSfNbiiL81rztnzkLz28eTGmi8Rj3
	gJxofhGaofOosz9hR8lZ/RKXZ9PdBq+7LWpr7zUMbQAOw3MoKErnISinqpp3Jc+mQ9wN7CFL3Jr
	/GPKvpvOpKlgdjuE+pHVqtxzjvDpB0C3bj17sCKKVnnbReQEZUVzzmDq20lHdYP+SXy88Y6Sofj
	vKw6HZvXqgy6RTj8wjOAc8Ns2gGN2UM4=
X-Received: by 2002:a05:600c:e41a:b0:4bc:33bf:4a0 with SMTP id 5b1f17b1804b1-4bdcf85be78mr236862725e9.2.1798408959331;
        Sun, 27 Dec 2026 14:02:39 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm249213425e9.9.2026.12.27.14.02.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:02:39 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Darren Horrocks <killallthehumans@gmail.com>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH 2/9] hwmon: (ltc2990) Convert to hwmon_device_register_with_info()
Date: Sun, 27 Dec 2026 22:02:29 +0000
Message-ID: <20261227220236.12980-3-killallthehumans@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227220236.12980-1-killallthehumans@gmail.com>
References: <20261227220236.12980-1-killallthehumans@gmail.com>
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

