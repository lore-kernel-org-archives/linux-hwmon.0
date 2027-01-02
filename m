Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894273;
	b=FdcAIldKd8iCTP+ntTIt5rxNAjfjJtk2Ivdn3fSr/5Xdn7tfi5xBDiU3Yd8LIxVdcFED
	 0lmIXROY2f5azysOW/hn0Mbs3WKKqzS3GmWejqj0ka6tM0ik/tRwJ+9K/6qCZw7Itr9Ux
	 NfZ+dj3zYf4SNFRN0JwjDEpc4uk073qE53nBzb/lLoDCCkifWalBCIzJOqfwySW4AlKAN
	 DzcqxK1EgKLG95eeeM+WxpwjcjAQZOGKqwDX1qPIzFSKBJNlDNIXLG3/YPxcXr8CuTG/a
	 r3BlSU4byp7vGMbQ/VQJZtGWP2RmhYvWEAPEa+zTOPRAqQn5/lKb7zFBNI89VOlOBtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5cGODDUx53HYXKCWfwfaJFtKBm09Z/H6OjBYj8nrb8I=;
	b=moGCWhnTuf+NW0AE4BnY3UL1XWDOsssenhLwjcfScXxIcmznQSsumIWrbPXt0hzpMkWN
	 IbV0Ic0CmEjItboxCZ6OzxqjwRDnw6juuF3q3zlLb6rSZnNFxTUtgyV9eBePOrQ16i24y
	 g3K3AUBr7zKdQ57dtOu2w+Py8szn63rkArjnFUSN15Ga6D+cI9yCwkCI5y4T1MrAe76CO
	 NV894Jkz0OdsKWYt0FLgbnaQp4syeOV0IJ43x6BotkqS50ZwNssOTUNvzlEi9DzCghYBr
	 1hs396RFWIyJ0T9lK/ahJkFxpxVI7fQ104ZMbVSZnmkN8Xp4nIpSS6ujD7TloookLHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6jXRCoK;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E52E606A686
	for <linux-hwmon@vger.kernel.org>; Sat,  2 Jan 2027 12:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E52E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6jXRCoK
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bf4c2d96e1so15012805e9.3
        for <linux-hwmon@vger.kernel.org>; Sat, 02 Jan 2027 04:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798894271; x=1799499071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5cGODDUx53HYXKCWfwfaJFtKBm09Z/H6OjBYj8nrb8I=;
        b=u6jXRCoKyzXflAiOclqavboY7N0yZdR+u4o0D2OFTxlcbVRNS9aYFwS2oAweyy9fKm
         M+j0fTVdmtNkLTxYD1c7sMKW/uz+4Hwxb/tQulv9EiSLrWaU/lFdD40MCk4+bIqhBt3t
         O8jjw0zc1yLX3GTLAwXxCgQC6eX+ldsdw1mSt6HdtKN9crf+msMOj8yJG/V0CD5k6tKz
         bzOAp7tRSqNAXlrQI0YUXexo8h3zusocNcGmkRUDnA+DzS20yXCALaDQSyHfaWtaGQaK
         1Pev3mttdub7EH1pulfQBxaUPcmEVqi29PE4uCYMDAiZWxPLxKVCBmI2ULfJeMXeTVS6
         RJxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798894271; x=1799499071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5cGODDUx53HYXKCWfwfaJFtKBm09Z/H6OjBYj8nrb8I=;
        b=BtT6UZd2EYEPV6khOarcAMJYAuLE6Q4jTbyTWDKbrkJEQ+scTp1+HwhCktyUd6rc+G
         lP82KZAC7FWWIJbKEXag55dvBJ5E0UYODheJPluOxCeDz2Hm9yO6xhEgrKRGkC5DoGRG
         SotGgKwWg9w8m/CokHWEb7Wupl2dMtlO9JH+72hcdhMulfAswFtLA6ksILsNM7ydieUI
         yy68wIMkp5L0iZLTH9VvMx8K4rXWgBj156Foyd0mW2OkXI3ZLFEdXhSlig0nxdkOD8Bq
         9z+Hj+c5tIptvNfwPLCyjulFQ3JsRrF2Q4Ubgwm+3jdyaYQPhYJ0n3fqjYvJrxIbZ0uO
         19Ag==
