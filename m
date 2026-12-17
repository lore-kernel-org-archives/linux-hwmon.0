Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536601;
	b=xtxqUt3hPtBcID9nKW3quPW+GMDawokstZufshkpJb/BMOOsvYiLmoLF4OAIaRw3SLNA
	 jFKBmWyZm1IAyr+za9U86siHq95/WUk2h/XI9vz0IswXswhSOsIPTPdV2LogP4G7ROen/
	 8q8r28Wl+oMD4iXkukMUNbf2brr89BfBALo1W/bDZdoH6QbEvFfz/XHhSXU+CZ0i0ff2y
	 YF/10moInWwlr3uEy6x9AASalo0yrYHPGnSvfPxGHf7lZDSgVtlhB5psT87D38IDMlXrc
	 44n+O0oC3fZZtoXw+kpXeOomPbPKnOWJ7BlUQ25TGN9W6RV6q5AHKDjXWn9u1mO7DQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SLC/BcapE4Cfc7pVH1oIyDSdLUUwh86AQ+MqOqMsbZE=;
	b=yeOiBNo10cjDZV7e0zO0b5ci8cV4CIBjOkAomiuDMucnkDT9j7xpvBSG5VJNIRcdtRGE
	 hyYmixFwOBTjiopIwIRznA30/g7md2I0TN8E/RRjRNosy+h2vcwIjysfRVYsfMq6blfwE
	 6E19S++NGylR0EuKsZ7MBe212z/wiN6J4C0KcmHcjsJS4F9EJHiaVUbNRoLAGearVvJK5
	 ZbI8hzithrjlU/PHBJGcdljUmQh3kABvsnN3xS9f8KpKNC78JJbjrdzoCLQcxJooWK5Or
	 7h3kMbj6ZkuO6BPiq81GiHoYFdwlVBq8529Lysa+4LCnT2yxKLd9qIB3m6VUCL1KU7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j3b43PCG;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6926F606A333
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 19:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6926F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j3b43PCG
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so11310505e9.1
        for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 11:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536600; x=1798141400; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SLC/BcapE4Cfc7pVH1oIyDSdLUUwh86AQ+MqOqMsbZE=;
        b=j3b43PCGzbeQSJztnKRNjIFbY2/+7o6ucy8Y1jccTBBXQLwG3g10bgPH44p+wgvkWG
         SGBZNOsuq59kb5JjpGW3Gpqv2HuJpp5E6Sz403TXnX+g9pN+idEHyM1KkjFRMna3PJgS
         3P05HOJUR4AhaiziPdnYx+4ljjgFx4aDJQDxzV8vz0HK9sVckhiNvyCsFxaS6j73opI8
         ZNwkaqeIXDiizZ2vbnnDpy5GzH/F72+Ru0+bxhMDq9KznXYjfQ1ZF6WUdvrDvHUIaBCs
         2HIFqhiczOBT1z3Jexlf+TMlTcHjhD9jAPwxeVSyhIL0P8o1U1p4StoGt+P9J5a1EM+5
         BMVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536600; x=1798141400;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SLC/BcapE4Cfc7pVH1oIyDSdLUUwh86AQ+MqOqMsbZE=;
        b=B7Ubnc/l2xzs2GIK82RrGsPAeNqq6zHAVjSptYGwDf93NfoLchqfpKsVt+EelMVCFA
         5XiXLFuxEc9L9IpPCKpbexwYzaLeGzI799klpHKQrIRAYH1BVquR9HFWaKvk476oAn6m
         k6GJBOj6WoW6MlJEh6zh5Hlyu7PQ9wP1KaDdYgTcOW70FUx2kDLWBfhClyjtYeGFhwKa
         La76TKy1f8730FAgeAVv61PXevhpCIQ+wTNzs+ywBCbzOG3gr9yrsc4/pigMWGkMZPAb
         7D4sDqdv2NOPg0jD/+Y31Qb40+XskKbmMBfHeaNXRfPy1pcEPklWTl3VEvjOuDJdz6pD
         EF2g==
X-Forwarded-Encrypted: i=1; AL+hErFd/pEOhMIy0odWQSa5K3lKrtaROOr64G9Ts5VE3mXRg2KPf+UL0X7M16qf65aH8l50vNZEpoU2NtspRg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHbf4ZktRoFKl9Bdruhhsoy8Rtu6IAwJvy+HNjWSyKg/DgJzO06
	YTtEkVZgndKxt2/zCn8upqDted+5dEbHbXBBrBZpMGK+iRBHKu/ZitMX
