Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147155;
	b=JcOE/wdiYPxVsyqIef4y5HW5+bGEVaXo0FsfJujWw612pzEVq4GLRuT4VZBHLYaX5Ukp
	 C7aJu4bDTyffFVjl0GEyx8kG3RwVoPhpGwi7yVkPSVE5cBVzkdE2I1b/BOjpq0/A7jvkg
	 VAh1hhPJc6jcA1xUdEVOdNj9ZHVVMbStTPOzRkMaTShF33xxceh+sv5+NVC4ojDqfyxdL
	 oRgcDkqOktWW6RJTXGDN7g5PnmS7lZ1kkluxnbZU8Kb6nBYzDEniqrYoiLHOISIF1uSyn
	 OBZM0CN3TTX7GrQMWaFrG6gKroB5iQtNmFrFsao8GhPwpCiL/pk9mYiGJBctw3aqSng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147155;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=gLK52RD3R/z3ipDxnFOGHCR6WdB/hBKCwhg2JbyY7jo=;
	b=zw2byJrNxumIDa+xWpN/+bbHGQMOM2g5WY0IG0Cmh7FcWQWXI6WL9ijwMehgs54cBvMi
	 9J2Pk2Oi9eJejCS439B6AsOWPKU2K5TkcBWTtlytl4zJ48Ku3XBLAVTIfNFgH4pIvMMgf
	 48E/Y+DBBnrgFiJulkNXDzEYJTaBngiLPLGlL6d7+l486a8mPJlKvIBmRM3928QZ6HIF4
	 I3yUmrvyXNnb7jLutQR8QHpzhLuhB7WbDU+hG2WZDgLNL3JTGrYENRAlOgkzeBvlr8IaG
	 NMy1sZfJs10krt4qBQAeFKEZjwtLgg3MARfbYU7fI07TrfqGFi7l/jwCRV1NVFUGJGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LlBXRson;
	arc=none smtp.remote-ip=74.125.82.228
