Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147150;
	b=j6ELACh1xFH8yiCD4Iw4E4QPap/j5mpxw7G7KnpR0XhWZNG5f9Miu719RHYx662h2wOz
	 HuuvMUG93ZExJHkzM/6MjURHhIA/l6oBix4auSEnCgFll3Zm3Lp/V2FcP9F2tzqf3Popc
	 AQNTJyBwNwdm0RsxjpAXzGdrbIDIWYcTiWCO4OigNxs3BI+1p+vjLUp15i04uwxdOH3yh
	 hFQHZRBa1bzOiMNDsodmH9tznesr6iVQfqP22UupJokJsHrjk5Ewj3QOmtlmvdnx31AfP
	 9uagnDlXZvTnsgu19hrGn4lf0ntmVCs2vrlMXtp+0j5O1/keXRAjQ+M8roxQtAshdaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147150;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=qiELqjFHcTGq70VliYX4hcAT11RijcEC4e9vjrpbyqs=;
	b=sf/NeVvXtQjXwpiVAoryP9WUrHjnDdg/boAXuCK3GSDLoC2jgnAGG/dzBo1oxInaYO0S
	 38EFVqEXJWf1dskOdrJBN7/fVf4yjj4FqhX9HY1/+CpXAe6g2MwPk0cvbS8okdp3XOtum
	 zG8MYgqVhuiQJmFsZ9e7S7tWa20e2cih3MZMyL/Zp+nvlU7xyRUTs7qjOuti9wnEmiTBO
	 rFWmBWW7kGKKszLW1zWJpxvYnhMBqUDr5EE1/Ib6cpRVMKwcsq8jIGjzkSz3Ww+jLVJfs
	 Z9DmYtaUhXvARbGvdJdM35lW9mOJhG/ULc5J8JVJfDhWiczF+lcbyjwnn3ZhGcOSvdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=AYqJ4D70;
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AF7D606A331
	for <linux-hwmon@vger.kernel.org>; Tue,  1 Dec 2026 17:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AF7D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=AYqJ4D70
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-cde4b4e936fso5572647a12.1
        for <linux-hwmon@vger.kernel.org>; Tue, 01 Dec 2026 09:45:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147149; x=1796751949;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qiELqjFHcTGq70VliYX4hcAT11RijcEC4e9vjrpbyqs=;
        b=cmkjalsnHDESpetZ8gMEgCrgQIRkP2SrzQDnuehpsR3ZtzYgPYBidBU+zJZCfwjJBs
         vzBLVDj5qPtARK5Un1o0ayUWGl2JlQtA4yh4yLZ/NdrA067Sqo3GSxbtqo4ePyIuolhO
         7nU++jBxtuEC7m/3RTSjzk2KHXGhjnvnBYMbNaJAkVA2ix+eSmjBg3zHpIXXBlKB9NOv
         AoXr7GHGj8iq2GBWZ2Yhskq3YKLcx5hhtacixzuAxfE6ickP0qQlExJPamuGs1ZmIbTU
         707fABWZF7W/cSk340CEJ7Y1dxv4B2pJvAhE9XkzmjKTAdomfIltSxiJ8+4l5hVlizVz
         Pj2w==
X-Gm-Message-State: APuU4Z/3b5LrjbF0UJmEHB1DikFvmRED9RDhs3p/g1m6jhalBsx7Zo8K
	OAPsXJDzyFrZgQwYczh9OhmtNDetm9YaRu/qTqp4tJzvlR81vjVckgl73ljTUrhsIj6OF1zxCIt
	9zPR5LsHNcT6DNLvJx4GTVj1njZNTbyXrohm82QO5CHip6cmN/zqdxsuwTo5W9/+mt4Z83Rzq6t
	g3CEmHrhmac1jWZYXwbD+pr2/+VIdkenXrHQfLLNkZGrN5JO04BHgtjzf6JF0e7uxFM+8zvtzZQ
	KFaUvLn0DMJybjx1FQr/xg=
X-Gm-Gg: AZFdTZf3rgtIGJdAvMPxaVYRFaV+QEjrGz9p8TWpy381Z9lcW3P0eVByB1nAK9qu4ys
	sjFaAcmu8vEw2NjdSZbZn2ZQobWsodhwBF7IbULgOkm5eLTvDCJFOiQBB7+XIk0r2uzRab4Exlw
	jvs2SsTIKnEnNih9BPCZ9hQQKr9e5EtoRo4nIs4rttTsOzxf/vbWs81n2WBGOCEwTC6/29dJB2B
	ICinXVWwQUlDGS/85KqBRGmpUo+ujGMBSWO8mWncKwmxmgJ3QOI/o8xlR4WwBRjNg9ChZpAyMCg
	Te63tU3uJdkfqjje38CGaaflr1vL1cnw+RwMVXDAu6YvftHH7+MzCRE/6bRlzxK44FH8xZyMKr3
	AXU29y5Kc2FTGSCOTjMpcSX2JX9wlHe8qJIGhDt18ibjYjQokQ8QqnyWwSGaYDSmW/8/iRGLi4n
	KimIx/2cgCI+pG5IjKWTOweNcT5mnYAaY1WoXuHSL5VCY=
