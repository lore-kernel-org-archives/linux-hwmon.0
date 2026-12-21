Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848550;
	b=fUQMWk7/F4gkHLtLNychtZXHqi7JTf5/LnZAcW0ed9MwGnpZQuUBl+bQekbvRlh0J3bJ
	 Dnb7oj6Zj/mGHFe+gFR+wZIV/tMMMz8CU8z/iaaTLxMUT346OtbrnSJmpOZjaaGpNhdzX
	 +I+ULlTEExpH1iYF579CPWWucTP9GmjRBY457okmxGPcQjtqyP9HCN9yu6mmhZKMIXwZf
	 zn0ZveDh7NX7no2eUdoik9LcjnHKTSJE5N/JgMdhUXHeYeqNx1ZhXwdKnYNkpwOwYiK2Y
	 98m2P0YwEXFCdpDvjcNfdbeda26eLrrnn+mfXEXkpwiUmc1Mk7qLwRVEm12D+/T3iRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rD5OrxOcheguMl9QQSQocSIjDyDWbmMiqs+KKp4v5Sg=;
	b=0piMY+DUhc0Uey4gcz1VZe0CRxHqxkI3ftwZKkgbi7XUi5FHLUyThfao2iluoXGUjMCy
	 NB4T93RB4yzLC7QHY8PaQKUVaoWZ9Nq82cnjm4mLOFCXA4pcxfOsxhY8nQlAwd7jjvJWB
	 ZITyMy5jvkS3Z6DrcD8lKXIbBqYB3TuejpV99wa7Xy4w5/24Ey36PL7mf4ujxobazQADC
	 tMDIerxwzYGae7gZXtYbRgFyfqIJSRNGkARWOYKdIBFMYzJSc+n5+2qGDeWwJsfYmlSgo
	 dLbqVlFemdqOvUUe2oQVIQ43ZO+kL5jFYnzuflKaPw1GNJBH/LFN0KH7c4E4ZtxeX3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ewz+ZnZm;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C164606A334
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 10:22:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C164606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ewz+ZnZm
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso7080315e9.1
        for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 02:22:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848548; x=1798453348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rD5OrxOcheguMl9QQSQocSIjDyDWbmMiqs+KKp4v5Sg=;
        b=Ewz+ZnZmihEjypPaY843qEkwduWfAkbTJ/xFPKCg0AO0fK5T3Ki3/V1TSBFraoUN/P
         zG1XCRCusKGxeFiErWaIquClOSBrL7EdJHAjwgtBVa1nluwh7PAxTM0qMlu/QAoABw5t
         wv4lE58dUtBJ9I8MEWvlg3xz2zALjN+3Vo0Fwg4/J6/6xmYzA5B+cB9Ri0GN9TWYuHDU
         Hkly6Y2KWeZnIrwttMSP7Fq7Rwk6Hd9XXUdP4wLXjf/mgaZOnr/J9/cpn49QMW1goA7j
         JijDe+MCnx8pV2VdrXBh9TaKD+h4Djl9S3RM/huGayy7glXteq2hijcHZHFOm/4B9JTf
         Mplg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848548; x=1798453348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rD5OrxOcheguMl9QQSQocSIjDyDWbmMiqs+KKp4v5Sg=;
        b=Q7J2DS+W3RtplREU25jJkrg5xt0i/2ek24Uzb5Tl0iVqlo52F8kTTXDuE4snPE7ZwH
         Md++cUJAFSRrDZ3JpzgbPcYn3USREPp/rX5ha4xBD3w+1Y3B/e6ukMAr6NCJjK3pNbgF
         dBDOhGFhp4BRUvNBxRDg7aptBzgvTkMJPZHeHXjomKF6FYfiuhI0jYST2dqYH25JE11H
         +FUHsMJq9WlgM8pZLyYTx5EJA9E4Sp28+gDMUIPCzT87Da/KywQOS1CkYMsPizGuJsT7
         o5IUz21LM3upDEXNPNeftftt7UfPGYImgw/mzm6QEwuHGvIOTviJVCFfG0W1RgVAxiM3
         HRkQ==
X-Gm-Message-State: AB4q+uHQZHT0WchgUT3xJ710zb7NtR4iY0H3iqFskOWs3mk+a73XiSiY
	uWh+kErsj+L7lDmUA8ZYiMG28IDTsUMmlpSjCwmLiX3lBPIuQh0KQGX3OqPkwGz7
