Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606325;
	b=PncnqNRJIJ46F+R6MDNEEcOXNHlpey/VxSryy1bhHO9qURpGJLHC2awFRpsV8Wi5IPOT
	 ZqHzEJ24Z61SxTvl4dXVN1a0PBrqwa08GN0qX1R+d3MwcmVYGx08Z95hAR0/wkqAZpoW5
	 EQJsmOBTR6jBUs7d8fgUsz0K/n47FtxeqU+gYr2Hv+2qxu5iWOB5V8zBv00qqanJn4SlJ
	 klD/QmIvFqHTCXxMnyD4XWFjfkO4fD3xfpjIOpUJA6qx6TwzCMENLowc02acTBLVpW+2h
	 j8+zcPFgiAbD71J8iKrnaLIT25wq+rsEL0LCOAoWU9LIXmK13nCCspqGzazSQbhkrKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606325;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=aNiVZP/Vd6JNeUXLbSjgE83bm4gcm6ECHAhXcR04BEQ=;
	b=ieKueLcLH5YbOybJcEQ5IA7/ZfiFfj80IHj/fw2PZ5UOTEOz1d6yqAhIx4lmkW6lxtEK
	 PdiXK6sRHwNS+3tLJMPm1t8l6QlLEjUdtXYzMkz6o53jwG0FbVLabTNKXkh6hu407hezn
	 e4XhaFFeafj2NhvOF9U0S85Qc8RKleiHUuMyVoMoLANQOOHsUKpHoSl6s2Ar+cCpooVLB
	 fucjGMwBszLa38vF+FMMejBVBCEX2jqyRWcrJnhpq/25ElcrXU4Kkt+xNWcbRkFCwYiKD
	 SrXf4eFWeRwjVKUzeDzuw5pUxXAKiAiivx1s0Sw1murI3LaKYxurmQ8hQ47UIbhgz9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=OYtrBoYJ;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 538F6606A32E;
	Fri, 18 Dec 2026 15:05:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 538F6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=OYtrBoYJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=aNiVZP/Vd6JNeUXLbSjgE83bm4gcm6ECHAhXcR04BEQ=; t=1797606325; x=1798815925; 
	b=OYtrBoYJ9x4TCC4Ema98SWwVODT4RkT8nn5AAwzOhRi6dQTGKeDIuFUyCuHnyexD40xW/lgo8C6
	4wvjEHS6NzagzPNgKPj2tsS6fkv2EAKIb+1BwA4FslbfoHTsJiZOoObDvCGEBgIBmSY/MGueU7tvp
	Lc7oTZptOt/GW5BPX2oeNjRaeIYBHh3kq99Et7Wig71N9T/NQ6PlcugH+50FRC2zi5IZKz6g7E7rc
	Sh96NYdL/SglY4/j2Q6k41FaF7usui/uTb36HvFtA3BeZHrf5n4AIJY230t/08bDUiCA4zBF8J8a2
	3Be8rYGb4ERpunKpNv1Jm00j0G+56GODNjzA==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Fri, 18 Dec 2026 16:04:26 +0100
Subject: [PATCH 1/2] hwmon: Add consumer interface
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-hwmon-readout-v1-1-8d4cdeb2c2d1@kemnade.info>
References: <20261218-hwmon-readout-v1-0-8d4cdeb2c2d1@kemnade.info>
In-Reply-To: <20261218-hwmon-readout-v1-0-8d4cdeb2c2d1@kemnade.info>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Michiel van Beers <michielvanbeers@gmail.com>, 
 Pablo Mazzini <pmazzini@gmail.com>, hrdl <git@hrdl.eu>, antoine@ayakael.net, 
 linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=7555; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=inIelV8ml8tzMwwC40rMyYTFbk7MBNB8Sce9ONseGlY=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrJUuRa4OyeiJRyxw9jaYKluRRrA5W1U2vuVsy3
 4QXHzYmJLqJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCayVLkQAKCRCEYUX6QCjc
 8U4rD/9Gw9QtpxVKzPJBp47ZSnhndVoAbiDxWKKJi6/h2TMNNYMFcEMeb00X0/gElPaE7YjmN6k
 cUNAzSTnADYypEqCKtck23h4bPC8PPgBZDlygaZACLg8JAUyBxXmibbFi2x1PJLx2yYRQjOcthO
 qkEZhbQthWzkSGjooZy820Qgv1xlYVqqbx9QPLy1vKrllPww5zh/29wcIj3B8XEXPRYSTBeHzZd
 8LjyvpOHCUwqtuNVn5YaWWXEz6dH3bsyXS+FzTlVoXSgtfFcq7T95ChiRYfEX06S0aZu/O+xsEx
 6Ts7dpexx1EWaZC591qp3K/yuqoptqqVL+KkKAEwaDCsRG/KD5c9srWlogq3UBTlHKjiDnN2gjy
 lRR+s5FDtcf3w/HuRWn+3QawBuHW8sTnPDlgNTQqp1aNGTsi166C81RvA5n+hp24piUfHYr8wFW
 zbHR+KzIOzOLrqUih4IFNgcCvA/T+BHnC1dBcl3fOqEwETAI0FSndY4eswfIw0OxHEoBa1AaeBL
 vCaw6L9mLSjtIfRrgUGf5nSYW3R6dWb0tRjQADay6QmvntvQH/c6SqJYmgecExYOBt4fORUL27q
 zH9JqRDxq+GkDO4Oj3s8yEMPt2k1Vy+sQTaEvX8IpG08BEqgWUcIC14R0IGRK62WxDNXJtHksk0
 868CXCba0i93ywg==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

