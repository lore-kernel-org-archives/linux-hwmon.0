Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.33.46.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626112;
	b=Zus/HiFYVpzzGo+DbnmR9gAsABoXSOtvab1NagenHqsfHTFxfUVYwG+O7ACaMMr7GzOW
	 RhBsTmzranxn8+2sET18hUF25BxGwp5gmosRJfsBUKJx9ucQpJQz9n0DbMyWgDaCiGHYA
	 eb1Mp//eD0J5hnTqpi9inN5MjwLcl5gZ0Ms2xwWpRwmhK5A7b2kb3bhooXL37WK/n432W
	 QeoK92IDsZYMzxO6HsBcEO8eOjYyU7auTBTiQ4U3owmrLmNXSOpEbsND0VFa9oeRxGHcG
	 F81zBvyQa8lnJFLdnYUlKGcES4CTIUsw0RYdzYoA3/B0bOTIqVNoGn4iFItmkPPdCbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626112;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=U937YzC4n/Cmow49BC2MHszS1xNsRAq6IAmaX7wr1tI=;
	b=vOtNjWzFlYZvUOiTzH6/mxQSZ03/u19N7JN7b+BN6NDpwcITbRVciGaeuCy+1k3UOo/K
	 Y+mn5aMnZg8lkL4AweO6D1WgLbwXeoPY29tIvQgtIzM+zR8beeOLU+uv00gjziRVtmZNe
	 LqvjyrF0tE5j7s9TPcRnaFhQD0huPLWWT5ksTmAx1bSKR02E5jHeZ7Kssw7ajJdK3H7B3
	 H1Kfl0S7keZ1NIjE+eSFp4qoDkgy/eDOKshdE+z6rBTAw2vDNTBzVm9P2NfHisN/NSkCO
	 ummPrVdpg18cPt/RMxxgYyzxu6Sqr+8TJfflWmkaNPgxNIqrpl61zkfy0gi1KJbwEGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=3mdeb.com;
	spf=pass smtp.mailfrom=3mdeb.com;
	dkim=pass header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=boSNjmqU;
	arc=none smtp.remote-ip=178.33.46.10
Received: from 4.mo561.mail-out.ovh.net (4.mo561.mail-out.ovh.net [178.33.46.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C677606A683
	for <linux-hwmon@vger.kernel.org>; Mon,  7 Dec 2026 06:48:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C677606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=boSNjmqU
Received: from director6.ghost.mail-out.ovh.net (unknown [10.110.54.35])
	by mo561.mail-out.ovh.net (Postfix) with ESMTP id 4jjXk06GXdz5vYG
	for <linux-hwmon@vger.kernel.org>; Mon,  7 Dec 2026 06:48:24 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-rw7nm (unknown [10.108.54.173])
	by director6.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 48DE48029F;
	Mon,  7 Dec 2026 06:48:24 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.108])
	by ghost-submission-7ccd8bbbb6-rw7nm with ESMTPSA
	id 2B+HIrVWFmtJricAbOUhlQ:T4
	(envelope-from <filip.golas@3mdeb.com>); Mon, 07 Dec 2026 06:48:24 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-108S002b1739a99-af77-42b5-b51b-8918b0a205fd,
                    36C03C0CAD89D9D46E7068658BDE17DFAC728EAD) smtp.auth=filip.golas@3mdeb.com
