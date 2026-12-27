Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798408963;
	b=LTrgiDAZfXDKX77KmVXeZqy5kDpU2kMNOBI30MTvEdRbIstVIYVx7uBd+g17Cc4yuytD
	 c+w5Q9MvzsmagoYL36bAG/8Loa2NmhK8FaEZn+RxBhm4zKYQS1HD/rwkVgA9I2T8Eeltm
	 SuR/www8JK0YltnD0QwtwDEz7FwZzVFH7GnT6U8DPzZutlLV59EShMWKbiL7HJTADfGy6
	 oTZ6IgW66okDrgwPr5nnpgdCPlgt2wEBz8ZnE6RQcxRAQJkWVlTgO4vJeoCkDi1rvHLrM
	 KBiDYt+a104+THWe+15XJEeVZnoEkRGdrIYW7Q6wYJ8alOTy4rujDfKci5uq0JnJR3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798408963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lE53bvHqhLJqIlrAr+yL7c2goW6VZz7I4LbwKpAnBCU=;
	b=S5zw0+ACUoAH/0QkvZTJehYlEePCJ6Vp2vYMRIDYlD5WShlGtydpPhY+AtZc8iSV+M32
	 PvKuoMVxpPEf/Is3h0gwbL4zv+TwLrYXIw0kM92ndEHn97PvtlPFv9G1TGKzMFEwr94VX
	 cQNbYV27Z8WzlRVyQ7Iji1On6g7kL2j/aJwQwDFKTU1+knLaMLItH5MqhxwVIy3lTgVx4
	 nokCfU7leGJvcRggIWYR8sxCghKKZ4swcoNKworDiAUGyb5p6wkP4n8T72ciTVtfENRSC
	 w6DSHdgs5j/y4LJl99eji062yClKjIuT0mhaoVbRfMf1EKnEPwBgL1IFz03uyUXajWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gjKj3sjF;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00ECE606A32D
	for <linux-hwmon@vger.kernel.org>; Sun, 27 Dec 2026 22:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00ECE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gjKj3sjF
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so31633045e9.3
        for <linux-hwmon@vger.kernel.org>; Sun, 27 Dec 2026 14:02:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798408961; x=1799013761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lE53bvHqhLJqIlrAr+yL7c2goW6VZz7I4LbwKpAnBCU=;
        b=gjKj3sjFEqcl/PVX+XjEt/hzRya6NNKaU9fV8vFhFAmxfRhT7UbzvCWFF4ecqnJmAN
         zFS3APWCZt9BS9FX44nMjsVCgYtbMvmvLr64llHvQWvqPmlZ7+zEMfEXxeMsiOGFhmNZ
         QSsNVBZpar7epnBPBG1AEQZhGKSuT3B5vkWKztdLmbp3BYXcJDFYISJiPVB4URcaZfEX
         XFJ2BYys0Xq06s74I3oF1a43YQVJA5thT9ZDilfPOt4ILJ9x5wlg4L03qSJneB7YMfkn
         /fQqbUM1+eFAw2wdq9N4XAKiAfqPllNjAbnhoq3qzLreVpi3ADIAgpajmiNhBS7J6/0P
         sk9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798408961; x=1799013761;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lE53bvHqhLJqIlrAr+yL7c2goW6VZz7I4LbwKpAnBCU=;
        b=Xj4RNvDENkaTrKKmIf6r3PQ0GSkCDJwtMJLImF9WQFXakTi+eLBAovNstGtvwlku0U
         g3qdlmBCx6bQPk+ONstlyZsRHGh+/Rw/wyRTYzHIa5/ERhaQFWIViw0zIPITdkEcaxMh
         Uviry12/PzBRTmt+PK63d7mK7n9uQN1f+1j/F2zSzwmErzhbpot2vWOQlA7zHgZjZhqd
         VrBgsTPXKO8N+hvkGLxWK0NZMpkvMiG+FBq6heXQ//leMox4CjWjSCOdGWorCwicGpJ9
         HCuXlOQQonyjowzM2lJUJbamADHfQSNpvG00CdNzaxQ8zr1z6+g1QQEH/N23Y17oSgvt
         fMTg==
