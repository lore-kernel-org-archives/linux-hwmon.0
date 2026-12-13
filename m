Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203455;
	b=lXKcFs+q95xDXnPmYhBvDP5ydrF4RzuCPnaa3aCUChoDTnsQfVFApR8e8G8julh/zbkU
	 OIuZKdAOhP5OayCFcQ6D/lslm2IOYHVPonrDwuer7DE/upqcK2PmY63OGx4yC0JS0oZ/e
	 i84RHRqFsnnbBot4aytKpK4zuKHWvEmZwzWZjvUyYo8uxZI2Gp89ZXG9tWR5ft2cBFnB2
	 yCYK1P/nbe0aALa6aGiMfAGLYBbK4NdQiWJw0L9i581VSB9rOvPI9L6/Gd/ZySK13FE2a
	 xqYYtFoq4RzVy+5XQ8cvL7feJWorRxivaIt2QQYFwdJ/mFrWmfV/QJzCjZn5DZjnOcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203455;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:
	 X-Source-IP:X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=Cw7RjPpWYNP4cEyPVKLLraoKUMAhLMTESkq1nhBzsyg=;
	b=0g7cjV9K+eaM8xl/VfCwpo7GM6SKjvpTTjsr/hlbpRa5aZ3riSQkSVsBp089vyDBeaaK
	 TPqO+44Ku0mJIH1LgqCiOFl6J27BJqjTyqbJbG9bIqajDQ+yIdSzugR2891YGbQgIqgrw
	 PH7690Rhaba2T+UY0a7XNs2Kh6g6o6dIIZijjbUuleEEhmMalgYZDCHM75nsTXWvUjGd6
	 Vm6rkdpYL6+kbb0+soP70VvmHh/EnPw6GBJ+D4K52X/1sgOxoQNMH5qkk0s2sQIsjbGIq
	 sVSsR3WAwGWxIusLJFnVDVnxL4B7UItbyyicu2gIfXC4evnbS6QPlIAP4vn7BSD4t8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=AyU75gYu;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D97606A327
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 23:10:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6D97606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=AyU75gYu
Received: from eig-obgw-5001b.ext.cloudfilter.net ([10.0.29.181])
	by cmsmtp with ESMTPS
	id cXwZxtdzoX1kwcsiUxVTys; Sun, 13 Dec 2026 23:10:54 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id csiUxdj5Nkya2csiUxldos; Sun, 13 Dec 2026 23:10:54 +0000
X-Authority-Analysis: v=2.4 cv=IqQecK/g c=1 sm=1 tr=0 ts=6b1f25fe
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=_jlGtV7tAAAA:8 a=uChsZFC9AAAA:8
 a=292Biw2gtxYxlvpHEogA:9 a=nlm17XC03S6CtCLSeiRr:22 a=ULtXvzFHYWHLyBAuiDia:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=Cw7RjPpWYNP4cEyPVKLLraoKUMAhLMTESkq1nhBzsyg=; b=AyU75gYuk/r/
	2gbj9v6V7WDjB6vyhf/j4NmXOn+f7UWqVfesA+PLJU+ZfE7hai2KnqENj+vdfdwGzzHlf941Cn3mm
	tU0tJWwMHAxQM3Hj6Ps/1str1BzHXaZDJ+f9/NIT2sPsrRNURSV4Zcx5/jFeNVhGH85ZML0+vvBiA
	to5NnehP4KzmRrnoGmBsFzuYxY4BH0xEM4aZV4ZELxw0o6gpk607+5wArv8QfDnvkV9PyRNeClAXe
	7zcJ1IWbM6yTyHxc6rSd37bM++1zJNTPA1v7lzHGVOSxthkHcpoYtMic7+dK4anxTJY0Ou6U4U5BB
	HHJdJkQ2UnrpdflGXWtmDQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:36798 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcsiT-00000002Uft-3XQa;
	Mon, 14 Dec 2026 04:40:53 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: linux-hwmon@vger.kernel.org