X-Gm-Gg: AZFdTZcui1vM/nupZdSAeUDV4xcnQRi5Sx2bSrywwjB9yI2STxkbAfGwtGORKL0fPnH
	PPcy69fYD1QkVlK8jzjIACaeNlnEmV/4MYvrVBd+lTZfo5zUKbzqthh6afmHWjvUc/8QyON+N6Z
	P8jYxRdxtiiG1r8i572I91k9s9EpZjFsTPYSv/T/6ahK+aEWm7BMMIOpUtMy42iY7030lTzg2To
	Nu4Kf4q02CM+TOSWwmR7U66VCnrLjgXA7byNFFf4AlOzH6auyvHBiDBK8jWBqIcusLaf1tKltnT
	c6RgrQbHaZST7jDsyCo/UgwrUvOsFKVq3NChR6hmfMLWZ7O7rFHRuYYPXnbwcJped3I3KMeuERo
	mcxAuYPYUwHK7/dQTMUxtkSyfHuw3qtb7rffbWgwfTVaZ9nHQAV3gd7ztNqmGUpXfoRnrvyOe5l
	UDKqyW0kAG0t+BGXl4pTIcKbSD96rqg8LeZL6TIlo7QLUAAhgs8gPQ9+4Wfulfj5PqYMh58UVG9
	NTe5soSEbq/gS6bzcylkDDw91jRZsC3qgaCyjCjQxLrvhJEGGrPoMJ6UqDvaOPqoQ8/Nq9/HUa5
	MzKwWBBVyIIGKwCPr2KZYg07dwefH3NcyOrVvOX4QX+j1i9gDOQmC5TYdfNhqueGrz8fR+hgBB/
	j1oKRppclb0z3kzYoFYLcsWsgRSmIkrGdZJKo7Nj9u7RP+7C05sll8Vp7MF+GEkQNfQp56qXyaW
	CQpNRNTdy2hZJsDsNfluxrk8l2JR6gnjx6Bzol1AiwtSaKIg==
X-Received: by 2002:a05:600d:82e5:b0:4bd:9759:e0d with SMTP id 5b1f17b1804b1-4bd9e0baff6mr52374625e9.16.1797536599780;
        Thu, 17 Dec 2026 11:43:19 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm16273088f8f.4.2026.12.17.11.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:43:19 -0800 (PST)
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
Subject: [PATCH 1/2] hwmon: (honor-fmi) Pass a four-byte buffer to \GFNS
Date: Thu, 17 Dec 2026 20:43:15 +0100
Message-ID: <20261217194316.20917-2-christophm30@gmail.com>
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

The driver passes a buffer of three bytes to \GFNS, with the fan in
byte 2. The firmware of the Huawei MateBook 16s (CREF-XX) reads the fan
from a 16-bit field at byte 2 of the argument:

  CreateField (Arg0, 0x10, 0x10, IBUF)

With three bytes this fails with AE_AML_BUFFER_LIMIT.

Pass four bytes instead. This was also tested on the HONOR MagicBook
Pro 16 (DRA-XX) [1] and on the Huawei MateBook 16 (CREM-WXX9) [2], where
both fans are still read correctly. It was not tested on the FMI-XX.

[1] https://lore.kernel.org/all/20261217041858.150099-1-denis@mfthesun.ru/
[2] https://lore.kernel.org/all/UwMfSVQXhOLEko8Ac3H996Z_Q3bSyacKpnV-U-oIhayaJX4MJEnH-5OrEYcmY4a-Waj8n5p2YBddGy3HxW-hDltCosukBqUfIMT-ErLpdA4=@protonmail.com/

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
 drivers/hwmon/honor-fmi.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/hwmon/honor-fmi.c b/drivers/hwmon/honor-fmi.c
index c43a736b99ed..a72d66006c23 100644
--- a/drivers/hwmon/honor-fmi.c
+++ b/drivers/hwmon/honor-fmi.c
@@ -2,7 +2,7 @@
 /*
  * Read-only fan monitoring for the HONOR FMI-XX.
  *
- * The firmware-provided \GFNS ACPI method accepts a three-byte buffer.
+ * The firmware-provided \GFNS ACPI method accepts a four-byte buffer.
  * Byte 2 selects fan 0 or 1. It returns a status byte followed by a
  * little-endian 16-bit fan speed in RPM. The method owns all Embedded
  * Controller access and serialization; this driver deliberately exposes no
@@ -16,6 +16,8 @@
 #include <linux/module.h>
 #include <linux/platform_device.h>
 
+/* Some firmware versions read bytes 2 and 3 of the argument as one field */
+#define HONOR_FMI_GFNS_ARG_SIZE		4
 #define HONOR_FMI_GFNS_RESULT_SIZE	3
 
 struct honor_fmi_data {
@@ -39,7 +41,7 @@ static int honor_fmi_read_rpm(struct honor_fmi_data *data, int channel,
 	union acpi_object input = {
 		.buffer = {
 			.type = ACPI_TYPE_BUFFER,
-			.length = 3,
+			.length = HONOR_FMI_GFNS_ARG_SIZE,
 		},
 	};
 	struct acpi_object_list arguments = {
@@ -48,7 +50,7 @@ static int honor_fmi_read_rpm(struct honor_fmi_data *data, int channel,
 	};
 	struct acpi_buffer output = { ACPI_ALLOCATE_BUFFER, NULL };
 	union acpi_object *result;
-	u8 input_bytes[3] = { 0, 0, channel };
+	u8 input_bytes[HONOR_FMI_GFNS_ARG_SIZE] = { 0, 0, channel };
 	acpi_status status;
 	int ret = 0;
 
-- 
2.56.1

