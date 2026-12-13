Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178947;
	b=4oatHdMoXsr1QmglFIerLh67DLA35DliE9NsZfWIIPpfGyKXc2Nkx0oGPTSi/TUoqUDm
	 Q7VXJZLWrQHlyDrzwUbHw6R8UROjKSdpIUjQWvSsUGCosa7HpT6MR/5ZSbTeHNltnT39A
	 J4B9ltD/iNbEvJAfQq0A+8hF3PpSi/WpzeBl233aBnM1vKr4OgzI6fHRvo7wUHWIC3VrC
	 xOEzZ/IipqmtBaYtgcZSykX4VYbxIzRwlE8iCSy58AFIta3lUrZBQ7StbVj1S0SLe9Wg1
	 t9K0MN2NjILz+/1J2MWA5uaqhXONlV0mNMDY4sy/4F2zmi+Qt4eU6f4L1vIUMdiH0rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178947;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=wJsZVQGV5JbCQSp9HZ9l9OfaXmxK83Deav/O0HhM9p0=;
	b=C7mb4tDsIue/jBYdY2KIXao7Oe1k4dCZhpkz6mk1YpRIi6ifH4dhNumAHcQpvTUcw4Yo
	 e5tT7ZnemdNLpn0szxKCBfakD04dBQSaIo3HI5lceWDWU5iD+LaNZpdvSVj6q2uj1Yzpv
	 4XYrzSgDcnU6bJc70257JKyTswHYEWuYMwrbGaYbFWj5coc7d4Hc7ZexUU2wbdMgeZNp8
	 c5ACSy1r31bUcvjEEHjG1PGD82kbPZqVYElzv/h9GY47biMyXEqCsGCx/q2Hnm/mptPqc
	 owGNXTp+w0TcfuCDRkOWA9xH2KyRzi06HxmGc9ucMX1Ze2oZxipmSpVomfzUjCefJdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Cd88K1Ix;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2100606A327
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 16:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2100606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Cd88K1Ix
Received: from eig-obgw-6005b.ext.cloudfilter.net ([10.0.30.162])
	by cmsmtp with ESMTPS
	id cbgpxfoiIV16IcmLBxYKyy; Sun, 13 Dec 2026 16:22:26 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cmLBxLTNfI1BWcmLBxshEv; Sun, 13 Dec 2026 16:22:25 +0000
X-Authority-Analysis: v=2.4 cv=a8Yw9VSF c=1 sm=1 tr=0 ts=6b1ec641
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=UqCG9HQmAAAA:8
 a=D2aswLyc9TLcukDIKfUA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=wJsZVQGV5JbCQSp9HZ9l9OfaXmxK83Deav/O0HhM9p0=; b=Cd88K1IxGx8q343IRdNuKq7Wi4
	cTVfm/btkU5qCVUvNiI0OcNDrhzayAKCtMzSeGF+HGHm60vXq+D7dONomSWrng3u7a4Rs09b6cC9m
	DELqcMgA0N+6ZVuQQgJgcwzY7E1GH3zLubl4hRsgXXTCIQH8K2ToS4tJgz1XF461nW2HyeP/cOIS3
	QXPVRmw/u7GyDE+h6pyxgyRzhhefW+WF06JGOrMVlgKDR/yjwFUN20x9PoTSdC/dSGwi/V0i2nvYu
	VdpKH74kD5CiRmr9cgg6XvvGjs0GjY8zssHX0+wQEoGthw63rqvJaLH1e0gm4m1FXEiyCmzvMIa7y
	+mW73NyQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:34636 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcmLB-00000003eyD-098F;
	Sun, 13 Dec 2026 21:52:25 +0530
