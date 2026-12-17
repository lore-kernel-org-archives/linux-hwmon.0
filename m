Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493395;
	b=kBHMboqcflIT8Eedee2D4VPDeE5G6pV5hAjOgq1yIrHPAXnnOZTZ5QORHs0jZzr8UfHo
	 fI7/YzE3hwKE4uvjfBvT9Lh02WXwzf1pu0kHB6Jd5j7AgpWFf0klsWQd/qjPXGL6o9jka
	 TKZuNPtScTvJFpovRrF6UIQ1Ng+kCXaKC7mcM8b4JJRAEQxgvRKIDZ65nVvp7kFbQilfB
	 RujVAmxwoz2GF3Oryl8wfut1fipfHzmClcLjOdQDlQy4oQdOsTCBIu75k3yQTr1Z33BAk
	 5R9zTvsS9Pe9cHhHKkEtGP42LK0nhMLs2OZFnHiQd9G3sUgojX177jLYqC5XT3rczyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F83wd0Hi+NXZYS85/YK9jOcCQ6YMGSERDFp/UZjaOv8=;
	b=STGm6NuyC/ZmeMyms+1wYpIwWGFhnO3rpac2ZCaUBscH88Toj2dQs003sr+lyr7M9Lvk
	 m2jLMocAJdzrWcBHWOihIO12Bm/IsQok9uDF49CA+zzTnvTA8XCC5nbIzEvs5QRB//U6Q
	 QLgm3U3BgI1ns3ji07lCc0yGJv8k8BvthE9q47H4PJ7aejalFmVDEBNQrwMWDgXxtcskI
	 K1mwuegjSL+REUAh7xY/QwZUHVHatO5e3g3CSYh9AVHh+hRzbqyNa/+pSRjpuE80yQZ8r
	 G3HF6WOc9l5QcAR/TLe2QOtDyFLEMdIz0715OSV52i+QMDFr8RNz9JXPyFfAgngYmSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TqooyLmJ;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0CE7606A32D
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 07:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0CE7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TqooyLmJ
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a42b34e930so296452f8f.2
        for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 23:43:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493393; x=1798098193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F83wd0Hi+NXZYS85/YK9jOcCQ6YMGSERDFp/UZjaOv8=;
        b=TqooyLmJ2huJOUXJUFX6jSGmyWoHRkBCt9mzAG0r/K0rKOIHWFweM/RbOPZCa/PVV7
         nsxhZz+0K6unMZ5jM1rIsy/PUpktDVubx5pC6jrsMnzpT/1NaVcWbhgJcB/VmsEIsF7m
         P0Td/tY+vOSPnZRC/APtFZOPbYsBTZmeXMq4ZQy1EINIM8O5IW60R39w9Fb7MijUxv1O
         qLzyzdv1jNgeO2ZpNq/RrEME3ItRNBMlx65vt4IuvhLB+4MkML0qPgyZHXYPfXcwKE4I
         eF3C4/sKf5F3DRvSRO6zbuOdKJSqQb0a6wbVlClSmeSn5hPDveLY1qH5eGhJXRP4+DP6
         I+nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493393; x=1798098193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F83wd0Hi+NXZYS85/YK9jOcCQ6YMGSERDFp/UZjaOv8=;
        b=gTMn7jtg1SwgyhJhFXlMGiwbFHAtq5mfxflrR3PydPX0K8f58CaiY41wojfU1d4P44
         TgMlMFZ1d4S72cac+QfLEt7DxN93myyQEkKzbPleSLASlbUye5kQSvVV8MxkUNTbMs7V
         rLTzIgomZVuKCqoQQoeCBM/21Qf1cNlvEI/+eIRrwLIh2Csk1VbFEyD3SPyHCfGUI4Jl
         /1y6DSm9pfebWYI6JLasYTbqb5/H58+aL1gOsPxGSSRhyh4VSz5bvSO86SoeicRmYRQA
         KuJ6DvFRmgxqxg7fMuuQ0Ns8WQWGu3XEQoCve6nPfQcGU5BH4I+eHRjwq03aGLf3NnwR
         8tNw==
X-Gm-Message-State: AB4q+uHcJa7h1evHH17CskwkCD1xlB0SoMXh3LtTtbSRQcadJE1+sIGk
	/e+R2RZHvGnv0Kj+pT0FcRkt7LALP8KMMGUSqmVZVJji3ivT6mURuz3q
