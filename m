Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203459;
	b=KjZShedexYqYKytSse1/wcXSruQeSWl6ovrlfAcqzc5kRrHkmq6yXw7zjFPAPOq6YzW+
	 stZKXVzuKbNkj+zu0NF6iJzYWWIF6rvOg0zjdhLpm6yCvUz5JwJjUeHk63KayTmaK2655
	 UwZh3gHnTC+XXrO/qGEOM0JJdhOmsR4r2Iq8gxkXKxbICY+7RytOi6NIR6iAgdTDnXicI
	 /bl1OKJvlLF8rfg7Dq45WRuilm0A3lF67O2CGtR7B/5F54IW3xPfz5MG2fLTz/e1BX9Rs
	 1Zm1Fz/VwroqkKDC82o+R8NR2a8+1Mk8Lw4Y9xzePCxxL424wZwRL1TCRNXyAF/HlAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203459;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:
	 X-Source-IP:X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=hiwgma8J/Q1EpO/e/wdGEwoFjE082lzDV3jObiGsqh4=;
	b=i9zqv0fimEO1BSjnOUbGz6RIudcCetdKPrBDGN2/KZxhJ5n7i9OmT5eYwJ9Px+rsKq9m
	 d3a3fGsiDzQNZv25GspbSwbVXhTR2/o7SBvy+9rfR41yx7IhckuYpm9Yk+badBM11YfrH
	 tN+MT4rBmjaHWTv1QTWNOIFHK64Pn33BrvBmclGTvg1H5rDHLnRTmmhdlTsogJz4dM0MX
	 hHjL9tTIphbGzzWiXVbfPUuxYBQVKDVljlxN653pMLDCqCUJ3mdwWyw2PjJKxLJ+fgYEs
	 y/42ZD1ZD1K7FnVwQAKcPYicu1XbAN5tzryMceJOfX0m/W0mXC5N1N4F5haRD8DmxRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=BTqRd3SR;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A38606A31D
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 23:10:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87A38606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=BTqRd3SR
Received: from eig-obgw-5001b.ext.cloudfilter.net ([10.0.29.181])
	by cmsmtp with ESMTPS
	id cfR5xuioYX1kwcsiUxVTyi; Sun, 13 Dec 2026 23:10:54 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id csiTxdj45kya2csiTxldnr; Sun, 13 Dec 2026 23:10:53 +0000
X-Authority-Analysis: v=2.4 cv=IqQecK/g c=1 sm=1 tr=0 ts=6b1f25fd
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=_jlGtV7tAAAA:8 a=gr-CQ9Nm9FBHxPF-swAA:9
 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=hiwgma8J/Q1EpO/e/wdGEwoFjE082lzDV3jObiGsqh4=; b=BTqRd3SRGDq/
	5UZKK0SEaC3gkAREvv6JBhsAmf+DNaju8UOBPur4TLjP7FghEHFNat0Zc68hmWdQfL/Lfej/49CP4
	0V82RKhPAIr6wLp6Tfa5runBuKBt6Qrbarw3rGnLK9nz1zWiECV1AKzRxukiyEk653tAwTHEPMzv9
	2fMuC6lMZeqidkPYNBiG4q0QgkPEzOeWFb5umGOYq6nAYvqnLe56o/ITQVFikbF5uPZzD69wXYIyt
	orX7Dv6m5yV5HF3D+vI8Av7IDifLHheYGeTE8RvuEvexLOPH40EdtjAxk9aTw32jb30ktAqwRetE6
	4T5i38yDoAqQqGCBqy8+bA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:36788 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcsiT-00000002UcP-0OUR;
	Mon, 14 Dec 2026 04:40:53 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: linux-hwmon@vger.kernel.org
Cc: arctic.it.hk@arctic.de,
	Wilken Gottwalt <wilken.gottwalt@posteo.net>,
	Jonas Malaco <jonas@protocubo.io>,
	Aleksa Savic <savicaleksa83@gmail.com>,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 1/4] hwmon: (arctic_fan_controller) Serialize reset_resume against probe/remove
Date: Sun, 13 Dec 2026 15:10:46 -0800
Message-ID: <20261213231049.672514-2-linux@roeck-us.net>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261213231049.672514-1-linux@roeck-us.net>
References: <20261213231049.672514-1-linux@roeck-us.net>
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
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcsiT-00000002UcP-0OUR
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:36788
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 12
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfFMhkr9qNhZvOE251UTI6bHmzlmLgANArRBsIACiyQY1NSSfD9vPf5r6GpxfBa5xxGcYIAtmpcs/blMqk83lQt69Txmk+n1B2iyJLOO49Ea/kin5MA+k
 boUbb2M9uu+DlSCpuFp7V8q1DHzZuovzWkhplCsJg5aSLy7xP/kJ4TBR2xIN57bEkxVbfMJkQDAkGzCaMtHP7ZMvqbBSjKOVTGEQKCgOzAPVe6OcuL6+GsuS

