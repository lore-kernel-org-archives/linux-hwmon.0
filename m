Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287668;
	b=qn3mxIuji69kh3Lbk7kpODUMcy1EOOEPeARTpPf7A3i8Xt6w9OYkdMAv+jMKTtBgKWYo
	 FGaMXUKiYXco3GTksYjLXOkLRTupm2Wn+T8fSw3dnNr4gTKKxzFyj8Rf6OpYYwJgibvLd
	 E1rJZehTBn4FSSJCpdvdwZFcGMUZZhFu2kyljcnHA7rJRfQ3aKoy00chZb8nb7lsFFY2L
	 PM2ObnTT6HddfkGrZma3Uyr3HhoyeiqeMB9RzUfzsJwVYX6/Xo7DfjaBh9DXiL17U0Tu7
	 Xq+wSW9czQ+HyAD5Zf5jlue4D68RYQV5JqnuW1KkEL8rwrRP5B/QXjymJxfNakHtjHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=anRQuYX/pahV+KyYJsgCB5fgn2rGdaU/voNt+E/6Wbs=;
	b=XcvOHRIEXdWXhknr12R3//0XFpkVUbRvpUH0LEg4/m460hEkanyOhSw47atco5g9HLqf
	 /Xm3/m94zWeFrklwSNPAeLj4hbb69yLUOnXloaWL5YX9eZl/g8uX6mixa5M6hxSw8KZTf
	 RWYfH67fP57r5sQta2GFd7e2Voecv0FkJ1YavPaoDt5M7MQHfVtV53/fwbgRfttmnbEAA
	 yl7LSHrfdYXNmGFFYumqm/0yuPsYKRz9FzCJTCNpnuOgOe3qPiC5BAIe3pMWWXEre+CWP
	 qq4oF6gZmj5p2HYBfJs4CrKyrkV3m442NxH0VlrxcWJX/w5EoV5RV1K0VxsKKcIn34w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=MhgNleNn;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96AD5606A322
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 22:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96AD5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=MhgNleNn
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNL4rqvzlfl5n;
	Mon, 14 Dec 2026 22:34:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287664; x=1799879665; bh=anRQu
	YX/pahV+KyYJsgCB5fgn2rGdaU/voNt+E/6Wbs=; b=MhgNleNnVeQIkNSuE5ANu
	K+ghxayILAL8MJr8iGrdWJbVNVwi9MwYWyYdJ1RNHVkewDbrO4fDZqPhtB5RdFE+
	Inb6wt5w8XxOvngqjlHx5c4u9OcPExyYs0z+jEpvkB+/5Uyd3FDv6RLw+mUUrUTE
	0Se7vNN9goQcDP8QedIYHo+e54bic7//n1unY2IYnpLeiwrshvLLozveOYPC/OKo
	nZrHFcFpX1CBS1/heOKU/QDe7uTsIUIFDcXrJPh0dImOpVuirs15B3Re5n2TQO4X
	aBcyPA+e5///WqH/PhedotxE8jfSYBRyV87kJJzcC9IdnAgdDaK69no6P6KNgveZ
	w==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 3F-PguvjQ1qu; Mon, 14 Dec 2026 22:34:24 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFNH2M4VzljKMY;
	Mon, 14 Dec 2026 22:34:23 +0000 (UTC)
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
Subject: [PATCH v2 14/23] hwmon: (npcm750-pwm-fan) Free temporary fan_ch buffer on return
Date: Mon, 14 Dec 2026 14:33:55 -0800
Message-ID: <e4b59c101055dc7382d2d696ccdf88d9f41402e1.1797287344.git.bvanassche@acm.org>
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
index c06b40a3ab9f..c705b2870b9e 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -975,7 +975,6 @@ static int npcm7xx_en_pwm_fan(struct device *dev,
 			      struct device_node *child,
 			      struct npcm7xx_pwm_fan_data *data)
 {
-	u8 *fan_ch;
 	u32 pwm_port;
 	int ret, fan_cnt, ch;
 	u8 index;
@@ -1003,7 +1002,7 @@ static int npcm7xx_en_pwm_fan(struct device *dev,
 	if (fan_cnt < 1)
 		return -EINVAL;
=20
-	fan_ch =3D devm_kcalloc(dev, fan_cnt, sizeof(*fan_ch), GFP_KERNEL);
+	u8 *fan_ch __free(kfree) =3D kcalloc(fan_cnt, sizeof(*fan_ch), GFP_KERN=
EL);
 	if (!fan_ch)
 		return -ENOMEM;
=20