X-OVh-ClientIp:213.192.77.249
From: =?UTF-8?q?Filip=20Go=C5=82a=C5=9B?= <filip.golas@3mdeb.com>
To: =?UTF-8?q?Micha=C5=82=20Kope=C4=87?= <michal.kopec@3mdeb.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Filip=20Go=C5=82a=C5=9B?= <filip.golas@3mdeb.com>
Subject: [PATCH v5 3/3] platform/x86: dasharo-acpi: Add EC fan curve support
Date: Mon,  7 Dec 2026 07:48:19 +0100
Message-ID: <20261207064819.1981211-4-filip.golas@3mdeb.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207064819.1981211-1-filip.golas@3mdeb.com>
References: <20261207064819.1981211-1-filip.golas@3mdeb.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 6248744483436949487
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTExdDZPsEU/fMNPWGW3sShUaxEU/HOoR4PV1D47KQdOnNW1UTIYXnoH3jL9/NsYOp9WsUPh+vZa5NG5akhk+OS34r3g0WThp2goeiNUC2c3HjDufn8gsSkHxGSVOVUl2oBf5MIqs9Kd8qAtbd5RVQntB78wefux8Za6vpnMXcnjRhqP7yrHBDlZd41wqxh6eJUZQpNB387DB1IRmZe1jBH4IBaflolTMQPtVC83vhyiP0qN339QncBeeWJoAqjpgkm0oznZbb2evJsSjhMyzAezE4AHSg6iCj450SptVcQxG/PCBcr9v12j9CAcSRBIza7Nvr5mY3u1hkvhQcKuFYT9QYn8KwIWhHihKB19uvk3qDd8DBK8ryH3WB5pf66B749JdN1wTCRXBaSSBUuwIwIo3VHvC6rEZVEH9P2nm0jdV4jemx8L4nBTyo0M++eYEpLxaZipNF2FmL9qhot8HujfN2qbK702UCzQ/c1tmfoZmMHCgDgmPUbfXJsAZaGiKrHf4AXtx/f1p+Rd+yMT7R+JpHE6941x3rjWyImGJy00Z8leaZ5uBIHBQFAPUfbm+j86BMSDpa+nHXB2Cx9HI4ooSOL5y6K/G75ZToBwKNEr67mmxWZEpNSn3ht0tTmJQgG7NEI19sniVKNdGw1SlrKYFSWNHtLgkINaenqlRF06MQ
DKIM-Signature: a=rsa-sha256; bh=U937YzC4n/Cmow49BC2MHszS1xNsRAq6IAmaX7wr1tI=;
 c=relaxed/relaxed; d=3mdeb.com; h=From; s=ovhmo3617313-selector1;
 t=1796626104; v=1;
 b=boSNjmqUR3mzBCiooOGApYD7CGVeDnp+qM372FSp2PzOwbKMjfpZJWCM2hWL31eIhLmuvxlZ
 x63tDxbZyw2lYw+m5L+91Q+225yu0Hh/KfSnKRv7WnEeVlJ0VwZSRr8JvJLLfr3oT6nEJo8Ng6f
 0lt+54SJfELGgllAdchTTVkOvr4LzwIUkoCa6FhQeeSN8FaLFS8oXvWny27nakjAgOvsWSD/6U9
 qN6aObk29i/aMtDpCQ1sGoXrWkKM11wWiMgf795Pp6K/gS40l6PKf0fWRFg+rxhbWFiLAd4QPRA
 NHybH2bPnPYdtN/G7FHK3a3hBf5A1lJcBTUH/jJN1PYjg==

Expose the four-point fan curve run by the EC as pwmN_auto_pointM_temp
and pwmN_auto_pointM_pwm, so that userspace can read and change it.
The EC validates the curve on every write and keeps running the
previous one if the new curve is invalid.

On shutdown, ask the firmware to store the current curve, so that it is
restored on the next boot.

Fan curve control is only exposed for fans on which the firmware reports
support for it.

Signed-off-by: Filip Gołaś <filip.golas@3mdeb.com>
---
Changes in v2:
- Make the curve point attributes static, so DASHARO_POINT_ATTRS()
  does not define 16 global symbols.
- Reject negative fan curve temperatures before converting them to
  degrees, which can round to positive.
- Use DIV_ROUND_CLOSEST_ULL() for showing curve PWM instead of
  DIV_ROUND_CLOSEST(), so it links on 32-bit x86.
- Setting a curve point stages it, applying it is a separate ACPI call.
  Add a mutex to prevent staging more changes before the first set is
  applied.
- Use dasharo_fan_channel to find correct channel for DASHARO_FEATURE_FAN_POINTS.
- SFCS now takes no arguments and saves all fans. The Dasharo dev
  build previously was accepting and ignoring the argument.

Changes in v3:
- Fix inconsistent use of parentheses in DASHARO_POINT_ATTRS macro
- Create curve point attributes for all 24 PWM channels
- Use DIV_ROUND_CLOSEST for temperature unit conversion
- Use hwmon_lock instead of a private mutex