hid_driver_reset_resume() does not hold hdev's device or input locks, so
arctic_fan_reset_resume() can race with both arctic_fan_probe() and
arctic_fan_remove() (for example via hid_bpf_reconnect() ->
device_reprobe() -> hid_device_remove() or USB runtime PM racing with
unbind). arctic_fan_reset_resume() dereferences hid_get_drvdata(hdev)
without a NULL check or synchronization, which can cause a NULL pointer
dereference during probe before drvdata is set, or a use-after-free on
priv and priv->in_report_lock if remove() finishes and
devres_release_group() frees priv while reset_resume() is running.

Add a static arctic_fan_pm_lock mutex to serialize hid_get/set_drvdata()
and arctic_fan_reset_resume() against arctic_fan_probe() and
arctic_fan_remove(). Defer setting drvdata until after hid_hw_start() and
hid_hw_open() succeed, clear drvdata under arctic_fan_pm_lock on the
probe error path (after hid_device_io_stop()) and at the start of
arctic_fan_remove(), and return early in arctic_fan_reset_resume() if
drvdata is NULL.

Fixes: e28d0c73d4d7 ("hwmon: add driver for ARCTIC Fan Controller")
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
---
 drivers/hwmon/arctic_fan_controller.c | 30 ++++++++++++++++++++++++---
 1 file changed, 27 insertions(+), 3 deletions(-)

diff --git a/drivers/hwmon/arctic_fan_controller.c b/drivers/hwmon/arctic_fan_controller.c
index e2e0bb8f2a7f..54ecb05b48cd 100644
--- a/drivers/hwmon/arctic_fan_controller.c
+++ b/drivers/hwmon/arctic_fan_controller.c
@@ -9,6 +9,7 @@
  * when it receives an OUT report from the host.
  */
 
+#include <linux/cleanup.h>
 #include <linux/completion.h>
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
@@ -17,6 +18,7 @@
 #include <linux/jiffies.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/spinlock.h>
 #include <linux/string.h>
 #include <linux/unaligned.h>
@@ -252,11 +254,24 @@ static const struct hwmon_chip_info arctic_fan_chip_info = {
 	.info = arctic_fan_info,
 };
 
+/*
+ * Serializes hid_get/set_drvdata() and arctic_fan_reset_resume() against
+ * arctic_fan_probe() and arctic_fan_remove(), since hid_driver_reset_resume()
+ * does not hold hdev's device or input locks.
+ */
+static DEFINE_MUTEX(arctic_fan_pm_lock);
+
 static int arctic_fan_reset_resume(struct hid_device *hdev)
 {
-	struct arctic_fan_data *priv = hid_get_drvdata(hdev);
+	struct arctic_fan_data *priv;
 	unsigned long flags;
 
+	guard(mutex)(&arctic_fan_pm_lock);
+
+	priv = hid_get_drvdata(hdev);
+	if (!priv)
+		return 0;
+
 	/*
 	 * The device resets its PWM channels to the MCU factory default
 	 * (40%) on power loss during suspend. Restore the cache to that
@@ -292,7 +307,6 @@ static int arctic_fan_probe(struct hid_device *hdev,
 	init_completion(&priv->in_report_received);
 	/* Same MCU factory default as reset_resume(); see ARCTIC_PWM_DEFAULT above. */
 	memset(priv->pwm_duty, ARCTIC_PWM_DEFAULT, sizeof(priv->pwm_duty));
-	hid_set_drvdata(hdev, priv);
 
 	ret = hid_hw_start(hdev, HID_CONNECT_DRIVER);
 	if (ret)
@@ -302,6 +316,9 @@ static int arctic_fan_probe(struct hid_device *hdev,
 	if (ret)
 		goto out_stop;
 
+	scoped_guard(mutex, &arctic_fan_pm_lock)
+		hid_set_drvdata(hdev, priv);
+
 	/*
 	 * Start IO before registering with hwmon. If IO were started after
 	 * hwmon registration, a sysfs write arriving in that narrow window
@@ -330,6 +347,8 @@ static int arctic_fan_probe(struct hid_device *hdev,
 
 out_close:
 	hid_device_io_stop(hdev);
+	scoped_guard(mutex, &arctic_fan_pm_lock)
+		hid_set_drvdata(hdev, NULL);
 	hid_hw_close(hdev);
 out_stop:
 	hid_hw_stop(hdev);
@@ -338,7 +357,12 @@ static int arctic_fan_probe(struct hid_device *hdev,
 
 static void arctic_fan_remove(struct hid_device *hdev)
 {
-	struct arctic_fan_data *priv = hid_get_drvdata(hdev);
+	struct arctic_fan_data *priv;
+
+	scoped_guard(mutex, &arctic_fan_pm_lock) {
+		priv = hid_get_drvdata(hdev);
+		hid_set_drvdata(hdev, NULL);
+	}
 
 	/*
 	 * Unregister hwmon before stopping the HID transport. This removes
-- 
2.45.2

