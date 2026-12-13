Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797146307;
	b=T9Ybi6lGtIZqLB+6e3GJMDOHaISWJcOQMaanNBcjFa1kj5izniQztlwkSg5tYY/z9e0i
	 WcRuytjwK3yWjPybtc+3qpqCUAtSwG6Gj/tC5/gDrU/VmTxm0W6O7ZuxPgUBUmayGVxAt
	 x4IfLLvYwENJfIuTbsttYTtOwiGlJ52/DEp+XmWbcw5wW696nmS3iRSSxxB/B7ZWxxLcU
	 5XB2vp9USjh+Pud3kDDMf8nej1vT/5gCtDsulgWNrGTdem224CRR+kDGRMoGYgv0OOm5D
	 o4x0xj92ythInjUo8sM1l75Skq7SPIyNROF+nnEig0hRtUZP+4KbcXc4MhT/bCrQH6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797146307;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=pWUWVrQ8TaKK6zcaQcWELf0P/0FpVzQv1CbvSQSw998=;
	b=LVZ7TFCJGuTEQOn2uzcpS9Jxv+yDGh45WEVXnhefbhDOPw6D56MByeVu7c1K4CrG9RaU
	 L1Wbc42HfOTcM/TWeqS6wDM3S2JW4ikvdNNmb1Y7+UW4mywHgvAkQ4oH5yXrqXJce5ZBk
	 5EV10SmQT2Qu/WK2hzDp+R4e4vkYytwkYgU9WAsi2NfNTrzJajHcazsp38jymlcMocO8g
	 PQ6GDNyUBelPurAtxRodR1ScCiZay4PgfN90/9GaI0KGoVJSUz7FFzVJrrRg0rdS9fHWi
	 tnq5qJ+wE8YEE6UZ/f91U2WMeNFOU7j2MrocvXKQXfSm5NAuR0NtuZUtNN4T2ooRrcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=rEkT2ucB;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E99A2606A31D
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 07:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E99A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=rEkT2ucB
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id cG9LxwGBZAR1icdqkxFueL; Sun, 13 Dec 2026 07:18:26 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cdqjxuurZl0cZcdqjxVFOA; Sun, 13 Dec 2026 07:18:25 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b1e46c1
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=Qe0cMr92QNFmlkXPyN8A:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=pWUWVrQ8TaKK6zcaQcWELf0P/0FpVzQv1CbvSQSw998=; b=rEkT2ucBY03AMdotC1T9NuBX3g
	87bGxa/eZEfGSsxZ5QZGh4it7suH/AIxMgao8R+dsyBA/D8Yn5TX/tN/qmg0fBh8iLqpjcDqeWYNr
	3Fm8pshH602giBFg58IkGuWzDMi216b5vd8HqD2O0o5cEDG0qA+vcil+SIlvEERMNlAvMJhDvoIZz
	cqntgU55H/dGKXsM+f2tlMsptvGZOLrxlgNJ5RFZAoCCzGJvQmVdKygUqHW/A1vJ4zbz+mfD+UDxq
	7wghYT7F7xlZFrJm3ZySfpAYeePkmue7dzoZ8H8HWOTFiQZ1hvUew+OerKKaowzMskVkqjl/vjIX+
	3FwdSmmg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:55742 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcdqj-00000003RN0-0lmh;
	Sun, 13 Dec 2026 12:48:25 +0530
Date: Sat, 12 Dec 2026 23:18:24 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Victor Chernyakin <chernyakin.victor.j@outlook.com>
Cc: linux-hwmon@vger.kernel.org, sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v5] hwmon: Add Razer PWM PC Fan Controller driver
Message-ID: <4fb18a33-6a0b-43cc-8752-e7361b9dcc6f@roeck-us.net>
References: <6794b92e-f805-4f91-b6eb-cd3c76ffbc41@roeck-us.net>
 <SN1PR12MB252807AA350D1E2D729CB98DA5512@SN1PR12MB2528.namprd12.prod.outlook.com>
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
In-Reply-To: <SN1PR12MB252807AA350D1E2D729CB98DA5512@SN1PR12MB2528.namprd12.prod.outlook.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcdqj-00000003RN0-0lmh
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:55742
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 2
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfCV5PnWJXY7U16d7ZOkL/lZIjstL4t1oMYeXH2U8Er1H8GVOaT1uGGuLXyN2+96zyJu0H1W277xFCY2CkgtiTb9eqMNRmnmaFwfjUK2c1WnfowjW6RHC
 S4h6n9pKLubt/cu57O1anlUcyBBxSJLP2PGinkwYii84WFRnqe3Qw3XZllrGJ+wjNdg/ZvvpWX7X2V1Q53CIqnXkk8u/4Jzcw+mQgdW70mkFHpIZM9KmOXwN

Hi Vitor,

On Sat, Dec 12, 2026 at 11:22:19PM -0600, Victor Chernyakin wrote:
...
> > 
> > Honestly, I was never able to figure out how power management in the Linux kernel
> > actually works. Nowadays I pass the output of Sashiko back into Gemini and let
> > the two sort out the details. Let me know if you want me to do that with v6
> > (or v5) of your driver (Sashiko still isn't happy with it); it would either find
> > a solution while using the hwmon subsystem lock, of introduce a local lock if
> > that doesn't work. I could also do it with both v5 and v6, and we could then
> > decide which solution we like more. Let me know.
> 
> I just read the Sashiko comment under v6: turns out that PM-resuming
> a usb_device also PM-resumes all its interfaces, so v6 is still broken
> in exactly the same way as v5. >_<
> 
> At this point I don't even know what a working solution looks like, so if
> you could try and get the bots to come up with one, that would be great :)
> (since v5 and v6 have the same problems, probably doesn't matter which
> one you base it on.) Thank you for offering! I feel like I'm just walking
> around in circles here...

