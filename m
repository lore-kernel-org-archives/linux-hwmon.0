Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536602;
	b=obK8sO3jiC1T19o4DbfP05mYaeq2+LGJfYg4RqN6sUSPrvl/QiVm485eXdJqPDaG3AsN
	 M454H1282qOiCxcUEM4MB2Lo3Tq9qUcGaKlMgAAUGfLxjQKwf7OKGdQWgNkhBSgxptGDB
	 ue1Dp6qz2NdLqYE8sNUB/PLkyb4NmQlbINVJDEJ72QlbidM6e/D1AM7mYihBIWwfO9P08
	 /YFmsbMIeaEoeiFO5av2Gxvy9EqEfoflvXEsCC4jhpx2eTO+pHCG21fPAIm/AunEKt4+U
	 pxYzh0Py83B7eLnxzySV4WV+IdxbudS2suQ0jhKdhslK9vkaNFuPTln74P0+61fDtHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=O80fTwRBrpeP2UhApjJ4cuMGzcYVvJo4SNoUDCcUEkw=;
	b=rtz+x4bgSXnFwg4KwCwZ8ckyRdd8PoDaIwPWzsGAinSuRQqA3Y7yZyRwV1cADmbNEpV9
	 4ZtSy3VQCbDmne8DXsWbR+P78CmZKkUt4d33vcsINHYJ4asAKxWN4cpQv1RpKmg4c44jg
	 4U+FsipfUBkD/q7fPtGyRQZkNbsKONSPCa6q46VaUut9yAHR1EnjIfJWY9aiqNfviejnC
	 ZlrYSVBxksZnps48jFTvqo9hrTY6ZSKf8idNh8VutN+FVZ0uJEmqQM4nsUQTHrE+L8J+Y
	 EQS2TtsmzS5SZCfzE/2iWIxTMlgvB1amCzwHHOJ0Y3plpWZrI62YqNWFqA6kCIhaPOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTPhyH+0;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C96F606A33C
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 19:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C96F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTPhyH+0
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48e09aa5264so725843f8f.2
        for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 11:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536601; x=1798141401; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O80fTwRBrpeP2UhApjJ4cuMGzcYVvJo4SNoUDCcUEkw=;
        b=fTPhyH+0WjXMt78W8AOH2e9WVlMo0zKrg1I7KHd2sgj3HFQhdUb25clMlWOXWHjYfS
         lNsQ8pLyzUEIHaQdSKUaQIQbD65Av23rXFo7cJIMsQb5XdfbMf8M5/ugBktlyRttoBcf
         AHTgQ/S0u5zE819cCsCIU6XqqTD9+Da4U6sdTCC7m/x3ScihRL42TuBf/Z8tCbATbdEg
         gMSwCfzUzNRrVknmfGD2vRrMsPsgJtjjNJMXUFn8Ix9rUi4hoBGPOJ7oMU6D6NtGPuE5
         fuTXO8k1mLYqDwtOyPCyzhy1X2fsXoQEm+1owqB92Ahk8Pb5UsIZxGsJ8BW0Vncurify
         T+Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536601; x=1798141401;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O80fTwRBrpeP2UhApjJ4cuMGzcYVvJo4SNoUDCcUEkw=;
        b=UcoSR7TyQZ5d+sgwNxnb7wR5jf/XI6fW5zznTOHWEAwWguOt3jYYzhFWbOngSsQMej
         05MOEi4anISjJzd3smlSPY2VnBjpSro7wTA4f9WJUeRiReFB8XvOQawUr0hW434s0TgV
         e0c7RDRdMNkPezK0fwwhhHg6qiOm2XHMegGNc8/S8A+0eeSjdhQq/cKqpJF9tOAkFBkv
         Lv8lHDCazv27pLY1Q+jvnC/B1TRA5B63/w49HSaWqPynrQIpuZK7hKd6TevYrkuQf6bv
         3HltxgvNZ5NhOEir0D5HuK801qWrTpK5qRfYF0cPVfDfBOU+56hPUAltHMRkQECF1vyB
         5NTA==
X-Forwarded-Encrypted: i=1; AL+hErHD3hMjZgmSx+XbTqseufa3PjoMIbL/l6HboDrtk1udiaHpjIkYBmJDV1bdpDs6btfeiPWZRPr8peCoLA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHozPjP1n9tqORCTYsO6z49Yrsi6+k3YIrRsVohTaVA143sMtXq
	v7SBfOin61MRWEUmkqV0U5ugeRPQm1o/3Jm9XH0ETyj4dJe2WdPyzEgf
