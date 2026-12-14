Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287663;
	b=ihvL8E5biw7ol2CtnBg3bBFqRQhZRWEamIk3VSEpYHUSX5rVlBmikmQSXGVO9RWdJHoR
	 wYFkU3Wcj6wuY1FEddUt5QtPxUUy1Xnzp/UzRG2k2QHqs3NQ/1jmkwFoGNEYKtY+Hx+sJ
	 QC2y3BdOycNuv4PtfTqRDrdd4slODbMsU6PeCOUyWTfIGEsmFmDEUeMgc//GGgeJoUo4W
	 OgEp3jFnW0UVWpDJHRTa/qvpXDKq3jZAxoAEarmY8UOfcRvzG5xL2hf4g4HhvTHigCYZF
	 cBKR5Y3xKtWyjM4RDvuk1ZrmZ/LIRmzfJGoGK1rAXnlN1JsgXr/KgdIuY5zvcPH1ezQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=xLph2qj5zQYgNjBQSWF51VfV0Cy8AEo2JZnadLUPDAw=;
	b=nh77RIo3rqlRk2uZpwOKXNYLxNJ6YWgjDdX4SX4kYK16VSFouhMgeLtXQKoOK2KkOvAx
	 HEzxnyGjgI+sDeOy0WoPyBFrC428vB2NaiOOKWCOVwpdvuxJMpRk7ozfpvpYTrUNsJ04G
	 KKr0Z70HzxzDkIRJEEfdAybeMAHcKDfFW/Pok+UrK7HUOW4Rb0fSCQRpHmWjywwKUhSGY
	 gJOPf/c+pxiqXYNHhQNgqXMTD0aW1dSry1Cc/Bf6t/GvJgzGnKXVoxaLAourLZt5DB6Nf
	 FyWRnRaR8dgTw0UqYjoMPBUtUEnF3R0XJZzIa1IpDaxypGMvskA+3ARstO66PNgS5RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=PCyiqkfp;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D936E606A324
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 22:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D936E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=PCyiqkfp
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNG48YhzlpHMl;
	Mon, 14 Dec 2026 22:34:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287658; x=1799879659; bh=xLph2
	qj5zQYgNjBQSWF51VfV0Cy8AEo2JZnadLUPDAw=; b=PCyiqkfp34Ga5OFUtpPTZ
	52RKvyJwhbn23CsU45Rb6wX6PScWe4kJylvNAd4def6Az6swRGlHXN7HE3xGu6zr
	mcogk+DKX9pf0PSmYG60qddtbPZRHePzHbDxR96jF1hffWihFYrHha6IahSWfgLz
	MvCDn3GL+612oSrQOGZPjv2L0ylr3fHGcv+B5dxq5wY2DBTpY+R6UYadUjnwwSPD
	/NePS2fCHJa2VP4K+QWSc5eMu50hbAp/VFXveonjyPAdoGLLzVNd3lKH+XzyhScU
	90xPvBgxWg4zVwm73sSrAtNNIvV1L8ziZTfUpx3ufpvYBulG8cKMflQiO2joAriJ
	w==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id NkjdFjeJF-ia; Mon, 14 Dec 2026 22:34:18 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFN75Tn9zlfvq2;
	Mon, 14 Dec 2026 22:34:15 +0000 (UTC)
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
Subject: [PATCH v2 03/23] hwmon: (npcm750-pwm-fan) Return early in npcm7xx_fan_start_capture()
Date: Mon, 14 Dec 2026 14:33:44 -0800
Message-ID: <f0d2efae5acbab57b58c8764ff81646bee7db56e.1797287344.git.bvanassche@acm.org>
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

Invert the FAN_DISABLE check in npcm7xx_fan_start_capture() to return
early and unindent the function body in preparation for moving the
spinlock acquisition into npcm7xx_fan_polling().

