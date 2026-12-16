Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453246;
	b=cIeAlHJKKtF14Oe5wDsLZh4o/o0bgcD0+a5RhuPjTKpHwlGGc7BV9+K5aHHBKfiDGgG2
	 7qx/qKEdlEQH0wG3MHoI54lZApR9OwR++wIxVoQl7p6//DDyLeHq5jQ3A1VrgPMHrHgyX
	 uM45tdEStmpsZdc23LQZ+DM8xonwqSY4moMI9xUD3A1A0dYfDibn8G4lNvZnSCdoapln2
	 Uac+PoFfPUIstucWfKwkzhoY7Czw7K+uMNH0e+XC71fpu5DfKxpkjn1zTSj4w3woPjS0Z
	 of1i9js9JRvPl8fQ/4TWh8D9SqIDc771KerO2KI7Yvs7klygGKB6SOCW2h4Cv3Hg4Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QuXPlGZoYMO9ckRat7wUs6pSosgty0Hnx9OAQlU7q8U=;
	b=F4OO8tT2uSWXDiLHgktWW+veRHBd0qna33tiAX6WBDYQbMXJJDiCUHaFQQYMkPZx9IW7
	 GWoDNJf0kqm30TJEd6mLl6FskIi6ahOcz0ze6lyUEt9RkbGUrV5X7wu3xdxrhzP4XOc8D
	 xBmlZvfqkuaOwWuhJkAXFQ0qCSLCI0H0A0J920dFKBsMBV6H0MydTQxTvwbI8cTLhN1+H
	 4Fl/CmuG4GYPaB0lKmL3wMKQktzxV73Bi+1ZjyL0NE47iOdD11DDiDSC3TBtyCjlpYgvS
	 hMI06B/06DIS3kmDpzuPvsxIVPG7dZEWEx7VV0WvZRIE6MIzp3kFnjoCheg8dj6AVwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PU1UgrUS;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97D54606A682
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 20:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97D54606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PU1UgrUS
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so431465e9.3
        for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 12:33:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797453238; x=1798058038; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QuXPlGZoYMO9ckRat7wUs6pSosgty0Hnx9OAQlU7q8U=;
        b=PU1UgrUSDhXcUIxFo/HTpwiXkw6VHDTeiG9rg1dMlu/3tnUL6pZh0ugmw2PkAVfZbh
         3rdEzXQDYAKcGQrR9UVHVPm6oOGuEYmu2Avrd/ad6M0IGc/JSe68hxB6aYru7+ijgVds
         kJrbX8GKvWHWP2AlzhPpwXC+DMQh61rdkiheJaUGM0w09gxS+BbB8u4ig/xDuI6MDXfN
         APydkO3cKDWAWpfDbnO2TR1TkhnTsvKdegSC8EXYUUxttlIt+rkx3BYjimwlSA/kmn8G
         iqZ1/vptKnTktUgMRtxSfA8K2v6aUm182Oh7Y+/Iz2F/Nt/h2PLpQgpiE0lS6ARj8syo
         GorA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797453238; x=1798058038;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QuXPlGZoYMO9ckRat7wUs6pSosgty0Hnx9OAQlU7q8U=;
        b=n/1BvMLUFC5Wf8/OgVcUFyFDzPnzzJGk7NmsgXNcELWnKu70kBCP1Q3s/aDd/tOy9/
         nsAumlGkSVd03xs3WcK/8jZI/np/t0bHflDWLjBSsJ3+Qt3PiJdEAvcrJmwyH8EhZ0TQ
         zF95PaFconWex/RZE6F/U8u9zWkAjnKUWSiAMrIdjJ12S+7pOTaCf1X5q49O0DLc6DYD
         Mr+Q2hOd8dBCTCtvbuUA9d6kUuj2aemAAJl4zCHh9Ssv8blLn4ifpOv0nWrXE5/KmQu0
         PS/0WCUQS57nDpRVOFSUUm8fRQsn9D8AwdsmAm5c/gxf29apmLzE+DnIC2MWFnmqLQbk
         LO4A==