X-Gm-Gg: AZFdTZccgU10CHZWR8FpJAnBtd0xJhmXSEvK9KSxeFDd+m20Jt1TYW12oWbEZb4I9bG
	zATnXH00VKEMqz4sbNWblRVeHIBgiLOKGZBb4WV2Skgf1SFUoY7lmZqExrCR7KlJdcFkEQBAgGO
	kPozDw8t049aiD8JPM8OLtEdY7ZJHx+AVptKmy683K8hcYI7MfGXER/A2VHLlW+Qee34s3on9ZD
	st3uk8nHYy6wX0T0BD6+HpEj3pRBOWbpH6A0it5FRs7wxqBqOMBQ+eb0R78o/JDYklqId32rUGP
	qSU5KHmKHvU/cFe971QFxdOwY8fgN3o8GswfgrtnCJl6GjpgKRCrV3y0gERnUWeiY/cyz9teQ0w
	2Q+4Z2RX715EUtOwQYtRgZtY1dmkrezBpiyN2JZtcZyU9y91aaRD2GCcGsURq7ZA8glh5gls2Ck
	e8Ro3lldY8y0dBy1vOFo7gAoO52HQOkOrWs2b4FhhNW++iJkwUPrgjg+qgN0JMSOY8JESesVOIr
	vWt7ozqd3A1GM5Hma+T+agLtufbr9s7V9Hh3+yOZo6XMXN5ZH8eFzAiQ+JOHqtD1qhIMRdDcMdW
	Plds1a0dWRGdRRv12KQBiSXOT3Go6ycRTIrDDYkIITij3OLV6wj+Eqs7Iz+hSaaNQTfbnkR684M
	DBAd2JMzWq1AACucxfrywYZYv6/Og502V
X-Received: by 2002:a05:600c:64c8:b0:4bd:c099:7cba with SMTP id 5b1f17b1804b1-4bdc0997d87mr56483785e9.31.1797848548520;
        Mon, 21 Dec 2026 02:22:28 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm97838085e9.10.2026.12.21.02.22.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:22:28 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org
Subject: [PATCH 02/14] hwmon: (tc74) Convert to hwmon_device_register_with_info()
Date: Mon, 21 Dec 2026 10:22:13 +0000
Message-ID: <20261221102225.3299763-3-killallthehumans@gmail.com>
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

Register temp1_input through the hwmon_device_register_with_info() API
instead of the driver's own sysfs attribute.

The hwmon core serializes the read callback, which covers the register
cache update that the driver's own mutex protected, so drop the mutex.

The attribute name, permissions and value do not change.

Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---

Notes:
    Not tested on real hardware, I don't have a TC74.
    
    Tested in QEMU with i2c-stub:
    
    - module-test.sh tc74 passes before and after this patch. I wrote a script for it:
      https://github.com/groeck/module-tests/pull/3
    
    - I also dumped every attribute before and after the patch and wrote a
      set of values to each writable one. The results are identical.

 drivers/hwmon/tc74.c | 107 +++++++++++++++++++++----------------------
 1 file changed, 53 insertions(+), 54 deletions(-)

diff --git a/drivers/hwmon/tc74.c b/drivers/hwmon/tc74.c
index bd3b21f27e..c56c8ab421 100644
--- a/drivers/hwmon/tc74.c
+++ b/drivers/hwmon/tc74.c
@@ -13,13 +13,10 @@
 #include <linux/bitops.h>
 #include <linux/err.h>
 #include <linux/hwmon.h>
-#include <linux/hwmon-sysfs.h>
 #include <linux/i2c.h>
 #include <linux/ktime.h>
 #include <linux/module.h>
-#include <linux/mutex.h>
 #include <linux/slab.h>
-#include <linux/sysfs.h>
 
 /* TC74 registers */
 #define TC74_REG_TEMP		0x00
@@ -27,81 +24,84 @@
 
 struct tc74_data {
 	struct i2c_client	*client;
-	struct mutex		lock;	/* atomic read data updates */
 	bool			valid;	/* validity of fields below */
 	ktime_t			next_update;	/* Next update time */
 	s8			temp_input;	/* Temp value in dC */
 };
 
