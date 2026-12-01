Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133015;
	b=a8wBjqcE8bL1zmj7Y/7Rpw7XYxiBQMPT3XnXaM5hAFGzQhtuSoIs65heDlFpnjwGo7Mw
	 zKcvE4S4qZXOCTChJayxgIEkB+HM/pSkLjuoz4Q2/T71glDOpGl1FahuNc/mA9usrYuBn
	 7NIyI4txl6+4bTNSVwmvFyYiPPgTdCmpWcY6E/OxN6BtnouUcx9hseKVIYXJQoy0QXeBd
	 Mz3qND9DFBolglNi7DZnyiDOi6ru4O78SmSD+z95yaI5qTXK/9Ec180Lp59mtuMHb95zy
	 +3gZIB8MX3qovxsANaxpc31Y0nGYbnwKPx8wmudFkxUY0Ba3tjktiDNHJc/cr5XInoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=vfL2xseCI3t5Kp/r1Cm317QQbXLd+k4gFD2OJHOMrIM=;
	b=vGKVDKOl3yWO5JH7w5ORB9keuJpJ78OpPb/dc0C2FiNE7u2tl9oah5LMk9qa2sx+N2dM
	 3DXduos/Oa/fwNoFugeU5hTGaRphYGjDmNVXuq+Tpl7vOeQ9AvG5vtbBYm6siNS2ElnR8
	 bTOp5tZ+4KW2K93qgse7KDLKGX+mSTNHVAo08kH19pzxvIdDQVEArs1+wCtivqOA6NwDe
	 /lBJkTtevKRe2daNzfAue/t0Qv2HfIwIISX/CRbDay4BkN7VopslFNYNR9SfDBcOSYfbB
	 qeOjjK2v36IrU+go/poFom26jPF6gCy8tP6rUrNx959CVIjSot8h7wQFJ82rXW4D97Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IvqKmwtE;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76C59606A334
	for <linux-hwmon@vger.kernel.org>; Tue,  1 Dec 2026 13:50:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76C59606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IvqKmwtE
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so114029775e9.3
        for <linux-hwmon@vger.kernel.org>; Tue, 01 Dec 2026 05:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133014; x=1796737814; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vfL2xseCI3t5Kp/r1Cm317QQbXLd+k4gFD2OJHOMrIM=;
        b=IvqKmwtEYDRhGKJ6Pw7ycAtp2hnowTnSVqtDjqSxC2FuzDKWPlWs9fCER92qx4qscK
         lcI7idUdQCCWYLpHtBJMrrpTwiYy2MxrxrMyE0HZmkkrOFTjVhcy6GTX0GanxC6WnJwe
         D5towAQn4bYx9SPqyaI1jX/WccJ0w6nSaf8AkuBzzbJkmQSji7RfmNAxj6B8uptf23Ud
         T+TM6pqsDAkRarORNmG36Es64azM/OcKyjYL7c1tb5MsAdfx8t5WIz9vnWqG8PN9eMCr
         iHA3MLD1ipoacjHL2UTWkJ2ns39WlS4w6DEpFgusPfhI88I7/FcoQ2lK3P3Ypl3n1Q+X
         0W1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133014; x=1796737814;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vfL2xseCI3t5Kp/r1Cm317QQbXLd+k4gFD2OJHOMrIM=;
        b=Uag494KlosI+4YcW+EQ8H3QFdsVsqiAYOM+Ad20AHT/9/0F2D4qoWnC2Sso3VqLSFr
         jr9+CGP01gt7JhI63XGet18WEWoZgD77Jc6EumTZbk3W7MXPrMgBQoBp34VqurMAZs2V
         KpJCGsfmcJcc1R3obHYx8sRM2RhtDiYsxGB2rsfEPxADmSQj6ehexUNdjBEdq2taPfF/
         9xQvvl4FDsM98g4gfQmS6MpIP3srNQj4/7HClbg/a7Ewg5NKLOnqWmMYdyIXfFeeMEVs
         rK4uK4nqM+O9LRZZrCGcHI37zZ9hdQuNXJqtAMWtMfLQ/RRzdd5SlWvaLruef0fCw8Di
         /2rw==