There is a need for in kernel use of hwmon values. An usecase is to tune
refresh of EPDs to the temperature. How is it dealt with now:
Some use external IIO drivers instead of hwmon (Pinebook).

The other way to work around the restriction is to wrap it into a thermal
zone to as in:
Documentation/devicetree/bindings/display/repaper.txt
It seems insane to add some more hardware description to work around an
API limitation. In the end, device tree is there to describe hardware and
not the idiosyncratics of kernel APIs.

Typically the measurement function of EPD PMICs like the TPS65185,
SY7636 or FP9931/JD9930 are used, but in the repaper case it is a quite
ordinary temperature sensor.

To simplify and streamline all of this, add an interface to access hwmon
sensors from other kernel drivers.
With this, at the node of hwmon sensors, one need to add
the consumer side.
In case of #hwmon-sensor-cells = <1>, hwmon-sensors can select the nth
sensor of the requested type.

For simplicity only handle devices with chip_info, since they are better
structurized.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 drivers/hwmon/hwmon.c | 144 ++++++++++++++++++++++++++++++++++++++++++++++++++
 include/linux/hwmon.h |  28 ++++++++++
 2 files changed, 172 insertions(+)

diff --git a/drivers/hwmon/hwmon.c b/drivers/hwmon/hwmon.c
index 6cfcdb9f60b77..a687e778b313e 100644
--- a/drivers/hwmon/hwmon.c
+++ b/drivers/hwmon/hwmon.c
@@ -62,6 +62,11 @@ struct hwmon_device_attribute {
 	container_of_const(d, struct hwmon_device_attribute, dev_attr)
 #define to_dev_attr(a) container_of_const(a, struct device_attribute, attr)
 
+/* for in-kernel usage */
+struct hwmon_device_attribute_ext {
+	struct hwmon_device *hwdev;
+	const struct hwmon_device_attribute *hattr;
+};
 /*
  * Thermal zone information
  */
@@ -837,6 +842,136 @@ void hwmon_unlock(struct device *dev)
 }
 EXPORT_SYMBOL_GPL(hwmon_unlock);
 
