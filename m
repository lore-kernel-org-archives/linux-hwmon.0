Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287670;
	b=1h4uVj5dUn61VX6U7O58+OcOMEIKN1//KFm0p5oOcfX7E7RBoT0EkZPLbcqBJjMeHr18
	 1PK3EYmj0Csj7va8mSqUJyaAw5C77jE4NeCrjU85uKpRAmlSizypz5NZ9vLYV5+VGceP7
	 Ld5CJ6CjUdkwvS0ayQpvHpAgb0iyPj7UhozVqz3rI/FnImEhXbFmEuW0B/zkhGqKsHB5s
	 zVLOv0RGghdC9Vad3tbS+FmHaFTIifPOl5EUpm00GO7Znr8jDKXVjekicw3C/2q+MdfNU
	 96qJMV9LfgQSiCQoeWqmnowjywMUTf0BACMJHhl8pPbZolUZTgYxVGGxZcEcLPxW8EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=QxqZhhza3Fb7FjqZ77ClbV8xpWkrfDX1plAufpKg3zg=;
	b=wQ7fXH9Fqkfp1yBBhfoB8X0f/U/pCHt4JBdOSAc0DdKr3Rlm/ctzGTtk3fHDF0HJ57a/
	 GZBSefB/KZKTQp8cCwvWmaJXsVVRD8wyQwp3XQ0z82I8hA/J/R3KWyKJDId3t0LW7fiFp
	 0e1dV+xaBTzAOnxPeyejbF083mEb4DuJ5fbpyP3wOu06sMR6syWQWycOta4YKExav3s+X
	 1RifFy94VOxstJlaz88KVlHHmevUDwReCu1lW70iNawUcwPYEFvJ8rdgFpFVgkQpUpGHB
	 gL8qwhxRSLiR7xcYKxwNiQVq6f6Xj5sYk8iJRO9HSYuq3qZTVvr2CIH0uGZQ746WTfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=2vSUFqKY;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A47C1606A31D
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 22:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A47C1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=2vSUFqKY
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNP2Xwfzlfl5y;
	Mon, 14 Dec 2026 22:34:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287666; x=1799879667; bh=QxqZh
	hza3Fb7FjqZ77ClbV8xpWkrfDX1plAufpKg3zg=; b=2vSUFqKY/qkExCF1Hkg7y
	PaBYJ5acUpcxDV4K6m7CRkn/WugvCWMqkDPWPnagt7R66cpO0vJ8/lYfcmfP5rLj
	2IrbUqUeJ2gDKmP3lJC/ISWDe9ml0KzzxvwNqADk9gJu7GhqXT7cnVZBI4n1MPRI
	IutsdBk7b80nnobCV3e6d/GVUWOA/weWNvsxgnAF0Fe8GkZpMWbbEXy+3usM8C48
	dxMHUnlDlx504d/M4Dm6RPMFqR/wRGX4WNezOfA8iYs0mO/Um5/OuKDiL0AqO/1C
	tlt+foo0sXWag+4WhxcyAkDiOMhbFeSBk5qg0wd/iNsnpbUniA4xiDtfBgUD9qe4
	w==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id hGOeWtdbQVEA; Mon, 14 Dec 2026 22:34:26 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFNL0Z1czlfl5h;
	Mon, 14 Dec 2026 22:34:26 +0000 (UTC)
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
Subject: [PATCH v2 18/23] hwmon: (npcm750-pwm-fan) Use dev_err_probe() for clock lookup failures
Date: Mon, 14 Dec 2026 14:33:59 -0800
Message-ID: <954747892f4d1fee7e6b92c407a54a7f3b33bba5.1797287344.git.bvanassche@acm.org>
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

Replace dev_err() and PTR_ERR() returns on devm_clk_get() failures in
npcm7xx_pwm_fan_probe() with dev_err_probe() so deferred probe attempts
are handled quietly and consistently.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index 923e64246834..0626642d6226 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -1042,10 +1042,9 @@ static int npcm7xx_pwm_fan_probe(struct platform_d=
evice *pdev)
 		return PTR_ERR(data->pwm_base);
=20
 	data->pwm_clk =3D devm_clk_get(dev, "pwm");
-	if (IS_ERR(data->pwm_clk)) {
-		dev_err(dev, "couldn't get pwm clock\n");
-		return PTR_ERR(data->pwm_clk);
-	}
+	if (IS_ERR(data->pwm_clk))
+		return dev_err_probe(dev, PTR_ERR(data->pwm_clk),
+				     "couldn't get pwm clock\n");
=20
 	res =3D platform_get_resource_byname(pdev, IORESOURCE_MEM, "fan");
 	if (!res) {
@@ -1059,10 +1058,9 @@ static int npcm7xx_pwm_fan_probe(struct platform_d=
evice *pdev)
 		return PTR_ERR(data->fan_base);
=20
 	data->fan_clk =3D devm_clk_get(dev, "fan");
-	if (IS_ERR(data->fan_clk)) {
-		dev_err(dev, "couldn't get fan clock\n");
-		return PTR_ERR(data->fan_clk);
-	}
+	if (IS_ERR(data->fan_clk))
+		return dev_err_probe(dev, PTR_ERR(data->fan_clk),
+				     "couldn't get fan clock\n");
=20
 	output_freq =3D npcm7xx_pwm_init(data);
 	npcm7xx_fan_init(data);