X-Forwarded-Encrypted: i=1; AL+hErHhV8myTtIxjHN6zfI+dRKNdkpB1kwrRSUbR5siUQgMrm8QtqEOblyuELqcHjo/rqj8OG8hMD4ZDqjCng==@vger.kernel.org
X-Gm-Message-State: APuU4Z8JL/rRNrBNSv8SbUnk4n2zM9SmkcwDy2wgcFJCGmZFiUjeKh3F
	eJXusNesxv/UaHWygFy+AorAqBAZAzahM9jn5SnMqzM8K1BQwucds3gs
X-Gm-Gg: AZFdTZczQGqHUVFnuwPc/2SGLij+OVpVuyQ8fC9p1FgPxYZlShZ5xOeiNM061WAl448
	MEKdFPKhTo5l8eUX2cVNNTFk75MIm9cCA82HQzATCXF4LmDxyyo3RvvNqsAxX3wLJdUObtpJu4U
	rpB3BV0CAMgVl3awO+t4Fw2ujKUOiiHV7ZeiDNRpeOpV3+cgVyEE7T9Q1UGte4vQfX1/9soxstI
	M0nj0tIabh0pCFutFIn10MFSZoWNrRWkwhWNukQByM6ppGIjWfeKTiAKXAlXrscrBzvhoGpzap0
	DfFY/aqgpUEbaO4MOofyW/RoYIy+QFCvtx9PzuZkcrAKclFAAAl2TzQSwNIrf0CglZWAgaLM95E
	ix9jTvbTuO/BaZcC+Ui16z+RMRs7LwS0g5Pf98LCKVji4N6ajlfhsSNN7zZ6biiqLyKBaitSRr7
	jY/mq2aiziqssJT4lS8sh1lYQC93QT01ohW+Y9dntCGb9w98z7ePxZZV7kNBNgY575oxaYuN1s1
	S/hLm08JKyBCkruJLjxAddnkDvulYaVXPtiRF1a5nOAqcMflrQhUu2ku/7RfWlQUS1nGkhBHGFt
	60pGM4m4p8MXj8oj2q/hoGMSgsHPU8hOiPgBdIlQuJ31ek+z3HO6EMryP+j0hlpyMrCZFWLTGcA
	f2KGUE4qDIL3UYCk=
X-Received: by 2002:a05:600c:4e93:b0:4a2:190f:cf6a with SMTP id 5b1f17b1804b1-4bb8894283emr745025805e9.35.1796133013686;
        Tue, 01 Dec 2026 05:50:13 -0800 (PST)