X-Forwarded-Encrypted: i=1; AL+hErGksM2dKnkL6Jome7r+0W1H/1e1QdCMY/Ub3/dl8Bnf17xkyukUHaoAbPQjE6NlmRHvuvKfgmucuTNrHw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGIQfprCUyj4MqE3ZM6gbX0EGMYANKJqvVQ9OU0oZ8la3zi3kkH
	OSwhQ0u9vmacrUe18ZfVLJ5rpFi/du9pOyb7ns7uCQbHJrr7mOVoJfGO
X-Gm-Gg: AZFdTZebNCS0FTFjxM1zd/5Omg4L39PKiRxwTZ76Se0lMoCgudwDr99Jz6+4U6lRRts
	oiKpr+5fbJ15kCxwoq/hWQblM6FVr5srW/Jb7vckJ4GDqGYwBiy6Tnh9oOJexu7bsGbeOhKlVTh
	o7I2+Y7SuZx6bww0MaI6S8m1z4SHy8SkVZX6y5Bm9brdYZxuWcQxdbmmsewBP01fF2Jh74R4Vn0
	m1dvhtNWK7mcTHoXPRNiPnAoZpBcUhM1sY+yYc+DJufPfQx3Y7imkhVFE30w+muIDHxDYkUtLMn
	EKkP8KbFpvf7gKu8DxRTuaiIR3gvSzqlnHG6qegbSduI+YKVnZUJ6fz83yG9z5ULvbKqV2JgI8s
	loI4dAF9ZF+W0MJCwPU1/oZd46FWnlW9BYqnRpjmk0uCuoPX83WFulUcja9eJkwvpZw1u8qILGQ
	wL3EI3cSg0bLjDKB+WbDHD4f9j6TAIJWk6AYsTnWVWORA6ZUHqeF8yaO1mxRZiVU1MJ9UiYvHzF
	KD4j26MAzdBpzy45FA5cYR1dyfWmmvk8JH7jL4vCbQR58N3LqI6NmK+s853J1c5pkGXAc9s5+cA
	vEWLf06X006wE7XIxuEavXQmMUscTtQ1t8K3T0K4XeIFhw+ImYr2vQNKYYqiqRmb7xhRRdDsNv/
	Mc0x++F2x9TedOTFVRwXJbwkcvEO4u/7rihgwP1NRlECKCRagedzO
X-Received: by 2002:a05:600c:c83:b0:4bc:38f2:701d with SMTP id 5b1f17b1804b1-4bdcf8a0cddmr287659625e9.12.1798408961312;
        Sun, 27 Dec 2026 14:02:41 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm249213425e9.9.2026.12.27.14.02.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:02:41 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Darren Horrocks <killallthehumans@gmail.com>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH 5/9] hwmon: (thmc50) Convert to hwmon_device_register_with_info()
Date: Sun, 27 Dec 2026 22:02:32 +0000
Message-ID: <20261227220236.12980-6-killallthehumans@gmail.com>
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

Register the temperature and pwm attributes through the
hwmon_device_register_with_info() API instead of the driver's own sysfs
attributes. The is_visible callback now hides temp3 where the driver
used a second attribute group.

The hwmon core serializes the read and write callbacks, which covers
what the driver's own mutex protected, so drop the mutex.

The attribute names, permissions and values do not change. The hwmon
core parses values with kstrtol(), where pwm1 was parsed with
kstrtoul(): negative values are still rejected with -EINVAL, but values
from LONG_MAX + 1 to ULONG_MAX now return -ERANGE instead of being
clamped to 255. A failed write of a limit or pwm1 now returns the I2C
error instead of being ignored.

Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---