Received: from mail-dy1-f228.google.com (mail-dy1-f228.google.com [74.125.82.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C5B606ADC2
	for <linux-hwmon@vger.kernel.org>; Tue,  1 Dec 2026 17:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72C5B606ADC2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LlBXRson
Received: by mail-dy1-f228.google.com with SMTP id 5a478bee46e88-386c336eab8so9515951eec.0
        for <linux-hwmon@vger.kernel.org>; Tue, 01 Dec 2026 09:45:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147154; x=1796751954;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gLK52RD3R/z3ipDxnFOGHCR6WdB/hBKCwhg2JbyY7jo=;
        b=VzD+oOfSA0JSK9XtI9ONbMlXsTladm2vH/gmxFzLZJBm0By4amUGp8FrzV/Iw/EDcb
         IzhFaZNTRxNLNS7c4Jh0R1QQZAcH6xLY/rw0d3DX59OFOy+cposzpfNSv4lGca+wJDZj
         Q0oYtWXn0O8ywcYUso7pjzGST3wRQLNSCxCtguE+rysrIf1/kqkk0uGMz+WWnMvgpy7m
         4J08m3eFk1+tUHH8/Gc9XzHGN/j31UY/261Lkm6bof41FIwup+a2B6vDHD2I6Fc3dbdD
         RLCQPuIZVSJwLl/RX6qWioYL6/GOvQogZtm/TGlbIbx6ble4/jRoLdthdBnnXmCUiwOx
         OIew==
X-Gm-Message-State: APuU4Z/IIZn4e5rkG4rBn06V1AMB3i6bL+Iao2btcWtNr9UJQWstNtny
	EvcDjkFPjmI/m84wGdLr1O7jmntKqn6Yibve6yi/BvvTW7zC8MZsBnT5gRhxBN49ppJgYOjYEhk
	/Mvmn4FYj3pLv3rD9zbl2hGY5Qzl/YxAheZ6a0hcBjRp6tDzCCkOlY0xv3sEgonyMO2WtX/CIvB
	zcQhgREyRjpu4FeWTbrQEaK2UZ6Y1cVaXAVA+aPcoAX6j8grwFgbbQ7CQ+z2rarFodjVkdCnKiI
	BcWC77Op9QhBWBWtnG3Xc4=
X-Gm-Gg: AZFdTZdSJl7dT93m62NM6xs1wqAq8zQAvyx8siUotOg/+gVeUyKcLdRf/T8OUuBl8Qn
	uj76myJTBwiSIaS4WCCtDh8woSiwOt8paunjqj+A+KSnq2PkHgS0VT/oHcIhE9krWdFiAS6k/Lk
	YCp/MBpOvVt1KTlR6qepNeODlIKJ0EQz48KGqK6KN3uBwhqMy+KKNA85WfRyViyGNENozSayKUc
	2gawOs9/rp39oVMthZ3Vuz3bF/YUIX088RnYLl+kXDGVUiz63RZ4ZVJ0aFQWUko0bdTWiZLOguh
	YZD7mLjBuNpsXu2ESvIyv++nWLL5rWbk1OKI9joqLANFyLxxfenBUmfZwBcngZmdXNyB7PYDqSr
	4dC29fI/DQ34v73HZwFSGk45iAH61wgPp7+4LET7ah6sNIsPdk9xOmbgMmQ87HpsvgMczcVnxV3
	PGybPev5qoJpoVAbP7ixE2+uOeIkuHbrhVnrTKPnXT
X-Received: by 2002:a05:7300:cd86:b0:36c:a3ae:936e with SMTP id 5a478bee46e88-384b398741bmr52582098eec.5.1796147154095;
        Tue, 01 Dec 2026 09:45:54 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-3856466a05asm6015293eec.3.2026.12.01.09.45.53
        for <linux-hwmon@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:45:54 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e93ada888so5747056241.0
        for <linux-hwmon@vger.kernel.org>; Tue, 01 Dec 2026 09:45:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796147152; x=1796751952; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gLK52RD3R/z3ipDxnFOGHCR6WdB/hBKCwhg2JbyY7jo=;
        b=LlBXRsonKx3ToFqkeBla94LKcFwF02OOAok/op/uaEUfDlPv5q73vCoToJLNv2pKu0
         yYfRUKDnzGdeanDYMVDaZmNfzRBpQF+2E1PXVFPX63FQLn4eFvIHDSHUamW5zOgA4+Bz
         UADsFE/dBxKFnh412H/IHQDDbidgrLeSq1oTI=
X-Received: by 2002:a05:6102:e13:b0:7bf:8ec:4996 with SMTP id ada2fe7eead31-7d6db9d165dmr17284277137.20.1796147152160;
        Tue, 01 Dec 2026 09:45:52 -0800 (PST)
X-Received: by 2002:a05:6102:e13:b0:7bf:8ec:4996 with SMTP id ada2fe7eead31-7d6db9d165dmr17284221137.20.1796147151418;
        Tue, 01 Dec 2026 09:45:51 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a16754sm327221356d6.39.2026.12.01.09.45.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:45:50 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: linux-hwmon@vger.kernel.org
Cc: Yuval Raviv <yuval.raviv@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	bcm-kernel-feedback-list@broadcom.com
Subject: [PATCH v2 3/3] hwmon: ina2xx: add support for TI INA236 power monitor
Date: Tue,  1 Dec 2026 09:45:32 -0800
Message-Id: <20261201174532.3114634-4-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201174532.3114634-1-florian.fainelli@broadcom.com>
References: <20261201174532.3114634-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Yuval Raviv <yuval.raviv@broadcom.com>

The INA236 shares the same electrical characteristics as the already
supported INA232 (calibration value, shunt/bus-voltage/power LSBs,
alert support, update interval), and no code path in the driver needs
to tell the two apart. Add it to the I2C device ID table and OF match
table using the existing ina232 configuration, and list it in the Kconfig
help text and in the driver documentation.

Signed-off-by: Yuval Raviv <yuval.raviv@broadcom.com>
[florian: forward porting, commit message]
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
Changes in v2:
- Drop the ina236 enum value and the duplicated ina2xx_config[] entry,
  point the ina236 I2C ID and OF match entries at ina232 instead
- Update the SENSORS_INA2XX Kconfig help text and
  Documentation/hwmon/ina2xx.rst to list the INA236

 Documentation/hwmon/ina2xx.rst | 17 ++++++++++++++---
 drivers/hwmon/Kconfig          |  4 ++--
 drivers/hwmon/ina2xx.c         |  5 +++++
 3 files changed, 21 insertions(+), 5 deletions(-)

diff --git a/Documentation/hwmon/ina2xx.rst b/Documentation/hwmon/ina2xx.rst
index 78b8bbf936a2..c69108e57d23 100644
--- a/Documentation/hwmon/ina2xx.rst
+++ b/Documentation/hwmon/ina2xx.rst
@@ -94,6 +94,16 @@ Supported chips:
 
 	       https://www.ti.com/
 
+  * Texas Instruments INA236
+
+    Prefix: 'ina236'
+
+    Addresses: I2C 0x40 - 0x43 and 0x48 - 0x4b
+
+    Datasheet: Publicly available at the Texas Instruments website
+
+	       https://www.ti.com/
+
 Author: Lothar Felten <lothar.felten@gmail.com>
 
 Description
@@ -109,9 +119,9 @@ interface. The INA220 monitors both shunt drop and supply voltage.
 The INA226 is a current shunt and power monitor with an I2C interface.
 The INA226 monitors both a shunt voltage drop and bus supply voltage.
 
-INA230, INA231, INA232, and INA234 are high or low side current shunt and power
-monitors with an I2C interface. The chips monitor both a shunt voltage drop and
-bus supply voltage.
+INA230, INA231, INA232, INA234, and INA236 are high or low side current shunt
+and power monitors with an I2C interface. The chips monitor both a shunt
+voltage drop and bus supply voltage.
 
 INA260 is a high or low side current and power monitor with integrated shunt
 resistor.
@@ -154,6 +164,7 @@ Additional entries are available for the following chips:
   * ina231
   * ina232
   * ina234
+  * ina236
   * ina260
   * sy24655
 
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 83916de08ea3..eb65fbd16af9 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -2456,8 +2456,8 @@ config SENSORS_INA2XX
 	select REGMAP_I2C
 	help
 	  If you say yes here you get support for INA219, INA220, INA226,
-	  INA230, INA231, INA232, INA234, INA260, and SY24655 power monitor
-	  chips.
+	  INA230, INA231, INA232, INA234, INA236, INA260, and SY24655 power
+	  monitor chips.
 
 	  The INA2xx driver is configured for the default configuration of
 	  the part as described in the datasheet.
diff --git a/drivers/hwmon/ina2xx.c b/drivers/hwmon/ina2xx.c
index aa5b39a87622..3ddc87986a42 100644
--- a/drivers/hwmon/ina2xx.c
+++ b/drivers/hwmon/ina2xx.c
@@ -1140,6 +1140,7 @@ static const struct i2c_device_id ina2xx_id[] = {
 	{ .name = "ina231", .driver_data = ina226 },
 	{ .name = "ina232", .driver_data = ina232 },
 	{ .name = "ina234", .driver_data = ina234 },
+	{ .name = "ina236", .driver_data = ina232 },
 	{ .name = "ina260", .driver_data = ina260 },
 	{ .name = "sy24655", .driver_data = sy24655 },
 	{ }
@@ -1179,6 +1180,10 @@ static const struct of_device_id __maybe_unused ina2xx_of_match[] = {
 		.compatible = "ti,ina234",
 		.data = (void *)ina234
 	},
+	{
+		.compatible = "ti,ina236",
+		.data = (void *)ina232
+	},
 	{
 		.compatible = "ti,ina260",
 		.data = (void *)ina260
-- 
2.34.1

