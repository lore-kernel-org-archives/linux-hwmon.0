Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796905565;
	b=rpyhlXwqqV9kb5qW876uUlzlTmV2Uc1ehG0s9uBpdQeLa6rd3jRZfTL0NfVxj+M7K0ct
	 fDc44dzGPd+zpkbZ57n6fkfTwwISmztX8gG+74tGc99r/Hf1dKBozBRkZl1HDrY6BwV1m
	 6dDj5Be53Dhmkv9t+qMdyN9nd3/eoyGkm1Wp/PBdyZMwQ3685n+c3Hxguu3hWvYdZCztD
	 0nXmzbp4d+MUGb9z3eJQxSdBXaOauZFATUspd850PQfeIUUpzIFAvQKwn4tLhwWar5HzZ
	 iApDTLJbutHOnYtX8TdVIEInmG4nfz5GXz25tLaHs4kb44uT20HWJTpeEuJoqWQajcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905565;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=odkeq+AkPVNTmbDZfYbi8gMD/hedz2H+X2Dpt9Ei+lQ=;
	b=uM6Fv8bxRdOU5D7Y6IdgSRq5u2QZB3qO+lZ6kUdV/6g9UwhpPM+57iKX/nl/1XFcErcB
	 3w1AHepyIBU8fME8GiPUZQQBkok6T8up6g/DaclBEAjiqBP2/IaL+t0eW5qv2JdXje4e7
	 Xt2Ct/e2h5ZBWlJ4EjiSXqJE/kY0v2KLqQkgzKgm+5H9SEwnUA7D0KKCBSoybYj6kueca
	 WA/ohTqq9jPGFiPokTYBB7YwC9eNv3TJGlo49YtQmQWJcuX/eC/XLZA7LXkMvK8seDvpL
	 aVEgwbnGFdJ8/MmxFFDZS4Qm9Ei0b4uv89WkB2TvJ8iE/NORhsZ3ApX2wfz4zv42brg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZDtXLiX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878E5606A339;
	Thu, 10 Dec 2026 12:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZDtXLiX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796905565;
	b=FE2skx7m21aIlU+9eYOLhT0kCwD96/0iFAqOPmFod8yMDjVe9NI2B94U4dxBaMSB3AJr
	 Z1Bq+jlaz6f6d6OQcJxq8LmSdlopYWdXKx6oitOne6QtlrAYCSq0LG9AXEYaBhRJP5T6A
	 DX2/XZWBarVlJeWot6IKhhbtlihYx3t8l3wHIskFwjlMDwgiTnrK94U7AuIShbuqJzPEA
	 liAaSEAoC2aCHhPTjXF2qUitMYPsp3UkSCGi9qwlQ0bfhgrlbDChT1AxpnlrMLHqI2bRk
	 E10Aci3YauAaB6yRbV2Y/I1N6iqGHCDRpHjP496VL+1bZ8mHKbf6q7cLq6x4CFI+cdg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796905565;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=odkeq+AkPVNTmbDZfYbi8gMD/hedz2H+X2Dpt9Ei+lQ=;
	b=fO6Qiwa+HRGybKDwm+w5i+o6w/sb+wCIP5gdbW68obspqFx1OvSPgnAd2yN5WbhJ/yF8
	 cb6xhlDuUgu2aZCoQ0XtJgcbdQ8lfwJD2bGCupVDvOkNbZIUII3xU7nJRkiFUwCSiZnhf
	 aZwKXF4LmYhSM95HBspfD1s3nrpKqO3Pi4lggxl/xzwx+K/zlQ8fEqlQ2fyLki0crlQG+
	 3mrFLjR7N2HZchgpcRBWEs99zYLXYEEimizIPmpLve633cyObeKLKB5tdMHb5zXPCXpk1
	 ZgD/o1rup+/gWzUiIbFmKlLURw9kLbvuSa1a36WaDQ0iGsdwVp1dxGVg++g872rOWgA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 70C631F00A13;
	Thu, 10 Dec 2026 12:26:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905565;
	bh=odkeq+AkPVNTmbDZfYbi8gMD/hedz2H+X2Dpt9Ei+lQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hZDtXLiXoATMYBdNCk0WIqQGamwanWZeGJWHqqeUyN1wePe0cUafcuscjjoQiLHPP
	 J+i7RDtyRkfC5i0ogpZ+d1OqeIg8M42O8njcRpL+N2TXaedy2TVlMJ+cJZP0djje+A
	 nn3xAy3xYrTHMCWxlNkKbSi5QO5pa6MfduLJzNBZxwuZjdBkjqISbYO3r6rbePkXyu
	 v2MIgOahQ2/Srv0uZWGoyrKlk/ToCKz+2nV4nMOk2pJMuOhJZidzvkCnVx9nA3Vcc+
	 NxNBPcI6eV6chtgQqBaLJdI2tZtvGgfgOBVUkp78BFCKAtfDaddkUggCuNghXWewuu
	 ernBT17J823Lg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 018C252020;
	Thu, 10 Dec 2026 12:26:04 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Thu, 10 Dec 2026 20:24:21 +0800
