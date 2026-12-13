Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190934;
	b=Lmb5SGDcS4j6/z2TCUUZuZJQvYREZUrLnVuwtrKqgWc/trOlChK/NN+4TW9jqoIXHHW1
	 7rVYSRf/y+dUvHHxIq+ahGucJm3KAn3cuD49grJh5sSPNhjW0E80RIZBPqH464rcHaEtn
	 IgLawMc8J2keB1Atx6k+4Bxq2b6fMfj+dkPNXm/DuxpckyJb7Gp1ewDaf71vJg6Lbc8V1
	 FAGp3zEpbqfOzSMwR/OdHT2GY9RSquE1AM9l9unRRFONQxeCHvxmioRewrqCNJBwwNIBF
	 4T248CE8PaJgeq4o+Fqp+AQ6lxsodz4j++gmIUGnlOQAoQUogRfcbM9vW/UOMwDQSPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190934;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:X-Source:
	 X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=IZrR4KMmYvz6wIaF/jceprnyhsjEAEhQDXq6BJYjwpk=;
	b=mVxeYc9Ja3DEelJaHPaj3wxfyD4Kd8W20+croBrh/1sZHRTpFxsDgzlOJ+kb+mfVsbKY
	 Jj7MW8ZLaP5OeuQ4UUI0Iyl+zzo/dIdn3pydUu8ZfZQI6jfV3lyj0mNi2Uc+cVnSRLqvA
	 +d5fpIpB+uiZNTSFk8iKKnrn/7CX34jLX6K/JvdMK7HZOqTG9fmSXWTWLnBgTP7GXDMaO
	 PZNmc+J+YK0wuO1AGCO/hBWoa9DUBjz4xaECmtw4V+CYptS0hUKU2r3kMpdWf6XhRidEH
	 2lybMtpWzuWVUIdK+Cnq/BgfTd4PEo4Vgdv0LjXjMG087ebOJ6bYk/iDt0O/Lvmgayg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ZCgSNuWJ;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BDBE606A681
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 19:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BDBE606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ZCgSNuWJ
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id cm0ZxDoFPOOJncpSWxp73H; Sun, 13 Dec 2026 19:42:12 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cpSWxUFPdZHbucpSWx1bbQ; Sun, 13 Dec 2026 19:42:12 +0000
X-Authority-Analysis: v=2.4 cv=ML1gmNZl c=1 sm=1 tr=0 ts=6b1ef514
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=UqCG9HQmAAAA:8 a=PN0R7hEQWUzzIMu6twoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=IZrR4KMmYvz6wIaF/jceprnyhsjEAEhQDXq6BJYjwpk=; b=ZCgSNuWJBa6f
	Y5WVCTeNUaigequxRGjozPh2m9YphnY3Hr0lZl71z95ZS8X5Mo4UHz4edJu8nnDLQgup2bPSkGzFc
	HqYF1hucL8FdwU6SGW25+/dTU9RLbtAZDz1QEXb16CImn22vlDdPakKLH5acXSF3kTo/OKm0zOulM
	OOeJ2aJRqvx1kk1oZhEqcDhmbwmK4AIOf2naoOxW4WuezW1ivQEwDekAWW0mTxyeEO9Ys3mu1/iTP
	dAcF5pSnSBMgBZ1iP0N+8f9l4EODF5Kbf6CzswlZqEogj7rEu0x0x9VD4yXgcO4tUsNxgyAlUZTR5
	/TBJFAIUZVFiDHfeQA7Ukg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:34238 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcpSV-00000000xF8-3GKr;
	Mon, 14 Dec 2026 01:12:11 +0530
Date: Sun, 13 Dec 2026 11:42:11 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Victor Chernyakin <chernyakin.victor.j@outlook.com>
Cc: sashiko-bot@kernel.org, linux-hwmon@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v8] hwmon: Add Razer PWM PC Fan Controller driver
Message-ID: <fbc79a9b-3542-40ff-b47d-e00a04fa6cfc@roeck-us.net>
References: <sashiko-outbox-267163@kernel.org>
 <SN1PR12MB25283B9E1DA1DFCDA3465901A5512@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <SN1PR12MB25283B9E1DA1DFCDA3465901A5512@SN1PR12MB2528.namprd12.prod.outlook.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcpSV-00000000xF8-3GKr
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:34238
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 5
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfBbzrNi67eicPZoUHkBaNzHpIu4nQXKspufiu14MHmkmNsxKWeu3Amzfj8bv5vWoJzFWmOeZsvotJ26iwc3+3hQWJ4xXgrkmoY09ayIpiVPMWo/hZHwC
 YSbP1XnugmGn+PegQs7FU1XzuGVeytG6bIZ44tM4AsIVHHL9QKlt1vaNe9hB0lw3eCA+bURmW8W3nyQHL6233b/uAxx/4PYak0VDlgACkpeNTDhzfnywpUg2

On Sun, Dec 13, 2026 at 01:26:50PM -0600, Victor Chernyakin wrote:
> > 
> > Because hwmon_lock() takes no reference on d->hwmon_dev,
> > hwmon_device_unregister() frees the hwmon_device while hwdev->lock is still
> > held, and devres_release_group() frees d while __razer_pwm_resume() is still
> > using it and issuing HID requests after hid_hw_stop().
> 
> This is a repeat of a problem reported on v5, see my response there [1].
> I don't think this is something a driver should be responsible for handling.
> 
> [1] https://lore.kernel.org/linux-hwmon/SN1PR12MB25288BFD12739FAAAB874D24A5512@SN1PR12MB2528.namprd12.prod.outlook.com/