Date: Sun, 13 Dec 2026 08:22:24 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Victor Chernyakin <chernyakin.victor.j@outlook.com>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7] hwmon: Add Razer PWM PC Fan Controller driver
Message-ID: <8d60d8fe-1390-4e5f-8e02-0ae7ff4c719a@roeck-us.net>
References: <SN1PR12MB25285BEAE784C35DE6B4CBBBA5512@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <SN1PR12MB25285BEAE784C35DE6B4CBBBA5512@SN1PR12MB2528.namprd12.prod.outlook.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcmLB-00000003eyD-098F
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:34636
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 19
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfO56BXVyuPSg6DJiONPoeunb3Eml4pwcKApeDEjKc3hdUP0ouf6vlewBErJccxzqMIOUVjOYkQPsXbQ5FKeQOZCkb0rVwdR5UDU6jne40EMmA5fxiObt
 GytVHfraJrOVTkDdkkOX5mK6Dv8PooYL+jCpDnnmqlYOoyMlkGGi3hJulNd0ydFsl+yJPn1PW2lnEspAr0xyZP+U8JxO6TJM/lrQLIuvbJmnbIRmL/oXXNKl

On Sun, Dec 13, 2026 at 09:04:26AM -0600, Victor Chernyakin wrote:
> This is a USB fan controller (VID 0x1532, PID 0x0F3C) that supports
> up to 8 connected fans. The driver exposes their RPM readings and allows
> setting their PWM duty cycles.
> 
> The controller can report which of its ports actually have fans connected,
> and whether those fans are 3-wire or 4-wire. The driver uses this
> information to limit the exposed sysfs attributes to meaningful ones.
> 
> Although the controller supports hotplugging fans (it can generate an event
> when this happens), I've chosen to not implement this in the driver,
> because it seems like a big headache (manually tracking and dynamically
> adding/removing all those sysfs files) for little gain (is anyone actually
> hotplugging their fans?). Instead the driver just queries which fans are
> present once at startup and goes with that.
> 
> Signed-off-by: Victor Chernyakin <chernyakin.victor.j@outlook.com>
> --

AI round 2 below. Passed local Sashiko (again). Let's see what public Sashiko
has to say.

Thanks,
Guenter

----
Subject: [PATCH] hwmon: (razer_pwm_pc_fan_controller) Use HID PM ops and
 devm_kzalloc_obj

Fix two issues in the Razer PWM PC Fan Controller driver:

1. Replace the private struct hid_driver .driver.pm hook and
   DEFINE_SIMPLE_DEV_PM_OPS() with struct hid_driver's public .resume
   and .reset_resume callbacks wrapped in pm_ptr().

   Hooking .driver.pm bypasses usbhid's hid_resume() and
   hid_reset_resume() / hid_post_reset() gating. If the controller is
   disconnected while suspended, usb_resume() turns -ENODEV/-ESHUTDOWN
   into 0, so device_resume() still invokes razer_pwm_resume() and sends
   HID feature reports to a disconnected device. It also relies on
   hid_bus_type.pm remaining NULL, since device_resume() only falls back
   to dev->driver->pm when the bus provides no PM callback.

   Because __hid_device_probe() sets hdev->driver before calling
   .probe(), hid_hw_power(hdev, PM_HINT_FULLON) (or a concurrent resume
   triggered by another interface) can invoke razer_pwm_resume() before
   hwmon_dev is registered, and hid_hw_power(hdev, PM_HINT_NORMAL) in
   .remove() (or the window before hid_device_remove() clears
   hdev->driver) can invoke it after hwmon_dev or driver data is torn
   down. Defer hid_set_drvdata() until after
   hwmon_device_register_with_info() succeeds, clear it at the start of
   razer_pwm_remove(), and return early in razer_pwm_resume() if
   hid_get_drvdata(hdev) is NULL.

2. Use devm_kzalloc_obj(&hdev->dev, *d) instead of
   devm_kzalloc(&hdev->dev, sizeof(*d), GFP_KERNEL) in razer_pwm_probe()
   for consistency with the treewide devm_kmalloc_obj() conversion in
   commit 4dd10fbbeb9c ("treewide: Convert devm_kmalloc() family to the
   devm_kmalloc_obj() family").

Fixes: 35a449a8a038 ("hwmon: Add Razer PWM PC Fan Controller driver")
---
 drivers/hwmon/razer_pwm_pc_fan_controller.c | 40 ++++++++++++---------
 1 file changed, 24 insertions(+), 16 deletions(-)

diff --git a/drivers/hwmon/razer_pwm_pc_fan_controller.c b/drivers/hwmon/razer_pwm_pc_fan_controller.c
index 502c3b9a3da8..0eca6948aa0c 100644
--- a/drivers/hwmon/razer_pwm_pc_fan_controller.c
+++ b/drivers/hwmon/razer_pwm_pc_fan_controller.c
@@ -429,9 +429,16 @@ static void __razer_pwm_resume(struct razer_pwm_dev *d)
 	}
 }
 