Received: from zeus.unificl3slsbnxe8mz.com (212.71.14.70.adsl.dyn.edpnet.net. [212.71.14.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8533579csm861351085e9.2.2026.12.01.05.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:50:13 -0800 (PST)
From: Sander Speetjens <sander.speetjens@gmail.com>
Date: Tue, 01 Dec 2026 14:49:43 +0100
Subject: [PATCH v6 2/3] firmware: raspberrypi: Register PMIC hwmon driver
 on Pi 5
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
Message-Id: <20261201-hwmon-da9091-v6-2-3e08054ea066@gmail.com>
References: <20261201-hwmon-da9091-v6-0-3e08054ea066@gmail.com>
In-Reply-To: <20261201-hwmon-da9091-v6-0-3e08054ea066@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Stefan Wahren <wahrenst@gmx.net>, Guenter Roeck <linux@roeck-us.net>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org, 
 linux-doc@vger.kernel.org, Peter Robinson <pbrobinson@gmail.com>, 
 Sander Speetjens <sander.speetjens@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2331;
 i=sander.speetjens@gmail.com; h=from:subject:message-id;
 bh=tAIZr08b4pJaY3BEjHKxazc3qU+0b5EDIvtMZHmGC7A=;
 b=owEBbQKS/ZANAwAKAXjNeEUMBchnAcsmYgBrDtCTQnd2FGlDnhGZXWlRLGmO2vay0/pCePdJG
 5TrJSXpitaJAjMEAAEKAB0WIQRWUkqLABoRw+7JUQF4zXhFDAXIZwUCaw7QkwAKCRB4zXhFDAXI
 Z0iND/9azD0lwPzvzrOaeBtvOsdp3vcNP48ER/6IQVCGyFUSYImZWsLAgt2Lx9zGUu8DVzdGVVt
 E6Ttwz7g3Tl8C2KPGjD3wcfhjlk3KkOLrjVYtEu/LUAA/Cv1XOM5XkBB8gezUR3+oOjCOhHdqyM
 cgxFJGssZyVGEvjhn0/JS97fpetVdqcCiKonSBlLDCWPt/son4NieyZKNjjKjcgsjpQauJgwKyZ
 Ta5fZcXUf9iakTdydBzp2I01/VZsAI0MkO1mnPp5OYwppJNNkXzUD9/BBFY2opV2pQdU64w6Jqu
 +PRNsKB/6QO8EkC9d8IrDTVZUl8kx3kd4tqr4m1f4jGSG3Hn0bxczycN+KMz6vLp79zwfiLN3N1
 0Q/xot9vquAYJ/xsyN2glDkRRCurORclpnw4vxJnB36oB+7xfE+6SC7rZU34agf3LlV5QPPvYHf
 sp3gfcxB0goAtE07+YochG3fxLrzLInGCk7TwUo2eJ22+h3D5ZqXxHuB4Z9HenVMmhvGYMif4gL
 neJvUEg94HT8uqEPY6gkLQcfj4A1MD5wEDggsiLY5nB95kBIYWIxqgVtrw7GtUwILzRTZPV9F+W
 USJ1iN8OqozSMJoarDZ01W36pnbNBashCM6VK3EWgJWpvLxBPSmp49yv7g3uNEAuiHRlj8Kopiw
 UwgCUp/rPNaPnVA==
X-Developer-Key: i=sander.speetjens@gmail.com; a=openpgp;
 fpr=56524A8B001A11C3EEC9510178CD78450C05C867

Register the raspberrypi-pmic-hwmon platform device
on BCM2712-based Raspberry Pi 5 systems,
including the BCM2712 D0 revision.

Store the registered device in the firmware state
and unregister it during driver removal
to ensure proper resource cleanup.

Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
---
 drivers/firmware/raspberrypi.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/firmware/raspberrypi.c b/drivers/firmware/raspberrypi.c
index 68512224e3ce..6c5989cbbd92 100644
--- a/drivers/firmware/raspberrypi.c
+++ b/drivers/firmware/raspberrypi.c
@@ -34,6 +34,7 @@ struct rpi_firmware {
 
 	struct platform_device *hwmon_dev;
 	struct platform_device *clk_dev;
+	struct platform_device *pmic_dev;
 	struct platform_device *rtc_dev;
 };
 
@@ -249,6 +250,30 @@ static void rpi_register_clk_driver(struct device *dev, struct rpi_firmware *fw)
 	fw->clk_dev = pdev;
 }
 
+static void rpi_register_pmic_driver(struct device *dev, struct rpi_firmware *fw)
+{
+	struct platform_device *pdev;
+	u32 packet;
+	int ret;
+
+	/* Only present on Pi 5 (bcm2712) */
+	if (!(of_machine_is_compatible("brcm,bcm2712") ||
+	      of_machine_is_compatible("brcm,bcm2712-d0")))
+		return;
+
+	ret = rpi_firmware_property(fw, RPI_FIRMWARE_GET_PMIC_ADC,
+				    &packet, sizeof(packet));
+	if (ret)
+		return;
+
+	pdev = platform_device_register_data(dev, "raspberrypi-pmic-hwmon",
+					     -1, NULL, 0);
+	if (IS_ERR(pdev))
+		return;
+
+	fw->pmic_dev = pdev;
+}
+
 static void rpi_register_rtc_driver(struct device *dev, struct rpi_firmware *fw)
 {
 	struct platform_device *pdev;
@@ -371,6 +396,7 @@ static int rpi_firmware_probe(struct platform_device *pdev)
 	rpi_firmware_print_firmware_revision(fw);
 	rpi_register_hwmon_driver(dev, fw);
 	rpi_register_clk_driver(dev, fw);
+	rpi_register_pmic_driver(dev, fw);
 	rpi_register_rtc_driver(dev, fw);
 	rpi_register_reboot_mode(dev, fw);
 
@@ -395,6 +421,8 @@ static void rpi_firmware_remove(struct platform_device *pdev)
 	fw->hwmon_dev = NULL;
 	platform_device_unregister(fw->clk_dev);
 	fw->clk_dev = NULL;
+	platform_device_unregister(fw->pmic_dev);
+	fw->pmic_dev = NULL;
 	platform_device_unregister(fw->rtc_dev);
 	fw->rtc_dev = NULL;
 

-- 
2.56.1

