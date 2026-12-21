Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848551;
	b=PpiEfcguBYtPVn99q9/pqX39/x4R/YC6MZ29OH6dlVZ9JGT0SGErBdHow5dWp6S/76WL
	 ard9OXeib8GNEjMukfF1ruW7j2xO69JEdHKvg11GKeFh9UH5vMCmZtV3oSyt1tsSOihlD
	 qnRHAHILT5XhA7Gbc7iU0acvrtbEOTZ6uuX+xd17iRIor6efNkCI9tq9ZYH+Ihu1H1gYV
	 dlgeuRvK8p262w8Am3n8hi2a9SbmdfZlC1Xg6j7dtOOf0GAKbvOfMIsOiprmt1V/QMflK
	 M+AeSRNZb4flnUblNkztaHjn8IsYA7ITPPKDw7yPRT2gOlr4tGLMpdXeQzwhth2qWaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Pfooe88Y+sMGQtzQrIinFeZuBf+hFHv7zCfCg5NWPYo=;
	b=ooF96a73iNPhcJaEi/ud/Fj6MyO8FMuxMk7ddTAgEDDxp4mLkBm2luUCCL6PNSW2srQc
	 Kx30CXAo0erKfCJhslnFj91iAqA41o2unPaALTW87R+9uE8+7NNwF1Z/e85iidNCrAupB
	 iwJBpdP+Re3CiY9D0+qyrieVa1vgDdHXn8ydrJhShXE+yoPOP/DF/2NqwpLeFzuooITem
	 kdyizBSaBZXnSxvd3spHwhxxZoRF/mEiJ9L5fF23nJVGxUy2EQYEuHTNYdjpTROcCvj4m
	 B4TBJyJTX5MSwWTbG55VNiJdPjP9/0NXw0ZqyeknXCZreIMzqYimeGyTY0Ov2s3i2gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hF3/xHsm";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D782606A336
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 10:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D782606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hF3/xHsm
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so30852125e9.0
        for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 02:22:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848550; x=1798453350; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pfooe88Y+sMGQtzQrIinFeZuBf+hFHv7zCfCg5NWPYo=;
        b=hF3/xHsmrbi2m94a1WjsKlLrLsFnwgrjl828WG75DBrYAw2su8RCTiElupruU1xW7t
         o/llubqBCevBjMuYylDmNgeSoOGFk7kwzjlSpGEkqmX50IvbTyou8NOr6oKlyZUG/wmw
         etGFk0jQlkp8ehAdqYF5UhTPV5fJCFSo4YdnZK7riNpD5BAJ+EIBTRwawx9ddwuke2HH
         UiDy7SgHufzMFH5g4RyuuIyFPc11gKxt0mfVbqfbZfWLC2ahDEvium6YfU3/u/Ohq0a2
         1aaqO8r/duJhYjsoQTo5E3p2BZ+SXV4N/zLYMvOXvQ731yA4Z8N8UjvjBq+1BUpesDcJ
         2R8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848550; x=1798453350;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pfooe88Y+sMGQtzQrIinFeZuBf+hFHv7zCfCg5NWPYo=;
        b=LL3/Rig2f33T06+cGykfZN3mN6XTE5ZqKRNW/KSEEgsvAJvXgEfar2Z9GXkd/liw5w
         l7Jf8cws8Kn1eu3sfpQ8Bc6QcCj00s1w0UNtdBZfO7FQY3lUCZn1ztbPRpXJY6L/Pjfe
         MnpeQuFctiedReR7FkBTY0P9Y+MsK2bTLcjAEH7U0NWVAhnzbN6pdoiL6RMfq9//52lS
         k7ywRCnWJYlQOe+dbTS7ywnmmEtSeIempEPanzPverBs+EtUzfTqdwdIwlQ/rHyNnjMh
         4g9zISvz8CR2vv6nRGetIOb7HWG93Mr/26laBwUlXCYtAiWMJEWZf782uFsQjOa3QpyQ
         mMfw==