X-Gm-Gg: AZFdTZdekv8+gGNM7LhcQpK0ItflxXD5m9Mcv2l8zU86cRAjHSpzUucu6IjQCA7a//k
	uOl/Gjw5ia1dILqqUDH//a4uZSrUdQyL9RJXOcTT2H6Hm00D3drttAoNY897CQn6l15rnWZ3NpR
	DpnLwkS3Zzekmrn09y6YtjI8hACaeySNg44qRp8Wd6X0XFVt0ees43CtYWiFTFW2RtIjitvagH5
	P0K7fR920f+CBX/JMMhSGWu9iGhh0Cd+uvmQ/EtYuGLX7KGkySossJZYusolrl80k0j0Nsvin0c
	aFFlepz+xfPaQJzLJqUUWbWkvt9K+VbssCFfxHciZpB9xNIvVWVGPcL/ioBMKdEMTksn1Eb1j0m
	hC0aiioOfSyITZV5CckhPwF3zBGv9Ma6+Q0tVspDrypDuqeaWjyN1oh+IQaHdJllLUtW9K8jYOG
	mLNwuPGpVtnM90i9GsAJEtUa2ech8LBj0cG9TpTOh2sRbFty4h5pA4qKbOGlmfipzqxD6/M9wcd
	W63p4NBPisyrtG2jY7ov6AIUIecKLQ5LUz7LibKvsOoAe607xXSfS3pkaZQCt1NGwgMYMq2+VIW
	n6dRsBXTs2MwpswIUKXob2iMeKw/u+MTeu8MrYGHDzjPdZQQbMbBiMUsLE1/idQCgxjON/2jbS/
	RB3LDI+uwy3DIGR/wAlhdzDBO+iqpttwdt8ssP5kZhLpejupggkGTcfFhoXvpjPk23zz58jeE7y
	IObeG91IFmsF7YucgubWbfzIViGYAcNXNjKYymmKUP2bDx/A==
X-Received: by 2002:a05:6000:230c:b0:4ec:fa6:295b with SMTP id ffacd0b85a97d-4ec1f76f589mr5198146f8f.52.1797536600611;
        Thu, 17 Dec 2026 11:43:20 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm16273088f8f.4.2026.12.17.11.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:43:20 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Nikita Dubrovskih <testname142@gmail.com>
Cc: Denis Yakovlev <denis@mfthesun.ru>,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH 2/2] hwmon: (honor-fmi) Add support for the Huawei MateBook 16s
Date: Thu, 17 Dec 2026 20:43:16 +0100
Message-ID: <20261217194316.20917-3-christophm30@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217194316.20917-1-christophm30@gmail.com>
References: <20261217194316.20917-1-christophm30@gmail.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Huawei MateBook 16s (CREF-XX) has the same \GFNS method as the HONOR
FMI-XX, and two fans. Add it to the DMI table.

Both fans are read: 0 RPM while they are off, and about 1800 and 1700 RPM
with a load on all CPUs.

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
 Documentation/hwmon/honor-fmi.rst | 3 ++-
 drivers/hwmon/Kconfig             | 3 ++-
 drivers/hwmon/honor-fmi.c         | 9 ++++++++-
 3 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/Documentation/hwmon/honor-fmi.rst b/Documentation/hwmon/honor-fmi.rst
index a42a1dd532e8..2feed0488b9f 100644
--- a/Documentation/hwmon/honor-fmi.rst
+++ b/Documentation/hwmon/honor-fmi.rst
@@ -6,13 +6,14 @@ Kernel driver honor-fmi
 Supported systems:
 
   * HONOR FMI-XX
+  * Huawei MateBook 16s (CREF-XX)
 
 Author: Nikita Dubrovskih <testname142@gmail.com>
 
 Description
 -----------
 
-The driver provides read-only monitoring of the fan speed on the HONOR FMI-XX.
+The driver provides read-only monitoring of the fan speed on the systems above.
 The system firmware implements a ``GFNS`` ACPI method which returns the speed
 of one of two firmware fan channels in RPM. Embedded Controller access and
 serialization are handled by the firmware method.
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 18c682e1a475..9faa06d632fb 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -2871,7 +2871,8 @@ config SENSORS_HONOR_FMI
 	depends on X86 && ACPI
 	help
 	  If you say yes here, you get support for fan speed monitoring on
-	  the HONOR FMI-XX laptop through its firmware ACPI method.
+	  the HONOR FMI-XX and Huawei MateBook 16s (CREF-XX) laptops through
+	  their firmware ACPI method.
 
 	  This driver can also be built as a module. If so, the module
 	  will be called honor-fmi.
diff --git a/drivers/hwmon/honor-fmi.c b/drivers/hwmon/honor-fmi.c
index a72d66006c23..d5184e1bd3ec 100644
--- a/drivers/hwmon/honor-fmi.c
+++ b/drivers/hwmon/honor-fmi.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /*
- * Read-only fan monitoring for the HONOR FMI-XX.
+ * Read-only fan monitoring for the HONOR FMI-XX and the Huawei MateBook 16s.
  *
  * The firmware-provided \GFNS ACPI method accepts a four-byte buffer.
  * Byte 2 selects fan 0 or 1. It returns a status byte followed by a
@@ -31,6 +31,13 @@ static const struct dmi_system_id honor_fmi_dmi_table[] = {
 			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "FMI-XX"),
 		},
 	},
+	{
+		/* Huawei MateBook 16s */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "HUAWEI"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "CREF-XX"),
+		},
+	},
 	{}
 };
 MODULE_DEVICE_TABLE(dmi, honor_fmi_dmi_table);
-- 
2.56.1