Changes in v4:
- Remove variable that became unused in v3 in dasharo_probe
- Fix incomplete creation of point attributes for PWM channels 3-24
- Fix possible overflows in curve_point_temp_store after using DIV_ROUND_CLOSEST

Changes in v5:
- Explicitly include sysfs.h, math.h and limits.h
- Keep call and error handling together in dasharo_curve_point_call
---
 drivers/platform/x86/dasharo-acpi.c | 231 +++++++++++++++++++++++++++-
 1 file changed, 230 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/dasharo-acpi.c b/drivers/platform/x86/dasharo-acpi.c
index 9ccbc2f62c66..a6a60d8480dd 100644
--- a/drivers/platform/x86/dasharo-acpi.c
+++ b/drivers/platform/x86/dasharo-acpi.c
@@ -5,9 +5,14 @@
 
 #include <linux/acpi.h>
 #include <linux/array_size.h>
+#include <linux/hwmon-sysfs.h>
 #include <linux/hwmon.h>
+#include <linux/kstrtox.h>
+#include <linux/limits.h>
+#include <linux/math.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
+#include <linux/sysfs.h>
 #include <linux/types.h>
 #include <linux/units.h>
 
@@ -406,6 +411,218 @@ static const struct hwmon_chip_info dasharo_hwmon_chip_info = {
 	.info = dasharo_hwmon_info,
 };
 
