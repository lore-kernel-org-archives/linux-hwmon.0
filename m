Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894271;
	b=Q4maoMr8x1v60BhF/1Ot3JaovtifXVMpA8AJ+t1J6UDMsG39eZSOPtZReSUs5HaQCBOk
	 RP3tMYfCC0vVHpHDfeiKYAgs5TMLttVWb640byqhEi3Xv+d6lQVDw80cErRPHKfOQgPEQ
	 3bs6l29xArgqbo/VuONzf1i44CQ1EmWO+buapwLplOWz5KMthB93pCoT71/Im9lqlmkjL
	 3PlNlPqPWUs3T6jonK5app1XE8P5az5UTiusasj9TAIU1OoiInpD8e1Jh4QAeOqj3rEGB
	 hWSo37Ewg/R8Ks7n3MRXXNiZLygUg75WP5ynAaAJzXEZMWtw7nwZOnX73t8HCvMXlqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nXG2W7+XBFBD3mTXnZ1FkpuuuKqls1b9xvebfVAyJdQ=;
	b=1I+RCK9x9zUiG9XAdhe8OppTiCKRtUOfKenwamgaVc9o02KHiA8qPevLYsLZreTmyqD/
	 sZze8hzs1I74ne8PESspzdPTAzusnFtY08R3Nfe99Ojew9Qb2CLjEQnQ6qN0HU/TcUqR6
	 PfrufapVgr+0TYYSHGNFoZKjDi0Vc3ZR1Y6yceJ463WePW1euoAiVrn26wl7NEgMH4BpI
	 hQO7GPTP55ozOCpvJUtrXrnvFKut7c03QQJadSgy9ouOFyPsL+CZjflG3vEjJZ0TDCZfF
	 tVOvNaI+2IWl+tCW7+lYTxnpqevvflo4X18vMh5IAHfIv1SphwenQhTlbrSlzFE3Gkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cebk3cmY;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99171606A696
	for <linux-hwmon@vger.kernel.org>; Sat,  2 Jan 2027 12:51:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99171606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cebk3cmY
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso89222795e9.1
        for <linux-hwmon@vger.kernel.org>; Sat, 02 Jan 2027 04:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798894269; x=1799499069; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nXG2W7+XBFBD3mTXnZ1FkpuuuKqls1b9xvebfVAyJdQ=;
        b=cebk3cmYNk3sZa72zMvfawhRKvHSkQkAUttnTbJkJ26ZhDT1jqLJzKq8z1aFREjwih
         5efPpSaV9AAg2ilrOsUTRXyjwV/So4TRuk2I0erRQFwUu1KVAtwRIs5Tsf2l1ZLmHo82
         FxCQkz4qFPMYAp9ovb+dmVSjp0/SP8a3/b34M6loWClt5YRggGiJjEN33PuMim+LNKrk
         NQBLhPkyePD3Nq580HCuTxx5n2tssV7keUZDOAFsfuXuF3IuHO3M6+2zrEZsMrcuGvt7
         LOmrjeb+2CkovPNS1Vw7yjZ0VdylZiFqR+r2Zlu2pRmVpgnQ/GJmvxrgBuzq34XddzIA
         Rk/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798894269; x=1799499069;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nXG2W7+XBFBD3mTXnZ1FkpuuuKqls1b9xvebfVAyJdQ=;
        b=Kx66lK1qoHAWuRIzqPC8Du1HtTSJsVdlIzsZpnKLlfHHq6Ymu3WG0ud/RuVvj4Dcwe
         W6nzyyvfHKSCXzzC69AQ2G5YODlds31g41htZ336zqjyyjDGdYfUPfqbyIUTWzL5/lsS
         QBDCigBkGhncP6gUGW5AvK16jdx5k/vJa0qRJ/XPjeWFEtc2hORJeGJ5V0OiolDtwujL
         GC6wXcIUX43GX6YRXMt51rs/Ih3uLAZ4GxPyjTbgnw3pf3ObQAvr3nOWmMvHrxvTOnWq
         dN3V4DE4M2yzWYdwKwNF2QTeu4ZdLbx5M1VUr6hrSxIPWHmD7HMsEOZmv22T4fQS2Eol
         AR/A==