Subject: [PATCH 1/2] hwmon: (pcf8591) convert to
 hwmon_device_register_with_info()
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-hwmon-pcf8591-v1-v1-1-c68a0f3b769b@qq.com>
References: <20261210-hwmon-pcf8591-v1-v1-0-c68a0f3b769b@qq.com>
In-Reply-To: <20261210-hwmon-pcf8591-v1-v1-0-c68a0f3b769b@qq.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aurelien Jarno <aurelien@aurel32.net>, 
 linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796905610; l=13361;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=0del0C8FrTMx2iE0qooXLtup1HZZDfmUZluQNMCZ5nk=;
 b=KVdKJOZrYTjAnxBCKUMlANItwqiO3urUHPRymCfIg1f9Y1h1QPIQrHsIPkzpuAhH8Bf5y29ob
 0SHJ+Szm7gwCSJTrQ1jEqafgc0PcwkjD0lUTiule+b5z1g5W5DQ6GDj
X-Developer-Key: i=3514767322@qq.com; a=ed25519;
 pk=VaXiL+9MRiErF9XrJB+1t1IDrfFIVne11twJP7ImNgY=
X-Endpoint-Received: by B4 Relay for 3514767322@qq.com/default with
 auth_id=1791
X-Original-From: Miao Tianzhong <3514767322@qq.com>
Reply-To: 3514767322@qq.com
Content-Transfer-Encoding: 7bit

From: Miao Tianzhong <3514767322@qq.com>

The pcf8591 driver registers its hwmon device with
hwmon_device_register() and creates the in*_input attributes by hand on
the i2c client device, so the attributes are not available in the
standard /sys/class/hwmon directory.

Convert the driver to devm_hwmon_device_register_with_info(). The ADC
channels are described with HWMON_CHANNEL_INFO() and their attributes
are created by the hwmon core. is_visible() is used to keep the number
of exposed channels in sync with the input_mode module parameter. The
custom out0_enable and out0_output attributes are kept as an extra
attribute group on the hwmon device.

While converting, check the return value of the initial control byte
write and of the SMBus helpers. A chip which does not answer now makes
probe fail instead of registering an unusable device.

Signed-off-by: Miao Tianzhong <3514767322@qq.com>
---
 drivers/hwmon/pcf8591.c | 335 ++++++++++++++++++++++++++----------------------
 1 file changed, 182 insertions(+), 153 deletions(-)

diff --git a/drivers/hwmon/pcf8591.c b/drivers/hwmon/pcf8591.c
index ec98e6b66c49..27baab205376 100644
--- a/drivers/hwmon/pcf8591.c
+++ b/drivers/hwmon/pcf8591.c
@@ -7,25 +7,25 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
-#include <linux/module.h>
-#include <linux/init.h>
-#include <linux/slab.h>
-#include <linux/i2c.h>
-#include <linux/mutex.h>
 #include <linux/err.h>
 #include <linux/hwmon.h>
+#include <linux/i2c.h>
+#include <linux/init.h>
 #include <linux/kstrtox.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/of.h>
+#include <linux/slab.h>
 
 /* Insmod parameters */
-
 static int input_mode;
 module_param(input_mode, int, 0);
 MODULE_PARM_DESC(input_mode,
-	"Analog input mode:\n"
-	" 0 = four single ended inputs\n"
-	" 1 = three differential inputs\n"
-	" 2 = single ended and differential mixed\n"
-	" 3 = two differential inputs\n");
+		 "Analog input mode:\n"
+		 " 0 = four single ended inputs\n"
+		 " 1 = three differential inputs\n"
+		 " 2 = single ended and differential mixed\n"
+		 " 3 = two differential inputs\n");
 
 /*
  * The PCF8591 control byte
@@ -62,62 +62,146 @@ MODULE_PARM_DESC(input_mode,
 #define PCF8591_INIT_AOUT	0	/* DAC out = 0 */
 
 /* Conversions */