Cc: arctic.it.hk@arctic.de,
	Wilken Gottwalt <wilken.gottwalt@posteo.net>,
	Jonas Malaco <jonas@protocubo.io>,
	Aleksa Savic <savicaleksa83@gmail.com>,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 2/4] hwmon: (corsair-psu) Serialize resume against probe, remove, and hwmon/debugfs
Date: Sun, 13 Dec 2026 15:10:47 -0800
Message-ID: <20261213231049.672514-3-linux@roeck-us.net>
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
X-Exim-ID: 1xcsiT-00000002Uft-3XQa
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:36798
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 18
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfBc3qdeXDgE4XmC+whchawvlqdFB1Gnu1ohzS/i44X9AaXUfLLduNZX0VBdKWFJYeJrsgpu2hb80s2mROTQm6LxxnjfDpa4xzeAo2BpFpcSWXxRzR7lV
 zcNDBv5WSsAZNL57arg/PGbR27PRhh2Kxxpx3Vi1XghXTStQXoaAvlqNpdwN9h1JvzhsjbK6p8ImMAV9GvsGc/GL0tRU0BXzIVLC2B3JrPB5/qEKZeWuspjI

hid_driver_resume() and hid_driver_reset_resume() do not hold hdev's
device or input locks, so corsairpsu_resume() can race with
corsairpsu_probe() and corsairpsu_remove():

- During remove(), corsairpsu_remove() tears down debugfs, hwmon, and the
  HID transport without waiting for an in-flight corsairpsu_resume(),
  allowing devres_release_group() to free priv and priv->cmd_buffer while
  corsairpsu_init() is issuing hid_hw_output_report() and waiting on
  priv->wait_completion.
- During probe(), corsairpsu_resume() does not check for NULL drvdata,
  and hid_set_drvdata() is called before init_completion() and before
  probe finishes its own HID command exchanges and hwmon registration.
- During normal runtime PM resume, corsairpsu_resume() calls
  corsairpsu_init() without holding hwmon_lock(priv->hwmon_dev), racing
  with hwmon and debugfs readers over the shared cmd_buffer and
  wait_completion.

Add a static corsairpsu_pm_lock mutex to serialize hid_get/set_drvdata(),
priv->hwmon_dev publication, and corsairpsu_resume() against probe and
remove. Initialize wait_completion before setting drvdata, publish
priv->hwmon_dev under corsairpsu_pm_lock only after hwmon registration
succeeds, clear drvdata under corsairpsu_pm_lock on probe errors (after
hid_device_io_stop()) and at the start of corsairpsu_remove(), and guard
corsairpsu_resume() with both corsairpsu_pm_lock and
hwmon_lock(priv->hwmon_dev), returning early if drvdata or hwmon_dev is
not yet available.

Fixes: 7656cd217761 ("hwmon: (corsair-psu) fix suspend behavior")
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
---
 drivers/hwmon/corsair-psu.c | 46 +++++++++++++++++++++++++++++--------
 1 file changed, 37 insertions(+), 9 deletions(-)

diff --git a/drivers/hwmon/corsair-psu.c b/drivers/hwmon/corsair-psu.c
index 7258d0e4ce16..9712649e7552 100644
--- a/drivers/hwmon/corsair-psu.c
+++ b/drivers/hwmon/corsair-psu.c
@@ -4,6 +4,7 @@
  * Copyright (C) 2020 Wilken Gottwalt <wilken.gottwalt@posteo.net>
  */
 
+#include <linux/cleanup.h>
 #include <linux/completion.h>
 #include <linux/debugfs.h>
 #include <linux/errno.h>
@@ -12,6 +13,7 @@
 #include <linux/jiffies.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/types.h>
 
@@ -771,9 +773,17 @@ static void corsairpsu_debugfs_init(struct corsairpsu_data *priv)
 
 #endif
 