X-Gm-Message-State: AB4q+uEb49GvnzynIUUlj23s+docFj8/qWIB+EOrAoBRXNXh3hcsebWg
	w3MHj8bDPgI47x3zuygTx4lyUSJIs5JBUeiXNsusYBJQj/MJYUek+qMSy8tGSrsR
X-Gm-Gg: AZFdTZdbe/tuCdQp2BYCs9gysGOF8WEyFN+2x4plMF0OBSivY7/Ck/GSEYyCrwyxHQB
	RlWzGqhaT+VgiFMLwgd94ngdm9KLYf/Fd/fg4KlHf2KXBLayBgSycpDIUat+jT0FwEI7ebT8gKg
	I46LwCzUdl2Qoaoqh9R+BEbURfXZ6SKWndITWOcaaVHrOmDPwWspHgdwaMLop4Zy9K4BTW7nuKy
	JTibOr5xWf1PyC+dBygshIYHjWCnD8Et0xHaNBClsXaUUqoMN6IrD1AqABCxe/6a42nnfNxjjrF
	818paFCqLdiKyhDQaFyoHpDtwxcOlfbtncie9F9HJBUJHCDOEzHMdv8ZqR1+rPum1if3t/hJx2w
	EK78OmZOuKZKgCsh3U15ZUp2p5vlss/m8XIiN6yL2eqrOUu5eFs6gRedPy5ssps1C+tfRcVKyks
	RlZpqmLOWe8Mgzh3Ha1ElVmXDsDXbmtqIOisLLET4H5I/7/UglaVOyxX3x9eFZHI6sRpP4Aiq8O
	O1SKqxRQPbjFpt0niC5EpVbn4m5C6KrcbJOjE9SPUDypQY/FkDbG2t/UK8mkv7jFQD9W3jLHf02
	AR7O6RvZ4TDEgN/q/A1QADQeQPJaMzfH0T9LjLX0t1PVDKiKoEbmWqbrB9NU+2U1ug4os7vGRWi
	1UQQIiG8mZK/HkeGtgW/EowbfTPDfse4=
X-Received: by 2002:a05:600c:c83:b0:4bd:c0f3:c05b with SMTP id 5b1f17b1804b1-4bdc0f3c393mr47466395e9.12.1797848549669;
        Mon, 21 Dec 2026 02:22:29 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm97838085e9.10.2026.12.21.02.22.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:22:29 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org
Subject: [PATCH 04/14] hwmon: (g760a) Convert to hwmon_device_register_with_info()
Date: Mon, 21 Dec 2026 10:22:15 +0000
Message-ID: <20261221102225.3299763-5-killallthehumans@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221102225.3299763-1-killallthehumans@gmail.com>
References: <20261221102225.3299763-1-killallthehumans@gmail.com>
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

Register pwm1, fan1_input and fan1_alarm through the
hwmon_device_register_with_info() API instead of the driver's own sysfs
attributes.

The hwmon core serializes the read and write callbacks, which covers the
register cache update and the pwm1 write that the driver's own mutex
protected, so drop the mutex.

The attribute names, permissions and values do not change. The hwmon
core parses values with kstrtol(), where pwm1 was parsed with
kstrtoul(): negative values are still rejected with -EINVAL, but values
above LONG_MAX now return -ERANGE. Up to ULONG_MAX they were clamped to
255, and above it kstrtoul() returned -EINVAL. A failed pwm1 write now
returns the I2C error instead of being ignored.

Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---

Notes:
    Not tested on real hardware, I don't have a G760A.
    
    Tested in QEMU with i2c-stub:
    
    - module-test.sh g760a passes before and after this patch. I ported its existing script to the common.sh helpers and extended it:
      https://github.com/groeck/module-tests/pull/3
    
    - I also dumped every attribute before and after the patch and wrote a
      set of values to each writable one. The only differences are pwm1 writes above LONG_MAX, which now
      return -ERANGE as described above.

 drivers/hwmon/g760a.c | 159 ++++++++++++++++++++++--------------------
 1 file changed, 84 insertions(+), 75 deletions(-)

