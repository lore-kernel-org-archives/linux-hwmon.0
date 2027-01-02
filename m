Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894272;
	b=pvKOONih1P+g1IVGwl4N6NSg16IaYnAZz6z1B19kN/pkiLrNMeDiy+F1GRt04gtpK7IF
	 3AedLHZDCa+wtsoOOdzlac2UxmyFnOSGad3KD+aXW/lRMqQ/vxTVNiKRiX49F9dxNO2Af
	 jlQZ4forB4qfn4IzMdoXVKm53EZJHWGwug+cUSdc8nACMAnE4wLkxP/Z/MpW7VkDXTlux
	 9NVjJ7BawFvxbqnNziOrzg1mLgT3/j/iEJlCAiuw36U1/BcPgGHFKpQBFuBO7TC7aP7GV
	 rWs4sIv+gmLAGLd5OG8i9Re37XF9cF/N2pmlY30pjNtNjV2MdXjJJis2vm66cjze3Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+I/12TWHe5gsMdDL9TD0cBiq1xqs4MwvPzDWvEfzwJQ=;
	b=5CDTEJhvg/ARLXqAvo31zGquAZDfVbiym/3pirbc6V+d9OnTtLjFxL6/zCw5irIhH3m6
	 xOuez5DZbtD3FOsizoY/7pITN3ZPNcvlJOEebZX7GWKHhebOMkeKW32QcE9ZsS/vU1L1t
	 6bEWbiNp2FUwNDY2+7EPNAtAyKDfBEgJlnEZSYOkckUS52voktE2EQEbQeVGxxEj7/CuA
	 z5NUVD1adcdCZ5OUFmg9zYI3XdKKAuNItxZuUgjiv4nhXAUySPy5Fp7Oy5XU7y3cspXtb
	 vrVmpRR4Nt6omlVn6/jk8vEtBJtmYu+85jJG1nRtzD+CISAO7foYliqvGUfOm4TZkSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zEMvjwTE;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3498B606A692
	for <linux-hwmon@vger.kernel.org>; Sat,  2 Jan 2027 12:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3498B606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zEMvjwTE
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bf4c2d96e1so15012745e9.3
        for <linux-hwmon@vger.kernel.org>; Sat, 02 Jan 2027 04:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798894271; x=1799499071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+I/12TWHe5gsMdDL9TD0cBiq1xqs4MwvPzDWvEfzwJQ=;
        b=zEMvjwTE13oaaHJxG2aEGfIhXBCNl8VPnsTqjvVKrbqFTQ3dKCx4t/6cszSlER06uL
         ljuSAD3yxfoZGL40bvZaJ/sdNpyoE6jJRSdsEw/AHalDhDX0G9+b0NDpUMNnE4a5hrE0
         dQp6LC2XojQBxzS8NQ1y0W4/YiWppKVqFqTAcwepR6dYxJPJBQKK1BvjvNKMxqK9T3aT
         7ZBgqxRdwn/DBmr+x1FC64alHCEIAtWDCSNu5CTtrHkQhhtAldCmFZn+vBGWQTTHUFnx
         fWCX1LRuXEb/P7b3lpr3ec29FDHm0dfGb7wP/+VU9sYAWVkoJG5G+RqjbTWTmRXc+wxT
         H1kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798894271; x=1799499071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+I/12TWHe5gsMdDL9TD0cBiq1xqs4MwvPzDWvEfzwJQ=;
        b=K+QCvtmj/v9c8njRv6SSvqAldeIc3lVUn9FtzOd6XT1d8i37EpzTj8Jhn6wtPfmyPF
         YdCH82LDRhXpO9Pu28+PLyK0XaPTQi7uRfNNInwZQkeu8tX7g4xmDIo9SSJD19VjuMDw
         1e3oINlfZiGWIj76UfM3MLxrZpVb+jJB6HlWXIF+0EtSEMWUdeC9kRwY272JueTJ/Koq
         fQF3ncJvSEIgfIJ6bP0kVBSfW85dFwOmT1ZYYh45pbhAtLsnh2rzcch+bVuTwptVpc0Q
         72DQd3qg26gMapVq1p9NDw41EuLBMwUHECZcVpF7v+YqmIs1pw1ZDyyeFHV5lTpHd721
         ybnw==
