Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493396;
	b=SmRXEdjuX5aIuR8VaDy2hEZmHHDr4IdNizDMYrMTxJXgwVwJM0yl4Nxa+B5eSx5ezx5a
	 y5zX7L/8jt8fzLJPblT4WElnvYFRgMetqGXexJ3elTGElMhO3rUEEexNNarjRpiaV14Sv
	 BaYI7vVoL6OVdnZqo0i5MHQzeYXohJxPCcPUix1lkL0MrRb/LG/NQ6NTsQCNxauz+TZMy
	 o0SuerQpIttbrIdAihGsibKYbhjMqJeKC2RZ5FvhSJ1FzD5nk3xZfc5MBrmexcM6Kqj/n
	 VRZGHyPfoMy3FqTwrxATIJu/LR9CtXMA02QoqB6uaA/age+rHnaXuy8MtwmffK3hedg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cQVwm4P5SrTNLnOS+ATJpMv4TY3ZI1FDEf4CUjWOL9o=;
	b=uO8EjIY3qTnBajIICwVp4CdSCRTfBEp8gJzu1er4naUvrgMxd5Glrpj2z8hJ3n3fEADW
	 N2bmbE2QMaPv/UGygYRrwngiP+hXl+JnXIhq6v3RvEeSOsKC2PW3jMvfVnAbtq8g9zT55
	 7X+Ra3uYpO/bCvZsWEz3/zQ5DMqtof5SUK9DOzaDJ8ipWuK4CsL6Xzhg6Mwynbaw7DIv8
	 vUFnYAUzIcshqWtJrBTBpgk7q1KHBtDTeGElQ0T/uMa8POnBIUiMBmpfybX9hRi26QQdp
	 PPnnNIgtnismKztxSH73B/0S8Q4FVn0ROXLbXCKfOuJomkh5vj21DesKVoS6EQzPaQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uXPoFv4n;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 927B9606A31D
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 07:43:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 927B9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uXPoFv4n
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so250056f8f.1
        for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 23:43:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493394; x=1798098194; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cQVwm4P5SrTNLnOS+ATJpMv4TY3ZI1FDEf4CUjWOL9o=;
        b=uXPoFv4n8Yv3SK2JIFs83AcbMWgKcE2okxZuY8gL/uSGQAs/qc1K8A2Qi5lXDmPw3N
         QMQrh30Iukx9CFMsJ7P4Pu4EGA55lsfnkOll2XiVJs5fKR6mAPWfMg4rlGjCap9QSLZX
         x5h22z/fSsM5YnSzvBzUK78w5Uepn2ryrkpuVXwg9jcQ54L2fKR6yPxQq+/KkKhWmV7P
         xEAjSHdkvdPeFiE/A6e7EJuo01q2SLWRictx3iXW+EmeR6wr3sssafyV8CaFn4m+mDcT
         ra4NOr6MbG3SreCEKdcPT3sMtfPhK4y67ZYzxcvTV+dwgGTQ1HblSXMFEB4dPGiiVQmI
         4Q2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493394; x=1798098194;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cQVwm4P5SrTNLnOS+ATJpMv4TY3ZI1FDEf4CUjWOL9o=;
        b=fLeXUEOvZR6PeihDrxZsHX7AeJ3a2fJRtLQJmL5xmBC3eB64xXRQgdRvyMXIn/9PK8
         2VWHzGTYBRrgt0PEf7mT1bbLkYh5ZX6s6T2tLV6BJgChdW4jA2D4GkZiVvECC8ABKYcR
         qLX7fIu9QEUTwnHNz8d0AsIxhro7fKr17wBC1CJ9f7LiIuZXxHwzD/UR6uJt2QUIkJIU
         s3I6suUm/gAaCUTNKBQftz1qR2QIy27bZqVQjPdTS2UA5wDSI1h5Z8e4Xc8NZNUZ5DyC
         RgkFyRzKDLwg2LQxPxr4aQ6PeY5mpvRlHrqApFX+p5J+IjO7lVdyaE7C95vt8X7QrDtv
         QNdg==
X-Gm-Message-State: AB4q+uH1E6/qO8mzw9SxYeESHPGts5vIOYq2dj/gEEcb3nUMBb/bvsGR
	ahBn+0punOR0f/KMTNsymAjJzMYn25M+fpIhARVJznywdCB3Spvn5RGu4ep/3+Qs
