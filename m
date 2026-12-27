Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798408964;
	b=r1zvXTVpMpDwV+8/0nGXACZc/CRxQ9xDJFHiBrxhD9AkYE/LqNXdJp8Pojyic/t/FipM
	 yX1mWcWjj2DZC8ag9nRH38lcHx77gPGp7fffm02W4yd4FbxwR17WVDJz4+OS+/kXb2dom
	 mtuERfbEkPMlkqBiGxH/2VKm4Tlq6mHfwCScXFdXzyqOxlIHAiQgo7qAVbv7vIJ9WQgEM
	 LQNW+WaPliMCn272Sj7N3OXklPcaDj4Sj5/otxXEoqBi7Ab3WDoxW5mWAU3uYR1Z+VTbC
	 OWVitFRG2cTW1iSf2xmMJCkmQbvY5TDmrA38LENKBQZAn0Dj+Eyg7A/8l3UzdTepg+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798408964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JzihKIlDP5p4QvS/9hd3iSy9IBfYfuEoZndBDCVXOZU=;
	b=T/9/6/CJf1m3xpijhjkBt30hHrLo7ELtVekfto40zl0muki5MfISmOiDQiHHGrRnxcxS
	 5UF4NqR8Q7r7jblxlNs/NNJ7cVgEltmWirUey5fjrnFmMhrj/1DFHqi0vLmY/JmNF+kw6
	 pnV1kl051eH+S6LhIvG0RhMXnNCPpHsmwOGOtAVmVaSqyOQEezkNIhjVJ1f3mdnISctMZ
	 oBwFenB6t8ggDw8TdGHRfu4eW0o0BJKdyQnIvBd9xYecKpfTMMN9S5SeAMCwbCoAee/mI
	 OuMT153kjVzZhfJ/uoTYXQQVmyzXxqdWb2YXszW3nG4TrjWg2ie/GjLEd0zp0/507Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hvaNfDmm;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC14606A32A
	for <linux-hwmon@vger.kernel.org>; Sun, 27 Dec 2026 22:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FC14606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hvaNfDmm
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so44493085e9.0
        for <linux-hwmon@vger.kernel.org>; Sun, 27 Dec 2026 14:02:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798408962; x=1799013762; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JzihKIlDP5p4QvS/9hd3iSy9IBfYfuEoZndBDCVXOZU=;
        b=hvaNfDmmvPHX0bM4dFKdLcSS+n0wJeVKQcdZ8SUxhOldBBbQM+EvfQP9110xsHTmGS
         yKr1GKNmxJvQXMlMfeNjzsr3UUMijTwhKRpy1bOnzPCmXtIsdMW0+Z/ZvqQNZWr7skZA
         CZ4mbgs+GSbq7rtvf81Wxi4NyE0XP9Hyezx8SvdWKm/mdebfKyIRukdLdl24rjZ6y2Gh
         qIp+s23EyMDfHCitEvAva80Z6uYhxp/kIACvt607MHWcRebkDGD9ooE+lU8X3+HvdZWX
         jADY30n8BY6yH5x8pH61n1Ll6pT20pOYdGN0wA/4Xy9rSd1bIu4xHXwKaLPxCazuAIXn
         7ekw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798408962; x=1799013762;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JzihKIlDP5p4QvS/9hd3iSy9IBfYfuEoZndBDCVXOZU=;
        b=icb0ffcbIZPrLfWgtZxH5WqEJdLyzimW18wOPSb5cTV7rp22BDCvRRIkMpnu5t8WG0
         bHyDUArD69ZUkY+gdWmJnKe86WsLZ++6lQFYJGMOG/DtFphKR4CUlGAv6BXJQqOQz8Cp
         w0PVU8I1XE5mgjRxVqOx2v3roFR3C7y7MY1mY46yqej5r3hf9TDNH/VtQvqKeXvcNwtW
         ACbJlV8pbO93POX8kPIRSdd0xrv/MnaKl06zNvwZjyWNqk6zyiwQSE3W7msMZOiN82ww
         8QQtQHn9lYCMCqFfqvK2sr/MMGMQosmNC1HxsLH2GsmkvpEPQ2vAfirSX1Dhg/QkcFC5
         ObrA==