Notes:
    Not tested on real hardware, I don't have a THMC50 or ADM1022.
    
    Tested in QEMU with i2c-stub:
    
    - module-test.sh thmc50 passes before and after this patch. I ported its
      existing script to the common.sh helpers and extended it:
      https://github.com/groeck/module-tests/pull/4
    
    - I also dumped every attribute before and after the patch and wrote a
      set of values to each writable one. The only differences are pwm1
      writes above LONG_MAX, which now return -ERANGE as described above.

 drivers/hwmon/thmc50.c | 377 ++++++++++++++++++-----------------------
 1 file changed, 168 insertions(+), 209 deletions(-)

diff --git a/drivers/hwmon/thmc50.c b/drivers/hwmon/thmc50.c
index 7abedc30ed..d4806e6273 100644
--- a/drivers/hwmon/thmc50.c
+++ b/drivers/hwmon/thmc50.c
@@ -12,9 +12,7 @@
 #include <linux/slab.h>
 #include <linux/i2c.h>
 #include <linux/hwmon.h>
-#include <linux/hwmon-sysfs.h>
 #include <linux/err.h>
-#include <linux/mutex.h>
 #include <linux/ktime.h>
 
 MODULE_LICENSE("GPL");
@@ -56,9 +54,6 @@ static const u8 THMC50_REG_TEMP_DEFAULT[] = { 0x17, 0x18, 0x18 };
 /* Each client has this additional data */
 struct thmc50_data {
 	struct i2c_client *client;
-	const struct attribute_group *groups[3];
-
-	struct mutex update_lock;
 	enum chips type;
 	ktime_t last_updated;
 	char has_temp3;		/* !=0 if it is ADM1022 in temp3 mode */
@@ -73,235 +68,206 @@ struct thmc50_data {
 	u8 alarms;
 };
 
-static struct thmc50_data *thmc50_update_device(struct device *dev)
+static void thmc50_update_device(struct thmc50_data *data)
 {
-	struct thmc50_data *data = dev_get_drvdata(dev);
 	struct i2c_client *client = data->client;
 	unsigned int timeout_ms = data->type == thmc50 ? 1200 : 200;
+	int temps = data->has_temp3 ? 3 : 2;
+	int i, prog;
+
+	if (data->valid &&
+	    !ktime_after(ktime_get(),
+			 ktime_add_ms(data->last_updated, timeout_ms)))
+		return;
+
+	prog = i2c_smbus_read_byte_data(client, THMC50_REG_CONF);
+	prog &= THMC50_REG_CONF_PROGRAMMED;
+
+	for (i = 0; i < temps; i++) {
+		data->temp_input[i] =
+			i2c_smbus_read_byte_data(client, THMC50_REG_TEMP[i]);
+		data->temp_max[i] =
+			i2c_smbus_read_byte_data(client, THMC50_REG_TEMP_MAX[i]);
+		data->temp_min[i] =
+			i2c_smbus_read_byte_data(client, THMC50_REG_TEMP_MIN[i]);
+		data->temp_critical[i] =
+			i2c_smbus_read_byte_data(client,
+						 prog ? THMC50_REG_TEMP_CRITICAL[i]
+						      : THMC50_REG_TEMP_DEFAULT[i]);
+	}
+	data->analog_out =
+		i2c_smbus_read_byte_data(client, THMC50_REG_ANALOG_OUT);
+	data->alarms = i2c_smbus_read_byte_data(client, THMC50_REG_INTR);
+	data->last_updated = ktime_get();
+	data->valid = true;
+}
 
-	mutex_lock(&data->update_lock);
+/* Alarm and fault bits in the interrupt status register, by channel */
+static const u8 thmc50_temp_alarm_bit[] = { 0, 5, 1 };
+static const u8 thmc50_temp_fault_bit[] = { 0, 7, 2 };	/* no temp1_fault */
 
-	if (!data->valid ||
-	    ktime_after(ktime_get(),
-			ktime_add_ms(data->last_updated, timeout_ms))) {
+static int thmc50_read(struct device *dev, enum hwmon_sensor_types type,
+		       u32 attr, int channel, long *val)
+{
+	struct thmc50_data *data = dev_get_drvdata(dev);
 
-		int temps = data->has_temp3 ? 3 : 2;
-		int i;
-		int prog = i2c_smbus_read_byte_data(client, THMC50_REG_CONF);
-
-		prog &= THMC50_REG_CONF_PROGRAMMED;
-
-		for (i = 0; i < temps; i++) {
-			data->temp_input[i] = i2c_smbus_read_byte_data(client,
-						THMC50_REG_TEMP[i]);
-			data->temp_max[i] = i2c_smbus_read_byte_data(client,
-						THMC50_REG_TEMP_MAX[i]);
-			data->temp_min[i] = i2c_smbus_read_byte_data(client,
-						THMC50_REG_TEMP_MIN[i]);
-			data->temp_critical[i] =
-				i2c_smbus_read_byte_data(client,
-					prog ? THMC50_REG_TEMP_CRITICAL[i]
-					     : THMC50_REG_TEMP_DEFAULT[i]);
+	thmc50_update_device(data);
+
+	switch (type) {
+	case hwmon_temp:
+		switch (attr) {
+		case hwmon_temp_input:
+			*val = data->temp_input[channel] * 1000;
+			return 0;
+		case hwmon_temp_min:
+			*val = data->temp_min[channel] * 1000;
+			return 0;
+		case hwmon_temp_max:
+			*val = data->temp_max[channel] * 1000;
+			return 0;
+		case hwmon_temp_crit:
+			*val = data->temp_critical[channel] * 1000;
+			return 0;
+		case hwmon_temp_alarm:
+			*val = (data->alarms >> thmc50_temp_alarm_bit[channel]) & 1;
+			return 0;
+		case hwmon_temp_fault:
+			*val = (data->alarms >> thmc50_temp_fault_bit[channel]) & 1;
+			return 0;
+		default:
+			return -EOPNOTSUPP;
+		}
+	case hwmon_pwm:
+		switch (attr) {
+		case hwmon_pwm_input:
+			*val = data->analog_out;
+			return 0;
+		case hwmon_pwm_mode:
+			/* There is only one PWM mode = DC */
+			*val = 0;
+			return 0;
+		default:
+			return -EOPNOTSUPP;
 		}
-		data->analog_out =
-		    i2c_smbus_read_byte_data(client, THMC50_REG_ANALOG_OUT);
-		data->alarms =
-		    i2c_smbus_read_byte_data(client, THMC50_REG_INTR);
-		data->last_updated = ktime_get();
-		data->valid = true;
+	default:
+		return -EOPNOTSUPP;
 	}
-
-	mutex_unlock(&data->update_lock);
-
-	return data;
-}
-
-static ssize_t analog_out_show(struct device *dev,
-			       struct device_attribute *attr, char *buf)
-{
-	struct thmc50_data *data = thmc50_update_device(dev);
-	return sprintf(buf, "%d\n", data->analog_out);
 }
 
-static ssize_t analog_out_store(struct device *dev,
-				struct device_attribute *attr,
-				const char *buf, size_t count)
+static int thmc50_write_pwm(struct thmc50_data *data, long val)
 {
-	struct thmc50_data *data = dev_get_drvdata(dev);
 	struct i2c_client *client = data->client;
-	int config;
-	unsigned long tmp;
-	int err;
+	int config, ret;
 
-	err = kstrtoul(buf, 10, &tmp);
-	if (err)
-		return err;
+	if (val < 0)
+		return -EINVAL;
 
-	mutex_lock(&data->update_lock);
-	data->analog_out = clamp_val(tmp, 0, 255);
-	i2c_smbus_write_byte_data(client, THMC50_REG_ANALOG_OUT,
-				  data->analog_out);
+	data->analog_out = clamp_val(val, 0, 255);
+	ret = i2c_smbus_write_byte_data(client, THMC50_REG_ANALOG_OUT,
+					data->analog_out);
+	if (ret < 0)
+		return ret;
 
 	config = i2c_smbus_read_byte_data(client, THMC50_REG_CONF);
+	if (config < 0)
+		return config;
 	if (data->analog_out == 0)
 		config &= ~THMC50_REG_CONF_nFANOFF;
 	else
 		config |= THMC50_REG_CONF_nFANOFF;
-	i2c_smbus_write_byte_data(client, THMC50_REG_CONF, config);
-
-	mutex_unlock(&data->update_lock);
-	return count;
-}
-
-/* There is only one PWM mode = DC */
-static ssize_t pwm_mode_show(struct device *dev,
-			     struct device_attribute *attr, char *buf)
-{
-	return sprintf(buf, "0\n");
-}
-
-/* Temperatures */
-static ssize_t temp_show(struct device *dev, struct device_attribute *attr,
-			 char *buf)
-{
-	int nr = to_sensor_dev_attr(attr)->index;
-	struct thmc50_data *data = thmc50_update_device(dev);
-	return sprintf(buf, "%d\n", data->temp_input[nr] * 1000);
+	return i2c_smbus_write_byte_data(client, THMC50_REG_CONF, config);
 }
 
-static ssize_t temp_min_show(struct device *dev,
-			     struct device_attribute *attr, char *buf)
+static int thmc50_write(struct device *dev, enum hwmon_sensor_types type,
+			u32 attr, int channel, long val)
 {
-	int nr = to_sensor_dev_attr(attr)->index;
-	struct thmc50_data *data = thmc50_update_device(dev);
-	return sprintf(buf, "%d\n", data->temp_min[nr] * 1000);
-}
-
-static ssize_t temp_min_store(struct device *dev,
-			      struct device_attribute *attr, const char *buf,
-			      size_t count)
-{
-	int nr = to_sensor_dev_attr(attr)->index;
-	struct thmc50_data *data = dev_get_drvdata(dev);
-	struct i2c_client *client = data->client;
-	long val;
-	int err;
-
-	err = kstrtol(buf, 10, &val);
-	if (err)
-		return err;
-
-	mutex_lock(&data->update_lock);
-	data->temp_min[nr] = clamp_val(val / 1000, -128, 127);
-	i2c_smbus_write_byte_data(client, THMC50_REG_TEMP_MIN[nr],
-				  data->temp_min[nr]);
-	mutex_unlock(&data->update_lock);
-	return count;
-}
-
-static ssize_t temp_max_show(struct device *dev,
-			     struct device_attribute *attr, char *buf)
-{
-	int nr = to_sensor_dev_attr(attr)->index;
-	struct thmc50_data *data = thmc50_update_device(dev);
-	return sprintf(buf, "%d\n", data->temp_max[nr] * 1000);
-}
-
-static ssize_t temp_max_store(struct device *dev,
-			      struct device_attribute *attr, const char *buf,
-			      size_t count)
-{
-	int nr = to_sensor_dev_attr(attr)->index;
 	struct thmc50_data *data = dev_get_drvdata(dev);
 	struct i2c_client *client = data->client;
-	long val;
-	int err;
-
-	err = kstrtol(buf, 10, &val);
-	if (err)
-		return err;
-
-	mutex_lock(&data->update_lock);
-	data->temp_max[nr] = clamp_val(val / 1000, -128, 127);
-	i2c_smbus_write_byte_data(client, THMC50_REG_TEMP_MAX[nr],
-				  data->temp_max[nr]);
-	mutex_unlock(&data->update_lock);
-	return count;
-}
 
-static ssize_t temp_critical_show(struct device *dev,
-				  struct device_attribute *attr, char *buf)
-{
-	int nr = to_sensor_dev_attr(attr)->index;
-	struct thmc50_data *data = thmc50_update_device(dev);
-	return sprintf(buf, "%d\n", data->temp_critical[nr] * 1000);
+	switch (type) {
+	case hwmon_temp:
+		val = clamp_val(val / 1000, -128, 127);
+		switch (attr) {
+		case hwmon_temp_min:
+			data->temp_min[channel] = val;
+			return i2c_smbus_write_byte_data(client,
+							 THMC50_REG_TEMP_MIN[channel],
+							 data->temp_min[channel]);
+		case hwmon_temp_max:
+			data->temp_max[channel] = val;
+			return i2c_smbus_write_byte_data(client,
+							 THMC50_REG_TEMP_MAX[channel],
+							 data->temp_max[channel]);
+		default:
+			return -EOPNOTSUPP;
+		}
+	case hwmon_pwm:
+		if (attr != hwmon_pwm_input)
+			return -EOPNOTSUPP;
+		return thmc50_write_pwm(data, val);
+	default:
+		return -EOPNOTSUPP;
+	}
 }
 
-static ssize_t alarm_show(struct device *dev, struct device_attribute *attr,
-			  char *buf)
+static umode_t thmc50_is_visible(const void *_data,
+				 enum hwmon_sensor_types type,
+				 u32 attr, int channel)
 {
-	int index = to_sensor_dev_attr(attr)->index;
-	struct thmc50_data *data = thmc50_update_device(dev);
-
-	return sprintf(buf, "%u\n", (data->alarms >> index) & 1);
+	const struct thmc50_data *data = _data;
+
+	switch (type) {
+	case hwmon_temp:
+		/* for ADM1022 3rd temperature mode */
+		if (channel == 2 && !data->has_temp3)
+			return 0;
+		switch (attr) {
+		case hwmon_temp_input:
+		case hwmon_temp_crit:
+		case hwmon_temp_alarm:
+		case hwmon_temp_fault:
+			return 0444;
+		case hwmon_temp_min:
+		case hwmon_temp_max:
+			return 0644;
+		default:
+			return 0;
+		}
+	case hwmon_pwm:
+		switch (attr) {
+		case hwmon_pwm_input:
+			return 0644;
+		case hwmon_pwm_mode:
+			return 0444;
+		default:
+			return 0;
+		}
+	default:
+		return 0;
+	}
 }
 
-static SENSOR_DEVICE_ATTR_RO(temp1_input, temp, 0);
-static SENSOR_DEVICE_ATTR_RW(temp1_min, temp_min, 0);
-static SENSOR_DEVICE_ATTR_RW(temp1_max, temp_max, 0);
-static SENSOR_DEVICE_ATTR_RO(temp1_crit, temp_critical, 0);
-static SENSOR_DEVICE_ATTR_RO(temp2_input, temp, 1);
-static SENSOR_DEVICE_ATTR_RW(temp2_min, temp_min, 1);
-static SENSOR_DEVICE_ATTR_RW(temp2_max, temp_max, 1);
-static SENSOR_DEVICE_ATTR_RO(temp2_crit, temp_critical, 1);
-static SENSOR_DEVICE_ATTR_RO(temp3_input, temp, 2);
-static SENSOR_DEVICE_ATTR_RW(temp3_min, temp_min, 2);
-static SENSOR_DEVICE_ATTR_RW(temp3_max, temp_max, 2);
-static SENSOR_DEVICE_ATTR_RO(temp3_crit, temp_critical, 2);
-
-static SENSOR_DEVICE_ATTR_RO(temp1_alarm, alarm, 0);
-static SENSOR_DEVICE_ATTR_RO(temp2_alarm, alarm, 5);
-static SENSOR_DEVICE_ATTR_RO(temp3_alarm, alarm, 1);
-static SENSOR_DEVICE_ATTR_RO(temp2_fault, alarm, 7);
-static SENSOR_DEVICE_ATTR_RO(temp3_fault, alarm, 2);
-
-static SENSOR_DEVICE_ATTR_RW(pwm1, analog_out, 0);
-static SENSOR_DEVICE_ATTR_RO(pwm1_mode, pwm_mode, 0);
-
-static struct attribute *thmc50_attributes[] = {
-	&sensor_dev_attr_temp1_max.dev_attr.attr,
-	&sensor_dev_attr_temp1_min.dev_attr.attr,
-	&sensor_dev_attr_temp1_input.dev_attr.attr,
-	&sensor_dev_attr_temp1_crit.dev_attr.attr,
-	&sensor_dev_attr_temp1_alarm.dev_attr.attr,
-	&sensor_dev_attr_temp2_max.dev_attr.attr,
-	&sensor_dev_attr_temp2_min.dev_attr.attr,
-	&sensor_dev_attr_temp2_input.dev_attr.attr,
-	&sensor_dev_attr_temp2_crit.dev_attr.attr,
-	&sensor_dev_attr_temp2_alarm.dev_attr.attr,
-	&sensor_dev_attr_temp2_fault.dev_attr.attr,
-	&sensor_dev_attr_pwm1.dev_attr.attr,
-	&sensor_dev_attr_pwm1_mode.dev_attr.attr,
+static const struct hwmon_channel_info * const thmc50_info[] = {
+	HWMON_CHANNEL_INFO(temp,
+			   HWMON_T_INPUT | HWMON_T_MIN | HWMON_T_MAX |
+			   HWMON_T_CRIT | HWMON_T_ALARM,
+			   HWMON_T_INPUT | HWMON_T_MIN | HWMON_T_MAX |
+			   HWMON_T_CRIT | HWMON_T_ALARM | HWMON_T_FAULT,
+			   HWMON_T_INPUT | HWMON_T_MIN | HWMON_T_MAX |
+			   HWMON_T_CRIT | HWMON_T_ALARM | HWMON_T_FAULT),
+	HWMON_CHANNEL_INFO(pwm, HWMON_PWM_INPUT | HWMON_PWM_MODE),
 	NULL
 };
 
-static const struct attribute_group thmc50_group = {
-	.attrs = thmc50_attributes,
+static const struct hwmon_ops thmc50_hwmon_ops = {
+	.is_visible = thmc50_is_visible,
+	.read = thmc50_read,
+	.write = thmc50_write,
 };
 
-/* for ADM1022 3rd temperature mode */
-static struct attribute *temp3_attributes[] = {
-	&sensor_dev_attr_temp3_max.dev_attr.attr,
-	&sensor_dev_attr_temp3_min.dev_attr.attr,
-	&sensor_dev_attr_temp3_input.dev_attr.attr,
-	&sensor_dev_attr_temp3_crit.dev_attr.attr,
-	&sensor_dev_attr_temp3_alarm.dev_attr.attr,
-	&sensor_dev_attr_temp3_fault.dev_attr.attr,
-	NULL
-};
-
-static const struct attribute_group temp3_group = {
-	.attrs = temp3_attributes,
+static const struct hwmon_chip_info thmc50_chip_info = {
+	.ops = &thmc50_hwmon_ops,
+	.info = thmc50_info,
 };
 
 /* Return 0 if detection is successful, -ENODEV otherwise */
@@ -383,7 +349,6 @@ static int thmc50_probe(struct i2c_client *client)
 	struct device *dev = &client->dev;
 	struct thmc50_data *data;
 	struct device *hwmon_dev;
-	int idx = 0;
 
 	data = devm_kzalloc_obj(dev, struct thmc50_data);
 	if (!data)
@@ -391,19 +356,13 @@ static int thmc50_probe(struct i2c_client *client)
 
 	data->client = client;
 	data->type = (uintptr_t)i2c_get_match_data(client);
-	mutex_init(&data->update_lock);
 
 	thmc50_init_client(data);
 
-	/* sysfs hooks */
-	data->groups[idx++] = &thmc50_group;
-
-	/* Register additional ADM1022 sysfs hooks */
-	if (data->has_temp3)
-		data->groups[idx++] = &temp3_group;
-
-	hwmon_dev = devm_hwmon_device_register_with_groups(dev, client->name,
-							   data, data->groups);
+	hwmon_dev = devm_hwmon_device_register_with_info(dev, client->name,
+							 data,
+							 &thmc50_chip_info,
+							 NULL);
 	return PTR_ERR_OR_ZERO(hwmon_dev);
 }
 
-- 
2.53.0

