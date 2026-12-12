Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034475;
	b=uRlFCrgzCPepa9URS+GDvkokPM1tV+4rfO131Jka8VpK7FxEhZ0XI06GBTW6nH00BI6e
	 pUciBgWCqc+/DEjhw9kDbcDn/8YzOvEYJpp+dQo5Un/jyjHVQ+fkSKstO0DVDixZkhdlR
	 4FQYkX91+s0I4If26O0b19X/JkxtzffFa4a7IBno8899CxvuAAcfcjFpdXFCc2oRfL87S
	 uDTt160YpcF/OrBwy312UbDfqLJ8yvGJuS/jsSQRHDhiDMWecyFrvWBSz5rOcwLsZ78wo
	 VdSj7NIMokRh67HfKaEfUDUfBy7NeTyp9Jlh4fDRQ+aTrDkQuuj/+TedyBcsHnToRgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=5DlBLesN/0b4neCZrwRzVAp3/JdIgXx8NF0SRqfnS6w=;
	b=bXr53GnKlgR1D97kbwAnS+hn9MPDYxlbdhL7jHHQMFegGL055ZAB2ZON9kLieMHRxIKa
	 krDrlF01Y/DEkF66Toh4Wsl2mBjb9sKwdJRYmhEQEuKUsu4GRo7GSFCtOv1gPIrnimst7
	 C+2dUpS0fVH0Q4QNurXRgScBcAzFoUuwnl0mQu5Gnie6WtsUmYPOjZ4/YpE38NM26y6uH
	 qZZuzKc1DLrRRSOD1dzKQndgbtxrJo6xHQ2r0n1LVZ4GZDG/CIpbXHyck+998B7hs7szX
	 5e+HQGui2v8i574EmU9BAPuc8qOQ7sOjAD3EkGoIf+3bA7jFvMYGZk5DU/9henhdvIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=hZn2t8NS;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C5EE606A32E
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 00:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C5EE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=hZn2t8NS
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRlB1VS8z1XMYJN;
	Sat, 12 Dec 2026 00:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034466; x=1799626467; bh=5DlBL
	esN/0b4neCZrwRzVAp3/JdIgXx8NF0SRqfnS6w=; b=hZn2t8NSIQ7e2Fwav+3Yt
	tYj9//DoCNvGVp6LZ3uF0OB1yUPbMhty7agNbTLYllwUr1uOcRarV8HTSCJzO0cG
	VhBU03xIHbAfw9g7TCR1kC7fZgjShEkjzQNLzBMVkt9HwECnC25zh1B4LAwzm+8j
	XmOLOmH55JhHBoQcwNsgX4Ckc8qhXvA1yTQuBQiJzap9HGccplyIrsKP2OQg00V+
	JKR4KyVn8Bpj4jG8gfaderhhfUoYlAYD/WKqTCret6HUhD60Zjm9ECkqQ8+WQPNw
	YaGG5GDcUfBHjaFfNXNQiBu204Rxaf2hGsnmWOHyWFriiscjB+HVjgPi7qkFs9IH
	w==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id RRE2ORcgpPHR; Sat, 12 Dec 2026 00:14:26 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl227ztz1XMlX4;
	Sat, 12 Dec 2026 00:14:22 +0000 (UTC)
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
Subject: [PATCH 09/23] hwmon: (npcm750-pwm-fan) Skip cooling device setup when THERMAL_OF is off
Date: Fri, 11 Dec 2026 16:13:50 -0800
Message-ID: <2966a43e0609b8e606ccc71841494d99bedde388.1797034230.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <a069dd5c4cd061ec1a7b8e5a7380decf3152f0a5.1797034230.git.bvanassche@acm.org>
References: <a069dd5c4cd061ec1a7b8e5a7380decf3152f0a5.1797034230.git.bvanassche@acm.org>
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

SENSORS_NPCM7XX only implies THERMAL, so kernels can be built with
CONFIG_THERMAL or CONFIG_THERMAL_OF disabled. In that configuration
devm_thermal_of_child_cooling_device_register() returns -ENODEV, which
causes npcm7xx_create_pwm_cooling() to fail npcm7xx_pwm_fan_probe() on
every device tree that specifies cooling-levels and disables all hwmon
PWM and fan tachometer support.

Guard npcm7xx_create_pwm_cooling() with IS_ENABLED(CONFIG_THERMAL_OF) so
the hwmon driver still probes without thermal cooling device support.

The bug was found by code inspection and has not been reproduced.

Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index 788e3f954f08..d050ac84ff74 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -994,9 +994,11 @@ static int npcm7xx_en_pwm_fan(struct device *dev,
 	if (ret)
 		return ret;
=20
-	ret =3D npcm7xx_create_pwm_cooling(dev, child, data, pwm_port);
-	if (ret)
-		return ret;
+	if (IS_ENABLED(CONFIG_THERMAL_OF)) {
+		ret =3D npcm7xx_create_pwm_cooling(dev, child, data, pwm_port);
+		if (ret)
+			return ret;
+	}
=20
 	fan_cnt =3D of_property_count_u8_elems(child, "fan-tach-ch");
 	if (fan_cnt < 1)