X-Forwarded-Encrypted: i=1; AL+hErH7cnoyh2+T6FVzDgP6aiUnIu5IQYGKt2bbgnIy88JYHzpoNXOdiAxfCbdRfV8jymDxrjskaC0LpgNtuw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGww3G9EtOFy2L1EAousMztlzDxdlG8plACeMiaPWjUJN1CsenS
	TARB2Ck6D8puojEJHknAFerHHmJDRz1m6EJya/qwd6nt4M8k4QAXChWf
X-Gm-Gg: AZFdTZerN99Txy0uldVDwenj7qKydwkMtLIwoxmribGByWAFvlphbiKh/iePSwG1YLS
	3zAeIqeUUORwHSX2MNJldsCDBuvxOwhCiYMIW+mrI0TY2HlLrtIld+1bqFS/Da+iaBRfqNFIqpz
	skw46D23RGtkBuk6NTWRN0q84mbVgsIfL7PIfp1PUoLj79NMJwWvjwAS/y2jP1kzCl81Czvtvb2
	1DU3gRpe5eiwt0IL/vdTWwSQbtAM5ENuSdQIeZnq0M78jmlW2rTvZfHfpsKQ0XhKBPtsWnWJ+Fg
	eqmNkxryrpj3AtGnvkDyn93da1p3g+1/07e8PZqpLl02hBvWoSz6UbCU0Ly6WyBjpSyAnJXLHr/
	xZrYXbV17GdUt7GL6wSMUtKS8Mhmk7KfHIUXpn2usjAGA5AnamgxvDXR+fiPMZ62y9WCLGy6gW3
	QFm/kmbvNV0b+HlERZw+uJj0KgYE0F0xE9hvwGZM8T0xOaZz2HDJ9SZ4wb4oVRApk7+XLxx4W/9
	HLK0zQ7qwf+TSRumqQqno1rQQSCmnDY2rwn18TIXpGQc16YkODOjhN50AN5D1GY6bDzruKWJBzC
	Dwf+bYXizEYH2jv8Jjbl1ioHJHIU1gBK12fzsD1BWCdl/iPAXf78dQDlIZHOjbdTRmfUtktya5R
	6WGSJqH4xU0ILkLn021u7EQI/pUIZj3c=
X-Received: by 2002:a05:600d:2:b0:4bd:d38b:41f5 with SMTP id 5b1f17b1804b1-4bdd38b44c4mr381591195e9.35.1798894268804;
        Sat, 02 Jan 2027 04:51:08 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm1096087385e9.4.2027.01.02.04.51.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:51:08 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Darren Horrocks <killallthehumans@gmail.com>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH v2 5/9] hwmon: (thmc50) Convert to hwmon_device_register_with_info()
Date: Sat,  2 Jan 2027 12:51:00 +0000
Message-ID: <20270102125104.2102959-6-killallthehumans@gmail.com>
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
error instead of being ignored, and no longer changes the cached value.

Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---

Notes:
    Changes in v2:
    - Return pwm1_mode without updating the cache, like before the
      conversion. Reading the status register clears the alarms (Sashiko).
    - Update the cached limits and pwm1 only after the write succeeded
      (Sashiko).
    
    Not tested on real hardware, I don't have a THMC50 or ADM1022.
    
    Tested in QEMU with i2c-stub:
    
    - module-test.sh thmc50 passes before and after this patch. I ported its
      existing script to the common.sh helpers and extended it:
      https://github.com/groeck/module-tests/pull/4
      It also checks that reading pwm1_mode does not read the chip.
    
    - I also dumped every attribute before and after the patch and wrote a
      set of values to each writable one. The only differences are pwm1
      writes above LONG_MAX, which now return -ERANGE as described above.
    
    - I made the I2C writes fail in a test build. The write returns the
      error and the value read back does not change.

 drivers/hwmon/thmc50.c | 391 +++++++++++++++++++----------------------
 1 file changed, 181 insertions(+), 210 deletions(-)

