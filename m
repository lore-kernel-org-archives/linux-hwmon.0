Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034471;
	b=RhjlyXUq7W585Vr6ppJ3UywSiTh9pV9hC8iFMKFXt3ymzBtAQoI97PsBJ+VRQtJCDa34
	 fihLzy2fPHltBOgEvqnjDP9MWVgbwDyMAlZLdRaGjyoTHTNTvoZD/k4sNrl1rFykZ/iyP
	 16fIinSPXS3cboXprMeE+SIc4sprxSMOKF9FyXFVtCM0lxL+KGk6oTYuU+WDCRF0oFjv8
	 gqIuy0rwqHyRpci1Vc1DZm0MnWFd3AH3YNBnTMZPJ0+T1FjN6L/MB9QpxLAxPLD+THN4k
	 TH+RoyZstC1VeQjUQhOWSYS8B2QQxIA3zflahKLIIOC8BFDlb4Raesdzvfjm5OI7LsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=xLph2qj5zQYgNjBQSWF51VfV0Cy8AEo2JZnadLUPDAw=;
	b=RO7yDfHqAFFCZqjD+wsDxKTVai/gKNZTxWN42sIsgZMqPBnTKGFmBRfY5EKzJq/gaKXO
	 1j7AU3g2ajmP6EcGNlT1OLgy46LqffjbDgyLSMCMU2JE7crXhiOGU7mZqFahsGbSBrkt+
	 mmNqxVHaZybukuogKlYvhObSUUOTuCCnb6bt4mCP0QuwGpjMZGxPoPm7Pij1MiA4dg74o
	 rAqz62fzBdOkbg38vqCyDzJNz0QW0NMCfbJQ+7Zoqd0nWQihKlJAoAuzi37bn7rw9i4N8
	 Ug0I8IL/YDdAONLX7a1JFUXH557jjMpav11EbleWcDRHFsbtWb+FWzwd9+Ix9qB/1bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b="b/4LI5wC";
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 118A0606A31D
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 00:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 118A0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=b/4LI5wC
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRl71sFdz1XMfrq;
	Sat, 12 Dec 2026 00:14:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034462; x=1799626463; bh=xLph2
	qj5zQYgNjBQSWF51VfV0Cy8AEo2JZnadLUPDAw=; b=b/4LI5wC9MQ+QOAHCeOm7
	vvAXiwvvHo8pzD2+8RGVNbLglFcqHN9gkHWDtxDhA2Br50fSxS/Tui9cqCZ+2tGv
	QAiamzpwCYtlTuzhD33eHeNfplUBnXELVEkGDKZaUJeyzw/6Sv4excxbFFXTIILP
	A0n1Z790F6CkyU/TXDjiqcvEFGgeNirXoLvmS1+kQ6XsPWXxsSSFaSBL4E6aRqKg
	nBqAYVXleaoMAYKHPFIGdpwCv4xOlrt0onJeUVkFqr+DF1OSwR/6hpuyCfBUZv5m
	So5ctrDi8C1YlyzW9zV08fkBTqr8lfjK4QBcpKKDeI4ZuAL0q5fnmJtE/zRjghgD
	w==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id vj4wgvczfKoE; Sat, 12 Dec 2026 00:14:22 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRkz1bNwz1XMYJY;
	Sat, 12 Dec 2026 00:14:19 +0000 (UTC)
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
Subject: [PATCH 03/23] hwmon: (npcm750-pwm-fan) Return early in npcm7xx_fan_start_capture()
Date: Fri, 11 Dec 2026 16:13:44 -0800
Message-ID: <c9d474cf658c885fe289854a7c36ede2eb56654a.1797034230.git.bvanassche@acm.org>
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