-static int tc74_update_device(struct device *dev)
+static int tc74_update_device(struct tc74_data *data)
 {
-	struct tc74_data *data = dev_get_drvdata(dev);
 	struct i2c_client *client = data->client;
-	int ret;
-
-	ret = mutex_lock_interruptible(&data->lock);
-	if (ret)
-		return ret;
+	s32 value;
 
-	if (!data->valid || ktime_after(ktime_get(), data->next_update)) {
-		s32 value;
+	if (data->valid && !ktime_after(ktime_get(), data->next_update))
+		return 0;
 
-		value = i2c_smbus_read_byte_data(client, TC74_REG_CONFIG);
-		if (value < 0) {
-			dev_dbg(&client->dev, "TC74_REG_CONFIG read err %d\n",
-				(int)value);
-
-			ret = value;
-			goto ret_unlock;
-		}
-
-		if (!(value & BIT(6))) {
-			/* not ready yet */
-
-			ret = -EAGAIN;
-			goto ret_unlock;
-		}
-
-		value = i2c_smbus_read_byte_data(client, TC74_REG_TEMP);
-		if (value < 0) {
-			dev_dbg(&client->dev, "TC74_REG_TEMP read err %d\n",
-				(int)value);
+	value = i2c_smbus_read_byte_data(client, TC74_REG_CONFIG);
+	if (value < 0) {
+		dev_dbg(&client->dev, "TC74_REG_CONFIG read err %d\n",
+			(int)value);
+		return value;
+	}
 
-			ret = value;
-			goto ret_unlock;
-		}
+	if (!(value & BIT(6))) {
+		/* not ready yet */
+		return -EAGAIN;
+	}
 
-		data->temp_input = value;
-		data->next_update = ktime_add_ms(ktime_get(), 250);
-		data->valid = true;
+	value = i2c_smbus_read_byte_data(client, TC74_REG_TEMP);
+	if (value < 0) {
+		dev_dbg(&client->dev, "TC74_REG_TEMP read err %d\n",
+			(int)value);
+		return value;
 	}
 
-ret_unlock:
-	mutex_unlock(&data->lock);
+	data->temp_input = value;
+	data->next_update = ktime_add_ms(ktime_get(), 250);
+	data->valid = true;
 
-	return ret;
+	return 0;
 }
 
-static ssize_t temp_input_show(struct device *dev,
-			       struct device_attribute *attr, char *buf)
+static int tc74_read(struct device *dev, enum hwmon_sensor_types type,
+		     u32 attr, int channel, long *val)
 {
 	struct tc74_data *data = dev_get_drvdata(dev);
 	int ret;
 
-	ret = tc74_update_device(dev);
+	if (type != hwmon_temp || attr != hwmon_temp_input)
+		return -EOPNOTSUPP;
+
+	ret = tc74_update_device(data);
 	if (ret)
 		return ret;
 
-	return sysfs_emit(buf, "%d\n", data->temp_input * 1000);
+	*val = data->temp_input * 1000;
+	return 0;
 }
-static SENSOR_DEVICE_ATTR_RO(temp1_input, temp_input, 0);
 
-static struct attribute *tc74_attrs[] = {
-	&sensor_dev_attr_temp1_input.dev_attr.attr,
+static umode_t tc74_is_visible(const void *data, enum hwmon_sensor_types type,
+			       u32 attr, int channel)
+{
+	if (type == hwmon_temp && attr == hwmon_temp_input)
+		return 0444;
+	return 0;
+}
+
+static const struct hwmon_channel_info * const tc74_info[] = {
+	HWMON_CHANNEL_INFO(temp, HWMON_T_INPUT),
 	NULL
 };
 
-ATTRIBUTE_GROUPS(tc74);
+static const struct hwmon_ops tc74_hwmon_ops = {
+	.is_visible = tc74_is_visible,
+	.read = tc74_read,
+};
+
+static const struct hwmon_chip_info tc74_chip_info = {
+	.ops = &tc74_hwmon_ops,
+	.info = tc74_info,
+};
 
 static int tc74_probe(struct i2c_client *client)
 {
@@ -118,7 +118,6 @@ static int tc74_probe(struct i2c_client *client)
 		return -ENOMEM;
 
 	data->client = client;
-	mutex_init(&data->lock);
 
 	/* Make sure the chip is powered up. */
 	conf = i2c_smbus_read_byte_data(client, TC74_REG_CONFIG);
@@ -144,9 +143,9 @@ static int tc74_probe(struct i2c_client *client)
 			dev_warn(dev, "unable to disable STANDBY\n");
 	}
 
-	hwmon_dev = devm_hwmon_device_register_with_groups(dev,
-							   client->name,
-							   data, tc74_groups);
+	hwmon_dev = devm_hwmon_device_register_with_info(dev, client->name,
+							 data, &tc74_chip_info,
+							 NULL);
 	return PTR_ERR_OR_ZERO(hwmon_dev);
 }
 
-- 
2.53.0