diff --git a/drivers/hwmon/thmc50.c b/drivers/hwmon/thmc50.c
index 7abedc30ed..bce5045553 100644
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
@@ -73,235 +68,218 @@ struct thmc50_data {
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
-		}
-		data->analog_out =
-		    i2c_smbus_read_byte_data(client, THMC50_REG_ANALOG_OUT);
-		data->alarms =
-		    i2c_smbus_read_byte_data(client, THMC50_REG_INTR);
-		data->last_updated = ktime_get();
-		data->valid = true;
+	/*
+	 * There is only one PWM mode = DC. Return it without updating the
+	 * cache, because reading the status register clears the alarms.
+	 */
+	if (type == hwmon_pwm && attr == hwmon_pwm_mode) {
+		*val = 0;
+		return 0;
 	}
 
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
+		default:
+			return -EOPNOTSUPP;
+		}
+	default:
+		return -EOPNOTSUPP;
+	}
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
+	val = min(val, 255);
+	ret = i2c_smbus_write_byte_data(client, THMC50_REG_ANALOG_OUT, val);
+	if (ret < 0)
+		return ret;
+	data->analog_out = val;
 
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
-	data->temp_max[nr] = clamp_val(val / 1000, -128, 127);
-	i2c_smbus_write_byte_data(client, THMC50_REG_TEMP_MAX[nr],
-				  data->temp_max[nr]);
-	mutex_unlock(&data->update_lock);
-	return count;
-}
-
-static ssize_t temp_critical_show(struct device *dev,
-				  struct device_attribute *attr, char *buf)
-{
-	int nr = to_sensor_dev_attr(attr)->index;
-	struct thmc50_data *data = thmc50_update_device(dev);
-	return sprintf(buf, "%d\n", data->temp_critical[nr] * 1000);
+	int ret;
+
+	switch (type) {
+	case hwmon_temp:
+		val = clamp_val(val / 1000, -128, 127);
+		switch (attr) {
+		case hwmon_temp_min:
+			ret = i2c_smbus_write_byte_data(client,
+							THMC50_REG_TEMP_MIN[channel],
+							val);
+			if (ret < 0)
+				return ret;
+			data->temp_min[channel] = val;
+			return 0;
+		case hwmon_temp_max:
+			ret = i2c_smbus_write_byte_data(client,
+							THMC50_REG_TEMP_MAX[channel],
+							val);
+			if (ret < 0)
+				return ret;
+			data->temp_max[channel] = val;
+			return 0;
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
-};
-
-/* for ADM1022 3rd temperature mode */
-static struct attribute *temp3_attributes[] = {
-	&sensor_dev_attr_temp3_max.dev_attr.attr,
-	&sensor_dev_attr_temp3_min.dev_attr.attr,
-	&sensor_dev_attr_temp3_input.dev_attr.attr,
-	&sensor_dev_attr_temp3_crit.dev_attr.attr,
-	&sensor_dev_attr_temp3_alarm.dev_attr.attr,
-	&sensor_dev_attr_temp3_fault.dev_attr.attr,
-	NULL
+static const struct hwmon_ops thmc50_hwmon_ops = {
+	.is_visible = thmc50_is_visible,
+	.read = thmc50_read,
+	.write = thmc50_write,
 };
 
-static const struct attribute_group temp3_group = {
-	.attrs = temp3_attributes,
+static const struct hwmon_chip_info thmc50_chip_info = {
+	.ops = &thmc50_hwmon_ops,
+	.info = thmc50_info,
 };
 
 /* Return 0 if detection is successful, -ENODEV otherwise */
@@ -383,7 +361,6 @@ static int thmc50_probe(struct i2c_client *client)
 	struct device *dev = &client->dev;
 	struct thmc50_data *data;
 	struct device *hwmon_dev;
-	int idx = 0;
 
 	data = devm_kzalloc_obj(dev, struct thmc50_data);
 	if (!data)
@@ -391,19 +368,13 @@ static int thmc50_probe(struct i2c_client *client)
 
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

