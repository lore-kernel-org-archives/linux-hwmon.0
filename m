Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203457;
	b=R/Na01TwX612d18bfVTygWnyNUUJshjJEiLi075mNQk8RZASpkyVOHvw0kBmVdQD7NRF
	 76Q9CKdaf0Csg4Z+yWHvVM2kwGnHU/9/SNOr0v22oCjuGlNPsX+TswEReFQ1gM4d8cHga
	 xqFbYeGujauElBhB9WTgndrY3bMmKnwdJ3a/541XHCtDidIEW/IhZfereNaPN0ouc59rB
	 r+hUStFwqzfcKBfX6ps/uKs19rzWZ+kSLsCWuJBrWjcu8k2Qxl8/TQ24TnPwk5RfyI1VJ
	 ouFZPAG4gFO/DErupQzABqF4Cuhd0hs1qW9RCS9okonrOihAHfEPpTYKCCF7GoW3o3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203457;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:
	 X-Source-IP:X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=wxh/MkNnOOtUZUYBgUQqvYSkoh3MH0jlUbUfLW4no8I=;
	b=3SmLQyczgk9CWC1QPRDLOwwslUuM8WYYQdfoXDgTw1eTqXm5ggS4ugh64fGOph6ecLt+
	 DXRUe+TgCWnSQYIZtiouFbgsyayiSLfx2VG79AXISdpGVbtrpFak0scOjhD1L2YBdv9Zq
	 uwP5YvjiZVbaFWP97+cI2Fb7i9JvA25uXO5HE6BivJ9FlxJOdWSE8mb3n/4LIOK0QQ1+B
	 abNI38w3jgHNCnVSbCWSXfi3a3dDIscySzDLralwl4sFlxGe6JtCaLrVj3fFumUFzTxNK
	 lCWBUekx5ysq33M67F9YEu+OYyGfJhlEahMdfPWUpRJFGInNtPBwxip3EL1hKk4gW7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=0qt+pPks;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD45B606A32C
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 23:10:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD45B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=0qt+pPks
Received: from eig-obgw-5004b.ext.cloudfilter.net ([10.0.29.208])
	by cmsmtp with ESMTPS
	id csYzxiWrAV16IcsiWxZd6r; Sun, 13 Dec 2026 23:10:56 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id csiVxR3LqDPUgcsiVxenIK; Sun, 13 Dec 2026 23:10:56 +0000
X-Authority-Analysis: v=2.4 cv=LeQ86ifi c=1 sm=1 tr=0 ts=6b1f2600
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=_jlGtV7tAAAA:8 a=oV9f_pAVW0NYryE__w8A:9
 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=wxh/MkNnOOtUZUYBgUQqvYSkoh3MH0jlUbUfLW4no8I=; b=0qt+pPksOjib
	TwsESvy94LdfyUvuzL3QMt9rK7Afx2EFdkXxuvOuk4MbTlQoMae9ZXXW3KwybcX2o3E3FVAYiX4qi
	1Chaz9SMno4iFml0ZrbGVXSqfzqa8t0FTS9T9xMqu7tA4LND7uKKG6xB+4mq1vPWGsVjRCOaAw0wF
	6pb4GLINhSHeLI65BhmF1jTsZo7YXfh8fhv/jhsRX1xGLlZKaxQtnr6vRYygl27GKsmKVWUipdR0D
	8TkJ4pNUAwJzQODYk2ZX7m2DPjjSdhLZ1KhVH9kiKDlt3G+9Uw7PukRmEcqPieLvuPUOzyDJlR+0N
	zvkSEU3+qhuLojfNMtOBoA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:36828 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcsiV-00000002UlE-1Rqs;
	Mon, 14 Dec 2026 04:40:55 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: linux-hwmon@vger.kernel.org