X-Received: by 2002:a17:90b:2cce:b0:3ac:928a:68ce with SMTP id 98e67ed59e1d1-3b41c95e0ecmr24656173a91.33.1796147149321;
        Tue, 01 Dec 2026 09:45:49 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b40625d683sm25114166a91.3.2026.12.01.09.45.48
        for <linux-hwmon@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:45:49 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921161ab1a2so168165556d6.0
        for <linux-hwmon@vger.kernel.org>; Tue, 01 Dec 2026 09:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796147148; x=1796751948; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qiELqjFHcTGq70VliYX4hcAT11RijcEC4e9vjrpbyqs=;
        b=AYqJ4D704EwpP0CuQrE+i/h1t/kUzXx2DzAjoTIAyyS/F/bB2XQXc9NIB1jrmEKPtR
         EBgTaSl7yGqIAeURX3X18f1NEWOKBYSSM0xdWobN1eWUpL0EuByc7pG2+Hjc+S7y98fi
         CQoBGc9pui02SWhIH5zI5iqVvM+1HbHoAFULw=
X-Received: by 2002:a05:6214:458e:b0:91f:1fb1:850b with SMTP id 6a1803df08f44-9212e10f95dmr733337456d6.29.1796147147775;
        Tue, 01 Dec 2026 09:45:47 -0800 (PST)
X-Received: by 2002:a05:6214:458e:b0:91f:1fb1:850b with SMTP id 6a1803df08f44-9212e10f95dmr733336636d6.29.1796147146944;
        Tue, 01 Dec 2026 09:45:46 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a16754sm327221356d6.39.2026.12.01.09.45.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:45:45 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: linux-hwmon@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	bcm-kernel-feedback-list@broadcom.com
Subject: [PATCH v2 1/3] hwmon: ina2xx: document INA232 support
Date: Tue,  1 Dec 2026 09:45:30 -0800
Message-Id: <20261201174532.3114634-2-florian.fainelli@broadcom.com>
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

Commit d1db9b08fbf3 ("hwmon: (ina2xx) Add support for INA232") did not
update the SENSORS_INA2XX Kconfig help text or
Documentation/hwmon/ina2xx.rst. List the INA232 in both, including the
supported chips entry, the description and the alert/limit sysfs
entries.

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
Changes in v2:
- New patch.

 Documentation/hwmon/ina2xx.rst | 15 +++++++++++++--
 drivers/hwmon/Kconfig          |  3 ++-
 2 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/Documentation/hwmon/ina2xx.rst b/Documentation/hwmon/ina2xx.rst
index d64e7af46a12..78b8bbf936a2 100644
--- a/Documentation/hwmon/ina2xx.rst
+++ b/Documentation/hwmon/ina2xx.rst
@@ -74,6 +74,16 @@ Supported chips:
 	       https://us1.silergy.com/
 
 
+  * Texas Instruments INA232
+
+    Prefix: 'ina232'
+
+    Addresses: I2C 0x40 - 0x43 and 0x48 - 0x4b
+
+    Datasheet: Publicly available at the Texas Instruments website
+
+	       https://www.ti.com/
+
   * Texas Instruments INA234
 
     Prefix: 'ina234'
@@ -99,8 +109,8 @@ interface. The INA220 monitors both shunt drop and supply voltage.
 The INA226 is a current shunt and power monitor with an I2C interface.
 The INA226 monitors both a shunt voltage drop and bus supply voltage.
 
-INA230, INA231, and INA234 are high or low side current shunt and power monitors
-with an I2C interface. The chips monitor both a shunt voltage drop and
+INA230, INA231, INA232, and INA234 are high or low side current shunt and power
+monitors with an I2C interface. The chips monitor both a shunt voltage drop and
 bus supply voltage.
 
 INA260 is a high or low side current and power monitor with integrated shunt
@@ -142,6 +152,7 @@ Additional entries are available for the following chips:
   * ina226
   * ina230
   * ina231
+  * ina232
   * ina234
   * ina260
   * sy24655
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 9360a43371da..83916de08ea3 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -2456,7 +2456,8 @@ config SENSORS_INA2XX
 	select REGMAP_I2C
 	help
 	  If you say yes here you get support for INA219, INA220, INA226,
-	  INA230, INA231, INA234, INA260, and SY24655 power monitor chips.
+	  INA230, INA231, INA232, INA234, INA260, and SY24655 power monitor
+	  chips.
 
 	  The INA2xx driver is configured for the default configuration of
 	  the part as described in the datasheet.
-- 
2.34.1