X-Gm-Message-State: AB4q+uEVN0bgtS3dv7dTuXOq+VtbawwapsVP0ohXxY0hCHnb9SV1SLbj
	wE8fg7ybd4Ll4M8wg8b/6zhKv/O4n5i/nXIpm3Bb1mxVqS0WA/moMuFN
X-Gm-Gg: AZFdTZc+q+V35FAkkkpWtj65y3h+C3wwYVfmlV/Wm01vrcyED9Xo5qHsnO0PA/zzpje
	2QyD8QGU19nUxJGTqDRfXYuXiUo4HKw2wseZ7GCuUTMUmk8asIj0Ut/rPlAIlrmR52p5IKcOSqP
	3AWVz+ZLzNLgLML0FPDUo2Xv6D1gPkEA1ZpifcHByRAmq7r8FSTIhqFXBGEimXgktNHFkgMvn8j
	OsNKBDu3J5s9cq6lvsAYD1n5mTGlQFy+Z1xPGGoOxUzHK5mjxy5/0V/GU9ODqBZjE34SmiS0aJS
	ciIZDyJdXG/gv1FHA0GiHcNBBvAAZpI168I1ftOL/Hew/kTDjVGtb3zoLbD6WsE4HKrdMi46GaC
	JFoIMV0exnlJnAAjIR6Tzow7kQffJMHSbiFVNTAMh0CfEVTcJTlPqejwf06YvMrgTvIEU7bVVHM
	LMkaGmjosYNzXtmiCRewb1p5vQj3IaiyZp9Iv+CXnbP/ZiKriR9w5zOc3BFAmJqfSpNYN+DIeyd
	FospQ97MF76mElQjcOiVcxXU73uRvyw6+TBfHZQiIbwx9HZozYw9khU91dZ7HX8qCHWF6qykFy6
	L13T0yYR9lbKccjDJcAKQYRy6uwsX6oOYVVgqru7qImpiuj+gIcfND5kobVXpqmzmrANAYKtY/O
	jxvxsL0mdDLW8HhGZM6MbRWPNYWIgfqI=
X-Received: by 2002:a05:600c:4684:b0:4bc:3081:996 with SMTP id 5b1f17b1804b1-4bd936b9586mr74508945e9.25.1797453237662;
        Wed, 16 Dec 2026 12:33:57 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm7676556f8f.48.2026.12.16.12.33.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:33:57 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: linux@roeck-us.net
Cc: linux-hwmon@vger.kernel.org,
	Darren Horrocks <killallthehumans@gmail.com>
Subject: [PATCH 2/3] hwmon: (nct6683) Register pwm attributes through the hwmon core
Date: Wed, 16 Dec 2026 20:33:51 +0000
Message-ID: <20261216203352.18448-3-killallthehumans@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216203352.18448-1-killallthehumans@gmail.com>
References: <20261216203352.18448-1-killallthehumans@gmail.com>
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

The attribute names, permissions and values do not change.

Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---
 drivers/hwmon/nct6683.c | 291 +++++++++++++++++-----------------------
 1 file changed, 123 insertions(+), 168 deletions(-)