Cc: arctic.it.hk@arctic.de,
	Wilken Gottwalt <wilken.gottwalt@posteo.net>,
	Jonas Malaco <jonas@protocubo.io>,
	Aleksa Savic <savicaleksa83@gmail.com>,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 4/4] hwmon: (nzxt-smart2) Serialize reset_resume against probe, remove, and hwmon
Date: Sun, 13 Dec 2026 15:10:49 -0800
Message-ID: <20261213231049.672514-5-linux@roeck-us.net>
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
X-Exim-ID: 1xcsiV-00000002UlE-1Rqs
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:36828
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 30
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfOc0g1ZfHkb4npTSXIg8cQx2lcn7GVnUfqFJioQDW+IyzdzBt4VZ9pxVh20FhXAO/h1FALPvzcHUQRvvgkog2tCDnTDUBwNuKZBFietpEB5ek+xxMo98
 R+LKax8reKK3HWCHy+8xaJiZgy+BoA5vqht3k7Y+616jURHvdVgRNkERkErLiOoa3lrp7+dPK+JvC2+4fIw9mnRJb6xb3aWqnmrEdPHk2lKDIWhBgQmvdB7H

hid_driver_reset_resume() does not hold hdev's device or input locks, so
nzxt_smart2_hid_reset_resume() can race with nzxt_smart2_hid_probe(),
nzxt_smart2_hid_remove(), and concurrent hwmon accesses:

- During remove(), nzxt_smart2_hid_remove() tears down hwmon and the HID
  transport without waiting for an in-flight reset_resume(), allowing
  devres_release_group() to free drvdata while reset_resume() is locking
  drvdata->wq.lock and sending HID output reports in init_device().
- During probe(), hid_set_drvdata() is called before init_waitqueue_head(),
  devm_mutex_init(), hid_hw_start(), hid_hw_open(), and before
  drvdata->update_interval is initialized, and reset_resume() does not
  check for NULL drvdata.
- nzxt_smart2_hid_reset_resume() calls init_device() without holding
  drvdata->mutex, racing with probe's init_device() and concurrent hwmon
  writes on drvdata->output_buffer and drvdata->update_interval.

Add a static nzxt_smart2_pm_lock mutex to serialize hid_get/set_drvdata()
and nzxt_smart2_hid_reset_resume() against probe and remove. Initialize
drvdata->update_interval to UPDATE_INTERVAL_DEFAULT_MS before publishing
drvdata, defer hid_set_drvdata() until after wq/mutex init and HID
start/open succeed, clear drvdata under nzxt_smart2_pm_lock on probe
errors (after hid_device_io_stop()) and at the start of
nzxt_smart2_hid_remove(), hold drvdata->mutex around init_device() in
both probe and reset_resume(), and use READ_ONCE()/WRITE_ONCE() for
drvdata->update_interval reads/writes.

Fixes: 53e68c20aeb1 ("hwmon: add driver for NZXT RGB&Fan Controller/Smart Device v2.")
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
---
 drivers/hwmon/nzxt-smart2.c | 46 ++++++++++++++++++++++++++++---------
 1 file changed, 35 insertions(+), 11 deletions(-)

diff --git a/drivers/hwmon/nzxt-smart2.c b/drivers/hwmon/nzxt-smart2.c
index e80c358c7645..65d58f60c7bf 100644
--- a/drivers/hwmon/nzxt-smart2.c
+++ b/drivers/hwmon/nzxt-smart2.c
@@ -5,6 +5,7 @@
  * Copyright (c) 2021 Aleksandr Mezin
  */
 
+#include <linux/cleanup.h>
 #include <linux/hid.h>
 #include <linux/hwmon.h>
 #include <linux/math.h>