X-Gm-Gg: AZFdTZfBw346xeKza2+qkzfGmUR2XFPNPBEi9KhbnH1tq/PyzW7ayuTAdK6i5oMaSVG
	PL1/O8AHp6UgFanBHxvCOpHCoHqrCKPSud3IEUuuFc1jCODTkflFSgUnqLfM0flHxrKDdJPgdUA
	zmxxe5Jt9ueAzKL9rICKrDGXO9vDn7c1cRgyIgtNKYB7zVOcw1zwlCUzEA+05/X1jG+uKPikERJ
	c1qBFOrCh/FESIg+rWWpikLhrgClpHzXCs4CV5Ef7LaP7oa2Cuftfqx1IkXn+kUiPIODwCJxHR4
	MJREDsuxutKTLWp5QIYLzzeVtHRgpIUzmhj28HoUGoKoMdkAs/Qo4hwz+5fmVWQBo4bo4HpXr16
	4CJlR0a5YtCPFqXqCHI/75rBiJ0iVlC7lutWcjGFyvJGmNE3plJ+k9yQX5uS/WuWPrykuU+MENe
	WYN9oGYImQa6bOoyKYk4ZHEnB0aWVHE4Km0v2SRjSWZ0EpvQhqBFbEYJFLsRQsSRWfAKKwCxMkJ
	98ebSod8zLHdD6xZhy2v9BOG7KZDPywFqcrNipIKpqPsWWBPjCfnd0Wp/FgxfNa+k7I2HVYYC/+
	6Ow5Uwmdkct1bGNFKbBiqsyoy2SNVfHrk+gX/DBkJL0/8+h3j3FDsHjMQvxuQzmqfx894m4ZS/T
	pAYTHArqksVIverZP
X-Received: by 2002:a05:6000:60f:b0:4de:fe2:1cc2 with SMTP id ffacd0b85a97d-4ec1f2a1ac9mr1737916f8f.54.1797493393693;
        Wed, 16 Dec 2026 23:43:13 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e5fsm11463217f8f.38.2026.12.16.23.43.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:43:13 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: linux@roeck-us.net
Cc: linux-hwmon@vger.kernel.org,
	Darren Horrocks <killallthehumans@gmail.com>
Subject: [PATCH v2 2/3] hwmon: (nct6683) Register pwm attributes through the hwmon core
Date: Thu, 17 Dec 2026 07:42:41 +0000
Message-ID: <20261217074242.189824-3-killallthehumans@gmail.com>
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

Register pwmN, pwmN_enable and pwmN_auto_channels_temp as hwmon_pwm
channels of the hwmon_device_register_with_info() API, so that only the
fan curve points and the step times of the NCT6687D-R remain in the
driver's extra attribute group.

These are the only attributes still created from the driver's sysfs
templates, and they all use two indexes, so drop the templates with a
single index.

The visibility rules are unchanged: pwmN is writable on channels with
fan control and on Mitac boards, pwmN_enable only exists on channels
with fan control, and pwmN_auto_channels_temp only exists on channels
with a fan curve and is writable if its temperature source can be
selected.

The remaining attribute group is only created if a channel has a fan
curve, as all its attributes are hidden otherwise.

The hwmon core reports pwmN_auto_channels_temp as a long, so the driver
only maps the first BITS_PER_LONG - 1 temperature channels, to keep the
mask positive on 32-bit platforms. A source which selects a higher channel
cannot be mapped, and reading the attribute fails with -ENODATA as for
other such sources. This does not happen on real hardware, where
temperatures and voltages share the 32 monitoring channels.

The attribute names, permissions and values do not change.

Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---
 drivers/hwmon/nct6683.c | 306 ++++++++++++++++++----------------------
 1 file changed, 135 insertions(+), 171 deletions(-)