X-Forwarded-Encrypted: i=1; AL+hErFZRxAh9n7TPyLyND2GXPPiZ/3sHsf//aUcZIFo7Hg8ZAEi1hTr8gQS2TMwqmK70Sz84xM+B3ty7pumOw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFPVon6E/QlszkTIFu4/0+UEtxINJ+2IlLkWFYM26URSf+ZFmyI
	tX69F5eFu6pK828WYX7gSjgOH10WfsaX89ceSF/f33GfLiBxYmugXb0s
X-Gm-Gg: AZFdTZfLwC/hUgz2owAUGsY5r2i2+56mcPaxNrFZ8H5NORGrdbc+EG4aUMGm/PijR7f
	ehSjnrMSJoqRhwtGrDPak7G9h5oysVRs21sSGoyg2wfLjqMPzqTLp1KDwx49i1FGvUVtNbY4qe0
	9OSlGJXrkYKSfkBChQbNG5c/CnbMqhI5zAdPxhDOZnThVifzYFCL1ToPeuSytTiO+2Cy74MocFx
	Zcvl9lPTBA9C0FEeYLl4p2DjQkfIRthCEziAxktr2TYAakyJO1pctiuPOIh7Tpu2c1xTlV2Oh+2
	Ux7Xj1wjsA0OKod0byVvs1KMNRM1HD+o7QaxOfTVHhRNSz3z8tit4iw0W25/w+IZskTotes57BX
	nJoiAMG5yeT2MZqKWl+v75qJXVgCLyHepHnv3C0pWuEHSez+0n7lOhf1eEMPuRx6EIKT8xurVN0
	vEpWA6Ve/F/FRYumyUwEs5MQvkgrDkTVx/MMhUEK9GHbDQzSB4fps7vXDHayli4TIl6icLJlhzW
	g+hxVOQnVnXEvRb6Rj8fOhkMYytQu4pU96RBBV1JtwsaJ5IyshZqN4b5pDoiMVCGRj/xNT14HkG
	HEBFwH4AXCh1X9iVNEIxnW8O4Z6g9x/A8e36+v4A1sxgpg69BdwjHMlgGXY5X6azBsyhRPIsbDW
	cHqGnOrpmxAf8pgUeHJe3rjOMfgwPhrE=
X-Received: by 2002:a05:600c:6387:b0:4bd:ca55:718c with SMTP id 5b1f17b1804b1-4bdcf8b637bmr504899005e9.25.1798894270646;
        Sat, 02 Jan 2027 04:51:10 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm1096087385e9.4.2027.01.02.04.51.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:51:10 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Darren Horrocks <killallthehumans@gmail.com>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH v2 8/9] hwmon: (tc654) Convert to hwmon_device_register_with_info()
Date: Sat,  2 Jan 2027 12:51:03 +0000
Message-ID: <20270102125104.2102959-9-killallthehumans@gmail.com>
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

Register the fan and pwm attributes through the
hwmon_device_register_with_info() API instead of the driver's own sysfs
attributes.

The hwmon core serializes the read and write callbacks, which covers
what the driver's own mutex protected. The cooling device callbacks do
not go through the hwmon core, so take its lock there with
guard(hwmon_lock) and drop the mutex. This also covers the time between
the cache update and the pwm write in tc654_set_cur_state(), where the
mutex was released.

The attribute names, permissions and values do not change. The hwmon
core parses values with kstrtol(), where the driver used kstrtoul() and
returned -EINVAL for every error: negative values are still rejected
with -EINVAL, but values above LONG_MAX now return -ERANGE. For the fan
minimums, values up to ULONG_MAX were clamped before.

Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---

Notes:
    No changes in v2.
    
    Not tested on real hardware, I don't have a TC654 or TC655.
    
    Tested in QEMU with i2c-stub:
    
    - module-test.sh tc654 passes before and after this patch. I wrote a
      script for it:
      https://github.com/groeck/module-tests/pull/4
    
    - I also dumped every attribute before and after the patch and wrote a
      set of values to each writable one. The only differences are writes
      above LONG_MAX, which now return -ERANGE as described above. Setting
      the cooling device state gives identical results too.

 drivers/hwmon/tc654.c | 396 +++++++++++++++++++-----------------------
 1 file changed, 181 insertions(+), 215 deletions(-)

