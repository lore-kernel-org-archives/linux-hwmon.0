Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287666;
	b=VmCceh17dldAFzbvHZCnFpdISnG2WzemHdWGbMAcTlSkETAnj7BhrYE4CaSMwCT1XDlD
	 XMKSxEmiIGd/JPaupDMYMVicQCVYYFu4yzGAHzDmmr1Yv06GX3cHuFSNe9w59IuI7jcNT
	 zDDqqOkLowpCJM1N/v5sL7pwDZaMJEEJIIm4FJ/2TKj8s7Yl3csDch8CnrqwkqYVZZRyg
	 SB0OBto6OnrXW2tUsoFaNoQwYZiErK/PqVQU7XRD1CNSTfq/SkUFFZZdBYZ3cIRvcTf7z
	 Xd52SdqetKJ5P6De7o6qw67PkO+FBxgW73tRjzbEZVVMVuilh7z8NrEmUmmySTY8FTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=qu0UH7ls+V5O6SVp6/SawWRymXpOomxRMdgSNwthqzA=;
	b=QLnze9gRrrAsq9w3/6GPCUAruqBQRWEwJXKOq/IEqpCIvRiuqSkiw2JFVS7n7jmwX4+0
	 gbtEjtFt5aJxvsiZywboSy1leprhEL1pPyABfFVeZxwqiP6hUcvdzF3AXeoqFtFLtoGqq
	 63+bkAQBXfkQ7uygdmVAX8ljLuM8aAeSJJ6K9dwOolSJ82iKZmGjpi1n1vd1D8PgiYITu
	 hWs8Jc4p8m7dS1P34FPvQ1rlpvoP7+8FhLLTcuczKim9Uaq9enrV/84z0dSuahdQggKHy
	 TzklCKO0hkwlhveaADH55Mzgl9OCtlzud4RlV2jdBZZVGF4LPToKVheZNA/HLkYHbRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=0rl5HNP4;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EA24606A321
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 22:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EA24606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=0rl5HNP4
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNK35CQzlfftZ;
	Mon, 14 Dec 2026 22:34:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287662; x=1799879663; bh=qu0UH
	7ls+V5O6SVp6/SawWRymXpOomxRMdgSNwthqzA=; b=0rl5HNP4s5nBnXnjYpQBQ
	P9OjEuvzbyUYPAL8yDUV9vHzYuqMIFkf1F/TdHl+IRY9ytQjavsH1GqZ2ZjLQuZ4
	T+pwfO7f3MLJ9t5XM4YnXoBIYo9P/yS54IVBCajyl/gwj+hoJgEUyxvHHLttR/kc
	cv0G/lRzKxGIqRxmyUUooxI1V7ItqFfMXBU+m4PKUEkksrVFPV7u2gKiwSeGF6uc
	oETpLzI2DLPgtmTSlRFwTixIUYthD9NMp3TYc1AZqtriEBKbpyN4eZ44Dp8QhEYm
	M72spQXTVOeRZIAFbUMwJ93Alac50gW8EPt1OItvYSA/0P4ZDTwo7gjBE0E7lfNp
	Q==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id PH9QFzkX_hKB; Mon, 14 Dec 2026 22:34:22 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFNC6MXdzlfvpq;
	Mon, 14 Dec 2026 22:34:19 +0000 (UTC)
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
Subject: [PATCH v2 09/23] hwmon: (npcm750-pwm-fan) Skip cooling device setup when THERMAL_OF is off
Date: Mon, 14 Dec 2026 14:33:50 -0800
Message-ID: <381ad5b23b455327657a3ba306236d52349cce47.1797287344.git.bvanassche@acm.org>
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
index fa5daca38d4e..91b39646948d 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -997,9 +997,11 @@ static int npcm7xx_en_pwm_fan(struct device *dev,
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
