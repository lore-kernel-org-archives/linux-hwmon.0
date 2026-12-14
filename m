Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287667;
	b=E+9mx2JKRf2xDkT8c2A3JFsiG8EZz6ZUeOrX7JAgTnqxCQNr24ye+YOwZZG/RfSqvH0r
	 wKF8su4FUY3WAg7Wos6et5rPXV6W231NRzAuZkfFB/b8NYZIuSbPMa7vWldTEz9XuB9jE
	 Hijyv0+od5qXvYPwlrgnar9qCx+dz9sgLPShrH03AcB3fj5WhCv7IEcDAsYYpno4NSmLk
	 +m779r4pQk7SenONOQdBcEDqo0YlUoHUqcm6yx99W9mNCiC6vd2Q5CvVzx6KhWd3chteT
	 AR2OL8YuIPoIPefGLhcSmemUv4ct7SnfhkghklAGJt8h92rLarrFmoSB+zjtIfbzzMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=Roz/5pwemy+H6hkQrZFbm3lcVkUqizyXBs7ERG8IvxA=;
	b=ZfdEpzDoFMwwAdN+8ChEfSZceV8XLF1QKw2bIIKs1X7gqB0wago8ubNLIA87m7BAgwZS
	 ikAd4mn1/M2ePvtVvC37Kf2+tLk0o7MncA8FJuEKN/yJpyuXhQBkx/FZRkOHJ/8gi1P6y
	 aqbbiQvffzrtQg4Q5M0sTdw4AloSIwWFsX1SkSJ8cAIHRFVWIENM216vqmckJcWOqgw9L
	 L/MTZw0QDraBqAvsGo0lPrvadFs+PAFPA8NZqWC94Vskzaqcr8AwfOBNrbUADrWnA/Cq0
	 Lwkniir38gDO7xBRc+cVu2Fk8DMek3+XsEAF8+oOZcnn9byOeskG6HW0cvwxXpCl/Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=o+Y1f6mt;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18AF2606A339
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 22:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18AF2606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=o+Y1f6mt
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNL4rGwzlfl5k;
	Mon, 14 Dec 2026 22:34:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287664; x=1799879665; bh=Roz/5
	pwemy+H6hkQrZFbm3lcVkUqizyXBs7ERG8IvxA=; b=o+Y1f6mtLn0PLSBqS7aJA
	iepyYYvle1FqIkF1gnfb6F4TDHPQIOh+X5Nb5/8TC9kp2HbcHLUctoFvcDl1A/Xt
	dy3UE5WxDSize+nYzTCChT+25gDqg/QVae6ZrQCPiKZoV38n53wBodzVO3hODVS7
	xxzlIGFdz1MZUlPYfp3jw6rfKRu2AE+9PqyLCK7MdYbCI4HgfN78Y0M315CIWyPI
	N0eSsIbOo/vL7p1LkeMpJmzZjtHFxri5a8kkZW6VVH7pz67bAIcjmeHcK3PloKHP
	V9UvJbpCAh7Ttv/pRKclIneh8LcFeGTwmhiVf4u1DZp64sucydMLtT/Gteayel6m
	A==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 4zsbJhorcgka; Mon, 14 Dec 2026 22:34:24 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFNJ08P0zlpJ4N;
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
Subject: [PATCH v2 15/23] hwmon: (npcm750-pwm-fan) Remove write-only cdev array
Date: Mon, 14 Dec 2026 14:33:56 -0800
Message-ID: <1de6581210faa599ac7f090230c6d34e2fa2f0f3.1797287344.git.bvanassche@acm.org>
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

npcm7xx_create_pwm_cooling() assigns data->cdev[pwm_port], but that
array is never read anywhere in the driver. Drop cdev[] from struct
npcm7xx_pwm_fan_data and remove the dead assignment.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index c705b2870b9e..ac0ccb6fae48 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -212,7 +212,6 @@ struct npcm7xx_pwm_fan_data {
 	bool fan_present[NPCM7XX_FAN_MAX_CHN_NUM];
 	u32 input_clk_freq;
 	struct timer_list fan_timer;
-	struct npcm7xx_cooling_device *cdev[NPCM7XX_PWM_MAX_CHN_NUM];
 	const struct npcm_hwmon_info *info;
 	u8 fan_select;
 };
@@ -966,8 +965,6 @@ static int npcm7xx_create_pwm_cooling(struct device *=
dev,
 	if (IS_ERR(cdev->tcdev))
 		return PTR_ERR(cdev->tcdev);
=20
-	data->cdev[pwm_port] =3D cdev;
-
 	return 0;
 }
=20
