Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203457;
	b=fhQfuFh2dYRaknu2LsHZ9orytp9H1OMvEfLsuzZZFBpXww/XUMiuIrPUyWAw0Gtn/5pQ
	 D60N2CYxbFFADm2F5M6zwYrgJd+e8pP4BZxu3NYi0juXplvz/tBQgp3YZFf2YlHdkW5o7
	 FxfrF/AnJWWXFl5YAFo8t11V/tDf5T3ScKY8lCUN6S3mps4B6ZPr7BCEz8IguyPcYR40P
	 Xj8msBE/8FDrYZAIi8AAsmBSOL7MFAWDL0io0mgQMmXyieHqKanJaMRZGfHWE4J+BvYaq
	 koCrV/dj0tYKC1jaLGp73Y1fnUJseesDf79It1Xxyp4I/RW+EcvsWqTnmQQzfBu62bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203457;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:
	 X-Source-IP:X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=gJELCB/0njwCEZ4jXU4s8cIFbe6wSNZqKjMkSI32FAU=;
	b=VH7M9yevnpq31fOWafPAaWzmbKn5AxviaVvnU4FmwNYITpUvnkczUrkIeTLT751dqtbb
	 JTJX1n26XBs1W3mMzCI2Y1VjV2etvw2FyxgQXgvwu1y3bJuNmpmLIU3a6lMlzfIclfjyJ
	 3anapxjpzSGON2duO21zzAq6SMxbWpfnmyv1RJdXyxMnkXoVSYMRt66TqHhikJB1uGTHT
	 miC0JgkvLi9Qsu3GHGHSKt0r7bma50giWK8twplchOIA37r8ZFCsCMb6RJRcdsea5Dki/
	 V0RfO5Alrugw1LZlOLUtRgrGHCV7g/6SznT7THzSjquy47lbAviKm0z2Z8vKP6jjv5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=QSTS4FnK;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD3A0606A327
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 23:10:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD3A0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=QSTS4FnK
Received: from eig-obgw-6004b.ext.cloudfilter.net ([10.0.30.210])
	by cmsmtp with ESMTPS
	id cbgqxfoiyV16IcsiVxZd6k; Sun, 13 Dec 2026 23:10:55 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id csiUx9buYYsqScsiVxgtab; Sun, 13 Dec 2026 23:10:55 +0000
X-Authority-Analysis: v=2.4 cv=PIAP+eqC c=1 sm=1 tr=0 ts=6b1f25ff
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=_jlGtV7tAAAA:8 a=pGLkceISAAAA:8
 a=Av6zfJfJ2NvXmmG2_pYA:9 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=gJELCB/0njwCEZ4jXU4s8cIFbe6wSNZqKjMkSI32FAU=; b=QSTS4FnKI0N7
	8Hmk+iQoN8s3rNFmtRkWlznCR5HAnm6bP9D0/8z1wQPP+UVcSLX91jBzoA97S7zoUUK3VDlZp3Dvk
	1FbKV09EVS9EXTceUZyDD542KDk4kuhtn7u+OB/FtGpjSMBgJ0++HDwwvUYK5LbGAEpMRVXkKqoB3
	nJbm0evXUbzHKzk5VyJZvv0Axn5TkJyl6N41HUGEGJkn/EI8PGb1nfr+1sSgbbPN3/fRueI8zb+jn
	itauwYPxAd7u9LNdTmHZjRjicHwDGfiXSSAYymFA1tluaj41FETmaDAlsVT+blsJF9roEZDVYxDOJ
	KVClfT5dj5ycK3YhbXhOdw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:36812 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcsiU-00000002Uii-2VER;
	Mon, 14 Dec 2026 04:40:54 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: linux-hwmon@vger.kernel.org
Cc: arctic.it.hk@arctic.de,
	Wilken Gottwalt <wilken.gottwalt@posteo.net>,
	Jonas Malaco <jonas@protocubo.io>,
	Aleksa Savic <savicaleksa83@gmail.com>,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 3/4] hwmon: (nzxt-kraken3) Serialize reset_resume against probe/remove
Date: Sun, 13 Dec 2026 15:10:48 -0800
Message-ID: <20261213231049.672514-4-linux@roeck-us.net>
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
X-Exim-ID: 1xcsiU-00000002Uii-2VER
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:36812
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 24
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfO2TqM7MxJLVSoTntseSh77iKevo4qDWcFZX58sG2ao1hd0fpKDniOV1RUwEJxqKWE5SevbEjoLlUXSS1Nf6OV9BxV2HUS8VDkNtKAYWnmI0QoXEdEd9
 HiaZHQuAsJ/VTzmaQGNXaZikjW01RUFm5/ZRB2G4k18kT/OLoLjbnDYuu23dz3lqCpzLNyuFlOKpXwIX/EBpLaJ1LzvkWjqSsIVycIygcKlixivcOJBQacbf

hid_driver_reset_resume() does not hold hdev's device or input locks, so
kraken3_reset_resume() can race with kraken3_probe() and kraken3_remove():