-#define REG_TO_SIGNED(reg)	(((reg) & 0x80) ? ((reg) - 256) : (reg))
+static int pcf8591_reg_to_signed(u8 reg)
+{
+	return (reg & 0x80) ? reg - 256 : reg;
+}
 
 struct pcf8591_data {
-	struct device *hwmon_dev;
+	/* protects control and aout */
 	struct mutex update_lock;
 
+	struct i2c_client *client;
+
 	u8 control;
 	u8 aout;
 };
 
-static void pcf8591_init_client(struct i2c_client *client);
-static int pcf8591_read_channel(struct device *dev, int channel);
-
-/* following are the sysfs callback functions */
-#define show_in_channel(channel)					\
-static ssize_t show_in##channel##_input(struct device *dev,		\
-					struct device_attribute *attr,	\
-					char *buf)			\
-{									\
-	return sprintf(buf, "%d\n", pcf8591_read_channel(dev, channel));\
-}									\
-static DEVICE_ATTR(in##channel##_input, S_IRUGO,			\
-		   show_in##channel##_input, NULL);
-
-show_in_channel(0);
-show_in_channel(1);
-show_in_channel(2);
-show_in_channel(3);
+static int pcf8591_read_channel(struct pcf8591_data *data, int channel,
+				long *val)
+{
+	u8 value;
+	int ret;
+
+	mutex_lock(&data->update_lock);
+
+	if ((data->control & PCF8591_CONTROL_AICH_MASK) != channel) {
+		data->control = (data->control & ~PCF8591_CONTROL_AICH_MASK)
+				| channel;
+		ret = i2c_smbus_write_byte(data->client, data->control);
+		if (ret)
+			goto out;
+
+		/*
+		 * The first byte transmitted after a channel change
+		 * contains the conversion code of the previous read cycle.
+		 * FLUSH IT!
+		 */
+		ret = i2c_smbus_read_byte(data->client);
+		if (ret < 0)
+			goto out;
+	}
+
+	ret = i2c_smbus_read_byte(data->client);
+	if (ret < 0)
+		goto out;
+	value = ret;
+
+	if ((channel == 2 && input_mode == 2) ||
+	    (channel != 3 && (input_mode == 1 || input_mode == 3)))
+		*val = 10 * pcf8591_reg_to_signed(value);
+	else
+		*val = 10 * value;
+
+	ret = 0;
+out:
+	mutex_unlock(&data->update_lock);
+	return ret;
+}
+
+static bool pcf8591_channel_visible(int channel)
+{
+	switch (input_mode) {
+	case 0:	/* four single ended inputs */
+		return true;
+	case 3:	/* two differential inputs */
+		return channel < 2;
+	default:	/* three differential or mixed inputs */
+		return channel < 3;
+	}
+}
+
+static umode_t pcf8591_is_visible(const void *drvdata,
+				  enum hwmon_sensor_types type,
+				  u32 attr, int channel)
+{
+	if (type != hwmon_in || attr != hwmon_in_input)
+		return 0;
+
+	return pcf8591_channel_visible(channel) ? 0444 : 0;
+}
+
+static int pcf8591_read(struct device *dev, enum hwmon_sensor_types type,
+			u32 attr, int channel, long *val)
+{
+	struct pcf8591_data *data = dev_get_drvdata(dev);
+
+	if (type != hwmon_in || attr != hwmon_in_input)
+		return -EOPNOTSUPP;
+
+	return pcf8591_read_channel(data, channel, val);
+}
+
+static const struct hwmon_ops pcf8591_hwmon_ops = {
+	.is_visible = pcf8591_is_visible,
+	.read = pcf8591_read,
+};
+
+static const struct hwmon_channel_info * const pcf8591_info[] = {
+	HWMON_CHANNEL_INFO(in,
+			   HWMON_I_INPUT,
+			   HWMON_I_INPUT,
+			   HWMON_I_INPUT,
+			   HWMON_I_INPUT),
+	NULL
+};
+
+static const struct hwmon_chip_info pcf8591_chip_info = {
+	.ops = &pcf8591_hwmon_ops,
+	.info = pcf8591_info,
+};
 
 static ssize_t out0_output_show(struct device *dev,
 				struct device_attribute *attr, char *buf)
 {
-	struct pcf8591_data *data = i2c_get_clientdata(to_i2c_client(dev));
-	return sprintf(buf, "%d\n", data->aout * 10);
+	struct pcf8591_data *data = dev_get_drvdata(dev);
+
+	return sysfs_emit(buf, "%d\n", data->aout * 10);
 }
 
 static ssize_t out0_output_store(struct device *dev,
 				 struct device_attribute *attr,
 				 const char *buf, size_t count)
 {
+	struct pcf8591_data *data = dev_get_drvdata(dev);
 	unsigned long val;
-	struct i2c_client *client = to_i2c_client(dev);
-	struct pcf8591_data *data = i2c_get_clientdata(client);
-	int err;
+	int ret;
 
-	err = kstrtoul(buf, 10, &val);
-	if (err)
-		return err;
+	ret = kstrtoul(buf, 10, &val);
+	if (ret)
+		return ret;
 
 	val /= 10;
 	if (val > 255)
 		return -EINVAL;
 
+	mutex_lock(&data->update_lock);
 	data->aout = val;
-	i2c_smbus_write_byte_data(client, data->control, data->aout);
-	return count;
+	ret = i2c_smbus_write_byte_data(data->client, data->control,
+					data->aout);
+	mutex_unlock(&data->update_lock);
+
+	return ret ? ret : count;
 }
 
 static DEVICE_ATTR_RW(out0_output);
@@ -125,176 +209,121 @@ static DEVICE_ATTR_RW(out0_output);
 static ssize_t out0_enable_show(struct device *dev,
 				struct device_attribute *attr, char *buf)
 {
-	struct pcf8591_data *data = i2c_get_clientdata(to_i2c_client(dev));
-	return sprintf(buf, "%u\n", !(!(data->control & PCF8591_CONTROL_AOEF)));
+	struct pcf8591_data *data = dev_get_drvdata(dev);
+
+	return sysfs_emit(buf, "%u\n",
+			  !!(data->control & PCF8591_CONTROL_AOEF));
 }
 
 static ssize_t out0_enable_store(struct device *dev,
 				 struct device_attribute *attr,
 				 const char *buf, size_t count)
 {
-	struct i2c_client *client = to_i2c_client(dev);
-	struct pcf8591_data *data = i2c_get_clientdata(client);
+	struct pcf8591_data *data = dev_get_drvdata(dev);
 	unsigned long val;
-	int err;
+	int ret;
 
-	err = kstrtoul(buf, 10, &val);
-	if (err)
-		return err;
+	ret = kstrtoul(buf, 10, &val);
+	if (ret)
+		return ret;
 
 	mutex_lock(&data->update_lock);
 	if (val)
 		data->control |= PCF8591_CONTROL_AOEF;
 	else
 		data->control &= ~PCF8591_CONTROL_AOEF;
-	i2c_smbus_write_byte(client, data->control);
+	ret = i2c_smbus_write_byte(data->client, data->control);
 	mutex_unlock(&data->update_lock);
-	return count;
+
+	return ret ? ret : count;
 }
 
 static DEVICE_ATTR_RW(out0_enable);
 
-static struct attribute *pcf8591_attributes[] = {
+static struct attribute *pcf8591_extra_attrs[] = {
 	&dev_attr_out0_enable.attr,
 	&dev_attr_out0_output.attr,
-	&dev_attr_in0_input.attr,
-	&dev_attr_in1_input.attr,
 	NULL
 };
 
-static const struct attribute_group pcf8591_attr_group = {
-	.attrs = pcf8591_attributes,
+static const struct attribute_group pcf8591_extra_group = {
+	.attrs = pcf8591_extra_attrs,
 };
 
-static struct attribute *pcf8591_attributes_opt[] = {
-	&dev_attr_in2_input.attr,
-	&dev_attr_in3_input.attr,
+static const struct attribute_group *pcf8591_extra_groups[] = {
+	&pcf8591_extra_group,
 	NULL
 };
 
-static const struct attribute_group pcf8591_attr_group_opt = {
-	.attrs = pcf8591_attributes_opt,
-};
-
-/*
- * Real code
- */
-
-static int pcf8591_probe(struct i2c_client *client)
-{
-	struct pcf8591_data *data;
-	int err;
-
-	data = devm_kzalloc_obj(&client->dev, struct pcf8591_data);
-	if (!data)
-		return -ENOMEM;
-
-	i2c_set_clientdata(client, data);
-	mutex_init(&data->update_lock);
-
-	/* Initialize the PCF8591 chip */
-	pcf8591_init_client(client);
-
-	/* Register sysfs hooks */
-	err = sysfs_create_group(&client->dev.kobj, &pcf8591_attr_group);
-	if (err)
-		return err;
-
-	/* Register input2 if not in "two differential inputs" mode */
-	if (input_mode != 3) {
-		err = device_create_file(&client->dev, &dev_attr_in2_input);
-		if (err)
-			goto exit_sysfs_remove;
-	}
-
-	/* Register input3 only in "four single ended inputs" mode */
-	if (input_mode == 0) {
-		err = device_create_file(&client->dev, &dev_attr_in3_input);
-		if (err)
-			goto exit_sysfs_remove;
-	}
-
-	data->hwmon_dev = hwmon_device_register(&client->dev);
-	if (IS_ERR(data->hwmon_dev)) {
-		err = PTR_ERR(data->hwmon_dev);
-		goto exit_sysfs_remove;
-	}
-
-	return 0;
-
-exit_sysfs_remove:
-	sysfs_remove_group(&client->dev.kobj, &pcf8591_attr_group_opt);
-	sysfs_remove_group(&client->dev.kobj, &pcf8591_attr_group);
-	return err;
-}
-
-static void pcf8591_remove(struct i2c_client *client)
+static int pcf8591_init_client(struct pcf8591_data *data)
 {
-	struct pcf8591_data *data = i2c_get_clientdata(client);
-
-	hwmon_device_unregister(data->hwmon_dev);
-	sysfs_remove_group(&client->dev.kobj, &pcf8591_attr_group_opt);
-	sysfs_remove_group(&client->dev.kobj, &pcf8591_attr_group);
-}
+	int ret;
 
-/* Called when we have found a new PCF8591. */
-static void pcf8591_init_client(struct i2c_client *client)
-{
-	struct pcf8591_data *data = i2c_get_clientdata(client);
 	data->control = PCF8591_INIT_CONTROL;
 	data->aout = PCF8591_INIT_AOUT;
 
-	i2c_smbus_write_byte_data(client, data->control, data->aout);
+	ret = i2c_smbus_write_byte_data(data->client, data->control,
+					data->aout);
+	if (ret)
+		return ret;
 
 	/*
 	 * The first byte transmitted contains the conversion code of the
 	 * previous read cycle. FLUSH IT!
 	 */
-	i2c_smbus_read_byte(client);
+	i2c_smbus_read_byte(data->client);
+
+	return 0;
 }
 
-static int pcf8591_read_channel(struct device *dev, int channel)
+static int pcf8591_probe(struct i2c_client *client)
 {
-	u8 value;
-	struct i2c_client *client = to_i2c_client(dev);
-	struct pcf8591_data *data = i2c_get_clientdata(client);
+	struct pcf8591_data *data;
+	struct device *hwmon;
+	int ret;
 
-	mutex_lock(&data->update_lock);
+	if (!i2c_check_functionality(client->adapter,
+				     I2C_FUNC_SMBUS_BYTE | I2C_FUNC_SMBUS_BYTE_DATA))
+		return -EOPNOTSUPP;
 
-	if ((data->control & PCF8591_CONTROL_AICH_MASK) != channel) {
-		data->control = (data->control & ~PCF8591_CONTROL_AICH_MASK)
-			      | channel;
-		i2c_smbus_write_byte(client, data->control);
+	data = devm_kzalloc_obj(&client->dev, struct pcf8591_data);
+	if (!data)
+		return -ENOMEM;
 
-		/*
-		 * The first byte transmitted contains the conversion code of
-		 * the previous read cycle. FLUSH IT!
-		 */
-		i2c_smbus_read_byte(client);
-	}
-	value = i2c_smbus_read_byte(client);
+	data->client = client;
+	mutex_init(&data->update_lock);
 
-	mutex_unlock(&data->update_lock);
+	ret = pcf8591_init_client(data);
+	if (ret) {
+		dev_err(&client->dev, "failed to initialize chip: %d\n", ret);
+		return ret;
+	}
 
-	if ((channel == 2 && input_mode == 2) ||
-	    (channel != 3 && (input_mode == 1 || input_mode == 3)))
-		return 10 * REG_TO_SIGNED(value);
-	else
-		return 10 * value;
+	hwmon = devm_hwmon_device_register_with_info(&client->dev, "pcf8591",
+						     data,
+						     &pcf8591_chip_info,
+						     pcf8591_extra_groups);
+	return PTR_ERR_OR_ZERO(hwmon);
 }
 
 static const struct i2c_device_id pcf8591_id[] = {
-	{ .name = "pcf8591" },
+	{ "pcf8591", 0 },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, pcf8591_id);
 
+static const struct of_device_id pcf8591_of_match[] = {
+	{ .compatible = "nxp,pcf8591" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, pcf8591_of_match);
+
 static struct i2c_driver pcf8591_driver = {
 	.driver = {
-		.name	= "pcf8591",
+		.name		= "pcf8591",
+		.of_match_table	= pcf8591_of_match,
 	},
 	.probe		= pcf8591_probe,
-	.remove		= pcf8591_remove,
 	.id_table	= pcf8591_id,
 };
 

-- 
2.56.1