diff --git a/drivers/hwmon/nct6683.c b/drivers/hwmon/nct6683.c
index 14b3d5e8f2..d3282d525f 100644
--- a/drivers/hwmon/nct6683.c
+++ b/drivers/hwmon/nct6683.c
@@ -358,7 +358,7 @@ struct nct6683_data {
 
 	struct device *hwmon_dev;
 	const struct attribute_group *groups[2];
-	const struct hwmon_channel_info *info[6];
+	const struct hwmon_channel_info *info[7];
 	struct hwmon_chip_info chip_info;
 
 	int temp_num;			/* number of temperature attributes */
@@ -420,52 +420,26 @@ struct nct6683_sio_data {
 
 struct sensor_device_template {
 	struct device_attribute dev_attr;
-	union {
-		struct {
-			u8 nr;
-			u8 index;
-		} s;
-		int index;
-	} u;
-	bool s2;	/* true if both index and nr are used */
+	u8 nr;
+	u8 index;
 };
 
 struct sensor_device_attr_u {
-	union {
-		struct sensor_device_attribute a1;
-		struct sensor_device_attribute_2 a2;
-	} u;
+	struct sensor_device_attribute_2 a2;
 	char name[32];
 };
 
-#define __TEMPLATE_ATTR(_template, _mode, _show, _store) {	\
-	.attr = {.name = _template, .mode = _mode },		\
-	.show	= _show,					\
-	.store	= _store,					\
-}
-
-#define SENSOR_DEVICE_TEMPLATE(_template, _mode, _show, _store, _index)	\
-	{ .dev_attr = __TEMPLATE_ATTR(_template, _mode, _show, _store),	\
-	  .u.index = _index,						\
-	  .s2 = false }
-
-#define SENSOR_DEVICE_TEMPLATE_2(_template, _mode, _show, _store,	\
-				 _nr, _index)				\
-	{ .dev_attr = __TEMPLATE_ATTR(_template, _mode, _show, _store),	\
-	  .u.s.index = _index,						\
-	  .u.s.nr = _nr,						\
-	  .s2 = true }
-
-#define SENSOR_TEMPLATE(_name, _template, _mode, _show, _store, _index)	\
-static struct sensor_device_template sensor_dev_template_##_name	\
-	= SENSOR_DEVICE_TEMPLATE(_template, _mode, _show, _store,	\
-				 _index)
-
 #define SENSOR_TEMPLATE_2(_name, _template, _mode, _show, _store,	\
 			  _nr, _index)					\