+static int dasharo_curve_point_call(struct dasharo_data *data, int pwm_channel, const char *method,
+				    const u64 *args, unsigned int n_args, u64 *ret)
+{
+	int channel;
+
+	channel = dasharo_fan_channel(data, DASHARO_FEATURE_FAN_POINTS, pwm_channel);
+	if (channel < 0)
+		return channel;
+
+	return dasharo_call(data, method, DASHARO_FEATURE_FAN_POINTS, channel, args, n_args, ret);
+}
+
+static int dasharo_curve_point_store(struct dasharo_data *data, int channel, const char *method,
+				     unsigned int point, u64 value)
+{
+	u64 args[2] = { point, value };
+	u64 ret;
+	int err;
+
+	// set of temp/duty
+	err = dasharo_curve_point_call(data, channel, method, args, 2, &ret);
+	if (err)
+		return err;
+	if (ret)
+		return -EPERM;
+
+	// commit
+	err = dasharo_curve_point_call(data, channel, "CFCV", NULL, 0, &ret);
+	if (err)
+		return err;
+
+	// The EC rejected the curve
+	return ret ? -EINVAL : 0;
+}
+
+static ssize_t curve_point_temp_show(struct device *dev, struct device_attribute *attr, char *buf)
+{
+	struct sensor_device_attribute_2 *sattr = to_sensor_dev_attr_2(attr);
+	struct dasharo_data *data = dev_get_drvdata(dev);
+	u64 point = sattr->index;
+	u64 val;
+	int err;
+
+	guard(hwmon_lock)(dev);
+
+	err = dasharo_curve_point_call(data, sattr->nr, "GFPT", &point, 1, &val);
+	if (err)
+		return err;
+
+	return sysfs_emit(buf, "%llu\n", val * MILLIDEGREE_PER_DEGREE);
+}
+
+static ssize_t curve_point_temp_store(struct device *dev, struct device_attribute *attr,
+				      const char *buf, size_t count)
+{
+	struct sensor_device_attribute_2 *sattr = to_sensor_dev_attr_2(attr);
+	struct dasharo_data *data = dev_get_drvdata(dev);
+	long val;
+	int err;
+
+	err = kstrtol(buf, 10, &val);
+	if (err)
+		return err;
+
+	if (val < 0 || val > U8_MAX * MILLIDEGREE_PER_DEGREE)
+		return -EINVAL;
+
+	val = DIV_ROUND_CLOSEST(val, MILLIDEGREE_PER_DEGREE);
+
+	guard(hwmon_lock)(dev);
+
+	err = dasharo_curve_point_store(data, sattr->nr, "SFPT", sattr->index, val);
+	return err ?: count;
+}
+
+static ssize_t curve_point_pwm_show(struct device *dev, struct device_attribute *attr, char *buf)
+{
+	struct sensor_device_attribute_2 *sattr = to_sensor_dev_attr_2(attr);
+	struct dasharo_data *data = dev_get_drvdata(dev);
+	u64 point = sattr->index;
+	u64 val;
+	int err;
+
+	guard(hwmon_lock)(dev);
+
+	err = dasharo_curve_point_call(data, sattr->nr, "GFPD", &point, 1, &val);
+	if (err)
+		return err;
+
+	return sysfs_emit(buf, "%llu\n", DIV_ROUND_CLOSEST_ULL(val * 255, 100));
+}
+
+static ssize_t curve_point_pwm_store(struct device *dev, struct device_attribute *attr,
+				     const char *buf, size_t count)
+{
+	struct sensor_device_attribute_2 *sattr = to_sensor_dev_attr_2(attr);
+	struct dasharo_data *data = dev_get_drvdata(dev);
+	long val;
+	int err;
+
+	err = kstrtol(buf, 10, &val);
+	if (err)
+		return err;
+
+	if (val < 0 || val > 255)
+		return -EINVAL;
+
+	guard(hwmon_lock)(dev);
+
+	err = dasharo_curve_point_store(data, sattr->nr, "SFPD", sattr->index,
+					DIV_ROUND_CLOSEST(val * 100, 255));
+	return err ?: count;
+}
+
+#define DASHARO_POINT_ATTR(ch, pt) \
+	static SENSOR_DEVICE_ATTR_2_RW(pwm##ch##_auto_point##pt##_temp, curve_point_temp, \
+				       (ch) - 1, (pt) - 1); \
+	static SENSOR_DEVICE_ATTR_2_RW(pwm##ch##_auto_point##pt##_pwm, curve_point_pwm, \
+				       (ch) - 1, (pt) - 1)
+
+#define DASHARO_POINT_ATTR_PTRS(ch, pt) \
+	&sensor_dev_attr_pwm##ch##_auto_point##pt##_temp.dev_attr.attr, \
+	&sensor_dev_attr_pwm##ch##_auto_point##pt##_pwm.dev_attr.attr
+
+#define DASHARO_POINT_ATTRS(ch) \
+	DASHARO_POINT_ATTR(ch, 1); \
+	DASHARO_POINT_ATTR(ch, 2); \
+	DASHARO_POINT_ATTR(ch, 3); \
+	DASHARO_POINT_ATTR(ch, 4)
+
+#define DASHARO_CHANNEL_PTRS(ch) \
+	DASHARO_POINT_ATTR_PTRS(ch, 1), \
+	DASHARO_POINT_ATTR_PTRS(ch, 2), \
+	DASHARO_POINT_ATTR_PTRS(ch, 3), \
+	DASHARO_POINT_ATTR_PTRS(ch, 4)
+
+DASHARO_POINT_ATTRS(1);
+DASHARO_POINT_ATTRS(2);
+DASHARO_POINT_ATTRS(3);
+DASHARO_POINT_ATTRS(4);
+DASHARO_POINT_ATTRS(5);
+DASHARO_POINT_ATTRS(6);
+DASHARO_POINT_ATTRS(7);
+DASHARO_POINT_ATTRS(8);
+DASHARO_POINT_ATTRS(9);
+DASHARO_POINT_ATTRS(10);
+DASHARO_POINT_ATTRS(11);
+DASHARO_POINT_ATTRS(12);
+DASHARO_POINT_ATTRS(13);
+DASHARO_POINT_ATTRS(14);
+DASHARO_POINT_ATTRS(15);
+DASHARO_POINT_ATTRS(16);
+DASHARO_POINT_ATTRS(17);
+DASHARO_POINT_ATTRS(18);
+DASHARO_POINT_ATTRS(19);
+DASHARO_POINT_ATTRS(20);
+DASHARO_POINT_ATTRS(21);
+DASHARO_POINT_ATTRS(22);
+DASHARO_POINT_ATTRS(23);
+DASHARO_POINT_ATTRS(24);
+
+static struct attribute *dasharo_point_attrs[] = {
+	DASHARO_CHANNEL_PTRS(1),
+	DASHARO_CHANNEL_PTRS(2),
+	DASHARO_CHANNEL_PTRS(3),
+	DASHARO_CHANNEL_PTRS(4),
+	DASHARO_CHANNEL_PTRS(5),
+	DASHARO_CHANNEL_PTRS(6),
+	DASHARO_CHANNEL_PTRS(7),
+	DASHARO_CHANNEL_PTRS(8),
+	DASHARO_CHANNEL_PTRS(9),
+	DASHARO_CHANNEL_PTRS(10),
+	DASHARO_CHANNEL_PTRS(11),
+	DASHARO_CHANNEL_PTRS(12),
+	DASHARO_CHANNEL_PTRS(13),
+	DASHARO_CHANNEL_PTRS(14),
+	DASHARO_CHANNEL_PTRS(15),
+	DASHARO_CHANNEL_PTRS(16),
+	DASHARO_CHANNEL_PTRS(17),
+	DASHARO_CHANNEL_PTRS(18),
+	DASHARO_CHANNEL_PTRS(19),
+	DASHARO_CHANNEL_PTRS(20),
+	DASHARO_CHANNEL_PTRS(21),
+	DASHARO_CHANNEL_PTRS(22),
+	DASHARO_CHANNEL_PTRS(23),
+	DASHARO_CHANNEL_PTRS(24),
+	NULL
+};
+
+static umode_t dasharo_curve_point_is_visible(struct kobject *kobj, struct attribute *attr, int n)
+{
+	struct device *dev = kobj_to_dev(kobj);
+	struct dasharo_data *data = dev_get_drvdata(dev);
+	struct device_attribute *dattr = container_of(attr, struct device_attribute, attr);
+	int channel = to_sensor_dev_attr_2(dattr)->nr;
+
+	if (dasharo_fan_channel(data, DASHARO_FEATURE_FAN_POINTS, channel) < 0)
+		return 0;
+
+	return attr->mode;
+}
+
+static const struct attribute_group dasharo_point_group = {
+	.attrs = dasharo_point_attrs,
+	.is_visible = dasharo_curve_point_is_visible,
+};
+
+static const struct attribute_group *dasharo_groups[] = {
+	&dasharo_point_group,
+	NULL
+};
+
 static void dasharo_fill_feature_caps(struct dasharo_data *data, enum dasharo_feature feat)
 {
 	struct dasharo_capability *cap;
@@ -441,16 +658,27 @@ static int dasharo_probe(struct platform_device *pdev)
 	if (!data)
 		return -ENOMEM;
 	data->pdev = pdev;
+	platform_set_drvdata(pdev, data);
 
 	for (unsigned int i = 0; i < DASHARO_FEATURE_MAX; ++i)
 		dasharo_fill_feature_caps(data, i);
 
 	hwmon = devm_hwmon_device_register_with_info(&pdev->dev, "dasharo_acpi", data,
-						     &dasharo_hwmon_chip_info, NULL);
+						     &dasharo_hwmon_chip_info, dasharo_groups);
 
 	return PTR_ERR_OR_ZERO(hwmon);
 }
 
+static void dasharo_shutdown(struct platform_device *pdev)
+{
+	struct dasharo_data *data = platform_get_drvdata(pdev);
+	u64 ret;
+
+	/* Let the firmware persist the fan curve the EC runs */
+	if (data->caps_found[DASHARO_FEATURE_FAN_POINTS])
+		acpi_evaluate_integer(ACPI_HANDLE(&pdev->dev), "SFCS", NULL, &ret);
+}
+
 static const struct acpi_device_id dasharo_device_ids[] = {
 	{"DSHR0001", 0},
 	{}
@@ -463,6 +691,7 @@ static struct platform_driver dasharo_driver = {
 		.acpi_match_table = dasharo_device_ids,
 	},
 	.probe = dasharo_probe,
+	.shutdown = dasharo_shutdown,
 };
 module_platform_driver(dasharo_driver);
 
-- 
2.56.1

