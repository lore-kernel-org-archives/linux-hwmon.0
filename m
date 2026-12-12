Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034476;
	b=BqPy47tBqL2Ide1QkOpuSsow0x0BPvPXh6lE9wDfz2rf7pFGMqD/ubTP7SO/cH5g5wSN
	 Hy6PQm/sUT+43eIBF7vCXmisiOcAqoYHHFU63TVJ36CnUc6102EfyNE7uce7SQTfIrTDN
	 G0N1fsJlO2tS0hXDQ4qngLsHDpxtuRRROQPDitCZtOmGmuS6/X+kEiY9iM6brsdXNUHrw
	 mllI75UiZmyIv3o7/CjmdYnSXJFG5o7edT+9isp0D4DdC8Gdx6msj0TryMDLpOemEyRPT
	 wHvPKp2+d8l3RQ2RZ/mbHWIizI6mOXX4oeVz3Bvoa0O/rM+s9RmKRfz5DznSYPSvkMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=WwY0PBUu2pvIc4yw4YQmOMLXZ+H7gzZIsL4H7qxlPEQ=;
	b=i96TdQZSX7Y0CY4mKNXqngpLvHcc0W0FUIpMvqjbWobikwGRowl7Essxm5DpGIpne/zr
	 LW888v5BGQiNURpwYoMZT1jyymZx3nZltz5HA0IOqHuRcXFIvMARIUHJtoya6viTGt5Ew
	 +nUcnvE1cz8flKndjrfsHy8HxExdohBxoabdrOifmXwiTTvc4hkojhTHjqd8nsr+7noQ9
	 VDOQ/m6naURbCDc4a/NFV6mMh4p+4/j+CkFpYu6ScV4iEmUsllN8ZJW656vESenXVb7L1
	 COcQNfp+DlUMzsCqIPHuin97q9uoCVIDP0AhlZTQV20IrMVJtZw3KWv3mTyK8EprQnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=UAXmKDgG;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D85CE606A31A
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 00:14:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D85CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=UAXmKDgG
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRlD1nvBz1XMlX6;
	Sat, 12 Dec 2026 00:14:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034469; x=1799626470; bh=WwY0P
	BUu2pvIc4yw4YQmOMLXZ+H7gzZIsL4H7qxlPEQ=; b=UAXmKDgGj8rDgKVqbp5CY
	wEzN2A/l+2W2fCURpKTrnE6v23JkKI9OqNxQHr/C79uZ92BizDHcFSFpbLgCtnYW
	6JKO9A1eVBPVD7ar0RpEFI1K8AwfZV1LHHsFfx5SYHh0q+RLT4TCh3rDgyRCh89c
	oAHwr16fzi1wnflJ98tkNXcineefSU3Xw3cuL1fh88bUKh6PZbkV4Ss7d7DyC0G0
	e7+fADNBCStweMIh3pP9ztQCCDKC5k1WTcxYx9FGZY86zHVOmo+kaELKfQ4Fur0g
	ECqFK2xOmucmZTxlmJbTCWWIersXXIy6KihngkEXz0DDrjqbTWAY/FpGVWUmI487
	w==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id yDnSnrCcpfI4; Sat, 12 Dec 2026 00:14:29 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl46Hpvz1XMlX9;
	Sat, 12 Dec 2026 00:14:24 +0000 (UTC)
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
Subject: [PATCH 14/23] hwmon: (npcm750-pwm-fan) Free temporary fan_ch buffer on return
Date: Fri, 11 Dec 2026 16:13:55 -0800
Message-ID: <c748bfeb9842579ca9bb98fa04f9620ec06334ab.1797034230.git.bvanassche@acm.org>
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

fan_ch in npcm7xx_en_pwm_fan() is only used while reading and validating
the fan-tach-ch device tree property during probe. Allocate it with
kcalloc() and __free(kfree) instead of devm_kcalloc() so the temporary
buffer is not kept for the lifetime of the device.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index 729c24ddcfc5..fac98046fed7 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -972,7 +972,6 @@ static int npcm7xx_en_pwm_fan(struct device *dev,
 			      struct device_node *child,
 			      struct npcm7xx_pwm_fan_data *data)
 {
-	u8 *fan_ch;
 	u32 pwm_port;
 	int ret, fan_cnt, ch;
 	u8 index;
@@ -1000,7 +999,7 @@ static int npcm7xx_en_pwm_fan(struct device *dev,
 	if (fan_cnt < 1)
 		return -EINVAL;
=20
-	fan_ch =3D devm_kcalloc(dev, fan_cnt, sizeof(*fan_ch), GFP_KERNEL);
+	u8 *fan_ch __free(kfree) =3D kcalloc(fan_cnt, sizeof(*fan_ch), GFP_KERN=
EL);
 	if (!fan_ch)
 		return -ENOMEM;
=20