X-Forwarded-Encrypted: i=1; AL+hErFJQeBEMgVuhu/9VF7eqanzKCxPUJz4nv9f+qmQ+L7SbXIce5KOb4gD3BhKmpc4u8GK4SDJt/U8DbLTrQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHZfpGbaOSRDgCEN/CNjIP60BWuit7ZgVJiwLiQtDDhqxRnbCJV
	XkNTQc6xtciJoNYJgyA3rWck134XO7up05YpZk/mijgzH3rRX0gPWZ0C6uRRf7At
X-Gm-Gg: AZFdTZcCWLWtDRguygby7uUl9BpXClhqRjpPuUQXzv+fzYeCiY8PiRkjEs34Qv2OnNP
	EWO2VJ32dSVT6OXxpoVPv64W0RjopKkY9+Y6LSr43DpE+8VKtQMDTF0GNqbHlYqiDnxUjnmuYjf
	T3bcUfG8lXxLuvsuFgK/DebK3rvkWrRoZxLMXZO8luyJpe39yTtR8I49az48rB6zr3Ep5nVcqix
	EwEtw46++VpXnawOAWXQmNGeBmlnJKfquhm0wLS6ELnSo5FYxBH3TE/D4XTKxwxL/BPa79bkZ1B
	1uqBlSA4OSiQRtMC0hZkHZ0iAjF3OVAUaCyDyDTQMaBmHPn+peanPNQbCnuevFACPLHLP1XuspM
	3ZEDZ8BHDeQpI8qLL6IEuwc0dWIfVaaCRV2U8ZerdGyyHwlntxQR6O5byD/7sysRpo+922iopUQ
	FfbcdKREX96R9lyxIiyM4+IsGy/F9KyJjb0yJbdBAck+KoM/D9Ch4Vw1DAHQmMiVq37AS6q3WVN
	FbYrMC7f4ztGpf/RR2iNNH+FjfMl61vX/WmtuWfjvatRzfwHgQyUJ6TOP1S1Cl+lFPWPvnGOrvZ
	zItjLUGp06Ktu4VOFu2hvy+Jt1T6eN/A76EU5h2IXiWguixbGC8XTBsD0wN9iF3964h9I7bJaUZ
	HoiVElAX9OuI233B0RdRxDZfTjVmgloiZ
X-Received: by 2002:a05:600c:8b41:b0:4bf:379e:e89b with SMTP id 5b1f17b1804b1-4bf379eeb06mr286396575e9.12.1798894271241;
        Sat, 02 Jan 2027 04:51:11 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm1096087385e9.4.2027.01.02.04.51.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:51:10 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Darren Horrocks <killallthehumans@gmail.com>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH v2 9/9] hwmon: (stts751) Convert to hwmon_device_register_with_info()
Date: Sat,  2 Jan 2027 12:51:04 +0000
Message-ID: <20270102125104.2102959-10-killallthehumans@gmail.com>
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

Register the temperature attributes and update_interval through the
hwmon_device_register_with_info() API instead of the driver's own sysfs
attributes.

The hwmon core serializes the read and write callbacks, which covers
what the driver's own mutex protected. The SMBus alert handler does not
go through the hwmon core, so take its lock there with guard(hwmon_lock)
and drop the mutex. The I2C core calls the handler with the device lock
held and only while the driver is bound, so the hwmon device exists
whenever it runs.

The attribute names, permissions and values do not change. The driver
returned -EINVAL for every parse error. The hwmon core returns -ERANGE
for values that do not fit into a long. This includes update_interval
values from LONG_MAX + 1 to ULONG_MAX, which were accepted before.

Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---

Notes:
    No changes in v2.
    
    Not tested on real hardware, I don't have an STTS751.
    
    Tested in QEMU with i2c-stub:
    
    - module-test.sh stts751 passes before and after this patch. I wrote a
      script for it:
      https://github.com/groeck/module-tests/pull/4
    
    - I also dumped every attribute before and after the patch and wrote a
      set of values to each writable one. The only differences are writes
      above LONG_MAX, which now return -ERANGE as described above.
    
    - i2c-stub cannot raise an SMBus alert, so I called the alert handler
      from a test build. The alarms and log messages are identical.

 drivers/hwmon/stts751.c | 343 +++++++++++++++++-----------------------
 1 file changed, 147 insertions(+), 196 deletions(-)

diff --git a/drivers/hwmon/stts751.c b/drivers/hwmon/stts751.c
index 7055102750..74b09f61ea 100644
--- a/drivers/hwmon/stts751.c
+++ b/drivers/hwmon/stts751.c
@@ -14,13 +14,11 @@
 #include <linux/bitops.h>
 #include <linux/err.h>
 #include <linux/hwmon.h>
