Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287673;
	b=ewis0g1nMlsHaeUe/MZs3k91nCeilQ7VDcRdECG9z1QIX90/eiZB8V0/FLmBFxlZEpq+
	 kr0G/bLTaR2ECwzqrxsa8+m0Cc37mTGPvh7p7KZ7NjpO06s6TjV7H1NZejA3efbP6sRCl
	 KRvqP2ckznUrKIr9eNVjYz/jpEoDjRRNF0C4e4LNCfsG2GQt0SsEck+furBuxdXg6LeBw
	 FnSWZhaA9qnrxmfyJmrOERxg0MJlgBf/kjztpwdtrrjWJA/VZQus4IlVkjxtAxfeqhQA/
	 YWIfzq2AgbCQsjQbcyE9IRVcsto/IG8fLnmUAZCiFye/wxeUYPSFqB+atf2GNqSHVoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=fANz608uqFvuR2F/bnc1G2xNgdvDuR4cD5bhzd45j1w=;
	b=i4wiBBGs9/xoJUQlShfjccrz8yd6fc2Fa3uD+cXvymanRXK/+PbR+uHODusCud9MQ1CF
	 22NxB4qlfjVcfpcMec700ctkkfSKT34UbqDO2odjoO/YTaO1NCGYE371zolRxjJ57msgP
	 XF7/L/snku2HUY3m+NTuiA3Hkhl1sc4t6Z+sPrS3fdgiJY76sHWMkdMFIGIkym8r8oYTc
	 17t+3kqog2NIqL6vJWnGHlrQDV/QfK9OXvNE4DHSze4ps3Anoba6XJUHV0GVe9NGx3Kgs
	 UPRL9rp3d8vgCyUP4H7AyAvvlojOMOQylgH5Qmn6Bm96cTRDEMTI/uHHmJxRL53P6dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Uwnw4zxv;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7655606A329
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 22:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7655606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Uwnw4zxv
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNS4BBgzlfl5t;
	Mon, 14 Dec 2026 22:34:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287670; x=1799879671; bh=fANz6
	08uqFvuR2F/bnc1G2xNgdvDuR4cD5bhzd45j1w=; b=Uwnw4zxv5uT7xQUixeneN
	1ELTS3tzNCMPRap5TsXIF+jDDkUl9WMH8mgsgzlX2QNL7OLG4yL1PwEfHdKNU0b/
	CcPsBDo3FBmVDypDJlpQEz42FLxXBHEoOJnuA5S6M62iyJ2U5YvoXRDQrwpDHbWO
	rERBw+qaZ8xNBvvUv+pPhBy9VWirTsQmLSsGILyuJI0qmmiDsjHS/W9OgtW540Af
	QjWXoXLjsfYd/oV7WGiwIncqEQZTWMg1X2LIWjEqBPpUZ6aDhjyL/KvFQyboxr/W
	BFgQl7aaHXSNgC0jzBiFHnXPVOJoHi3NB5o43FWMQHYFEfZczW8ODuAEu0oaHSE5
	g==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 99yx2U_p8nMW; Mon, 14 Dec 2026 22:34:30 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFNP3qWyzlfhPT;
	Mon, 14 Dec 2026 22:34:29 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openbmc@lists.ozlabs.org,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH v2 23/23] hwmon: (npcm750-pwm-fan) Enable compiler context analysis
Date: Mon, 14 Dec 2026 14:34:04 -0800
Message-ID: <ea43c9cfc39b5ec6756f07ceae7231091116b34b.1797287344.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <cover.1797287344.git.bvanassche@acm.org>
References: <cover.1797287344.git.bvanassche@acm.org>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Enable compiler context analysis for npcm750-pwm-fan.o in
drivers/hwmon/Makefile so the compiler verifies all lock requirements
and __guarded_by() annotations in the driver.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/Makefile | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hwmon/Makefile b/drivers/hwmon/Makefile
index d4c345ed7261..46e9d159d6a4 100644
--- a/drivers/hwmon/Makefile
+++ b/drivers/hwmon/Makefile
@@ -194,6 +194,7 @@ obj-$(CONFIG_SENSORS_NCT6775_I2C) +=3D nct6775-i2c.o
 obj-$(CONFIG_SENSORS_NCT7363)	+=3D nct7363.o
 obj-$(CONFIG_SENSORS_NCT7802)	+=3D nct7802.o
 obj-$(CONFIG_SENSORS_NCT7904)	+=3D nct7904.o
+CONTEXT_ANALYSIS_npcm750-pwm-fan.o :=3D y
 obj-$(CONFIG_SENSORS_NPCM7XX)	+=3D npcm750-pwm-fan.o
 obj-$(CONFIG_SENSORS_NSA320)	+=3D nsa320-hwmon.o
 obj-$(CONFIG_SENSORS_NTC_THERMISTOR)	+=3D ntc_thermistor.o