diff --git a/drivers/hwmon/g760a.c b/drivers/hwmon/g760a.c
index 9958edb7ea..6886a598d2 100644
--- a/drivers/hwmon/g760a.c
+++ b/drivers/hwmon/g760a.c
@@ -15,10 +15,7 @@
 #include <linux/jiffies.h>
 #include <linux/i2c.h>
 #include <linux/hwmon.h>
-#include <linux/hwmon-sysfs.h>
 #include <linux/err.h>
-#include <linux/mutex.h>
-#include <linux/sysfs.h>
 
 enum g760a_regs {
 	G760A_REG_SET_CNT = 0x00,
@@ -34,7 +31,6 @@ enum g760a_regs {
 
 struct g760a_data {
 	struct i2c_client *client;
-	struct mutex update_lock;
 
 	/* board specific parameters */
 	u32 clk; /* default 32kHz */
@@ -75,97 +71,111 @@ static int g760a_write_value(struct i2c_client *client, enum g760a_regs reg,
 	return i2c_smbus_write_byte_data(client, reg, value);
 }
 
-/*
- * sysfs attributes
- */
-
-static struct g760a_data *g760a_update_client(struct device *dev)
+static void g760a_update_client(struct g760a_data *data)
 {
-	struct g760a_data *data = dev_get_drvdata(dev);
 	struct i2c_client *client = data->client;
 
-	mutex_lock(&data->update_lock);
-
-	if (time_after64(get_jiffies_64(),
-			 data->last_updated + G760A_UPDATE_INTERVAL)
-	    || !data->valid) {
-		dev_dbg(&client->dev, "Starting g760a update\n");
-
-		data->set_cnt = g760a_read_value(client, G760A_REG_SET_CNT);
-		data->act_cnt = g760a_read_value(client, G760A_REG_ACT_CNT);
-		data->fan_sta = g760a_read_value(client, G760A_REG_FAN_STA);
-
-		data->last_updated = get_jiffies_64();
-		data->valid = true;
-	}
-
-	mutex_unlock(&data->update_lock);
+	if (data->valid &&
+	    !time_after64(get_jiffies_64(),
+			  data->last_updated + G760A_UPDATE_INTERVAL))
+		return;
 
-	return data;
-}
+	dev_dbg(&client->dev, "Starting g760a update\n");
 
-static ssize_t fan1_input_show(struct device *dev,
-			       struct device_attribute *da, char *buf)
-{
-	struct g760a_data *data = g760a_update_client(dev);
-	unsigned int rpm = 0;
+	data->set_cnt = g760a_read_value(client, G760A_REG_SET_CNT);
+	data->act_cnt = g760a_read_value(client, G760A_REG_ACT_CNT);
+	data->fan_sta = g760a_read_value(client, G760A_REG_FAN_STA);
 
-	mutex_lock(&data->update_lock);
-	if (!(data->fan_sta & G760A_REG_FAN_STA_RPM_LOW))
-		rpm = rpm_from_cnt(data->act_cnt, data->clk, data->fan_div);
-	mutex_unlock(&data->update_lock);
-
-	return sprintf(buf, "%d\n", rpm);
+	data->last_updated = get_jiffies_64();
+	data->valid = true;
 }
 
-static ssize_t fan1_alarm_show(struct device *dev,
-			       struct device_attribute *da, char *buf)
+static int g760a_read(struct device *dev, enum hwmon_sensor_types type,
+		      u32 attr, int channel, long *val)
 {
-	struct g760a_data *data = g760a_update_client(dev);
-
-	int fan_alarm = (data->fan_sta & G760A_REG_FAN_STA_RPM_OFF) ? 1 : 0;
+	struct g760a_data *data = dev_get_drvdata(dev);
 
-	return sprintf(buf, "%d\n", fan_alarm);
+	g760a_update_client(data);
+
+	switch (type) {
+	case hwmon_fan:
+		switch (attr) {
+		case hwmon_fan_input:
+			if (data->fan_sta & G760A_REG_FAN_STA_RPM_LOW)
+				*val = 0;
+			else
+				*val = rpm_from_cnt(data->act_cnt, data->clk,
+						    data->fan_div);
+			return 0;
+		case hwmon_fan_alarm:
+			*val = !!(data->fan_sta & G760A_REG_FAN_STA_RPM_OFF);
+			return 0;
+		default:
+			return -EOPNOTSUPP;
+		}
+	case hwmon_pwm:
+		if (attr != hwmon_pwm_input)
+			return -EOPNOTSUPP;
+		*val = PWM_FROM_CNT(data->set_cnt);
+		return 0;
+	default:
+		return -EOPNOTSUPP;
+	}
 }
 
-static ssize_t pwm1_show(struct device *dev, struct device_attribute *da,
-			 char *buf)
+static int g760a_write(struct device *dev, enum hwmon_sensor_types type,
+		       u32 attr, int channel, long val)
 {
-	struct g760a_data *data = g760a_update_client(dev);
+	struct g760a_data *data = dev_get_drvdata(dev);
 
-	return sprintf(buf, "%d\n", PWM_FROM_CNT(data->set_cnt));
-}
+	if (type != hwmon_pwm || attr != hwmon_pwm_input)
+		return -EOPNOTSUPP;
 
-static ssize_t pwm1_store(struct device *dev, struct device_attribute *da,
-			  const char *buf, size_t count)
-{
-	struct g760a_data *data = g760a_update_client(dev);
-	struct i2c_client *client = data->client;
-	unsigned long val;
-
-	if (kstrtoul(buf, 10, &val))
+	if (val < 0)
 		return -EINVAL;
 
-	mutex_lock(&data->update_lock);
 	data->set_cnt = PWM_TO_CNT(clamp_val(val, 0, 255));
-	g760a_write_value(client, G760A_REG_SET_CNT, data->set_cnt);
-	mutex_unlock(&data->update_lock);
-
-	return count;
+	return g760a_write_value(data->client, G760A_REG_SET_CNT,
+				 data->set_cnt);
 }
 
-static DEVICE_ATTR_RW(pwm1);
-static DEVICE_ATTR_RO(fan1_input);
-static DEVICE_ATTR_RO(fan1_alarm);
+static umode_t g760a_is_visible(const void *data, enum hwmon_sensor_types type,
+				u32 attr, int channel)
+{
+	switch (type) {
+	case hwmon_fan:
+		switch (attr) {
+		case hwmon_fan_input:
+		case hwmon_fan_alarm:
+			return 0444;
+		default:
+			return 0;
+		}
+	case hwmon_pwm:
+		if (attr == hwmon_pwm_input)
+			return 0644;
+		return 0;
+	default:
+		return 0;
+	}
+}
 
-static struct attribute *g760a_attrs[] = {
-	&dev_attr_pwm1.attr,
-	&dev_attr_fan1_input.attr,
-	&dev_attr_fan1_alarm.attr,
+static const struct hwmon_channel_info * const g760a_info[] = {
+	HWMON_CHANNEL_INFO(fan, HWMON_F_INPUT | HWMON_F_ALARM),
+	HWMON_CHANNEL_INFO(pwm, HWMON_PWM_INPUT),
 	NULL
 };
 
-ATTRIBUTE_GROUPS(g760a);
+static const struct hwmon_ops g760a_hwmon_ops = {
+	.is_visible = g760a_is_visible,
+	.read = g760a_read,
+	.write = g760a_write,
+};
+
+static const struct hwmon_chip_info g760a_chip_info = {
+	.ops = &g760a_hwmon_ops,
+	.info = g760a_info,
+};
 
 /*
  * new-style driver model code
@@ -185,15 +195,14 @@ static int g760a_probe(struct i2c_client *client)
 		return -ENOMEM;
 
 	data->client = client;
-	mutex_init(&data->update_lock);
 
 	/* setup default configuration for now */
 	data->fan_div = G760A_DEFAULT_FAN_DIV;
 	data->clk = G760A_DEFAULT_CLK;
 
-	hwmon_dev = devm_hwmon_device_register_with_groups(dev, client->name,
-							   data,
-							   g760a_groups);
+	hwmon_dev = devm_hwmon_device_register_with_info(dev, client->name,
+							 data, &g760a_chip_info,
+							 NULL);
 	return PTR_ERR_OR_ZERO(hwmon_dev);
 }
 
-- 
2.53.0