X-Gm-Gg: AZFdTZd03kDG6IioM4KJW2w0nf4GDad1aURWnpff9DetjNJ4dQyg69ZrDWZIpGdxHf0
	7aUN5ltRrGHaBtqA81Q1dewvtnQ5ymvhJUiLyaEn6jQcIKd88mV7sqotpsbMV1pXe6+ZhQDjwKv
	VNlW1VAJzRO6z0bKGQ7b9sen+tlGsxY7UGgAE6vElyhhZcGrLelPP+MxionfsIFWgJm969OimOT
	QnXhTntDZdNNAvQgYlBWvoAVT0rfCuto9ra58cu2BiDbVpORKqWpPwEfT6bS7iYzcg05GB+Rvlx
	SVysYyToE2z7wA5HPaB2er8OOi7JiTiY6BqEQfAmGoErbh4dRk8m8RqNVM9acE4betArxmb4WTA
	/DA6/WnKn49S7rfAIdhkjPEh2Ee5URlIL21N77Htc0pr/zFfy3LfTQAOkGzRdd7oDPPd0pfILvS
	KqUlbge1wgyOm19TXhORbayyVlyo84hC8BJ58zMO231JW6o6JITlRQe+E7hWVb6aH8/drK1/nKY
	AIzuvke/6/Lw8xj++mDq6WKWSPOS3rrtvRHBTNwCwwXgqMpuLsg3QE/cF0psCHO+752JoGpksaU
	4dWtfvEp5UfgtRgqZ3AQal0vKIg0/NK+v3xrKWgRXozJnpkiRMHtNgwQjLC/XWJMkegxYcBAS7w
	ZoYTNFAlvVUar2fnbwDBDOAGm6YmMetA=
X-Received: by 2002:a5d:584e:0:b0:4eb:ef33:8fec with SMTP id ffacd0b85a97d-4ec1d79c5aemr1692021f8f.15.1797493393071;
        Wed, 16 Dec 2026 23:43:13 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e5fsm11463217f8f.38.2026.12.16.23.43.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:43:12 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: linux@roeck-us.net
Cc: linux-hwmon@vger.kernel.org,
	Darren Horrocks <killallthehumans@gmail.com>
Subject: [PATCH v2 1/3] hwmon: (nct6683) Convert to hwmon_device_register_with_info()
Date: Thu, 17 Dec 2026 07:42:40 +0000
Message-ID: <20261217074242.189824-2-killallthehumans@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217074242.189824-1-killallthehumans@gmail.com>
References: <20261217074242.189824-1-killallthehumans@gmail.com>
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

Register the voltage, fan and temperature attributes, beep_enable and
intrusion0_alarm through the hwmon_device_register_with_info() API
instead of the driver's own sysfs attribute templates.

The number of voltage, fan and temperature channels is only known at
runtime, so their channel information is allocated in probe, as the
attribute groups were before. The visibility rules are unchanged:
voltage and fan minimum limits, low temperature limits and temperature
hysteresis are hidden on Intel boards, and tempN_type is hidden if the
temperature source does not determine a sensor type.

The pwm attributes and the fan curves of the NCT6687D-R remain as an
extra attribute group for now.

The attribute names, permissions and values do not change.

Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---
 drivers/hwmon/nct6683.c | 609 ++++++++++++++++++++--------------------
 1 file changed, 297 insertions(+), 312 deletions(-)

diff --git a/drivers/hwmon/nct6683.c b/drivers/hwmon/nct6683.c
index 13f4de3054..14b3d5e8f2 100644
--- a/drivers/hwmon/nct6683.c
+++ b/drivers/hwmon/nct6683.c
@@ -357,7 +357,9 @@ struct nct6683_data {
 	u16 customer_id;
 
 	struct device *hwmon_dev;
-	const struct attribute_group *groups[6];
+	const struct attribute_group *groups[2];
+	const struct hwmon_channel_info *info[6];
+	struct hwmon_chip_info chip_info;
 
 	int temp_num;			/* number of temperature attributes */
 	u8 temp_index[NCT6683_NUM_REG_MON];
@@ -712,181 +714,6 @@ static struct nct6683_data *nct6683_update_device(struct device *dev)
 	return data;
 }
 