diff --git a/drivers/hwmon/tc654.c b/drivers/hwmon/tc654.c
index dea26ebe3c..5c3ae25731 100644
--- a/drivers/hwmon/tc654.c
+++ b/drivers/hwmon/tc654.c
@@ -8,12 +8,10 @@
 #include <linux/bitops.h>
 #include <linux/err.h>
 #include <linux/hwmon.h>
-#include <linux/hwmon-sysfs.h>
 #include <linux/i2c.h>
 #include <linux/init.h>
 #include <linux/jiffies.h>
 #include <linux/module.h>
-#include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/thermal.h>
 #include <linux/util_macros.h>
@@ -59,9 +57,6 @@ enum tc654_regs {
 struct tc654_data {
 	struct i2c_client *client;
 
-	/* update mutex */
-	struct mutex update_lock;
-
 	/* tc654 register cache */
 	bool valid;
 	u64 last_updated;	/* in jiffies */
@@ -131,170 +126,140 @@ struct tc654_data {
 };
 
 /* helper to grab and cache data, at most one time per second */
-static struct tc654_data *tc654_update_client(struct device *dev)
+static int tc654_update_client(struct tc654_data *data)
 {
-	struct tc654_data *data = dev_get_drvdata(dev);
 	struct i2c_client *client = data->client;
-	int ret = 0;
+	int ret;
 
-	mutex_lock(&data->update_lock);
 	if (time_before64(get_jiffies_64(),
 			  data->last_updated + TC654_UPDATE_INTERVAL) &&
 	    likely(data->valid))
-		goto out;
+		return 0;
 
 	ret = i2c_smbus_read_byte_data(client, TC654_REG_RPM(0));
 	if (ret < 0)
-		goto out;
+		return ret;
 	data->rpm_output[0] = ret;
 
 	ret = i2c_smbus_read_byte_data(client, TC654_REG_RPM(1));
 	if (ret < 0)
-		goto out;
+		return ret;
 	data->rpm_output[1] = ret;
 
 	ret = i2c_smbus_read_byte_data(client, TC654_REG_FAN_FAULT(0));
 	if (ret < 0)
-		goto out;
+		return ret;
 	data->fan_fault[0] = ret;
 
 	ret = i2c_smbus_read_byte_data(client, TC654_REG_FAN_FAULT(1));
 	if (ret < 0)
-		goto out;
+		return ret;
 	data->fan_fault[1] = ret;
 
 	ret = i2c_smbus_read_byte_data(client, TC654_REG_CONFIG);
 	if (ret < 0)
-		goto out;
+		return ret;
 	data->config = ret;
 
 	ret = i2c_smbus_read_byte_data(client, TC654_REG_STATUS);
 	if (ret < 0)
-		goto out;
+		return ret;
 	data->status = ret;
 
 	ret = i2c_smbus_read_byte_data(client, TC654_REG_DUTY_CYCLE);
 	if (ret < 0)
-		goto out;
+		return ret;
 	data->duty_cycle = ret & 0x0f;
 
 	data->last_updated = get_jiffies_64();
 	data->valid = true;
-out:
-	mutex_unlock(&data->update_lock);
 
-	if (ret < 0)		/* upon error, encode it in return value */
-		data = ERR_PTR(ret);
-
-	return data;
+	return 0;
 }
 
-/*
- * sysfs attributes
- */
-
-static ssize_t fan_show(struct device *dev, struct device_attribute *da,
-			char *buf)
-{
-	int nr = to_sensor_dev_attr(da)->index;
-	struct tc654_data *data = tc654_update_client(dev);
-	int val;
-
-	if (IS_ERR(data))
-		return PTR_ERR(data);
+static const u8 TC654_FAN_PULSE_SHIFT[] = { 1, 3 };
 
-	if (data->config & TC654_REG_CONFIG_RES)
-		val = data->rpm_output[nr] * TC654_HIGH_RPM_RESOLUTION;
-	else
-		val = data->rpm_output[nr] * TC654_LOW_RPM_RESOLUTION;
+static const int tc654_pwm_map[16] = { 77,  88, 102, 112, 124, 136, 148, 160,
+				      172, 184, 196, 207, 219, 231, 243, 255};
 
-	return sprintf(buf, "%d\n", val);
+static int tc654_read_fan(struct tc654_data *data, u32 attr, int nr, long *val)
+{
+	switch (attr) {
+	case hwmon_fan_input:
+		if (data->config & TC654_REG_CONFIG_RES)
+			*val = data->rpm_output[nr] * TC654_HIGH_RPM_RESOLUTION;
+		else
+			*val = data->rpm_output[nr] * TC654_LOW_RPM_RESOLUTION;
+		return 0;
+	case hwmon_fan_min:
+		*val = TC654_FAN_FAULT_FROM_REG(data->fan_fault[nr]);
+		return 0;
+	case hwmon_fan_alarm:
+		if (nr == 0)
+			*val = !!(data->status & TC654_REG_STATUS_F1F);
+		else
+			*val = !!(data->status & TC654_REG_STATUS_F2F);
+		return 0;
+	case hwmon_fan_pulses:
+		*val = BIT((data->config >> TC654_FAN_PULSE_SHIFT[nr]) & 0x03);
+		return 0;
+	default:
+		return -EOPNOTSUPP;
+	}
 }
 
-static ssize_t fan_min_show(struct device *dev, struct device_attribute *da,
-			    char *buf)
+static int tc654_read_pwm(struct tc654_data *data, u32 attr, long *val)
 {
-	int nr = to_sensor_dev_attr(da)->index;
-	struct tc654_data *data = tc654_update_client(dev);
-
-	if (IS_ERR(data))
-		return PTR_ERR(data);
-
-	return sprintf(buf, "%d\n",
-		       TC654_FAN_FAULT_FROM_REG(data->fan_fault[nr]));
+	switch (attr) {
+	case hwmon_pwm_input:
+		if (data->config & TC654_REG_CONFIG_SDM)
+			*val = 0;
+		else
+			*val = tc654_pwm_map[data->duty_cycle];
+		return 0;
+	case hwmon_pwm_mode:
+		*val = !!(data->config & TC654_REG_CONFIG_DUTYC);
+		return 0;
+	default:
+		return -EOPNOTSUPP;
+	}
 }
 
-static ssize_t fan_min_store(struct device *dev, struct device_attribute *da,
-			     const char *buf, size_t count)
+static int tc654_read(struct device *dev, enum hwmon_sensor_types type,
+		      u32 attr, int channel, long *val)
 {
-	int nr = to_sensor_dev_attr(da)->index;
 	struct tc654_data *data = dev_get_drvdata(dev);
-	struct i2c_client *client = data->client;
-	unsigned long val;
 	int ret;
 
-	if (kstrtoul(buf, 10, &val))
-		return -EINVAL;
-
-	val = clamp_val(val, 0, 12750);
-
-	mutex_lock(&data->update_lock);
-
-	data->fan_fault[nr] = TC654_FAN_FAULT_TO_REG(val);
-	ret = i2c_smbus_write_byte_data(client, TC654_REG_FAN_FAULT(nr),
-					data->fan_fault[nr]);
-
-	mutex_unlock(&data->update_lock);
-	return ret < 0 ? ret : count;
-}
-
-static ssize_t fan_alarm_show(struct device *dev, struct device_attribute *da,
-			      char *buf)
-{
-	int nr = to_sensor_dev_attr(da)->index;
-	struct tc654_data *data = tc654_update_client(dev);
-	int val;
-
-	if (IS_ERR(data))
-		return PTR_ERR(data);
-
-	if (nr == 0)
-		val = !!(data->status & TC654_REG_STATUS_F1F);
-	else
-		val = !!(data->status & TC654_REG_STATUS_F2F);
+	ret = tc654_update_client(data);
+	if (ret < 0)
+		return ret;
 
-	return sprintf(buf, "%d\n", val);
+	switch (type) {
+	case hwmon_fan:
+		return tc654_read_fan(data, attr, channel, val);
+	case hwmon_pwm:
+		return tc654_read_pwm(data, attr, val);
+	default:
+		return -EOPNOTSUPP;
+	}
 }
 
-static const u8 TC654_FAN_PULSE_SHIFT[] = { 1, 3 };
-
-static ssize_t fan_pulses_show(struct device *dev,
-			       struct device_attribute *da, char *buf)
+static int tc654_write_fan_min(struct tc654_data *data, int nr, long val)
 {
-	int nr = to_sensor_dev_attr(da)->index;
-	struct tc654_data *data = tc654_update_client(dev);
-	u8 val;
+	if (val < 0)
+		return -EINVAL;
 
-	if (IS_ERR(data))
-		return PTR_ERR(data);
+	val = clamp_val(val, 0, 12750);
 
-	val = BIT((data->config >> TC654_FAN_PULSE_SHIFT[nr]) & 0x03);
-	return sprintf(buf, "%d\n", val);
+	data->fan_fault[nr] = TC654_FAN_FAULT_TO_REG(val);
+	return i2c_smbus_write_byte_data(data->client, TC654_REG_FAN_FAULT(nr),
+					 data->fan_fault[nr]);
 }
 
-static ssize_t fan_pulses_store(struct device *dev,
-				struct device_attribute *da, const char *buf,
-				size_t count)
+static int tc654_write_fan_pulses(struct tc654_data *data, int nr, long val)
 {
-	int nr = to_sensor_dev_attr(da)->index;
-	struct tc654_data *data = dev_get_drvdata(dev);
-	struct i2c_client *client = data->client;
 	u8 config;
-	unsigned long val;
-	int ret;
-
-	if (kstrtoul(buf, 10, &val))
-		return -EINVAL;
 
 	switch (val) {
 	case 1:
@@ -313,72 +278,24 @@ static ssize_t fan_pulses_store(struct device *dev,
 		return -EINVAL;
 	}
 
-	mutex_lock(&data->update_lock);
-
 	data->config &= ~(0x03 << TC654_FAN_PULSE_SHIFT[nr]);
 	data->config |= (config << TC654_FAN_PULSE_SHIFT[nr]);
-	ret = i2c_smbus_write_byte_data(client, TC654_REG_CONFIG, data->config);
-
-	mutex_unlock(&data->update_lock);
-	return ret < 0 ? ret : count;
-}
-
-static ssize_t pwm_mode_show(struct device *dev, struct device_attribute *da,
-			     char *buf)
-{
-	struct tc654_data *data = tc654_update_client(dev);
-
-	if (IS_ERR(data))
-		return PTR_ERR(data);
-
-	return sprintf(buf, "%d\n", !!(data->config & TC654_REG_CONFIG_DUTYC));
+	return i2c_smbus_write_byte_data(data->client, TC654_REG_CONFIG,
+					 data->config);
 }
 
-static ssize_t pwm_mode_store(struct device *dev, struct device_attribute *da,
-			      const char *buf, size_t count)
+static int tc654_write_pwm_mode(struct tc654_data *data, long val)
 {
-	struct tc654_data *data = dev_get_drvdata(dev);
-	struct i2c_client *client = data->client;
-	unsigned long val;
-	int ret;
-
-	if (kstrtoul(buf, 10, &val))
-		return -EINVAL;
-
 	if (val != 0 && val != 1)
 		return -EINVAL;
 
-	mutex_lock(&data->update_lock);
-
 	if (val)
 		data->config |= TC654_REG_CONFIG_DUTYC;
 	else
 		data->config &= ~TC654_REG_CONFIG_DUTYC;
 
-	ret = i2c_smbus_write_byte_data(client, TC654_REG_CONFIG, data->config);
-
-	mutex_unlock(&data->update_lock);
-	return ret < 0 ? ret : count;
-}
-
-static const int tc654_pwm_map[16] = { 77,  88, 102, 112, 124, 136, 148, 160,
-				      172, 184, 196, 207, 219, 231, 243, 255};
-
-static ssize_t pwm_show(struct device *dev, struct device_attribute *da,
-			char *buf)
-{
-	struct tc654_data *data = tc654_update_client(dev);
-	int pwm;
-
-	if (IS_ERR(data))
-		return PTR_ERR(data);
-
-	if (data->config & TC654_REG_CONFIG_SDM)
-		pwm = 0;
-	else
-		pwm = tc654_pwm_map[data->duty_cycle];
-
-	return sprintf(buf, "%d\n", pwm);
+	return i2c_smbus_write_byte_data(data->client, TC654_REG_CONFIG,
+					 data->config);
 }
 
 static int _set_pwm(struct tc654_data *data, unsigned long val)
@@ -386,8 +303,6 @@ static int _set_pwm(struct tc654_data *data, unsigned long val)
 	struct i2c_client *client = data->client;
 	int ret;
 
-	mutex_lock(&data->update_lock);
-
 	if (val == 0) {
 		data->config |= TC654_REG_CONFIG_SDM;
 		data->duty_cycle = 0;
@@ -398,61 +313,99 @@ static int _set_pwm(struct tc654_data *data, unsigned long val)
 
 	ret = i2c_smbus_write_byte_data(client, TC654_REG_CONFIG, data->config);
 	if (ret < 0)
-		goto out;
-
-	ret = i2c_smbus_write_byte_data(client, TC654_REG_DUTY_CYCLE,
-					data->duty_cycle);
+		return ret;
 
-out:
-	mutex_unlock(&data->update_lock);
-	return ret;
+	return i2c_smbus_write_byte_data(client, TC654_REG_DUTY_CYCLE,
+					 data->duty_cycle);
 }
 
-static ssize_t pwm_store(struct device *dev, struct device_attribute *da,
-			 const char *buf, size_t count)
+static int tc654_write_pwm(struct tc654_data *data, long val)
 {
-	struct tc654_data *data = dev_get_drvdata(dev);
-	unsigned long val;
-	int ret;
-
-	if (kstrtoul(buf, 10, &val))
-		return -EINVAL;
-	if (val > 255)
+	if (val < 0 || val > 255)
 		return -EINVAL;
 	if (val > 0)
 		val = find_closest(val, tc654_pwm_map, ARRAY_SIZE(tc654_pwm_map)) + 1;
 
-	ret = _set_pwm(data, val);
-	return ret < 0 ? ret : count;
+	return _set_pwm(data, val);
+}
+
+static int tc654_write(struct device *dev, enum hwmon_sensor_types type,
+		       u32 attr, int channel, long val)
+{
+	struct tc654_data *data = dev_get_drvdata(dev);
+
+	switch (type) {
+	case hwmon_fan:
+		switch (attr) {
+		case hwmon_fan_min:
+			return tc654_write_fan_min(data, channel, val);
+		case hwmon_fan_pulses:
+			return tc654_write_fan_pulses(data, channel, val);
+		default:
+			return -EOPNOTSUPP;
+		}
+	case hwmon_pwm:
+		switch (attr) {
+		case hwmon_pwm_input:
+			return tc654_write_pwm(data, val);
+		case hwmon_pwm_mode:
+			return tc654_write_pwm_mode(data, val);
+		default:
+			return -EOPNOTSUPP;
+		}
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static umode_t tc654_is_visible(const void *data, enum hwmon_sensor_types type,
+				u32 attr, int channel)
+{
+	switch (type) {
+	case hwmon_fan:
+		switch (attr) {
+		case hwmon_fan_input:
+		case hwmon_fan_alarm:
+			return 0444;
+		case hwmon_fan_min:
+		case hwmon_fan_pulses:
+			return 0644;
+		default:
+			return 0;
+		}
+	case hwmon_pwm:
+		switch (attr) {
+		case hwmon_pwm_input:
+		case hwmon_pwm_mode:
+			return 0644;
+		default:
+			return 0;
+		}
+	default:
+		return 0;
+	}
 }
 
-static SENSOR_DEVICE_ATTR_RO(fan1_input, fan, 0);
-static SENSOR_DEVICE_ATTR_RO(fan2_input, fan, 1);
-static SENSOR_DEVICE_ATTR_RW(fan1_min, fan_min, 0);
-static SENSOR_DEVICE_ATTR_RW(fan2_min, fan_min, 1);
-static SENSOR_DEVICE_ATTR_RO(fan1_alarm, fan_alarm, 0);
-static SENSOR_DEVICE_ATTR_RO(fan2_alarm, fan_alarm, 1);
-static SENSOR_DEVICE_ATTR_RW(fan1_pulses, fan_pulses, 0);
-static SENSOR_DEVICE_ATTR_RW(fan2_pulses, fan_pulses, 1);
-static SENSOR_DEVICE_ATTR_RW(pwm1_mode, pwm_mode, 0);
-static SENSOR_DEVICE_ATTR_RW(pwm1, pwm, 0);
-
-/* Driver data */
-static struct attribute *tc654_attrs[] = {
-	&sensor_dev_attr_fan1_input.dev_attr.attr,
-	&sensor_dev_attr_fan2_input.dev_attr.attr,
-	&sensor_dev_attr_fan1_min.dev_attr.attr,
-	&sensor_dev_attr_fan2_min.dev_attr.attr,
-	&sensor_dev_attr_fan1_alarm.dev_attr.attr,
-	&sensor_dev_attr_fan2_alarm.dev_attr.attr,
-	&sensor_dev_attr_fan1_pulses.dev_attr.attr,
-	&sensor_dev_attr_fan2_pulses.dev_attr.attr,
-	&sensor_dev_attr_pwm1_mode.dev_attr.attr,
-	&sensor_dev_attr_pwm1.dev_attr.attr,
+static const struct hwmon_channel_info * const tc654_info[] = {
+	HWMON_CHANNEL_INFO(fan,
+			   HWMON_F_INPUT | HWMON_F_MIN | HWMON_F_ALARM |
+			   HWMON_F_PULSES,
+			   HWMON_F_INPUT | HWMON_F_MIN | HWMON_F_ALARM |
+			   HWMON_F_PULSES),
+	HWMON_CHANNEL_INFO(pwm, HWMON_PWM_INPUT | HWMON_PWM_MODE),
 	NULL
 };
 
-ATTRIBUTE_GROUPS(tc654);
+static const struct hwmon_ops tc654_hwmon_ops = {
+	.is_visible = tc654_is_visible,
+	.read = tc654_read,
+	.write = tc654_write,
+};
+
+static const struct hwmon_chip_info tc654_chip_info = {
+	.ops = &tc654_hwmon_ops,
+	.info = tc654_info,
+};
 
 /*
  * thermal cooling device functions
@@ -466,6 +419,9 @@ ATTRIBUTE_GROUPS(tc654);
  * [...]
  * State 15 = ~95% PWM | duty_cycle = 14
  * State 16 = 100% PWM | duty_cycle = 15
+ *
+ * The thermal core calls these functions, so they have to take the hwmon
+ * core's lock themselves. cdev->devdata is the hwmon device.
  */
 #define TC654_MAX_COOLING_STATE	16
 
@@ -477,10 +433,15 @@ static int tc654_get_max_state(struct thermal_cooling_device *cdev, unsigned lon
 
 static int tc654_get_cur_state(struct thermal_cooling_device *cdev, unsigned long *state)
 {
-	struct tc654_data *data = tc654_update_client(cdev->devdata);
+	struct device *hwmon_dev = cdev->devdata;
+	struct tc654_data *data = dev_get_drvdata(hwmon_dev);
+	int ret;
 
-	if (IS_ERR(data))
-		return PTR_ERR(data);
+	guard(hwmon_lock)(hwmon_dev);
+
+	ret = tc654_update_client(data);
+	if (ret < 0)
+		return ret;
 
 	if (data->config & TC654_REG_CONFIG_SDM)
 		*state = 0;	/* FAN is off */
@@ -492,10 +453,15 @@ static int tc654_get_cur_state(struct thermal_cooling_device *cdev, unsigned lon
 
 static int tc654_set_cur_state(struct thermal_cooling_device *cdev, unsigned long state)
 {
-	struct tc654_data *data = tc654_update_client(cdev->devdata);
+	struct device *hwmon_dev = cdev->devdata;
+	struct tc654_data *data = dev_get_drvdata(hwmon_dev);
+	int ret;
 
-	if (IS_ERR(data))
-		return PTR_ERR(data);
+	guard(hwmon_lock)(hwmon_dev);
+
+	ret = tc654_update_client(data);
+	if (ret < 0)
+		return ret;
 
 	return _set_pwm(data, clamp_val(state, 0, TC654_MAX_COOLING_STATE));
 }
@@ -525,7 +491,6 @@ static int tc654_probe(struct i2c_client *client)
 		return -ENOMEM;
 
 	data->client = client;
-	mutex_init(&data->update_lock);
 
 	ret = i2c_smbus_read_byte_data(client, TC654_REG_CONFIG);
 	if (ret < 0)
@@ -533,9 +498,10 @@ static int tc654_probe(struct i2c_client *client)
 
 	data->config = ret;
 
-	hwmon_dev =
-	    devm_hwmon_device_register_with_groups(dev, client->name, data,
-						   tc654_groups);
+	hwmon_dev = devm_hwmon_device_register_with_info(dev, client->name,
+							 data,
+							 &tc654_chip_info,
+							 NULL);
 	if (IS_ERR(hwmon_dev))
 		return PTR_ERR(hwmon_dev);
 
-- 
2.53.0