+struct hwmon_device_attribute_ext *hwmon_get_attribute(struct device *dev, int index,
+						       enum hwmon_sensor_types type,
+						       u32 attr)
+{
+	struct fwnode_reference_args hwmonspec;
+	struct fwnode_handle *fwnode;
+	struct device *hdev;
+	struct hwmon_device *hwmon_dev;
+	const struct attribute *const *attrs;
+	int err;
+
+	if (is_string_attr(type, attr))
+		return ERR_PTR(-EINVAL);
+
+	/* we do not mess with 64bit for now */
+	if (type == hwmon_energy64)
+		return ERR_PTR(-EINVAL);
+
+	if (!dev)
+		return ERR_PTR(-ENOENT);
+
+	fwnode = dev_fwnode(dev);
+	if (!fwnode)
+		return ERR_PTR(-ENOENT);
+
+	err = fwnode_property_get_reference_args(fwnode, "hwmon-sensors",
+						 "#hwmon-sensor-cells", 0,
+						 index, &hwmonspec);
+	if (err)
+		return ERR_PTR(err);
+
+	hdev = class_find_device_by_fwnode(&hwmon_class, hwmonspec.fwnode);
+	if (!hdev) {
+		fwnode_handle_put(hwmonspec.fwnode);
+		return ERR_PTR(-EPROBE_DEFER);
+	}
+
+	hwmon_dev = to_hwmon_device(hdev);
+	if (!hwmon_dev->chip) {
+		err = -EINVAL;
+		goto err_put;
+	}
+
+	index = 0;
+
+	if (hwmonspec.nargs)
+		index = hwmonspec.args[0];
+
+	for (attrs = hwmon_dev->group.attrs_const; *attrs; attrs++) {
+		const struct device_attribute *dattr = to_dev_attr(*attrs);
+		const struct hwmon_device_attribute *hattr = to_hwmon_attr(dattr);
+		struct hwmon_device_attribute_ext *ext;
+
+		if (hattr->type != type)
+			continue;
+
+		if (hattr->index != index)
+			continue;
+
+		if (hattr->attr != attr)
+			continue;
+
+		if (!hattr->ops)
+			continue;
+
+		if (!hattr->ops->read)
+			continue;
+
+		ext = kzalloc_obj(*ext);
+		if (!ext) {
+			err = -ENOMEM;
+			goto err_put;
+		}
+
+		ext->hwdev = hwmon_dev;
+		ext->hattr = hattr;
+		return ext;
+	}
+
+	err = -ENOENT;
+err_put:
+	put_device(hdev);
+	return ERR_PTR(err);
+}
+EXPORT_SYMBOL_NS_GPL(hwmon_get_attribute, "HMWON_CONSUMER");
+
+void hwmon_release_attribute(struct hwmon_device_attribute_ext *ext)
+{
+	put_device(&ext->hwdev->dev);
+	kfree(ext);
+}
+EXPORT_SYMBOL_NS_GPL(hwmon_release_attribute, "HWMON_CONSUMER");
+
+static void devm_hwmon_release_attribute(void *ext)
+{
+	hwmon_release_attribute(ext);
+}
+
+struct hwmon_device_attribute_ext *devm_hwmon_get_attribute(struct device *dev,
+							    int index, enum hwmon_sensor_types type,
+							    u32 attr)
+{
+	struct hwmon_device_attribute_ext *ext = hwmon_get_attribute(dev, index, type, attr);
+	int err;
+
+	if (IS_ERR(ext))
+		return ext;
+
+	err = devm_add_action_or_reset(dev, devm_hwmon_release_attribute, ext);
+	if (err)
+		return ERR_PTR(err);
+
+	return ext;
+}
+EXPORT_SYMBOL_NS_GPL(devm_hwmon_get_attribute, "HWMON_CONSUMER");
+
+int hwmon_read_attribute(struct hwmon_device_attribute_ext *ext, long *val)
+{
+	struct hwmon_device *hwdev = ext->hwdev;
+	const struct hwmon_device_attribute *hattr = ext->hattr;
+
+	guard(mutex)(&hwdev->lock);
+	if (!hwdev->chip)
+		return -ENODEV;
+
+	return hwdev->chip->ops->read(&ext->hwdev->dev, hattr->type,
+				      hattr->attr, hattr->index, val);
+}
+EXPORT_SYMBOL_NS_GPL(hwmon_read_attribute, "HWMON_CONSUMER");
+
 static int hwmon_num_channel_attrs(const struct hwmon_channel_info *info)
 {
 	int i, n;
@@ -1147,6 +1282,7 @@ EXPORT_SYMBOL_GPL(hwmon_device_register);
 void hwmon_device_unregister(struct device *dev)
 {
 	int id;
+	struct hwmon_device *hwdev = to_hwmon_device(dev);
 
 	if (likely(sscanf(dev_name(dev), HWMON_ID_FORMAT, &id) == 1)) {
 		device_unregister(dev);
@@ -1154,6 +1290,14 @@ void hwmon_device_unregister(struct device *dev)
 	} else
 		dev_dbg(dev->parent,
 			"hwmon_device_unregister() failed: bad class ID!\n");
+
+	/*
+	 * Avoid any device attribute read via hwmon-sensors fwnode
+	 * after removal of parent device. Thermal sensor can be expected
+	 * to be teared down here, so no trouble there.
+	 */
+	guard(mutex)(&hwdev->lock);
+	hwdev->chip = NULL;
 }
 EXPORT_SYMBOL_GPL(hwmon_device_unregister);
 
diff --git a/include/linux/hwmon.h b/include/linux/hwmon.h
index a3a7d27f3b5ff..e8aef5341de58 100644
--- a/include/linux/hwmon.h
+++ b/include/linux/hwmon.h
@@ -17,6 +17,7 @@
 
 struct device;
 struct attribute_group;
+struct hwmon_device_attribute_ext;
 
 enum hwmon_sensor_types {
 	hwmon_chip,
@@ -507,6 +508,33 @@ int hwmon_notify_event(struct device *dev, enum hwmon_sensor_types type,
 char *hwmon_sanitize_name(const char *name);
 char *devm_hwmon_sanitize_name(struct device *dev, const char *name);
 
+/**
+ * hwmon_get_attribute() - get an attribute for in kernel usage
+ * @dev: Pointer to consumer device
+ * @index: index in hwmon-sensors fwnode array
+ * @type: sensor type requested
+ * @attr: attribute to be read out, no string or u64 attributes supported
+ *
+ * Returns a handle to the requested attribute or error
+ */
+struct hwmon_device_attribute_ext *
+hwmon_get_attribute(struct device *dev, int index,
+		    enum hwmon_sensor_types type,
+		    u32 attr);
+
+/**
+ * devm_hwmon_get_attribute() - Resource managed version of
+ *				hwmon_get_attribute()
+ */
+struct hwmon_device_attribute_ext *
+devm_hwmon_get_attribute(struct device *dev, int index,
+			 enum hwmon_sensor_types type,
+			 u32 attr);
+
+void hwmon_release_attribute(struct hwmon_device_attribute_ext *ext);
+
+int hwmon_read_attribute(struct hwmon_device_attribute_ext *ext, long *val);
+
 void hwmon_lock(struct device *dev);
 void hwmon_unlock(struct device *dev);
 

-- 
2.47.3