-static struct sensor_device_template sensor_dev_template_##_name	\
-	= SENSOR_DEVICE_TEMPLATE_2(_template, _mode, _show, _store,	\
-				 _nr, _index)
+static struct sensor_device_template sensor_dev_template_##_name = {	\
+	.dev_attr = {							\
+		.attr = { .name = _template, .mode = _mode },		\
+		.show = _show,						\
+		.store = _store,					\
+	},								\
+	.nr = _nr,							\
+	.index = _index,						\
+}
 
 struct sensor_template_group {
 	struct sensor_device_template **templates;
@@ -479,7 +453,6 @@ nct6683_create_attr_group(struct device *dev,
 			  int repeat)
 {
 	struct sensor_device_attribute_2 *a2;
-	struct sensor_device_attribute *a;
 	struct sensor_device_template **t;
 	struct sensor_device_attr_u *su;
 	struct attribute_group *group;
@@ -517,28 +490,15 @@ nct6683_create_attr_group(struct device *dev,
 		while (*t) {
 			snprintf(su->name, sizeof(su->name),
 				 (*t)->dev_attr.attr.name, tg->base + i);
-			if ((*t)->s2) {
-				a2 = &su->u.a2;
-				sysfs_attr_init(&a2->dev_attr.attr);
-				a2->dev_attr.attr.name = su->name;
-				a2->nr = (*t)->u.s.nr + i;
-				a2->index = (*t)->u.s.index;
-				a2->dev_attr.attr.mode =
-				  (*t)->dev_attr.attr.mode;
-				a2->dev_attr.show = (*t)->dev_attr.show;
-				a2->dev_attr.store = (*t)->dev_attr.store;
-				*attrs = &a2->dev_attr.attr;
-			} else {
-				a = &su->u.a1;
-				sysfs_attr_init(&a->dev_attr.attr);
-				a->dev_attr.attr.name = su->name;
-				a->index = (*t)->u.index + i;
-				a->dev_attr.attr.mode =
-				  (*t)->dev_attr.attr.mode;
-				a->dev_attr.show = (*t)->dev_attr.show;
-				a->dev_attr.store = (*t)->dev_attr.store;
-				*attrs = &a->dev_attr.attr;
-			}
+			a2 = &su->a2;
+			sysfs_attr_init(&a2->dev_attr.attr);
+			a2->dev_attr.attr.name = su->name;
+			a2->nr = (*t)->nr + i;
+			a2->index = (*t)->index;
+			a2->dev_attr.attr.mode = (*t)->dev_attr.attr.mode;
+			a2->dev_attr.show = (*t)->dev_attr.show;
+			a2->dev_attr.store = (*t)->dev_attr.store;
+			*attrs = &a2->dev_attr.attr;
 			attrs++;
 			su++;
 			t++;
@@ -907,72 +867,41 @@ static int nct6683_set_pwm(struct nct6683_data *data, int ch, u8 val)
 	return err;
 }
 
-static ssize_t
-show_pwm(struct device *dev, struct device_attribute *attr, char *buf)
-{
-	struct nct6683_data *data = nct6683_update_device(dev);
-	struct sensor_device_attribute *sattr = to_sensor_dev_attr(attr);
-	int index = sattr->index;
-
-	return sprintf(buf, "%d\n", data->pwm[index]);
-}
-
-static ssize_t
-store_pwm(struct device *dev, struct device_attribute *attr, const char *buf,
-	  size_t count)
+static int nct6683_pwm_write(struct nct6683_data *data, int ch, long val)
 {
-	struct sensor_device_attribute *sattr = to_sensor_dev_attr(attr);
-	struct nct6683_data *data = dev_get_drvdata(dev);
-	int index = sattr->index;
-	unsigned long val;
-	int err;
-
-	if (kstrtoul(buf, 10, &val) || val > 255)
+	if (val < 0 || val > 255)
 		return -EINVAL;
 
-	if (data->have_fan_ctrl & BIT(index)) {
-		err = nct6683_set_pwm(data, index, val);
-		return err ? err : count;
-	}
+	if (data->have_fan_ctrl & BIT(ch))
+		return nct6683_set_pwm(data, ch, val);
 
 	mutex_lock(&data->update_lock);
 	nct6683_write(data, NCT6683_REG_FAN_CFG_CTRL, NCT6683_FAN_CFG_REQ);
 	usleep_range(1000, 2000);
-	nct6683_write(data, NCT6683_REG_PWM_WRITE(index), val);
+	nct6683_write(data, NCT6683_REG_PWM_WRITE(ch), val);
 	nct6683_write(data, NCT6683_REG_FAN_CFG_CTRL, NCT6683_FAN_CFG_DONE);
 	mutex_unlock(&data->update_lock);
 
-	return count;
+	return 0;
 }
 
-SENSOR_TEMPLATE(pwm, "pwm%d", S_IRUGO, show_pwm, store_pwm, 0);
-
-static ssize_t
-show_pwm_enable(struct device *dev, struct device_attribute *attr, char *buf)
+static int nct6683_pwm_enable_read(struct nct6683_data *data, int ch,
+				   long *val)
 {
-	struct sensor_device_attribute *sattr = to_sensor_dev_attr(attr);
-	struct nct6683_data *data = dev_get_drvdata(dev);
-	bool manual;
-
 	mutex_lock(&data->update_lock);
-	manual = nct6683_pwm_manual(data, sattr->index);
+	*val = nct6683_pwm_manual(data, ch) ? 1 : 2;
 	mutex_unlock(&data->update_lock);
 
-	return sysfs_emit(buf, "%d\n", manual ? 1 : 2);
+	return 0;
 }
 
-static ssize_t
-store_pwm_enable(struct device *dev, struct device_attribute *attr,
-		 const char *buf, size_t count)
+static int nct6683_pwm_enable_write(struct nct6683_data *data, int ch,
+				    long val)
 {
-	struct sensor_device_attribute *sattr = to_sensor_dev_attr(attr);
-	struct nct6683_data *data = dev_get_drvdata(dev);
-	int index = sattr->index;
-	unsigned long val;
 	int cmd, err = 0;
 	bool manual;
 
-	if (kstrtoul(buf, 10, &val) || (val != 1 && val != 2))
+	if (val != 1 && val != 2)
 		return -EINVAL;
 
 	manual = val == 1;
@@ -983,27 +912,24 @@ store_pwm_enable(struct device *dev, struct device_attribute *attr,
 	 * fan is already in manual mode with a duty cycle to restore, keep
 	 * that one: the fan output may not have reached it yet.
 	 */
-	cmd = manual ? nct6683_read(data, nct6683_pwm_reg(index)) : -1;
-	if (nct6683_pwm_manual(data, index) != manual)
-		err = nct6683_fan_ctrl_update(data, index, manual, cmd);
-	else if (manual && (data->pwm_manual & BIT(index)))
-		cmd = data->pwm_cmd[index];
+	cmd = manual ? nct6683_read(data, nct6683_pwm_reg(ch)) : -1;
+	if (nct6683_pwm_manual(data, ch) != manual)
+		err = nct6683_fan_ctrl_update(data, ch, manual, cmd);
+	else if (manual && (data->pwm_manual & BIT(ch)))
+		cmd = data->pwm_cmd[ch];
 	if (!err) {
 		if (manual) {
-			data->pwm_manual |= BIT(index);
-			data->pwm_cmd[index] = cmd;
+			data->pwm_manual |= BIT(ch);
+			data->pwm_cmd[ch] = cmd;
 		} else {
-			data->pwm_manual &= ~BIT(index);
+			data->pwm_manual &= ~BIT(ch);
 		}
 	}
 	mutex_unlock(&data->update_lock);
 
-	return err ? err : count;
+	return err;
 }
 
-SENSOR_TEMPLATE(pwm_enable, "pwm%d_enable", 0444, show_pwm_enable,
-		store_pwm_enable, 0);
-
 /*
  * Read a fan curve of NCT6687D-R. Only curves which set a duty cycle are
  * supported: their mode register is 0x40 and the high byte of each output
@@ -1227,21 +1153,27 @@ static u32 nct6687dr_src_read(struct nct6683_data *data, int ch)
 	       nct6683_read16(data, reg + 2);
 }
 
-static ssize_t
-show_pwm_auto_channels_temp(struct device *dev, struct device_attribute *attr,
-			    char *buf)
+static int nct6687dr_auto_channels_temp_read(struct nct6683_data *data,
+					     int ch, long *val)
 {
-	struct sensor_device_attribute *sattr = to_sensor_dev_attr(attr);
-	struct nct6683_data *data = dev_get_drvdata(dev);
+	/*
+	 * The hwmon core reports the channel mask as a long, so only map the
+	 * channels which keep it positive on 32-bit platforms. A source which
+	 * selects a higher channel is then left over and cannot be mapped.
+	 * This does not happen on real chips: temperatures and voltages share
+	 * the monitoring channels, and the chips with fan curves report
+	 * voltages, so they have fewer than 32 temperature channels.
+	 */
+	int num = min(data->temp_num, BITS_PER_LONG - 1);
 	u32 src, channels = 0;
 	int i;
 
 	mutex_lock(&data->update_lock);
-	src = nct6687dr_src_read(data, sattr->index);
+	src = nct6687dr_src_read(data, ch);
 	mutex_unlock(&data->update_lock);
 
 	/* Bit n of the source register selects monitoring channel n */
-	for (i = 0; i < data->temp_num; i++) {
+	for (i = 0; i < num; i++) {
 		if (src & BIT(data->temp_index[i])) {
 			channels |= BIT(i);
 			src &= ~BIT(data->temp_index[i]);
@@ -1252,7 +1184,8 @@ show_pwm_auto_channels_temp(struct device *dev, struct device_attribute *attr,
 	if (src)
 		return -ENODATA;
 
-	return sysfs_emit(buf, "%u\n", channels);
+	*val = channels;
+	return 0;
 }
 
 /*
@@ -1306,23 +1239,15 @@ static int nct6687dr_src_apply(struct nct6683_data *data, int ch, u32 src)
  * Select the temperature used by a fan curve. The previous temperature
  * source is restored if that fails while the EC responds.
  */
-static ssize_t
-store_pwm_auto_channels_temp(struct device *dev, struct device_attribute *attr,
-			     const char *buf, size_t count)
+static int nct6687dr_auto_channels_temp_write(struct device *dev,
+					      struct nct6683_data *data,
+					      int ch, long val)
 {
-	struct sensor_device_attribute *sattr = to_sensor_dev_attr(attr);
-	struct nct6683_data *data = dev_get_drvdata(dev);
-	int ch = sattr->index;
-	unsigned long val;
 	u32 old, src;
 	int err;
 
-	err = kstrtoul(buf, 10, &val);
-	if (err)
-		return err;
-
 	/* Exactly one temperature which can be selected */
-	if (!is_power_of_2(val) || __ffs(val) >= data->temp_num)
+	if (val <= 0 || !is_power_of_2(val) || __ffs(val) >= data->temp_num)
 		return -EINVAL;
 	src = BIT(data->temp_index[__ffs(val)]);
 	if (nct6687dr_src_temp(data, src) < 0)
@@ -1353,7 +1278,7 @@ store_pwm_auto_channels_temp(struct device *dev, struct device_attribute *attr,
 unlock:
 	mutex_unlock(&data->update_lock);
 
-	return err ? err : count;
+	return err;
 }
 
 /* Step times of the fan curves, read from the EC on each access */
@@ -1381,8 +1306,6 @@ show_pwm_step_time(struct device *dev, struct device_attribute *attr,
 	return sysfs_emit(buf, "%d\n", val * 100);
 }
 
-SENSOR_TEMPLATE(pwm_auto_channels_temp, "pwm%d_auto_channels_temp", 0644,
-		show_pwm_auto_channels_temp, store_pwm_auto_channels_temp, 0);
 SENSOR_TEMPLATE_2(pwm_auto_point1_temp, "pwm%d_auto_point1_temp", 0644,
 		  show_pwm_auto_point_temp, store_pwm_auto_point_temp, 0, 0);
 SENSOR_TEMPLATE_2(pwm_auto_point1_pwm, "pwm%d_auto_point1_pwm", 0644,
@@ -1416,11 +1339,8 @@ SENSOR_TEMPLATE_2(pwm_step_up_time, "pwm%d_step_up_time", 0444,
 SENSOR_TEMPLATE_2(pwm_step_down_time, "pwm%d_step_down_time", 0444,
 		  show_pwm_step_time, NULL, 0, 1);
 
-/*
- * pwm, pwm_enable, pwm_auto_channels_temp, the fan curve points and the
- * step times
- */
-#define NCT6683_PWM_TEMPLATES	(5 + 2 * NCT6687DR_CURVE_POINTS)
+/* The fan curve points and the step times */
+#define NCT6683_PWM_TEMPLATES	(2 + 2 * NCT6687DR_CURVE_POINTS)
 
 static umode_t nct6683_pwm_is_visible(struct kobject *kobj,
 				      struct attribute *attr, int index)
@@ -1428,29 +1348,11 @@ static umode_t nct6683_pwm_is_visible(struct kobject *kobj,
 	struct device *dev = kobj_to_dev(kobj);
 	struct nct6683_data *data = dev_get_drvdata(dev);
 	int pwm = index / NCT6683_PWM_TEMPLATES;	/* pwm index */
-	int nr = index % NCT6683_PWM_TEMPLATES;		/* attribute index */
-
-	if (!(data->have_pwm & (1 << pwm)))
-		return 0;
-
-	if (nr >= 2) {	/* fan curve */
-		if (!(data->have_curve & BIT(pwm)))
-			return 0;
-		if (nr == 2)	/* pwm_auto_channels_temp */
-			return (data->src_writable & BIT(pwm)) ? attr->mode : 0444;
-		return (data->curve_writable & BIT(pwm)) ? attr->mode : 0444;
-	}
-
-	if (data->have_fan_ctrl & BIT(pwm))
-		return attr->mode | 0200;
 
-	if (nr == 1)	/* pwm_enable */
+	if (!(data->have_curve & BIT(pwm)))
 		return 0;
 
-	if (data->customer_id == NCT6683_CUSTOMER_ID_MITAC)
-		return attr->mode | S_IWUSR;
-
-	return attr->mode;
+	return (data->curve_writable & BIT(pwm)) ? attr->mode : 0444;
 }
 
 /*
@@ -1459,9 +1361,6 @@ static umode_t nct6683_pwm_is_visible(struct kobject *kobj,
  * Any change in order or content must be matched.
  */
 static struct sensor_device_template *nct6683_attributes_pwm_template[] = {
-	&sensor_dev_template_pwm,
-	&sensor_dev_template_pwm_enable,
-	&sensor_dev_template_pwm_auto_channels_temp,	/* 2 */
 	&sensor_dev_template_pwm_auto_point1_temp,
 	&sensor_dev_template_pwm_auto_point1_pwm,
 	&sensor_dev_template_pwm_auto_point2_temp,
@@ -1652,6 +1551,42 @@ static int nct6683_read_temp(struct nct6683_data *data, u32 attr, int channel,
 	}
 }
 
+static int nct6683_read_pwm(struct device *dev, u32 attr, int channel,
+			    long *val)
+{
+	struct nct6683_data *data = dev_get_drvdata(dev);
+
+	switch (attr) {
+	case hwmon_pwm_input:
+		*val = nct6683_update_device(dev)->pwm[channel];
+		return 0;
+	case hwmon_pwm_enable:
+		return nct6683_pwm_enable_read(data, channel, val);
+	case hwmon_pwm_auto_channels_temp:
+		return nct6687dr_auto_channels_temp_read(data, channel, val);
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static int nct6683_write_pwm(struct device *dev, u32 attr, int channel,
+			     long val)
+{
+	struct nct6683_data *data = dev_get_drvdata(dev);
+
+	switch (attr) {
+	case hwmon_pwm_input:
+		return nct6683_pwm_write(data, channel, val);
+	case hwmon_pwm_enable:
+		return nct6683_pwm_enable_write(data, channel, val);
+	case hwmon_pwm_auto_channels_temp:
+		return nct6687dr_auto_channels_temp_write(dev, data, channel,
+							  val);
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
 static int nct6683_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
 			      u32 attr, int channel, long *val)
 {
@@ -1675,6 +1610,8 @@ static int nct6683_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
 	case hwmon_temp:
 		return nct6683_read_temp(nct6683_update_device(dev), attr,
 					 channel, val);
+	case hwmon_pwm:
+		return nct6683_read_pwm(dev, attr, channel, val);
 	default:
 		break;
 	}
@@ -1714,6 +1651,8 @@ static int nct6683_hwmon_write(struct device *dev, enum hwmon_sensor_types type,
 		if (attr == hwmon_intrusion_alarm)
 			return nct6683_intrusion_write(data, val);
 		break;
+	case hwmon_pwm:
+		return nct6683_write_pwm(dev, attr, channel, val);
 	default:
 		break;
 	}
@@ -1768,6 +1707,21 @@ static umode_t nct6683_hwmon_is_visible(const void *_data,
 		    !get_temp_type(data->temp_src[channel]))
 			return 0;
 		return 0444;
+	case hwmon_pwm:
+		if (!(data->have_pwm & BIT(channel)))
+			return 0;
+		if (attr == hwmon_pwm_auto_channels_temp) {
+			if (!(data->have_curve & BIT(channel)))
+				return 0;
+			return (data->src_writable & BIT(channel)) ? 0644 : 0444;
+		}
+		if (data->have_fan_ctrl & BIT(channel))
+			return 0644;
+		if (attr == hwmon_pwm_enable)
+			return 0;
+		if (data->customer_id == NCT6683_CUSTOMER_ID_MITAC)
+			return 0644;
+		return 0444;
 	default:
 		break;
 	}
@@ -1861,6 +1815,16 @@ static int nct6683_init_chip_info(struct device *dev,
 			return err;
 	}
 
+	if (data->have_pwm) {
+		err = nct6683_add_channel_info(dev, info++, hwmon_pwm,
+					       HWMON_PWM_INPUT |
+					       HWMON_PWM_ENABLE |
+					       HWMON_PWM_AUTO_CHANNELS_TEMP,
+					       fls(data->have_pwm));
+		if (err)
+			return err;
+	}
+
 	data->chip_info.ops = &nct6683_hwmon_ops;
 	data->chip_info.info = data->info;
 
@@ -2096,10 +2060,10 @@ static int nct6683_probe(struct platform_device *pdev)
 
 	/* Register sysfs hooks */
 
-	if (data->have_pwm) {
+	if (data->have_curve) {
 		group = nct6683_create_attr_group(dev,
 						  &nct6683_pwm_template_group,
-						  fls(data->have_pwm));
+						  fls(data->have_curve));
 		if (IS_ERR(group))
 			return PTR_ERR(group);
 		data->groups[groups++] = group;
-- 
2.53.0