diff --git a/drivers/hwmon/nct6683.c b/drivers/hwmon/nct6683.c
index 14b3d5e8f2..a575e34e2e 100644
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
+static int nct6683_pwm_write(struct nct6683_data *data, int ch, long val)
 {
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
-{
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
@@ -1227,17 +1153,14 @@ static u32 nct6687dr_src_read(struct nct6683_data *data, int ch)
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
 	u32 src, channels = 0;
 	int i;
 
 	mutex_lock(&data->update_lock);
-	src = nct6687dr_src_read(data, sattr->index);
+	src = nct6687dr_src_read(data, ch);
 	mutex_unlock(&data->update_lock);
 
 	/* Bit n of the source register selects monitoring channel n */
@@ -1252,7 +1175,8 @@ show_pwm_auto_channels_temp(struct device *dev, struct device_attribute *attr,
 	if (src)
 		return -ENODATA;
 
-	return sysfs_emit(buf, "%u\n", channels);
+	*val = channels;
+	return 0;
 }
 
 /*
@@ -1306,23 +1230,15 @@ static int nct6687dr_src_apply(struct nct6683_data *data, int ch, u32 src)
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
@@ -1353,7 +1269,7 @@ store_pwm_auto_channels_temp(struct device *dev, struct device_attribute *attr,
 unlock:
 	mutex_unlock(&data->update_lock);
 
-	return err ? err : count;
+	return err;
 }
 
 /* Step times of the fan curves, read from the EC on each access */
@@ -1381,8 +1297,6 @@ show_pwm_step_time(struct device *dev, struct device_attribute *attr,
 	return sysfs_emit(buf, "%d\n", val * 100);
 }
 
-SENSOR_TEMPLATE(pwm_auto_channels_temp, "pwm%d_auto_channels_temp", 0644,
-		show_pwm_auto_channels_temp, store_pwm_auto_channels_temp, 0);
 SENSOR_TEMPLATE_2(pwm_auto_point1_temp, "pwm%d_auto_point1_temp", 0644,
 		  show_pwm_auto_point_temp, store_pwm_auto_point_temp, 0, 0);
 SENSOR_TEMPLATE_2(pwm_auto_point1_pwm, "pwm%d_auto_point1_pwm", 0644,
@@ -1416,11 +1330,8 @@ SENSOR_TEMPLATE_2(pwm_step_up_time, "pwm%d_step_up_time", 0444,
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
@@ -1428,29 +1339,11 @@ static umode_t nct6683_pwm_is_visible(struct kobject *kobj,
 	struct device *dev = kobj_to_dev(kobj);
 	struct nct6683_data *data = dev_get_drvdata(dev);
 	int pwm = index / NCT6683_PWM_TEMPLATES;	/* pwm index */
-	int nr = index % NCT6683_PWM_TEMPLATES;		/* attribute index */
 
-	if (!(data->have_pwm & (1 << pwm)))
+	if (!(data->have_pwm & BIT(pwm)) || !(data->have_curve & BIT(pwm)))
 		return 0;
 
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
-
-	if (nr == 1)	/* pwm_enable */
-		return 0;
-
-	if (data->customer_id == NCT6683_CUSTOMER_ID_MITAC)
-		return attr->mode | S_IWUSR;
-
-	return attr->mode;
+	return (data->curve_writable & BIT(pwm)) ? attr->mode : 0444;
 }
 
 /*
@@ -1459,9 +1352,6 @@ static umode_t nct6683_pwm_is_visible(struct kobject *kobj,
  * Any change in order or content must be matched.
  */
 static struct sensor_device_template *nct6683_attributes_pwm_template[] = {
-	&sensor_dev_template_pwm,
-	&sensor_dev_template_pwm_enable,
-	&sensor_dev_template_pwm_auto_channels_temp,	/* 2 */
 	&sensor_dev_template_pwm_auto_point1_temp,
 	&sensor_dev_template_pwm_auto_point1_pwm,
 	&sensor_dev_template_pwm_auto_point2_temp,
@@ -1652,6 +1542,42 @@ static int nct6683_read_temp(struct nct6683_data *data, u32 attr, int channel,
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
@@ -1675,6 +1601,8 @@ static int nct6683_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
 	case hwmon_temp:
 		return nct6683_read_temp(nct6683_update_device(dev), attr,
 					 channel, val);
+	case hwmon_pwm:
+		return nct6683_read_pwm(dev, attr, channel, val);
 	default:
 		break;
 	}
@@ -1714,6 +1642,8 @@ static int nct6683_hwmon_write(struct device *dev, enum hwmon_sensor_types type,
 		if (attr == hwmon_intrusion_alarm)
 			return nct6683_intrusion_write(data, val);
 		break;
+	case hwmon_pwm:
+		return nct6683_write_pwm(dev, attr, channel, val);
 	default:
 		break;
 	}
@@ -1768,6 +1698,21 @@ static umode_t nct6683_hwmon_is_visible(const void *_data,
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
@@ -1861,6 +1806,16 @@ static int nct6683_init_chip_info(struct device *dev,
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
 
-- 
2.53.0