No functional change.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 85 ++++++++++++++++-----------------
 1 file changed, 42 insertions(+), 43 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index 6e7a38a875fe..bda67520ef36 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -268,58 +268,57 @@ static int npcm7xx_pwm_config_set(struct npcm7xx_pw=
m_fan_data *data,
 static inline void npcm7xx_fan_start_capture(struct npcm7xx_pwm_fan_data=
 *data,
 					     u8 fan, u8 cmp)
 {
-	u8 fan_id;
+	u8 fan_id =3D NPCM7XX_FAN_INPUT(fan, cmp);
 	u8 reg_mode;
 	u8 reg_int;
 	unsigned long flags;
=20
-	fan_id =3D NPCM7XX_FAN_INPUT(fan, cmp);
-
 	/* to check whether any fan tach is enable */
-	if (data->fan_dev[fan_id].fan_st_flg !=3D FAN_DISABLE) {
-		/* reset status */
-		spin_lock_irqsave(&data->fan_lock[fan], flags);
+	if (data->fan_dev[fan_id].fan_st_flg =3D=3D FAN_DISABLE)
+		return;
=20
-		data->fan_dev[fan_id].fan_st_flg =3D FAN_INIT;
-		reg_int =3D ioread8(NPCM7XX_FAN_REG_TIEN(data->fan_base, fan));
+	/* reset status */
+	spin_lock_irqsave(&data->fan_lock[fan], flags);
=20
-		/*
-		 * the interrupt enable bits do not need to be cleared before
-		 * it sets, the interrupt enable bits are cleared only on reset.
-		 * the clock unit control register is behaving in the same
-		 * manner that the interrupt enable register behave.
-		 */
-		if (cmp =3D=3D NPCM7XX_FAN_CMPA) {
-			/* enable interrupt */
-			iowrite8(reg_int | (NPCM7XX_FAN_TIEN_TAIEN |
-					    NPCM7XX_FAN_TIEN_TEIEN),
-				 NPCM7XX_FAN_REG_TIEN(data->fan_base, fan));
-
-			reg_mode =3D NPCM7XX_FAN_TCKC_CLK1_APB
-				| ioread8(NPCM7XX_FAN_REG_TCKC(data->fan_base,
-							       fan));
-
-			/* start to Capture */
-			iowrite8(reg_mode, NPCM7XX_FAN_REG_TCKC(data->fan_base,
-								fan));
-		} else {
-			/* enable interrupt */
-			iowrite8(reg_int | (NPCM7XX_FAN_TIEN_TBIEN |
-					    NPCM7XX_FAN_TIEN_TFIEN),
-				 NPCM7XX_FAN_REG_TIEN(data->fan_base, fan));
-
-			reg_mode =3D
-				NPCM7XX_FAN_TCKC_CLK2_APB
-				| ioread8(NPCM7XX_FAN_REG_TCKC(data->fan_base,
-							       fan));
-
-			/* start to Capture */
-			iowrite8(reg_mode,
-				 NPCM7XX_FAN_REG_TCKC(data->fan_base, fan));
-		}
+	data->fan_dev[fan_id].fan_st_flg =3D FAN_INIT;
+	reg_int =3D ioread8(NPCM7XX_FAN_REG_TIEN(data->fan_base, fan));
+
+	/*
+	 * the interrupt enable bits do not need to be cleared before
+	 * it sets, the interrupt enable bits are cleared only on reset.
+	 * the clock unit control register is behaving in the same
+	 * manner that the interrupt enable register behave.
+	 */
+	if (cmp =3D=3D NPCM7XX_FAN_CMPA) {
+		/* enable interrupt */
+		iowrite8(reg_int | (NPCM7XX_FAN_TIEN_TAIEN |
+				    NPCM7XX_FAN_TIEN_TEIEN),
+			 NPCM7XX_FAN_REG_TIEN(data->fan_base, fan));
+
+		reg_mode =3D NPCM7XX_FAN_TCKC_CLK1_APB
+			| ioread8(NPCM7XX_FAN_REG_TCKC(data->fan_base,
+						       fan));
=20
-		spin_unlock_irqrestore(&data->fan_lock[fan], flags);
+		/* start to Capture */
+		iowrite8(reg_mode, NPCM7XX_FAN_REG_TCKC(data->fan_base,
+							fan));
+	} else {
+		/* enable interrupt */
+		iowrite8(reg_int | (NPCM7XX_FAN_TIEN_TBIEN |
+				    NPCM7XX_FAN_TIEN_TFIEN),
+			 NPCM7XX_FAN_REG_TIEN(data->fan_base, fan));
+
+		reg_mode =3D
+			NPCM7XX_FAN_TCKC_CLK2_APB
+			| ioread8(NPCM7XX_FAN_REG_TCKC(data->fan_base,
+						       fan));
+
+		/* start to Capture */
+		iowrite8(reg_mode,
+			 NPCM7XX_FAN_REG_TCKC(data->fan_base, fan));
 	}
+
+	spin_unlock_irqrestore(&data->fan_lock[fan], flags);
 }
=20
 /*