@@ -344,7 +345,7 @@ static int nzxt_smart2_hwmon_read(struct device *dev, enum hwmon_sensor_types ty
 	if (type == hwmon_chip) {
 		switch (attr) {
 		case hwmon_chip_update_interval:
-			*val = drvdata->update_interval;
+			*val = READ_ONCE(drvdata->update_interval);
 			return 0;
 
 		default:
@@ -576,7 +577,7 @@ static int set_update_interval(struct drvdata *drvdata, long val)
 	if (ret)
 		return ret;
 
-	drvdata->update_interval = control_byte_to_update_interval(control);
+	WRITE_ONCE(drvdata->update_interval, control_byte_to_update_interval(control));
 	return 0;
 }
 
@@ -704,14 +705,26 @@ static int nzxt_smart2_hid_raw_event(struct hid_device *hdev,
 	return 0;
 }
 
+/*
+ * Serializes hid_get/set_drvdata() and nzxt_smart2_hid_reset_resume() against
+ * nzxt_smart2_hid_probe() and nzxt_smart2_hid_remove(), since
+ * hid_driver_reset_resume() does not hold hdev's device or input locks.
+ */
+static DEFINE_MUTEX(nzxt_smart2_pm_lock);
+
 static int __maybe_unused nzxt_smart2_hid_reset_resume(struct hid_device *hdev)
 {
-	struct drvdata *drvdata = hid_get_drvdata(hdev);
+	struct drvdata *drvdata;
 
-	/*
-	 * Userspace is still frozen (so no concurrent sysfs attribute access
-	 * is possible), but raw_event can already be called concurrently.
-	 */
+	guard(mutex)(&nzxt_smart2_pm_lock);
+
+	drvdata = hid_get_drvdata(hdev);
+	if (!drvdata)
+		return 0;
+
+	guard(mutex)(&drvdata->mutex);
+
+	/* raw_event can already be called concurrently */
 	spin_lock_bh(&drvdata->wq.lock);
 	drvdata->fan_config_received = false;
 	drvdata->pwm_status_received = false;
@@ -732,7 +745,7 @@ static int nzxt_smart2_hid_probe(struct hid_device *hdev,
 		return -ENOMEM;
 
 	drvdata->hid = hdev;
-	hid_set_drvdata(hdev, drvdata);
+	drvdata->update_interval = UPDATE_INTERVAL_DEFAULT_MS;
 
 	init_waitqueue_head(&drvdata->wq);
 
@@ -752,9 +765,13 @@ static int nzxt_smart2_hid_probe(struct hid_device *hdev,
 	if (ret)
 		goto out_hw_stop;
 
+	scoped_guard(mutex, &nzxt_smart2_pm_lock)
+		hid_set_drvdata(hdev, drvdata);
+
 	hid_device_io_start(hdev);
 
-	ret = init_device(drvdata, UPDATE_INTERVAL_DEFAULT_MS);
+	scoped_guard(mutex, &drvdata->mutex)
+		ret = init_device(drvdata, UPDATE_INTERVAL_DEFAULT_MS);
 	if (ret) {
 		dev_err(&hdev->dev, "init_device failed: %d\n", ret);
 		goto out_hw_close;
@@ -771,8 +788,10 @@ static int nzxt_smart2_hid_probe(struct hid_device *hdev,
 	return 0;
 
 out_hw_close:
-	hid_hw_close(hdev);
 	hid_device_io_stop(hdev);
+	scoped_guard(mutex, &nzxt_smart2_pm_lock)
+		hid_set_drvdata(hdev, NULL);
+	hid_hw_close(hdev);
 out_hw_stop:
 	hid_hw_stop(hdev);
 	return ret;
@@ -780,7 +799,12 @@ static int nzxt_smart2_hid_probe(struct hid_device *hdev,
 
 static void nzxt_smart2_hid_remove(struct hid_device *hdev)
 {
-	struct drvdata *drvdata = hid_get_drvdata(hdev);
+	struct drvdata *drvdata;
+
+	scoped_guard(mutex, &nzxt_smart2_pm_lock) {
+		drvdata = hid_get_drvdata(hdev);
+		hid_set_drvdata(hdev, NULL);
+	}
 
 	hwmon_device_unregister(drvdata->hwmon);
 
-- 
2.45.2