X-Forwarded-Encrypted: i=1; AL+hErFisGrPq9LPNKBzLWyqWGQRB9NgsuM8qmdCdangmvyZ9jJK1H3U52g/Ut+BfxmxXaIiXBb5ovSTTla5vQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEdg6x72eTObUeKcnuLAQ0R9Lt5XnIOHdoqcHjIXK26P0QEstt9
	iK+hOScRq0I8I23OoS29UlRygOXeYkGhDsJz1YNq7QBXw8kxjwsj4aEXXkpdfj/MHu8=
X-Gm-Gg: AZFdTZcdF8DdSZVRtpNxYgd9wE2+P0YqTWqxfjplkCqD4M3zAwcGwkqcvxdfFy+Uqz1
	Fy5+NjVOH/e3NuyYjaFryJ6WA5Ye0uwn+ddXjwVa7++zxZxpbT2BL4hzqqZ5Vi7l92x1V+A17AY
	87y4DZ8Fgc3fkcL9uEu1JIKtwYC10PqLbcmrR8DfGakVJuj6yCD+zCgH27jlPDULmDQXGd3Qu2g
	7y5kGiCkA8cTfcVTHtk716oN8B8tFoxh0Qqh6NwzBxhUZft6SvALWAHc9QBKxc8iCziUiiSQ99z
	NfCFZa38cOHRFsEuLOIUEQ0Dt4d87hH6gU74Jwy8AiMT48gM6G/TeGDcxvZqAKmSBOSUwmiocWB
	Q8srY1byyphuIe1pxfYlGpGZvlbik0EEG6lAoBDLvuWRfVSuW4bk+2K+qEWEp2BNHIXpUBphF8x
	GiHd0TmEeomQnGCzbOe0QENm50I+mXDctu/494L/+bGOMqhB9Xn6/mwg1mjDjqyvNdVZGfcUHQD
	B3E36dYOrAkL0fXlEG2RpgGW9YIImFmhwm3KItRlKNnfk32ULGRkj3t2UX4TwUnZzCdx3jnrBHG
	j5vERa1argM8U0YdQCFoGzcnfx4ELluLMnrqeH5FHaBqJWmmeBR+6atmYoG3pe8NTY/7td9PKPI
	7nFtV3+s++yHwOCWzZfts/6bRHqlGzz4=
X-Received: by 2002:a05:600c:6287:b0:4bd:9759:e14 with SMTP id 5b1f17b1804b1-4bdcf85c5cdmr286950475e9.4.1798408961857;
        Sun, 27 Dec 2026 14:02:41 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm249213425e9.9.2026.12.27.14.02.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:02:41 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Darren Horrocks <killallthehumans@gmail.com>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH 6/9] hwmon: (emc6w201) Convert to hwmon_device_register_with_info()
Date: Sun, 27 Dec 2026 22:02:33 +0000
Message-ID: <20261227220236.12980-7-killallthehumans@gmail.com>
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

Register the voltage, temperature and fan attributes through the
hwmon_device_register_with_info() API instead of the driver's own sysfs
attributes.

The hwmon core serializes the read and write callbacks, which covers
what the driver's own mutex protected, so drop the mutex.

The attribute names, permissions and values do not change. The hwmon
core parses values with kstrtol(), where the fan minimums were parsed
with kstrtoul(): negative values are still rejected with -EINVAL, but
values from LONG_MAX + 1 to ULONG_MAX now return -ERANGE.

Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---

Notes:
    Not tested on real hardware, I don't have an EMC6W201.
    
    Tested in QEMU with i2c-stub:
    
    - module-test.sh emc6w201 passes before and after this patch. I ported
      its existing script to the common.sh helpers and extended it:
      https://github.com/groeck/module-tests/pull/4
    
    - I also dumped every attribute before and after the patch and wrote a
      set of values to each writable one. The only differences are fan
      minimum writes above LONG_MAX, which now return -ERANGE as described
      above.

 drivers/hwmon/emc6w201.c | 445 +++++++++++++++++++--------------------
 1 file changed, 214 insertions(+), 231 deletions(-)