Possibly, but it is what it is. Gemini suggests that we'll need another
lock to protect against the problem. Here is what it said:

Q: Would a local lock instead of hwmon_lock() be simpler?
  
A:  No. Switching from hwmon_lock() to a per-device d->lock inside struct
    razer_pwm_dev would be more complex and does not solve the race in
    sashiko.log (me: that was Sashiko's feedback) on its own:             
  
  • The root cause is not hwmon_lock(), it is that HID core's
    hid_driver_resume() / hid_driver_reset_resume() do not serialize
    against hid_device_remove(), which runs razer_pwm_remove() and
    then immediately frees d via devres_release_group().
  • Putting a mutex inside d still leaves a UAF window if
    razer_pwm_resume() reads d = hid_get_drvdata(hdev) and gets preempted
    before mutex_lock(&d->lock) while hid_device_remove() completes and
    frees d.
  • Closing that with a per-device lock would require dropping
    devm_kzalloc_obj() in favor of kzalloc_obj() + kref + a static spinlock
    around hid_get/set_drvdata() + a removed flag + redundant locking in
    razer_pwm_hwmon_read() and razer_pwm_hwmon_write().

See below for the suggested changes. 

Thanks, and sorry that this is dragging along so much.

Guenter

---
Subject: [PATCH] hwmon: (razer_pwm_pc_fan_controller) Serialize resume against
 probe/remove

hid_driver_resume() and hid_driver_reset_resume() do not hold hdev's
device or input locks, so razer_pwm_resume() can race with
razer_pwm_remove() (for example via hid_bpf_reconnect() ->
device_reprobe() -> hid_device_remove() running concurrently with
dpm_resume()). Clearing drvdata in razer_pwm_remove() does not wait for
an in-flight razer_pwm_resume(), allowing hwmon_device_unregister() to
free d->hwmon_dev while hwmon_lock(d->hwmon_dev) is still held and
devres_release_group() to free d while __razer_pwm_resume() is still
using it and issuing HID requests after hid_hw_stop().

Add a static razer_pwm_pm_lock mutex to serialize hid_get/set_drvdata()
and razer_pwm_resume() against razer_pwm_probe() and razer_pwm_remove().
razer_pwm_remove() now clears drvdata under razer_pwm_pm_lock before
tearing down hwmon, debugfs, and the HID transport, ensuring any
in-flight razer_pwm_resume() finishes first and any subsequent resume
sees NULL drvdata and returns early.
---
 drivers/hwmon/razer_pwm_pc_fan_controller.c | 27 +++++++++++++++++----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/drivers/hwmon/razer_pwm_pc_fan_controller.c b/drivers/hwmon/razer_pwm_pc_fan_controller.c
index 8e2aab6663f0..90f418110ce5 100644
--- a/drivers/hwmon/razer_pwm_pc_fan_controller.c
+++ b/drivers/hwmon/razer_pwm_pc_fan_controller.c
@@ -16,6 +16,7 @@
  * issues, one thing to check is whether your firmware version differs.
  */
 
+#include <linux/cleanup.h>
 #include <linux/debugfs.h>
 #include <linux/delay.h>
 #include <linux/device.h>
@@ -24,6 +25,7 @@
 #include <linux/hwmon.h>
 #include <linux/jiffies.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/pm.h>
 #include <linux/usb.h>
 
@@ -429,14 +431,24 @@ static void __razer_pwm_resume(struct razer_pwm_dev *d)
 	}
 }
 
+/*
+ * Serializes hid_get/set_drvdata() and razer_pwm_resume() against
+ * razer_pwm_probe() and razer_pwm_remove(), since hid_driver_resume() and
+ * hid_driver_reset_resume() do not hold hdev's device or input locks.
+ */
+static DEFINE_MUTEX(razer_pwm_pm_lock);
+
 static int razer_pwm_resume(struct hid_device *hdev)
 {
-	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
+	struct razer_pwm_dev *d;
 
 	/*
 	 * hid_hw_power() can trigger a resume before probe finishes
-	 * registering hwmon_dev or while remove is tearing down the device.
+	 * registering hwmon_dev, and remove can run concurrently with resume.
 	 */
+	guard(mutex)(&razer_pwm_pm_lock);
+
+	d = hid_get_drvdata(hdev);
 	if (!d)
 		return 0;
 
@@ -508,7 +520,8 @@ static int razer_pwm_probe(struct hid_device *hdev, const struct hid_device_id *
 		goto err_remove_debugfs;
 	}
 
-	hid_set_drvdata(hdev, d);
+	scoped_guard(mutex, &razer_pwm_pm_lock)
+		hid_set_drvdata(hdev, d);
 
 	return 0;
 
@@ -523,9 +536,13 @@ static int razer_pwm_probe(struct hid_device *hdev, const struct hid_device_id *
 
 static void razer_pwm_remove(struct hid_device *hdev)
 {
-	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
+	struct razer_pwm_dev *d;
+
+	scoped_guard(mutex, &razer_pwm_pm_lock) {
+		d = hid_get_drvdata(hdev);
+		hid_set_drvdata(hdev, NULL);
+	}
 
-	hid_set_drvdata(hdev, NULL);
 	hwmon_device_unregister(d->hwmon_dev);
 	debugfs_remove_recursive(d->debugfs);
 	hid_hw_stop(hdev);
-- 
2.56.1.987.g2ec0ab4260-goog