See below patch, to apply on top of v5. At least according to Gemini,
turns out the fix was quite simple. Please test, and feel free to append
to v5 and send as v7.

Thanks,
Guenter

---
Subject: [PATCH] hwmon: (razer_pwm_pc_fan_controller) Fix resume races during
 probe/remove

hid_driver.{suspend,resume,reset_resume} callbacks are invoked from the
parent USB HID interface via hid_driver_{suspend,resume,reset_resume}()
without holding hdev->dev's device lock. Meanwhile, __hid_device_probe()
assigns hdev->driver before calling probe(), and hid_device_remove() keeps
hdev->driver set across remove(), devres_release_group(), and
hid_close_report().

This causes two issues in razer_pwm_resume(), which passes d->hwmon_dev to
hwmon_lock():

1. During probe, if the driver core's unchecked pm_runtime_get_sync() on
   the parent USB interface fails transiently and leaves the device
   runtime-suspended, hid_hw_power(hdev, PM_HINT_FULLON) (or a concurrent
   runtime resume) can invoke razer_pwm_resume() while d is still NULL,
   d->hwmon_dev is NULL, or d->hwmon_dev holds an ERR_PTR on the error
   path, resulting in a NULL or invalid pointer dereference in
   hwmon_lock().

2. During driver unbind or module removal (where usbhid stays bound),
   razer_pwm_remove() calls hwmon_device_unregister(d->hwmon_dev) before
   hid_hw_power(hdev, PM_HINT_NORMAL). Dropping the interface runtime PM
   reference allows USB autosuspend to start while hdev->driver is still
   set. If usb_suspend_both() rolls back on failure or a runtime resume
   runs before hid_device_remove() clears hdev->driver,
   hid_driver_resume() invokes razer_pwm_resume() after d->hwmon_dev has
   already been freed (and racing with devres_release_group() freeing d),
   causing a use-after-free.

Since the driver holds PM_HINT_FULLON for its entire bound lifetime to
prevent USB runtime suspend and only needs to restore PWM settings on
system resume, move resume handling to driver.pm using
DEFINE_SIMPLE_DEV_PM_OPS() and pm_sleep_ptr(), and drop the no-op
razer_pwm_suspend() callback. System resume callbacks on hdev->dev run
after the parent USB device and usbhid have resumed (including
reset-resume) and are serialized with probe() and remove() by
device_lock(&hdev->dev).

Fixes: df50f21342f7 ("hwmon: Add Razer PWM PC Fan Controller driver")
---
 drivers/hwmon/razer_pwm_pc_fan_controller.c | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/drivers/hwmon/razer_pwm_pc_fan_controller.c b/drivers/hwmon/razer_pwm_pc_fan_controller.c
index 3bfc58beea01..502c3b9a3da8 100644
--- a/drivers/hwmon/razer_pwm_pc_fan_controller.c
+++ b/drivers/hwmon/razer_pwm_pc_fan_controller.c
@@ -24,6 +24,7 @@
 #include <linux/hwmon.h>
 #include <linux/jiffies.h>
 #include <linux/module.h>
+#include <linux/pm.h>
 #include <linux/usb.h>
 
 #define RAZER_PWM_CHANNEL_COUNT		8
@@ -420,11 +421,6 @@ static const struct hwmon_chip_info razer_pwm_chip_info = {
 	.info = razer_pwm_hwmon_info,
 };
 
-static int razer_pwm_suspend(struct hid_device *hdev, pm_message_t message)
-{
-	return 0;
-}
-
 static void __razer_pwm_resume(struct razer_pwm_dev *d)
 {
 	for (int channel = 0; channel < RAZER_PWM_CHANNEL_COUNT; channel++) {
@@ -433,9 +429,9 @@ static void __razer_pwm_resume(struct razer_pwm_dev *d)
 	}
 }
 
-static int razer_pwm_resume(struct hid_device *hdev)
+static int razer_pwm_resume(struct device *dev)
 {
-	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
+	struct razer_pwm_dev *d = dev_get_drvdata(dev);
 
 	guard(hwmon_lock)(d->hwmon_dev);
 
@@ -444,6 +440,8 @@ static int razer_pwm_resume(struct hid_device *hdev)
 	return 0;
 }
 
+static DEFINE_SIMPLE_DEV_PM_OPS(razer_pwm_pm_ops, NULL, razer_pwm_resume);
+
 static int razer_pwm_probe(struct hid_device *hdev, const struct hid_device_id *id)
 {
 	struct usb_interface *intf;
@@ -538,9 +536,9 @@ static struct hid_driver razer_pwm_driver = {
 	.id_table = razer_pwm_table,
 	.probe = razer_pwm_probe,
 	.remove = razer_pwm_remove,
-	.suspend = pm_ptr(razer_pwm_suspend),
-	.resume = pm_ptr(razer_pwm_resume),
-	.reset_resume = pm_ptr(razer_pwm_resume),
+	.driver = {
+		.pm = pm_sleep_ptr(&razer_pwm_pm_ops),
+	},
 };
 
 static int __init razer_pwm_init(void)
-- 
2.56.1.987.g2ec0ab4260-goog