-#include <linux/hwmon-sysfs.h>
 #include <linux/i2c.h>
 #include <linux/init.h>
 #include <linux/interrupt.h>
 #include <linux/ktime.h>
 #include <linux/module.h>
-#include <linux/mutex.h>
 #include <linux/property.h>
 #include <linux/slab.h>
 #include <linux/sysfs.h>
@@ -85,7 +83,6 @@ MODULE_DEVICE_TABLE(of, stts751_of_match);
 struct stts751_priv {
 	struct device *dev;
 	struct i2c_client *client;
-	struct mutex access_lock;
 	u8 interval;
 	int res;
 	int event_max, event_min;
@@ -317,7 +314,8 @@ static void stts751_alert(struct i2c_client *client,
 
 	dev_dbg(&client->dev, "alert!");
 
-	mutex_lock(&priv->access_lock);
+	guard(hwmon_lock)(priv->dev);
+
 	ret = stts751_update_alert(priv);
 	if (ret < 0) {
 		/* default to worst case */
@@ -348,8 +346,6 @@ static void stts751_alert(struct i2c_client *client,
 
 	if (priv->min_alert || priv->max_alert)
 		kobject_uevent(&priv->dev->kobj, KOBJ_CHANGE);
-
-	mutex_unlock(&priv->access_lock);
 }
 
 static int stts751_update(struct stts751_priv *priv)
@@ -374,79 +370,78 @@ static int stts751_update(struct stts751_priv *priv)
 	return 0;
 }
 
-static ssize_t max_alarm_show(struct device *dev,
-			      struct device_attribute *attr, char *buf)
-{
-	int ret;
-	struct stts751_priv *priv = dev_get_drvdata(dev);
-
-	mutex_lock(&priv->access_lock);
-	ret = stts751_update(priv);
-	if (!ret)
-		priv->notify_max = true;
-	mutex_unlock(&priv->access_lock);
-	if (ret < 0)
-		return ret;
-
-	return sysfs_emit(buf, "%d\n", priv->max_alert);
-}
-
-static ssize_t min_alarm_show(struct device *dev,
-			      struct device_attribute *attr, char *buf)
+static int stts751_read_temp(struct stts751_priv *priv, u32 attr, long *val)
 {
 	int ret;
-	struct stts751_priv *priv = dev_get_drvdata(dev);
-
-	mutex_lock(&priv->access_lock);
-	ret = stts751_update(priv);
-	if (!ret)
-		priv->notify_min = true;
-	mutex_unlock(&priv->access_lock);
-	if (ret < 0)
-		return ret;
-
-	return sysfs_emit(buf, "%d\n", priv->min_alert);
-}
 
-static ssize_t input_show(struct device *dev, struct device_attribute *attr,
-			  char *buf)
-{
-	int ret;
-	struct stts751_priv *priv = dev_get_drvdata(dev);
+	switch (attr) {
+	case hwmon_temp_min:
+		*val = priv->event_min;
+		return 0;
+	case hwmon_temp_max:
+		*val = priv->event_max;
+		return 0;
+	case hwmon_temp_crit:
+		*val = priv->therm;
+		return 0;
+	case hwmon_temp_crit_hyst:
+		*val = priv->hyst;
+		return 0;
+	default:
+		break;
+	}
 
-	mutex_lock(&priv->access_lock);
 	ret = stts751_update(priv);
-	mutex_unlock(&priv->access_lock);
 	if (ret < 0)
 		return ret;
 
-	return sysfs_emit(buf, "%d\n", priv->temp);
+	switch (attr) {
+	case hwmon_temp_input:
+		*val = priv->temp;
+		return 0;
+	case hwmon_temp_min_alarm:
+		priv->notify_min = true;
+		*val = priv->min_alert;
+		return 0;
+	case hwmon_temp_max_alarm:
+		priv->notify_max = true;
+		*val = priv->max_alert;
+		return 0;
+	case hwmon_temp_crit_alarm:
+		*val = priv->therm_trip;
+		return 0;
+	default:
+		return -EOPNOTSUPP;
+	}
 }
 
-static ssize_t therm_show(struct device *dev, struct device_attribute *attr,
-			  char *buf)
+static int stts751_read(struct device *dev, enum hwmon_sensor_types type,
+			u32 attr, int channel, long *val)
 {
 	struct stts751_priv *priv = dev_get_drvdata(dev);
 
-	return sysfs_emit(buf, "%d\n", priv->therm);
+	switch (type) {
+	case hwmon_chip:
+		if (attr != hwmon_chip_update_interval)
+			return -EOPNOTSUPP;
+		*val = stts751_intervals[priv->interval];
+		return 0;
+	case hwmon_temp:
+		return stts751_read_temp(priv, attr, val);
+	default:
+		return -EOPNOTSUPP;
+	}
 }
 
-static ssize_t therm_store(struct device *dev, struct device_attribute *attr,
-			   const char *buf, size_t count)
+static int stts751_write_therm(struct stts751_priv *priv, long temp)
 {
 	int ret;
-	long temp;
-	struct stts751_priv *priv = dev_get_drvdata(dev);
-
-	if (kstrtol(buf, 10, &temp) < 0)
-		return -EINVAL;
 
 	/* HW works in range -64C to +127.937C */
 	temp = clamp_val(temp, -64000, 127937);
-	mutex_lock(&priv->access_lock);
 	ret = stts751_set_temp_reg8(priv, temp, STTS751_REG_TLIM);
 	if (ret)
-		goto exit;
+		return ret;
 
 	dev_dbg(&priv->client->dev, "setting therm %ld", temp);
 
@@ -457,160 +452,67 @@ static ssize_t therm_store(struct device *dev, struct device_attribute *attr,
 	priv->hyst = temp - (priv->therm - priv->hyst);
 	priv->therm = temp;
 
-exit:
-	mutex_unlock(&priv->access_lock);
-	if (ret)
-		return ret;
-
-	return count;
-}
-
-static ssize_t hyst_show(struct device *dev, struct device_attribute *attr,
-			 char *buf)
-{
-	struct stts751_priv *priv = dev_get_drvdata(dev);
-
-	return sysfs_emit(buf, "%d\n", priv->hyst);
+	return 0;
 }
 
-static ssize_t hyst_store(struct device *dev, struct device_attribute *attr,
-			  const char *buf, size_t count)
+static int stts751_write_hyst(struct stts751_priv *priv, long temp)
 {
-	int ret;
-	long temp;
-
-	struct stts751_priv *priv = dev_get_drvdata(dev);
-
-	if (kstrtol(buf, 10, &temp) < 0)
-		return -EINVAL;
-
-	mutex_lock(&priv->access_lock);
 	/* HW works in range -64C to +127.937C */
 	temp = clamp_val(temp, -64000, priv->therm);
 	priv->hyst = temp;
 	dev_dbg(&priv->client->dev, "setting hyst %ld", temp);
 	temp = priv->therm - temp;
-	ret = stts751_set_temp_reg8(priv, temp, STTS751_REG_HYST);
-	mutex_unlock(&priv->access_lock);
-	if (ret)
-		return ret;
-
-	return count;
+	return stts751_set_temp_reg8(priv, temp, STTS751_REG_HYST);
 }
 
-static ssize_t therm_trip_show(struct device *dev,
-			       struct device_attribute *attr, char *buf)
+static int stts751_write_max(struct stts751_priv *priv, long temp)
 {
 	int ret;
-	struct stts751_priv *priv = dev_get_drvdata(dev);
-
-	mutex_lock(&priv->access_lock);
-	ret = stts751_update(priv);
-	mutex_unlock(&priv->access_lock);
-	if (ret < 0)
-		return ret;
-
-	return sysfs_emit(buf, "%d\n", priv->therm_trip);
-}
 
-static ssize_t max_show(struct device *dev, struct device_attribute *attr,
-			char *buf)
-{
-	struct stts751_priv *priv = dev_get_drvdata(dev);
-
-	return sysfs_emit(buf, "%d\n", priv->event_max);
-}
-
-static ssize_t max_store(struct device *dev, struct device_attribute *attr,
-			 const char *buf, size_t count)
-{
-	int ret;
-	long temp;
-	struct stts751_priv *priv = dev_get_drvdata(dev);
-
-	if (kstrtol(buf, 10, &temp) < 0)
-		return -EINVAL;
-
-	mutex_lock(&priv->access_lock);
 	/* HW works in range -64C to +127.937C */
 	temp = clamp_val(temp, priv->event_min, 127937);
 	ret = stts751_set_temp_reg16(priv, temp,
 				     STTS751_REG_HLIM_H, STTS751_REG_HLIM_L);
 	if (ret)
-		goto exit;
+		return ret;
 
 	dev_dbg(&priv->client->dev, "setting event max %ld", temp);
 	priv->event_max = temp;
-	ret = count;
-exit:
-	mutex_unlock(&priv->access_lock);
-	return ret;
-}
-
-static ssize_t min_show(struct device *dev, struct device_attribute *attr,
-			char *buf)
-{
-	struct stts751_priv *priv = dev_get_drvdata(dev);
-
-	return sysfs_emit(buf, "%d\n", priv->event_min);
+	return 0;
 }
 
-static ssize_t min_store(struct device *dev, struct device_attribute *attr,
-			 const char *buf, size_t count)
+static int stts751_write_min(struct stts751_priv *priv, long temp)
 {
 	int ret;
-	long temp;
-	struct stts751_priv *priv = dev_get_drvdata(dev);
 
-	if (kstrtol(buf, 10, &temp) < 0)
-		return -EINVAL;
-
-	mutex_lock(&priv->access_lock);
 	/* HW works in range -64C to +127.937C */
 	temp = clamp_val(temp, -64000, priv->event_max);
 	ret = stts751_set_temp_reg16(priv, temp,
 				     STTS751_REG_LLIM_H, STTS751_REG_LLIM_L);
 	if (ret)
-		goto exit;
+		return ret;
 
 	dev_dbg(&priv->client->dev, "setting event min %ld", temp);
 	priv->event_min = temp;
-	ret = count;
-exit:
-	mutex_unlock(&priv->access_lock);
-	return ret;
-}
-
-static ssize_t interval_show(struct device *dev,
-			     struct device_attribute *attr, char *buf)
-{
-	struct stts751_priv *priv = dev_get_drvdata(dev);
-
-	return sysfs_emit(buf, "%d\n",
-			  stts751_intervals[priv->interval]);
+	return 0;
 }
 
-static ssize_t interval_store(struct device *dev,
-			      struct device_attribute *attr, const char *buf,
-			      size_t count)
+static int stts751_write_interval(struct stts751_priv *priv, long val)
 {
-	unsigned long val;
 	int idx;
-	int ret = count;
-	struct stts751_priv *priv = dev_get_drvdata(dev);
+	int ret;
 
-	if (kstrtoul(buf, 10, &val) < 0)
+	if (val < 0)
 		return -EINVAL;
 
 	idx = find_closest_descending(val, stts751_intervals,
 				      ARRAY_SIZE(stts751_intervals));
 
-	dev_dbg(&priv->client->dev, "setting interval. req:%lu, idx: %d, val: %d",
+	dev_dbg(&priv->client->dev, "setting interval. req:%ld, idx: %d, val: %d",
 		val, idx, stts751_intervals[idx]);
 
-	mutex_lock(&priv->access_lock);
 	if (priv->interval == idx)
-		goto exit;
+		return 0;
 
 	/*
 	 * In early development stages I've become suspicious about the chip
@@ -626,25 +528,77 @@ static ssize_t interval_store(struct device *dev,
 		priv->interval = idx;
 		ret = stts751_adjust_resolution(priv);
 		if (ret)
-			goto exit;
+			return ret;
 	}
 
 	ret = i2c_smbus_write_byte_data(priv->client, STTS751_REG_RATE, idx);
 	if (ret)
-		goto exit;
+		return ret;
 	/* slow down: modify convrate, then raise resolution */
 	if (priv->interval != idx) {
 		dev_dbg(&priv->client->dev, "modify convrate, then raise resolution");
 		priv->interval = idx;
 		ret = stts751_adjust_resolution(priv);
 		if (ret)
-			goto exit;
+			return ret;
 	}
-	ret = count;
-exit:
-	mutex_unlock(&priv->access_lock);
 
-	return ret;
+	return 0;
+}
+
+static int stts751_write(struct device *dev, enum hwmon_sensor_types type,
+			 u32 attr, int channel, long val)
+{
+	struct stts751_priv *priv = dev_get_drvdata(dev);
+
+	switch (type) {
+	case hwmon_chip:
+		if (attr != hwmon_chip_update_interval)
+			return -EOPNOTSUPP;
+		return stts751_write_interval(priv, val);
+	case hwmon_temp:
+		switch (attr) {
+		case hwmon_temp_min:
+			return stts751_write_min(priv, val);
+		case hwmon_temp_max:
+			return stts751_write_max(priv, val);
+		case hwmon_temp_crit:
+			return stts751_write_therm(priv, val);
+		case hwmon_temp_crit_hyst:
+			return stts751_write_hyst(priv, val);
+		default:
+			return -EOPNOTSUPP;
+		}
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static umode_t stts751_is_visible(const void *data,
+				  enum hwmon_sensor_types type,
+				  u32 attr, int channel)
+{
+	switch (type) {
+	case hwmon_chip:
+		return attr == hwmon_chip_update_interval ? 0644 : 0;
+	case hwmon_temp:
+		switch (attr) {
+		case hwmon_temp_input:
+		case hwmon_temp_min_alarm:
+		case hwmon_temp_max_alarm:
+		case hwmon_temp_crit_alarm:
+			return 0444;
+		case hwmon_temp_min:
+		case hwmon_temp_max:
+		case hwmon_temp_crit:
+		case hwmon_temp_crit_hyst:
+			return 0644;
+		default:
+			return 0;
+		}
+	default:
+		return 0;
+	}
 }
 
 static int stts751_detect(struct i2c_client *new_client,
@@ -739,29 +693,26 @@ static int stts751_read_chip_config(struct stts751_priv *priv)
 	return 0;
 }
 
-static SENSOR_DEVICE_ATTR_RO(temp1_input, input, 0);
-static SENSOR_DEVICE_ATTR_RW(temp1_min, min, 0);
-static SENSOR_DEVICE_ATTR_RW(temp1_max, max, 0);
-static SENSOR_DEVICE_ATTR_RO(temp1_min_alarm, min_alarm, 0);
-static SENSOR_DEVICE_ATTR_RO(temp1_max_alarm, max_alarm, 0);
-static SENSOR_DEVICE_ATTR_RW(temp1_crit, therm, 0);
-static SENSOR_DEVICE_ATTR_RW(temp1_crit_hyst, hyst, 0);
-static SENSOR_DEVICE_ATTR_RO(temp1_crit_alarm, therm_trip, 0);
-static SENSOR_DEVICE_ATTR_RW(update_interval, interval, 0);
-
-static struct attribute *stts751_attrs[] = {
-	&sensor_dev_attr_temp1_input.dev_attr.attr,
-	&sensor_dev_attr_temp1_min.dev_attr.attr,
-	&sensor_dev_attr_temp1_max.dev_attr.attr,
-	&sensor_dev_attr_temp1_min_alarm.dev_attr.attr,
-	&sensor_dev_attr_temp1_max_alarm.dev_attr.attr,
-	&sensor_dev_attr_temp1_crit.dev_attr.attr,
-	&sensor_dev_attr_temp1_crit_hyst.dev_attr.attr,
-	&sensor_dev_attr_temp1_crit_alarm.dev_attr.attr,
-	&sensor_dev_attr_update_interval.dev_attr.attr,
+static const struct hwmon_channel_info * const stts751_info[] = {
+	HWMON_CHANNEL_INFO(chip, HWMON_C_UPDATE_INTERVAL),
+	HWMON_CHANNEL_INFO(temp,
+			   HWMON_T_INPUT | HWMON_T_MIN | HWMON_T_MAX |
+			   HWMON_T_MIN_ALARM | HWMON_T_MAX_ALARM |
+			   HWMON_T_CRIT | HWMON_T_CRIT_HYST |
+			   HWMON_T_CRIT_ALARM),
 	NULL
 };
-ATTRIBUTE_GROUPS(stts751);
+
+static const struct hwmon_ops stts751_hwmon_ops = {
+	.is_visible = stts751_is_visible,
+	.read = stts751_read,
+	.write = stts751_write,
+};
+
+static const struct hwmon_chip_info stts751_chip_info = {
+	.ops = &stts751_hwmon_ops,
+	.info = stts751_info,
+};
 
 static int stts751_probe(struct i2c_client *client)
 {
@@ -778,7 +729,6 @@ static int stts751_probe(struct i2c_client *client)
 	priv->notify_max = true;
 	priv->notify_min = true;
 	i2c_set_clientdata(client, priv);
-	mutex_init(&priv->access_lock);
 
 	if (device_property_present(&client->dev,
 				    "smbus-timeout-disable")) {
@@ -808,9 +758,10 @@ static int stts751_probe(struct i2c_client *client)
 	if (ret)
 		return ret;
 
-	priv->dev = devm_hwmon_device_register_with_groups(&client->dev,
-							client->name, priv,
-							stts751_groups);
+	priv->dev = devm_hwmon_device_register_with_info(&client->dev,
+							 client->name, priv,
+							 &stts751_chip_info,
+							 NULL);
 	return PTR_ERR_OR_ZERO(priv->dev);
 }
 
-- 
2.53.0