-/*
- * Sysfs callback functions
- */
-static ssize_t
-show_in_label(struct device *dev, struct device_attribute *attr, char *buf)
-{
-	struct sensor_device_attribute *sattr = to_sensor_dev_attr(attr);
-	struct nct6683_data *data = nct6683_update_device(dev);
-	int nr = sattr->index;
-
-	return sprintf(buf, "%s\n", nct6683_mon_label[data->in_src[nr]]);
-}
-
-static ssize_t
-show_in_reg(struct device *dev, struct device_attribute *attr, char *buf)
-{
-	struct sensor_device_attribute_2 *sattr = to_sensor_dev_attr_2(attr);
-	struct nct6683_data *data = nct6683_update_device(dev);
-	int index = sattr->index;
-	int nr = sattr->nr;
-
-	return sprintf(buf, "%ld\n",
-		       in_from_reg(data->in[index][nr]));
-}
-
-static umode_t nct6683_in_is_visible(struct kobject *kobj,
-				     struct attribute *attr, int index)
-{
-	struct device *dev = kobj_to_dev(kobj);
-	struct nct6683_data *data = dev_get_drvdata(dev);
-	int nr = index % 4;	/* attribute */
-
-	/*
-	 * Voltage limits exist for Intel boards,
-	 * but register location and encoding is unknown
-	 */
-	if ((nr == 2 || nr == 3) &&
-	    data->customer_id == NCT6683_CUSTOMER_ID_INTEL)
-		return 0;
-
-	return attr->mode;
-}
-
-SENSOR_TEMPLATE(in_label, "in%d_label", S_IRUGO, show_in_label, NULL, 0);
-SENSOR_TEMPLATE_2(in_input, "in%d_input", S_IRUGO, show_in_reg, NULL, 0, 0);
-SENSOR_TEMPLATE_2(in_min, "in%d_min", S_IRUGO, show_in_reg, NULL, 0, 1);
-SENSOR_TEMPLATE_2(in_max, "in%d_max", S_IRUGO, show_in_reg, NULL, 0, 2);
-
-static struct sensor_device_template *nct6683_attributes_in_template[] = {
-	&sensor_dev_template_in_label,
-	&sensor_dev_template_in_input,
-	&sensor_dev_template_in_min,
-	&sensor_dev_template_in_max,
-	NULL
-};
-
-static const struct sensor_template_group nct6683_in_template_group = {
-	.templates = nct6683_attributes_in_template,
-	.is_visible = nct6683_in_is_visible,
-};
-
-static ssize_t
-show_fan(struct device *dev, struct device_attribute *attr, char *buf)
-{
-	struct sensor_device_attribute *sattr = to_sensor_dev_attr(attr);
-	struct nct6683_data *data = nct6683_update_device(dev);
-
-	return sprintf(buf, "%d\n", data->rpm[sattr->index]);
-}
-
-static ssize_t
-show_fan_min(struct device *dev, struct device_attribute *attr, char *buf)
-{
-	struct nct6683_data *data = nct6683_update_device(dev);
-	struct sensor_device_attribute *sattr = to_sensor_dev_attr(attr);
-	int nr = sattr->index;
-
-	return sprintf(buf, "%d\n", data->fan_min[nr]);
-}
-
-static ssize_t
-show_fan_pulses(struct device *dev, struct device_attribute *attr, char *buf)
-{
-	struct sensor_device_attribute *sattr = to_sensor_dev_attr(attr);
-	struct nct6683_data *data = nct6683_update_device(dev);
-
-	return sprintf(buf, "%d\n",
-		       ((data->fanin_cfg[sattr->index] >> 5) & 0x03) + 1);
-}
-
-static umode_t nct6683_fan_is_visible(struct kobject *kobj,
-				      struct attribute *attr, int index)
-{
-	struct device *dev = kobj_to_dev(kobj);
-	struct nct6683_data *data = dev_get_drvdata(dev);
-	int fan = index / 3;	/* fan index */
-	int nr = index % 3;	/* attribute index */
-
-	if (!(data->have_fan & (1 << fan)))
-		return 0;
-
-	/*
-	 * Intel may have minimum fan speed limits,
-	 * but register location and encoding are unknown.
-	 */
-	if (nr == 2 && data->customer_id == NCT6683_CUSTOMER_ID_INTEL)
-		return 0;
-
-	return attr->mode;
-}
-
-SENSOR_TEMPLATE(fan_input, "fan%d_input", S_IRUGO, show_fan, NULL, 0);
-SENSOR_TEMPLATE(fan_pulses, "fan%d_pulses", S_IRUGO, show_fan_pulses, NULL, 0);
-SENSOR_TEMPLATE(fan_min, "fan%d_min", S_IRUGO, show_fan_min, NULL, 0);
-
-/*
- * nct6683_fan_is_visible uses the index into the following array
- * to determine if attributes should be created or not.
- * Any change in order or content must be matched.
- */
-static struct sensor_device_template *nct6683_attributes_fan_template[] = {
-	&sensor_dev_template_fan_input,
-	&sensor_dev_template_fan_pulses,
-	&sensor_dev_template_fan_min,
-	NULL
-};
-
-static const struct sensor_template_group nct6683_fan_template_group = {
-	.templates = nct6683_attributes_fan_template,
-	.is_visible = nct6683_fan_is_visible,
-	.base = 1,
-};
-
-static ssize_t
-show_temp_label(struct device *dev, struct device_attribute *attr, char *buf)
-{
-	struct sensor_device_attribute *sattr = to_sensor_dev_attr(attr);
-	struct nct6683_data *data = nct6683_update_device(dev);
-	int nr = sattr->index;
-
-	return sprintf(buf, "%s\n", nct6683_mon_label[data->temp_src[nr]]);
-}
-
-static ssize_t
-show_temp8(struct device *dev, struct device_attribute *attr, char *buf)
-{
-	struct sensor_device_attribute_2 *sattr = to_sensor_dev_attr_2(attr);
-	struct nct6683_data *data = nct6683_update_device(dev);
-	int index = sattr->index;
-	int nr = sattr->nr;
-
-	return sprintf(buf, "%d\n", data->temp[index][nr] * 1000);
-}
-
-static ssize_t
-show_temp_hyst(struct device *dev, struct device_attribute *attr, char *buf)
-{
-	struct sensor_device_attribute *sattr = to_sensor_dev_attr(attr);
-	struct nct6683_data *data = nct6683_update_device(dev);
-	int nr = sattr->index;
-	int temp = data->temp[1][nr] - data->temp[2][nr];
-
-	return sprintf(buf, "%d\n", temp * 1000);
-}
-
-static ssize_t
-show_temp16(struct device *dev, struct device_attribute *attr, char *buf)
-{
-	struct sensor_device_attribute *sattr = to_sensor_dev_attr(attr);
-	struct nct6683_data *data = nct6683_update_device(dev);
-	int index = sattr->index;
-
-	return sprintf(buf, "%d\n", (data->temp_in[index] / 128) * 500);
-}
-
 /*
  * Temperature sensor type is determined by temperature source
  * and can not be modified.
@@ -911,68 +738,6 @@ static int get_temp_type(u8 src)
 	return 0;
 }
 
-static ssize_t
-show_temp_type(struct device *dev, struct device_attribute *attr, char *buf)
-{
-	struct nct6683_data *data = nct6683_update_device(dev);
-	struct sensor_device_attribute *sattr = to_sensor_dev_attr(attr);
-	int nr = sattr->index;
-	return sprintf(buf, "%d\n", get_temp_type(data->temp_src[nr]));
-}
-
-static umode_t nct6683_temp_is_visible(struct kobject *kobj,
-				       struct attribute *attr, int index)
-{
-	struct device *dev = kobj_to_dev(kobj);
-	struct nct6683_data *data = dev_get_drvdata(dev);
-	int temp = index / 7;	/* temp index */
-	int nr = index % 7;	/* attribute index */
-
-	/*
-	 * Intel does not have low temperature limits or temperature hysteresis
-	 * registers, or at least register location and encoding is unknown.
-	 */
-	if ((nr == 2 || nr == 4) &&
-	    data->customer_id == NCT6683_CUSTOMER_ID_INTEL)
-		return 0;
-
-	if (nr == 6 && get_temp_type(data->temp_src[temp]) == 0)
-		return 0;				/* type */
-
-	return attr->mode;
-}
-
-SENSOR_TEMPLATE(temp_input, "temp%d_input", S_IRUGO, show_temp16, NULL, 0);
-SENSOR_TEMPLATE(temp_label, "temp%d_label", S_IRUGO, show_temp_label, NULL, 0);
-SENSOR_TEMPLATE_2(temp_min, "temp%d_min", S_IRUGO, show_temp8, NULL, 0, 0);
-SENSOR_TEMPLATE_2(temp_max, "temp%d_max", S_IRUGO, show_temp8, NULL, 0, 1);
-SENSOR_TEMPLATE(temp_max_hyst, "temp%d_max_hyst", S_IRUGO, show_temp_hyst, NULL,
-		0);
-SENSOR_TEMPLATE_2(temp_crit, "temp%d_crit", S_IRUGO, show_temp8, NULL, 0, 3);
-SENSOR_TEMPLATE(temp_type, "temp%d_type", S_IRUGO, show_temp_type, NULL, 0);
-
-/*
- * nct6683_temp_is_visible uses the index into the following array
- * to determine if attributes should be created or not.
- * Any change in order or content must be matched.
- */
-static struct sensor_device_template *nct6683_attributes_temp_template[] = {
-	&sensor_dev_template_temp_input,
-	&sensor_dev_template_temp_label,
-	&sensor_dev_template_temp_min,		/* 2 */
-	&sensor_dev_template_temp_max,		/* 3 */
-	&sensor_dev_template_temp_max_hyst,	/* 4 */
-	&sensor_dev_template_temp_crit,		/* 5 */
-	&sensor_dev_template_temp_type,		/* 6 */
-	NULL
-};
-
-static const struct sensor_template_group nct6683_temp_template_group = {
-	.templates = nct6683_attributes_temp_template,
-	.is_visible = nct6683_temp_is_visible,
-	.base = 1,
-};
-
 static u16 nct6683_mode_reg(int ch)
 {
 	return ch < 8 ? NCT6683_REG_FAN_MODE : NCT6687DR_REG_FAN_MODE_SYS;
@@ -1722,10 +1487,8 @@ static const struct sensor_template_group nct6683_pwm_template_group = {
 	.base = 1,
 };
 
-static ssize_t
-beep_enable_show(struct device *dev, struct device_attribute *attr, char *buf)
+static int nct6683_beep_read(struct nct6683_data *data, long *val)
 {
-	struct nct6683_data *data = dev_get_drvdata(dev);
 	int ret;
 	u8 reg;
 
@@ -1738,34 +1501,25 @@ beep_enable_show(struct device *dev, struct device_attribute *attr, char *buf)
 	reg = superio_inb(data->sioreg, NCT6683_REG_CR_BEEP);
 	superio_exit(data->sioreg);
 
-	mutex_unlock(&data->update_lock);
-
-	return sprintf(buf, "%u\n", !!(reg & NCT6683_CR_BEEP_MASK));
-
+	*val = !!(reg & NCT6683_CR_BEEP_MASK);
 error:
 	mutex_unlock(&data->update_lock);
 	return ret;
 }
 
-static ssize_t
-beep_enable_store(struct device *dev, struct device_attribute *attr,
-		  const char *buf, size_t count)
+static int nct6683_beep_write(struct nct6683_data *data, long val)
 {
-	struct nct6683_data *data = dev_get_drvdata(dev);
-	unsigned long val;
-	u8 reg;
 	int ret;
+	u8 reg;
 
-	if (kstrtoul(buf, 10, &val) || (val != 0 && val != 1))
+	if (val != 0 && val != 1)
 		return -EINVAL;
 
 	mutex_lock(&data->update_lock);
 
 	ret = superio_enter(data->sioreg);
-	if (ret) {
-		count = ret;
+	if (ret)
 		goto error;
-	}
 
 	superio_select(data->sioreg, NCT6683_LD_HWM);
 	reg = superio_inb(data->sioreg, NCT6683_REG_CR_BEEP);
@@ -1777,16 +1531,13 @@ beep_enable_store(struct device *dev, struct device_attribute *attr,
 	superio_exit(data->sioreg);
 error:
 	mutex_unlock(&data->update_lock);
-	return count;
+	return ret;
 }
 
 /* Case open detection */
 
-static ssize_t
-intrusion0_alarm_show(struct device *dev, struct device_attribute *attr,
-		      char *buf)
+static int nct6683_intrusion_read(struct nct6683_data *data, long *val)
 {
-	struct nct6683_data *data = dev_get_drvdata(dev);
 	int ret;
 	u8 reg;
 
@@ -1799,25 +1550,18 @@ intrusion0_alarm_show(struct device *dev, struct device_attribute *attr,
 	reg = superio_inb(data->sioreg, NCT6683_REG_CR_CASEOPEN);
 	superio_exit(data->sioreg);
 
-	mutex_unlock(&data->update_lock);
-
-	return sprintf(buf, "%u\n", !(reg & NCT6683_CR_CASEOPEN_MASK));
-
+	*val = !(reg & NCT6683_CR_CASEOPEN_MASK);
 error:
 	mutex_unlock(&data->update_lock);
 	return ret;
 }
 
-static ssize_t
-intrusion0_alarm_store(struct device *dev, struct device_attribute *attr,
-		       const char *buf, size_t count)
+static int nct6683_intrusion_write(struct nct6683_data *data, long val)
 {
-	struct nct6683_data *data = dev_get_drvdata(dev);
-	unsigned long val;
-	u8 reg;
 	int ret;
+	u8 reg;
 
-	if (kstrtoul(buf, 10, &val) || val != 0)
+	if (val != 0)
 		return -EINVAL;
 
 	mutex_lock(&data->update_lock);
@@ -1828,10 +1572,8 @@ intrusion0_alarm_store(struct device *dev, struct device_attribute *attr,
 	 */
 
 	ret = superio_enter(data->sioreg);
-	if (ret) {
-		count = ret;
+	if (ret)
 		goto error;
-	}
 
 	superio_select(data->sioreg, NCT6683_LD_ACPI);
 	reg = superio_inb(data->sioreg, NCT6683_REG_CR_CASEOPEN);
@@ -1844,22 +1586,287 @@ intrusion0_alarm_store(struct device *dev, struct device_attribute *attr,
 	data->valid = false;	/* Force cache refresh */
 error:
 	mutex_unlock(&data->update_lock);
-	return count;
+	return ret;
 }
 
-static DEVICE_ATTR_RW(intrusion0_alarm);
-static DEVICE_ATTR_RW(beep_enable);
+static int nct6683_read_in(struct nct6683_data *data, u32 attr, int channel,
+			   long *val)
+{
+	switch (attr) {
+	case hwmon_in_input:
+		*val = in_from_reg(data->in[0][channel]);
+		return 0;
+	case hwmon_in_min:
+		*val = in_from_reg(data->in[1][channel]);
+		return 0;
+	case hwmon_in_max:
+		*val = in_from_reg(data->in[2][channel]);
+		return 0;
+	default:
+		return -EOPNOTSUPP;
+	}
+}
 
-static struct attribute *nct6683_attributes_other[] = {
-	&dev_attr_intrusion0_alarm.attr,
-	&dev_attr_beep_enable.attr,
-	NULL
+static int nct6683_read_fan(struct nct6683_data *data, u32 attr, int channel,
+			    long *val)
+{
+	switch (attr) {
+	case hwmon_fan_input:
+		*val = data->rpm[channel];
+		return 0;
+	case hwmon_fan_min:
+		*val = data->fan_min[channel];
+		return 0;
+	case hwmon_fan_pulses:
+		*val = ((data->fanin_cfg[channel] >> 5) & 0x03) + 1;
+		return 0;
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static int nct6683_read_temp(struct nct6683_data *data, u32 attr, int channel,
+			     long *val)
+{
+	switch (attr) {
+	case hwmon_temp_input:
+		*val = (data->temp_in[channel] / 128) * 500;
+		return 0;
+	case hwmon_temp_min:
+		*val = data->temp[0][channel] * 1000;
+		return 0;
+	case hwmon_temp_max:
+		*val = data->temp[1][channel] * 1000;
+		return 0;
+	case hwmon_temp_max_hyst:
+		*val = (data->temp[1][channel] - data->temp[2][channel]) * 1000;
+		return 0;
+	case hwmon_temp_crit:
+		*val = data->temp[3][channel] * 1000;
+		return 0;
+	case hwmon_temp_type:
+		*val = get_temp_type(data->temp_src[channel]);
+		return 0;
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static int nct6683_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
+			      u32 attr, int channel, long *val)
+{
+	struct nct6683_data *data = dev_get_drvdata(dev);
+
+	switch (type) {
+	case hwmon_chip:
+		if (attr == hwmon_chip_beep_enable)
+			return nct6683_beep_read(data, val);
+		break;
+	case hwmon_intrusion:
+		if (attr == hwmon_intrusion_alarm)
+			return nct6683_intrusion_read(data, val);
+		break;
+	case hwmon_in:
+		return nct6683_read_in(nct6683_update_device(dev), attr,
+				       channel, val);
+	case hwmon_fan:
+		return nct6683_read_fan(nct6683_update_device(dev), attr,
+					channel, val);
+	case hwmon_temp:
+		return nct6683_read_temp(nct6683_update_device(dev), attr,
+					 channel, val);
+	default:
+		break;
+	}
+
+	return -EOPNOTSUPP;
+}
+
+static int nct6683_hwmon_read_string(struct device *dev,
+				     enum hwmon_sensor_types type, u32 attr,
+				     int channel, const char **str)
+{
+	struct nct6683_data *data = dev_get_drvdata(dev);
+
+	if (type == hwmon_in && attr == hwmon_in_label) {
+		*str = nct6683_mon_label[data->in_src[channel]];
+		return 0;
+	}
+	if (type == hwmon_temp && attr == hwmon_temp_label) {
+		*str = nct6683_mon_label[data->temp_src[channel]];
+		return 0;
+	}
+
+	return -EOPNOTSUPP;
+}
+
+static int nct6683_hwmon_write(struct device *dev, enum hwmon_sensor_types type,
+			       u32 attr, int channel, long val)
+{
+	struct nct6683_data *data = dev_get_drvdata(dev);
+
+	switch (type) {
+	case hwmon_chip:
+		if (attr == hwmon_chip_beep_enable)
+			return nct6683_beep_write(data, val);
+		break;
+	case hwmon_intrusion:
+		if (attr == hwmon_intrusion_alarm)
+			return nct6683_intrusion_write(data, val);
+		break;
+	default:
+		break;
+	}
+
+	return -EOPNOTSUPP;
+}
+
+static umode_t nct6683_hwmon_is_visible(const void *_data,
+					enum hwmon_sensor_types type,
+					u32 attr, int channel)
+{
+	const struct nct6683_data *data = _data;
+	bool intel = data->customer_id == NCT6683_CUSTOMER_ID_INTEL;
+
+	switch (type) {
+	case hwmon_chip:
+		if (attr == hwmon_chip_beep_enable)
+			return 0644;
+		break;
+	case hwmon_intrusion:
+		if (attr == hwmon_intrusion_alarm)
+			return 0644;
+		break;
+	case hwmon_in:
+		/*
+		 * Voltage limits exist for Intel boards,
+		 * but register location and encoding is unknown
+		 */
+		if (intel && (attr == hwmon_in_min || attr == hwmon_in_max))
+			return 0;
+		return 0444;
+	case hwmon_fan:
+		if (!(data->have_fan & BIT(channel)))
+			return 0;
+		/*
+		 * Intel may have minimum fan speed limits,
+		 * but register location and encoding are unknown.
+		 */
+		if (intel && attr == hwmon_fan_min)
+			return 0;
+		return 0444;
+	case hwmon_temp:
+		/*
+		 * Intel does not have low temperature limits or temperature
+		 * hysteresis registers, or at least register location and
+		 * encoding is unknown.
+		 */
+		if (intel && (attr == hwmon_temp_min ||
+			      attr == hwmon_temp_max_hyst))
+			return 0;
+		if (attr == hwmon_temp_type &&
+		    !get_temp_type(data->temp_src[channel]))
+			return 0;
+		return 0444;
+	default:
+		break;
+	}
+
+	return 0;
+}
+
+static const struct hwmon_ops nct6683_hwmon_ops = {
+	.is_visible = nct6683_hwmon_is_visible,
+	.read = nct6683_hwmon_read,
+	.read_string = nct6683_hwmon_read_string,
+	.write = nct6683_hwmon_write,
+};
+
+static const struct hwmon_channel_info nct6683_chip = {
+	.type = hwmon_chip,
+	.config = (const u32 []) { HWMON_C_BEEP_ENABLE, 0 },
 };
 
-static const struct attribute_group nct6683_group_other = {
-	.attrs = nct6683_attributes_other,
+static const struct hwmon_channel_info nct6683_intrusion = {
+	.type = hwmon_intrusion,
+	.config = (const u32 []) { HWMON_INTRUSION_ALARM, 0 },
 };
 
+/*
+ * The number of voltage, fan and temperature channels is only known at
+ * runtime, so their channel information is allocated in probe.
+ */
+static int nct6683_add_channel_info(struct device *dev,
+				    const struct hwmon_channel_info **info,
+				    enum hwmon_sensor_types type,
+				    u32 config, int num)
+{
+	struct hwmon_channel_info *ci;
+	u32 *cfg;
+	int i;
+
+	ci = devm_kzalloc_obj(dev, *ci);
+	if (!ci)
+		return -ENOMEM;
+
+	cfg = devm_kzalloc_objs(dev, *cfg, num + 1);
+	if (!cfg)
+		return -ENOMEM;
+
+	for (i = 0; i < num; i++)
+		cfg[i] = config;
+
+	ci->type = type;
+	ci->config = cfg;
+	*info = ci;
+
+	return 0;
+}
+
+static int nct6683_init_chip_info(struct device *dev,
+				  struct nct6683_data *data)
+{
+	const struct hwmon_channel_info **info = data->info;
+	int err;
+
+	*info++ = &nct6683_chip;
+	*info++ = &nct6683_intrusion;
+
+	if (data->in_num) {
+		err = nct6683_add_channel_info(dev, info++, hwmon_in,
+					       HWMON_I_INPUT | HWMON_I_MIN |
+					       HWMON_I_MAX | HWMON_I_LABEL,
+					       data->in_num);
+		if (err)
+			return err;
+	}
+
+	if (data->have_fan) {
+		err = nct6683_add_channel_info(dev, info++, hwmon_fan,
+					       HWMON_F_INPUT | HWMON_F_PULSES |
+					       HWMON_F_MIN,
+					       fls(data->have_fan));
+		if (err)
+			return err;
+	}
+
+	if (data->temp_num) {
+		err = nct6683_add_channel_info(dev, info++, hwmon_temp,
+					       HWMON_T_INPUT | HWMON_T_LABEL |
+					       HWMON_T_MIN | HWMON_T_MAX |
+					       HWMON_T_MAX_HYST |
+					       HWMON_T_CRIT | HWMON_T_TYPE,
+					       data->temp_num);
+		if (err)
+			return err;
+	}
+
+	data->chip_info.ops = &nct6683_hwmon_ops;
+	data->chip_info.info = data->info;
+
+	return 0;
+}
+
 /* Get the monitoring functions started */
 static inline void nct6683_init_device(struct nct6683_data *data)
 {
@@ -2098,33 +2105,9 @@ static int nct6683_probe(struct platform_device *pdev)
 		data->groups[groups++] = group;
 	}
 
-	if (data->in_num) {
-		group = nct6683_create_attr_group(dev,
-						  &nct6683_in_template_group,
-						  data->in_num);
-		if (IS_ERR(group))
-			return PTR_ERR(group);
-		data->groups[groups++] = group;
-	}
-
-	if (data->have_fan) {
-		group = nct6683_create_attr_group(dev,
-						  &nct6683_fan_template_group,
-						  fls(data->have_fan));
-		if (IS_ERR(group))
-			return PTR_ERR(group);
-		data->groups[groups++] = group;
-	}
-
-	if (data->temp_num) {
-		group = nct6683_create_attr_group(dev,
-						  &nct6683_temp_template_group,
-						  data->temp_num);
-		if (IS_ERR(group))
-			return PTR_ERR(group);
-		data->groups[groups++] = group;
-	}
-	data->groups[groups++] = &nct6683_group_other;
+	err = nct6683_init_chip_info(dev, data);
+	if (err)
+		return err;
 
 	if (data->customer_id == NCT6683_CUSTOMER_ID_INTEL)
 		scnprintf(build, sizeof(build), "%02x/%02x/%02x",
@@ -2150,8 +2133,10 @@ static int nct6683_probe(struct platform_device *pdev)
 			return err;
 	}
 
-	hwmon_dev = devm_hwmon_device_register_with_groups(dev,
-			nct6683_device_names[data->kind], data, data->groups);
+	hwmon_dev = devm_hwmon_device_register_with_info(dev,
+							 nct6683_device_names[data->kind],
+							 data, &data->chip_info,
+							 data->groups);
 	return PTR_ERR_OR_ZERO(hwmon_dev);
 }
 
-- 
2.53.0