diff --git a/drivers/hwmon/emc6w201.c b/drivers/hwmon/emc6w201.c
index 1ac566072e..dc75b026cc 100644
--- a/drivers/hwmon/emc6w201.c
+++ b/drivers/hwmon/emc6w201.c
@@ -10,9 +10,7 @@
 #include <linux/jiffies.h>
 #include <linux/i2c.h>
 #include <linux/hwmon.h>
-#include <linux/hwmon-sysfs.h>
 #include <linux/err.h>
-#include <linux/mutex.h>
 
 /*
  * Addresses to scan
@@ -44,7 +42,6 @@ enum subfeature { input, min, max };
 
 struct emc6w201_data {
 	struct i2c_client *client;
-	struct mutex update_lock;
 	bool valid; /* false until following fields are valid */
 	u64 last_updated; /* in jiffies */
 
@@ -56,7 +53,6 @@ struct emc6w201_data {
 
 /*
  * Combine LSB and MSB registers in a single value
- * Locking: must be called with data->update_lock held
  */
 static u16 emc6w201_read16(struct i2c_client *client, u8 reg)
 {
@@ -75,7 +71,6 @@ static u16 emc6w201_read16(struct i2c_client *client, u8 reg)
 
 /*
  * Write 16-bit value to LSB and MSB registers
- * Locking: must be called with data->update_lock held
  */
 static int emc6w201_write16(struct i2c_client *client, u8 reg, u16 val)
 {
@@ -119,290 +114,278 @@ static int emc6w201_write8(struct i2c_client *client, u8 reg, u8 val)
 	return err;
 }
 
-static struct emc6w201_data *emc6w201_update_device(struct device *dev)
+static void emc6w201_update_device(struct emc6w201_data *data)
 {
-	struct emc6w201_data *data = dev_get_drvdata(dev);
 	struct i2c_client *client = data->client;
 	int nr;
 
-	mutex_lock(&data->update_lock);
-
-	if (time_after64(get_jiffies_64(), data->last_updated + HZ) ||
-	    !data->valid) {
-		for (nr = 0; nr < 6; nr++) {
-			data->in[input][nr] =
-				emc6w201_read8(client,
-						EMC6W201_REG_IN(nr));
-			data->in[min][nr] =
-				emc6w201_read8(client,
-						EMC6W201_REG_IN_LOW(nr));
-			data->in[max][nr] =
-				emc6w201_read8(client,
-						EMC6W201_REG_IN_HIGH(nr));
-		}
-
-		for (nr = 0; nr < 6; nr++) {
-			data->temp[input][nr] =
-				emc6w201_read8(client,
-						EMC6W201_REG_TEMP(nr));
-			data->temp[min][nr] =
-				emc6w201_read8(client,
-						EMC6W201_REG_TEMP_LOW(nr));
-			data->temp[max][nr] =
-				emc6w201_read8(client,
-						EMC6W201_REG_TEMP_HIGH(nr));
-		}
-
-		for (nr = 0; nr < 5; nr++) {
-			data->fan[input][nr] =
-				emc6w201_read16(client,
-						EMC6W201_REG_FAN(nr));
-			data->fan[min][nr] =
-				emc6w201_read16(client,
-						EMC6W201_REG_FAN_MIN(nr));
-		}
-
-		data->last_updated = get_jiffies_64();
-		data->valid = true;
+	if (data->valid &&
+	    !time_after64(get_jiffies_64(), data->last_updated + HZ))
+		return;
+
+	for (nr = 0; nr < 6; nr++) {
+		data->in[input][nr] =
+			emc6w201_read8(client, EMC6W201_REG_IN(nr));
+		data->in[min][nr] =
+			emc6w201_read8(client, EMC6W201_REG_IN_LOW(nr));
+		data->in[max][nr] =
+			emc6w201_read8(client, EMC6W201_REG_IN_HIGH(nr));
+	}
+
+	for (nr = 0; nr < 6; nr++) {
+		data->temp[input][nr] =
+			emc6w201_read8(client, EMC6W201_REG_TEMP(nr));
+		data->temp[min][nr] =
+			emc6w201_read8(client, EMC6W201_REG_TEMP_LOW(nr));
+		data->temp[max][nr] =
+			emc6w201_read8(client, EMC6W201_REG_TEMP_HIGH(nr));
 	}
 
-	mutex_unlock(&data->update_lock);
+	for (nr = 0; nr < 5; nr++) {
+		data->fan[input][nr] =
+			emc6w201_read16(client, EMC6W201_REG_FAN(nr));
+		data->fan[min][nr] =
+			emc6w201_read16(client, EMC6W201_REG_FAN_MIN(nr));
+	}
 
-	return data;
+	data->last_updated = get_jiffies_64();
+	data->valid = true;
 }
 
 /*
- * Sysfs callback functions
+ * hwmon callback functions
  */
 
 static const s16 nominal_mv[6] = { 2500, 1500, 3300, 5000, 1500, 1500 };
 
-static ssize_t in_show(struct device *dev, struct device_attribute *devattr,
-		       char *buf)
+static int emc6w201_read_in(struct emc6w201_data *data, u32 attr, int nr,
+			    long *val)
 {
-	struct emc6w201_data *data = emc6w201_update_device(dev);
-	int sf = to_sensor_dev_attr_2(devattr)->index;
-	int nr = to_sensor_dev_attr_2(devattr)->nr;
+	int sf;
+
+	switch (attr) {
+	case hwmon_in_input:
+		sf = input;
+		break;
+	case hwmon_in_min:
+		sf = min;
+		break;
+	case hwmon_in_max:
+		sf = max;
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
 
-	return sprintf(buf, "%u\n",
-		       (unsigned)data->in[sf][nr] * nominal_mv[nr] / 0xC0);
+	*val = (unsigned int)data->in[sf][nr] * nominal_mv[nr] / 0xC0;
+	return 0;
 }
 
-static ssize_t in_store(struct device *dev, struct device_attribute *devattr,
-			const char *buf, size_t count)
+static int emc6w201_write_in(struct emc6w201_data *data, u32 attr, int nr,
+			     long val)
 {
-	struct emc6w201_data *data = dev_get_drvdata(dev);
-	struct i2c_client *client = data->client;
-	int sf = to_sensor_dev_attr_2(devattr)->index;
-	int nr = to_sensor_dev_attr_2(devattr)->nr;
-	int err;
-	long val;
+	int sf;
 	u8 reg;
 
-	err = kstrtol(buf, 10, &val);
-	if (err < 0)
-		return err;
+	switch (attr) {
+	case hwmon_in_min:
+		sf = min;
+		reg = EMC6W201_REG_IN_LOW(nr);
+		break;
+	case hwmon_in_max:
+		sf = max;
+		reg = EMC6W201_REG_IN_HIGH(nr);
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
 
 	val = clamp_val(val, 0, 255 * nominal_mv[nr] / 192);
 	val = DIV_ROUND_CLOSEST(val * 192, nominal_mv[nr]);
-	reg = (sf == min) ? EMC6W201_REG_IN_LOW(nr)
-			  : EMC6W201_REG_IN_HIGH(nr);
 
-	mutex_lock(&data->update_lock);
 	data->in[sf][nr] = val;
-	err = emc6w201_write8(client, reg, data->in[sf][nr]);
-	mutex_unlock(&data->update_lock);
-
-	return err < 0 ? err : count;
+	return emc6w201_write8(data->client, reg, data->in[sf][nr]);
 }
 
-static ssize_t temp_show(struct device *dev, struct device_attribute *devattr,
-			 char *buf)
+static int emc6w201_read_temp(struct emc6w201_data *data, u32 attr, int nr,
+			      long *val)
 {
-	struct emc6w201_data *data = emc6w201_update_device(dev);
-	int sf = to_sensor_dev_attr_2(devattr)->index;
-	int nr = to_sensor_dev_attr_2(devattr)->nr;
+	int sf;
+
+	switch (attr) {
+	case hwmon_temp_input:
+		sf = input;
+		break;
+	case hwmon_temp_min:
+		sf = min;
+		break;
+	case hwmon_temp_max:
+		sf = max;
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
 
-	return sprintf(buf, "%d\n", (int)data->temp[sf][nr] * 1000);
+	*val = (int)data->temp[sf][nr] * 1000;
+	return 0;
 }
 
-static ssize_t temp_store(struct device *dev,
-			  struct device_attribute *devattr, const char *buf,
-			  size_t count)
+static int emc6w201_write_temp(struct emc6w201_data *data, u32 attr, int nr,
+			       long val)
 {
-	struct emc6w201_data *data = dev_get_drvdata(dev);
-	struct i2c_client *client = data->client;
-	int sf = to_sensor_dev_attr_2(devattr)->index;
-	int nr = to_sensor_dev_attr_2(devattr)->nr;
-	int err;
-	long val;
+	int sf;
 	u8 reg;
 
-	err = kstrtol(buf, 10, &val);
-	if (err < 0)
-		return err;
+	switch (attr) {
+	case hwmon_temp_min:
+		sf = min;
+		reg = EMC6W201_REG_TEMP_LOW(nr);
+		break;
+	case hwmon_temp_max:
+		sf = max;
+		reg = EMC6W201_REG_TEMP_HIGH(nr);
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
 
 	val = clamp_val(val, -127000, 127000);
 	val = DIV_ROUND_CLOSEST(val, 1000);
-	reg = (sf == min) ? EMC6W201_REG_TEMP_LOW(nr)
-			  : EMC6W201_REG_TEMP_HIGH(nr);
 
-	mutex_lock(&data->update_lock);
 	data->temp[sf][nr] = val;
-	err = emc6w201_write8(client, reg, data->temp[sf][nr]);
-	mutex_unlock(&data->update_lock);
-
-	return err < 0 ? err : count;
+	return emc6w201_write8(data->client, reg, data->temp[sf][nr]);
 }
 
-static ssize_t fan_show(struct device *dev, struct device_attribute *devattr,
-			char *buf)
+static int emc6w201_read_fan(struct emc6w201_data *data, u32 attr, int nr,
+			     long *val)
 {
-	struct emc6w201_data *data = emc6w201_update_device(dev);
-	int sf = to_sensor_dev_attr_2(devattr)->index;
-	int nr = to_sensor_dev_attr_2(devattr)->nr;
-	unsigned rpm;
+	u16 count;
+
+	switch (attr) {
+	case hwmon_fan_input:
+		count = data->fan[input][nr];
+		break;
+	case hwmon_fan_min:
+		count = data->fan[min][nr];
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
 
-	if (data->fan[sf][nr] == 0 || data->fan[sf][nr] == 0xFFFF)
-		rpm = 0;
+	if (count == 0 || count == 0xFFFF)
+		*val = 0;
 	else
-		rpm = 5400000U / data->fan[sf][nr];
-
-	return sprintf(buf, "%u\n", rpm);
+		*val = 5400000U / count;
+	return 0;
 }
 
-static ssize_t fan_store(struct device *dev, struct device_attribute *devattr,
-			 const char *buf, size_t count)
+static int emc6w201_write_fan(struct emc6w201_data *data, u32 attr, int nr,
+			      long val)
 {
-	struct emc6w201_data *data = dev_get_drvdata(dev);
-	struct i2c_client *client = data->client;
-	int sf = to_sensor_dev_attr_2(devattr)->index;
-	int nr = to_sensor_dev_attr_2(devattr)->nr;
-	int err;
-	unsigned long val;
+	if (attr != hwmon_fan_min)
+		return -EOPNOTSUPP;
 
-	err = kstrtoul(buf, 10, &val);
-	if (err < 0)
-		return err;
+	if (val < 0)
+		return -EINVAL;
 
 	if (val == 0) {
 		val = 0xFFFF;
 	} else {
-		val = DIV_ROUND_CLOSEST(5400000U, val);
+		val = DIV_ROUND_CLOSEST(5400000UL, (unsigned long)val);
 		val = clamp_val(val, 0, 0xFFFE);
 	}
 
-	mutex_lock(&data->update_lock);
-	data->fan[sf][nr] = val;
-	err = emc6w201_write16(client, EMC6W201_REG_FAN_MIN(nr),
-			       data->fan[sf][nr]);
-	mutex_unlock(&data->update_lock);
+	data->fan[min][nr] = val;
+	return emc6w201_write16(data->client, EMC6W201_REG_FAN_MIN(nr),
+				data->fan[min][nr]);
+}
 
-	return err < 0 ? err : count;
+static int emc6w201_read(struct device *dev, enum hwmon_sensor_types type,
+			 u32 attr, int channel, long *val)
+{
+	struct emc6w201_data *data = dev_get_drvdata(dev);
+
+	emc6w201_update_device(data);
+
+	switch (type) {
+	case hwmon_in:
+		return emc6w201_read_in(data, attr, channel, val);
+	case hwmon_temp:
+		return emc6w201_read_temp(data, attr, channel, val);
+	case hwmon_fan:
+		return emc6w201_read_fan(data, attr, channel, val);
+	default:
+		return -EOPNOTSUPP;
+	}
 }
 
-static SENSOR_DEVICE_ATTR_2_RO(in0_input, in, 0, input);
-static SENSOR_DEVICE_ATTR_2_RW(in0_min, in, 0, min);
-static SENSOR_DEVICE_ATTR_2_RW(in0_max, in, 0, max);
-static SENSOR_DEVICE_ATTR_2_RO(in1_input, in, 1, input);
-static SENSOR_DEVICE_ATTR_2_RW(in1_min, in, 1, min);
-static SENSOR_DEVICE_ATTR_2_RW(in1_max, in, 1, max);
-static SENSOR_DEVICE_ATTR_2_RO(in2_input, in, 2, input);
-static SENSOR_DEVICE_ATTR_2_RW(in2_min, in, 2, min);
-static SENSOR_DEVICE_ATTR_2_RW(in2_max, in, 2, max);
-static SENSOR_DEVICE_ATTR_2_RO(in3_input, in, 3, input);
-static SENSOR_DEVICE_ATTR_2_RW(in3_min, in, 3, min);
-static SENSOR_DEVICE_ATTR_2_RW(in3_max, in, 3, max);
-static SENSOR_DEVICE_ATTR_2_RO(in4_input, in, 4, input);
-static SENSOR_DEVICE_ATTR_2_RW(in4_min, in, 4, min);
-static SENSOR_DEVICE_ATTR_2_RW(in4_max, in, 4, max);
-static SENSOR_DEVICE_ATTR_2_RO(in5_input, in, 5, input);
-static SENSOR_DEVICE_ATTR_2_RW(in5_min, in, 5, min);
-static SENSOR_DEVICE_ATTR_2_RW(in5_max, in, 5, max);
-
-static SENSOR_DEVICE_ATTR_2_RO(temp1_input, temp, 0, input);
-static SENSOR_DEVICE_ATTR_2_RW(temp1_min, temp, 0, min);
-static SENSOR_DEVICE_ATTR_2_RW(temp1_max, temp, 0, max);
-static SENSOR_DEVICE_ATTR_2_RO(temp2_input, temp, 1, input);
-static SENSOR_DEVICE_ATTR_2_RW(temp2_min, temp, 1, min);
-static SENSOR_DEVICE_ATTR_2_RW(temp2_max, temp, 1, max);
-static SENSOR_DEVICE_ATTR_2_RO(temp3_input, temp, 2, input);
-static SENSOR_DEVICE_ATTR_2_RW(temp3_min, temp, 2, min);
-static SENSOR_DEVICE_ATTR_2_RW(temp3_max, temp, 2, max);
-static SENSOR_DEVICE_ATTR_2_RO(temp4_input, temp, 3, input);
-static SENSOR_DEVICE_ATTR_2_RW(temp4_min, temp, 3, min);
-static SENSOR_DEVICE_ATTR_2_RW(temp4_max, temp, 3, max);
-static SENSOR_DEVICE_ATTR_2_RO(temp5_input, temp, 4, input);
-static SENSOR_DEVICE_ATTR_2_RW(temp5_min, temp, 4, min);
-static SENSOR_DEVICE_ATTR_2_RW(temp5_max, temp, 4, max);
-static SENSOR_DEVICE_ATTR_2_RO(temp6_input, temp, 5, input);
-static SENSOR_DEVICE_ATTR_2_RW(temp6_min, temp, 5, min);
-static SENSOR_DEVICE_ATTR_2_RW(temp6_max, temp, 5, max);
-
-static SENSOR_DEVICE_ATTR_2_RO(fan1_input, fan, 0, input);
-static SENSOR_DEVICE_ATTR_2_RW(fan1_min, fan, 0, min);
-static SENSOR_DEVICE_ATTR_2_RO(fan2_input, fan, 1, input);
-static SENSOR_DEVICE_ATTR_2_RW(fan2_min, fan, 1, min);
-static SENSOR_DEVICE_ATTR_2_RO(fan3_input, fan, 2, input);
-static SENSOR_DEVICE_ATTR_2_RW(fan3_min, fan, 2, min);
-static SENSOR_DEVICE_ATTR_2_RO(fan4_input, fan, 3, input);
-static SENSOR_DEVICE_ATTR_2_RW(fan4_min, fan, 3, min);
-static SENSOR_DEVICE_ATTR_2_RO(fan5_input, fan, 4, input);
-static SENSOR_DEVICE_ATTR_2_RW(fan5_min, fan, 4, min);
-
-static struct attribute *emc6w201_attrs[] = {
-	&sensor_dev_attr_in0_input.dev_attr.attr,
-	&sensor_dev_attr_in0_min.dev_attr.attr,
-	&sensor_dev_attr_in0_max.dev_attr.attr,
-	&sensor_dev_attr_in1_input.dev_attr.attr,
-	&sensor_dev_attr_in1_min.dev_attr.attr,
-	&sensor_dev_attr_in1_max.dev_attr.attr,
-	&sensor_dev_attr_in2_input.dev_attr.attr,
-	&sensor_dev_attr_in2_min.dev_attr.attr,
-	&sensor_dev_attr_in2_max.dev_attr.attr,
-	&sensor_dev_attr_in3_input.dev_attr.attr,
-	&sensor_dev_attr_in3_min.dev_attr.attr,
-	&sensor_dev_attr_in3_max.dev_attr.attr,
-	&sensor_dev_attr_in4_input.dev_attr.attr,
-	&sensor_dev_attr_in4_min.dev_attr.attr,
-	&sensor_dev_attr_in4_max.dev_attr.attr,
-	&sensor_dev_attr_in5_input.dev_attr.attr,
-	&sensor_dev_attr_in5_min.dev_attr.attr,
-	&sensor_dev_attr_in5_max.dev_attr.attr,
-
-	&sensor_dev_attr_temp1_input.dev_attr.attr,
-	&sensor_dev_attr_temp1_min.dev_attr.attr,
-	&sensor_dev_attr_temp1_max.dev_attr.attr,
-	&sensor_dev_attr_temp2_input.dev_attr.attr,
-	&sensor_dev_attr_temp2_min.dev_attr.attr,
-	&sensor_dev_attr_temp2_max.dev_attr.attr,
-	&sensor_dev_attr_temp3_input.dev_attr.attr,
-	&sensor_dev_attr_temp3_min.dev_attr.attr,
-	&sensor_dev_attr_temp3_max.dev_attr.attr,
-	&sensor_dev_attr_temp4_input.dev_attr.attr,
-	&sensor_dev_attr_temp4_min.dev_attr.attr,
-	&sensor_dev_attr_temp4_max.dev_attr.attr,
-	&sensor_dev_attr_temp5_input.dev_attr.attr,
-	&sensor_dev_attr_temp5_min.dev_attr.attr,
-	&sensor_dev_attr_temp5_max.dev_attr.attr,
-	&sensor_dev_attr_temp6_input.dev_attr.attr,
-	&sensor_dev_attr_temp6_min.dev_attr.attr,
-	&sensor_dev_attr_temp6_max.dev_attr.attr,
-
-	&sensor_dev_attr_fan1_input.dev_attr.attr,
-	&sensor_dev_attr_fan1_min.dev_attr.attr,
-	&sensor_dev_attr_fan2_input.dev_attr.attr,
-	&sensor_dev_attr_fan2_min.dev_attr.attr,
-	&sensor_dev_attr_fan3_input.dev_attr.attr,
-	&sensor_dev_attr_fan3_min.dev_attr.attr,
-	&sensor_dev_attr_fan4_input.dev_attr.attr,
-	&sensor_dev_attr_fan4_min.dev_attr.attr,
-	&sensor_dev_attr_fan5_input.dev_attr.attr,
-	&sensor_dev_attr_fan5_min.dev_attr.attr,
+static int emc6w201_write(struct device *dev, enum hwmon_sensor_types type,
+			  u32 attr, int channel, long val)
+{
+	struct emc6w201_data *data = dev_get_drvdata(dev);
+
+	switch (type) {
+	case hwmon_in:
+		return emc6w201_write_in(data, attr, channel, val);
+	case hwmon_temp:
+		return emc6w201_write_temp(data, attr, channel, val);
+	case hwmon_fan:
+		return emc6w201_write_fan(data, attr, channel, val);
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static umode_t emc6w201_is_visible(const void *data,
+				   enum hwmon_sensor_types type,
+				   u32 attr, int channel)
+{
+	switch (type) {
+	case hwmon_in:
+		return attr == hwmon_in_input ? 0444 : 0644;
+	case hwmon_temp:
+		return attr == hwmon_temp_input ? 0444 : 0644;
+	case hwmon_fan:
+		return attr == hwmon_fan_input ? 0444 : 0644;
+	default:
+		return 0;
+	}
+}
+
+static const struct hwmon_channel_info * const emc6w201_info[] = {
+	HWMON_CHANNEL_INFO(in,
+			   HWMON_I_INPUT | HWMON_I_MIN | HWMON_I_MAX,
+			   HWMON_I_INPUT | HWMON_I_MIN | HWMON_I_MAX,
+			   HWMON_I_INPUT | HWMON_I_MIN | HWMON_I_MAX,
+			   HWMON_I_INPUT | HWMON_I_MIN | HWMON_I_MAX,
+			   HWMON_I_INPUT | HWMON_I_MIN | HWMON_I_MAX,
+			   HWMON_I_INPUT | HWMON_I_MIN | HWMON_I_MAX),
+	HWMON_CHANNEL_INFO(temp,
+			   HWMON_T_INPUT | HWMON_T_MIN | HWMON_T_MAX,
+			   HWMON_T_INPUT | HWMON_T_MIN | HWMON_T_MAX,
+			   HWMON_T_INPUT | HWMON_T_MIN | HWMON_T_MAX,
+			   HWMON_T_INPUT | HWMON_T_MIN | HWMON_T_MAX,
+			   HWMON_T_INPUT | HWMON_T_MIN | HWMON_T_MAX,
+			   HWMON_T_INPUT | HWMON_T_MIN | HWMON_T_MAX),
+	HWMON_CHANNEL_INFO(fan,
+			   HWMON_F_INPUT | HWMON_F_MIN,
+			   HWMON_F_INPUT | HWMON_F_MIN,
+			   HWMON_F_INPUT | HWMON_F_MIN,
+			   HWMON_F_INPUT | HWMON_F_MIN,
+			   HWMON_F_INPUT | HWMON_F_MIN),
 	NULL
 };
 
-ATTRIBUTE_GROUPS(emc6w201);
+static const struct hwmon_ops emc6w201_hwmon_ops = {
+	.is_visible = emc6w201_is_visible,
+	.read = emc6w201_read,
+	.write = emc6w201_write,
+};
+
+static const struct hwmon_chip_info emc6w201_chip_info = {
+	.ops = &emc6w201_hwmon_ops,
+	.info = emc6w201_info,
+};
 
 /*
  * Driver interface
@@ -456,11 +439,11 @@ static int emc6w201_probe(struct i2c_client *client)
 		return -ENOMEM;
 
 	data->client = client;
-	mutex_init(&data->update_lock);
 
-	hwmon_dev = devm_hwmon_device_register_with_groups(dev, client->name,
-							   data,
-							   emc6w201_groups);
+	hwmon_dev = devm_hwmon_device_register_with_info(dev, client->name,
+							 data,
+							 &emc6w201_chip_info,
+							 NULL);
 	return PTR_ERR_OR_ZERO(hwmon_dev);
 }
 
-- 
2.53.0