+/*
+ * Serializes hid_get/set_drvdata() and corsairpsu_resume() against
+ * corsairpsu_probe() and corsairpsu_remove(), since hid_driver_resume() and
+ * hid_driver_reset_resume() do not hold hdev's device or input locks.
+ */
+static DEFINE_MUTEX(corsairpsu_pm_lock);
+
 static int corsairpsu_probe(struct hid_device *hdev, const struct hid_device_id *id)
 {
 	struct corsairpsu_data *priv;
+	struct device *hwmon_dev;
 	int ret;
 
 	priv = devm_kzalloc_obj(&hdev->dev, struct corsairpsu_data);
@@ -797,8 +807,9 @@ static int corsairpsu_probe(struct hid_device *hdev, const struct hid_device_id
 		goto fail_and_stop;
 
 	priv->hdev = hdev;
-	hid_set_drvdata(hdev, priv);
 	init_completion(&priv->wait_completion);
+	scoped_guard(mutex, &corsairpsu_pm_lock)
+		hid_set_drvdata(hdev, priv);
 
 	hid_device_io_start(hdev);
 
@@ -817,21 +828,25 @@ static int corsairpsu_probe(struct hid_device *hdev, const struct hid_device_id
 	corsairpsu_get_criticals(priv);
 	corsairpsu_check_cmd_support(priv);
 
-	priv->hwmon_dev = hwmon_device_register_with_info(&hdev->dev, "corsairpsu", priv,
-							  &corsairpsu_chip_info, NULL);
-
-	if (IS_ERR(priv->hwmon_dev)) {
-		ret = PTR_ERR(priv->hwmon_dev);
+	hwmon_dev = hwmon_device_register_with_info(&hdev->dev, "corsairpsu", priv,
+						    &corsairpsu_chip_info, NULL);
+	if (IS_ERR(hwmon_dev)) {
+		ret = PTR_ERR(hwmon_dev);
 		goto fail_and_close;
 	}
 
+	scoped_guard(mutex, &corsairpsu_pm_lock)
+		priv->hwmon_dev = hwmon_dev;
+
 	corsairpsu_debugfs_init(priv);
 
 	return 0;
 
 fail_and_close:
-	hid_hw_close(hdev);
 	hid_device_io_stop(hdev);
+	scoped_guard(mutex, &corsairpsu_pm_lock)
+		hid_set_drvdata(hdev, NULL);
+	hid_hw_close(hdev);
 fail_and_stop:
 	hid_hw_stop(hdev);
 	return ret;
@@ -839,7 +854,12 @@ static int corsairpsu_probe(struct hid_device *hdev, const struct hid_device_id
 
 static void corsairpsu_remove(struct hid_device *hdev)
 {
-	struct corsairpsu_data *priv = hid_get_drvdata(hdev);
+	struct corsairpsu_data *priv;
+
+	scoped_guard(mutex, &corsairpsu_pm_lock) {
+		priv = hid_get_drvdata(hdev);
+		hid_set_drvdata(hdev, NULL);
+	}
 
 	debugfs_remove_recursive(priv->debugfs);
 	hwmon_device_unregister(priv->hwmon_dev);
@@ -864,7 +884,15 @@ static int corsairpsu_raw_event(struct hid_device *hdev, struct hid_report *repo
 #ifdef CONFIG_PM
 static int corsairpsu_resume(struct hid_device *hdev)
 {
-	struct corsairpsu_data *priv = hid_get_drvdata(hdev);
+	struct corsairpsu_data *priv;
+
+	guard(mutex)(&corsairpsu_pm_lock);
+
+	priv = hid_get_drvdata(hdev);
+	if (!priv || !priv->hwmon_dev)
+		return 0;
+
+	guard(hwmon_lock)(priv->hwmon_dev);
 
 	/* some PSUs turn off the microcontroller during standby, so a reinit is required */
 	return corsairpsu_init(priv);
-- 
2.45.2