-static int razer_pwm_resume(struct device *dev)
+static int razer_pwm_resume(struct hid_device *hdev)
 {
-	struct razer_pwm_dev *d = dev_get_drvdata(dev);
+	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
+
+	/*
+	 * hid_hw_power() can trigger a resume before probe finishes
+	 * registering hwmon_dev or while remove is tearing down the device.
+	 */
+	if (!d)
+		return 0;
 
 	guard(hwmon_lock)(d->hwmon_dev);
 
@@ -440,11 +447,10 @@ static int razer_pwm_resume(struct device *dev)
 	return 0;
 }
 
-static DEFINE_SIMPLE_DEV_PM_OPS(razer_pwm_pm_ops, NULL, razer_pwm_resume);
-
 static int razer_pwm_probe(struct hid_device *hdev, const struct hid_device_id *id)
 {
 	struct usb_interface *intf;
+	struct device *hwmon_dev;
 	struct razer_pwm_dev *d;
 	int ret;
 
@@ -455,12 +461,11 @@ static int razer_pwm_probe(struct hid_device *hdev, const struct hid_device_id *
 	if (intf->cur_altsetting->desc.bInterfaceNumber != 0)
 		return -ENODEV;
 
-	d = devm_kzalloc(&hdev->dev, sizeof(*d), GFP_KERNEL);
+	d = devm_kzalloc_obj(&hdev->dev, *d);
 	if (!d)
 		return -ENOMEM;
 
 	d->hdev = hdev;
-	hid_set_drvdata(hdev, d);
 
 	ret = hid_parse(hdev);
 	if (ret)
@@ -494,16 +499,19 @@ static int razer_pwm_probe(struct hid_device *hdev, const struct hid_device_id *
 
 	razer_pwm_debugfs_init(d);
 
-	d->hwmon_dev = hwmon_device_register_with_info(&hdev->dev,
-						       "razer_pwm_pc_fan_controller",
-						       d,
-						       &razer_pwm_chip_info,
-						       NULL);
-	if (IS_ERR(d->hwmon_dev)) {
-		ret = PTR_ERR(d->hwmon_dev);
+	hwmon_dev = hwmon_device_register_with_info(&hdev->dev,
+						    "razer_pwm_pc_fan_controller",
+						    d,
+						    &razer_pwm_chip_info,
+						    NULL);
+	if (IS_ERR(hwmon_dev)) {
+		ret = PTR_ERR(hwmon_dev);
 		goto err_remove_debugfs;
 	}
 
+	d->hwmon_dev = hwmon_dev;
+	hid_set_drvdata(hdev, d);
+
 	return 0;
 
 err_remove_debugfs:
@@ -519,6 +527,7 @@ static void razer_pwm_remove(struct hid_device *hdev)
 {
 	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
 
+	hid_set_drvdata(hdev, NULL);
 	hwmon_device_unregister(d->hwmon_dev);
 	debugfs_remove_recursive(d->debugfs);
 	hid_hw_stop(hdev);
@@ -536,9 +545,8 @@ static struct hid_driver razer_pwm_driver = {
 	.id_table = razer_pwm_table,
 	.probe = razer_pwm_probe,
 	.remove = razer_pwm_remove,
-	.driver = {
-		.pm = pm_sleep_ptr(&razer_pwm_pm_ops),
-	},
+	.resume = pm_ptr(razer_pwm_resume),
+	.reset_resume = pm_ptr(razer_pwm_resume),
 };
 
 static int __init razer_pwm_init(void)
-- 
2.56.1.987.g2ec0ab4260-goog