- During remove(), kraken3_remove() tears down debugfs, hwmon, and the
  HID transport without waiting for an in-flight kraken3_reset_resume(),
  allowing devres_release_group() to free priv and priv->buffer while
  kraken3_init_device() -> kraken3_write_expanded() is locking
  priv->buffer_lock and calling hid_hw_output_report().
- During probe(), hid_set_drvdata() is called before hid_hw_start(),
  hid_hw_open(), priv->buffer allocation, and mutex_init(), and
  kraken3_init_device() does not check for NULL drvdata.

Add a static kraken3_pm_lock mutex to serialize hid_get/set_drvdata() and
kraken3_reset_resume() against kraken3_probe() and kraken3_remove().
Defer setting drvdata until after HID start/open, buffer allocation, and
lock initialization complete, clear drvdata under kraken3_pm_lock on
probe errors (after hid_device_io_stop()) and at the start of
kraken3_remove(), and pass the validated priv pointer from
kraken3_reset_resume() to kraken3_init_device(), returning early if
drvdata is NULL.

Fixes: f3b4b146eb10 ("hwmon: Add driver for NZXT Kraken X and Z series AIO CPU coolers")
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
---
 drivers/hwmon/nzxt-kraken3.c | 35 +++++++++++++++++++++++++++++------
 1 file changed, 29 insertions(+), 6 deletions(-)

diff --git a/drivers/hwmon/nzxt-kraken3.c b/drivers/hwmon/nzxt-kraken3.c
index 5237e4e7aeb6..6b10e9cfc875 100644
--- a/drivers/hwmon/nzxt-kraken3.c
+++ b/drivers/hwmon/nzxt-kraken3.c
@@ -9,6 +9,7 @@
  * Copyright 2022  Aleksa Savic <savicaleksa83@gmail.com>
  */
 
+#include <linux/cleanup.h>
 #include <linux/debugfs.h>
 #include <linux/hid.h>
 #include <linux/hwmon.h>
@@ -799,9 +800,8 @@ static int kraken3_raw_event(struct hid_device *hdev, struct hid_report *report,
 	return 0;
 }
 
-static int kraken3_init_device(struct hid_device *hdev)
+static int kraken3_init_device(struct kraken3_data *priv)
 {
-	struct kraken3_data *priv = hid_get_drvdata(hdev);
 	int ret;
 
 	/* Set the polling interval */
@@ -836,11 +836,25 @@ static int kraken3_get_fw_ver(struct hid_device *hdev)
 	return 0;
 }
 
+/*
+ * Serializes hid_get/set_drvdata() and kraken3_reset_resume() against
+ * kraken3_probe() and kraken3_remove(), since hid_driver_reset_resume()
+ * does not hold hdev's device or input locks.
+ */
+static DEFINE_MUTEX(kraken3_pm_lock);
+
 static int __maybe_unused kraken3_reset_resume(struct hid_device *hdev)
 {
+	struct kraken3_data *priv;
 	int ret;
 
-	ret = kraken3_init_device(hdev);
+	guard(mutex)(&kraken3_pm_lock);
+
+	priv = hid_get_drvdata(hdev);
+	if (!priv)
+		return 0;
+
+	ret = kraken3_init_device(priv);
 	if (ret)
 		hid_err(hdev, "req init (reset_resume) failed with %d\n", ret);
 
@@ -883,7 +897,6 @@ static int kraken3_probe(struct hid_device *hdev, const struct hid_device_id *id
 		return -ENOMEM;
 
 	priv->hdev = hdev;
-	hid_set_drvdata(hdev, priv);
 
 	/*
 	 * Initialize ->updated to STATUS_VALIDITY seconds in the past, making
@@ -950,8 +963,11 @@ static int kraken3_probe(struct hid_device *hdev, const struct hid_device_id *id
 	init_completion(&priv->status_report_processed);
 	spin_lock_init(&priv->status_completion_lock);
 
+	scoped_guard(mutex, &kraken3_pm_lock)
+		hid_set_drvdata(hdev, priv);
+
 	hid_device_io_start(hdev);
-	ret = kraken3_init_device(hdev);
+	ret = kraken3_init_device(priv);
 	if (ret < 0) {
 		hid_err(hdev, "device init failed with %d\n", ret);
 		goto fail_and_stop_io;
@@ -975,6 +991,8 @@ static int kraken3_probe(struct hid_device *hdev, const struct hid_device_id *id
 
 fail_and_stop_io:
 	hid_device_io_stop(hdev);
+	scoped_guard(mutex, &kraken3_pm_lock)
+		hid_set_drvdata(hdev, NULL);
 fail_and_close:
 	hid_hw_close(hdev);
 fail_and_stop:
@@ -984,7 +1002,12 @@ static int kraken3_probe(struct hid_device *hdev, const struct hid_device_id *id
 
 static void kraken3_remove(struct hid_device *hdev)
 {
-	struct kraken3_data *priv = hid_get_drvdata(hdev);
+	struct kraken3_data *priv;
+
+	scoped_guard(mutex, &kraken3_pm_lock) {
+		priv = hid_get_drvdata(hdev);
+		hid_set_drvdata(hdev, NULL);
+	}
 
 	debugfs_remove_recursive(priv->debugfs);
 	hwmon_device_unregister(priv->hwmon_dev);
-- 
2.45.2

