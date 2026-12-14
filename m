Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287664;
	b=qM6tTgGuZM89pU8hKY1Z7MNq+lKRNinNdpolPWnNuo6l31tSQPt1UpYtPOZPCUvIquVN
	 kcfTdG/Ny3VHdsbEv5f1K3VMTWnY6hbGPUnD/zB7XB0xSmYCXtPhI64Q1Fxij9qHRfN07
	 uYyQ7o+C9Cyh7MjERJd5g6Ib/k5jOENztczZMH9FUSdLgqrOj7NZ2F+yMXSmYlVvVLrym
	 hWwwXMJWeUEwO7+NDN0moJ/9UGxD+E1H9JJ/fTqAr4yY4w07yXVNMfOE+Kk9ncVADxfzS
	 vxqIZyA0lGPhSGIWnEbw13A5dY+QZsL0ElgqeJIMkgvej8ALryb9cchDGbutY0OKvCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=qN8Z/Hlhr1rtCMw9ll+KVGmENKQAEMWBmZBfr6S5bwY=;
	b=dmlVG12SQ2bqRkHyTP8vikUh4xs0GTLmmQhdBmbi7Epm6h2uhf19nJ2XnCN8azvWY+an
	 DQ6ZZ8eygqPMdGPpPz1/gU8ijXNJ0YOHE5OBcpv5wXdma02hN/WioyJHhu2Ol1VuWR8mj
	 hLXR/i08uYGYjKedoCiwnIVM6B4cXIO6G9LnslwkBZwJL5tcvBH9YAKj6u85aK+FQfD20
	 1MJRxRxn0X9yBylaHQpJc53CEIw/pUlvOdEuITji3rJ1+wkU6rT5ZgLnFnOlNwuWltew7
	 Gh6EXNNhAlEr1wNAXevPZ8CZnskN9Qq7z4Ltbo4Za3bR6X+Aj5MCWqTFcgchLPiKPwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=NeY3j0uE;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD286606A31D
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 22:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD286606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=NeY3j0uE
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNH3Mt8zlpHxJ;
	Mon, 14 Dec 2026 22:34:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287659; x=1799879660; bh=qN8Z/
	Hlhr1rtCMw9ll+KVGmENKQAEMWBmZBfr6S5bwY=; b=NeY3j0uEJ3mA+O77E9Qgd
	qtwxcqIjpMk2Ozf31UVIbuKXg5oX8IBoG8S9jYUskAkLcyCil+MbRdbLmOjWig8z
	Unf6RK3s+SHS9VC5UGqWgc/FBLWZSpdkTwpF7KIe/dfROdsWZFkPDGZhGHE/a+hv
	zY59yp2ncMvrqB5pgRcsrpuHkcVshp70hVIDfKvBcVA5MDVGYifbGoPaPFjMKTLN
	Pyv7Sn9X37fXhLBJ+6KeGBr2cpySPKwqti9DmwDKhmtUVUcY76vH6lmDzw3f8q+x
	LkiBPcHpILsaCWH90dLYcuLuhoMM49/QH5AcHPEqu627gsZbSxMpYRZUl9M/xEXR
	Q==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id DoeNB46E4SCM; Mon, 14 Dec 2026 22:34:19 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFN83CNbzlfvqS;
	Mon, 14 Dec 2026 22:34:16 +0000 (UTC)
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
Subject: [PATCH v2 04/23] hwmon: (npcm750-pwm-fan) Serialize fan polling register and state updates
Date: Mon, 14 Dec 2026 14:33:45 -0800
Message-ID: <231e2fbe45e5972bf75254a70bbe97b0fea583eb.1797287344.git.bvanassche@acm.org>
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

npcm7xx_fan_polling() clears TICLR and resets TCNT1 and TCNT2 without
holding fan_lock[i], and npcm7xx_fan_start_capture() checks
fan_st_flg =3D=3D FAN_DISABLE before acquiring fan_lock[fan]. A concurren=
t
npcm7xx_fan_isr() execution on another CPU can therefore race with
npcm7xx_fan_polling(), losing pending interrupt flags or racing on
TCNTx and fan_st_flg updates.

Acquire fan_lock[i] via scoped_guard(spinlock_irqsave, ...) around the
per-module register clears and npcm7xx_fan_start_capture() calls in
npcm7xx_fan_polling() instead of locking inside
npcm7xx_fan_start_capture(), and annotate npcm7xx_fan_start_capture()
with __must_hold(&data->fan_lock[fan]).

The race was found by code inspection and has not been reproduced.

Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 38 +++++++++++++++++----------------
 1 file changed, 20 insertions(+), 18 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index bda67520ef36..3c7c472eb568 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -267,19 +267,17 @@ static int npcm7xx_pwm_config_set(struct npcm7xx_pw=
m_fan_data *data,
=20
 static inline void npcm7xx_fan_start_capture(struct npcm7xx_pwm_fan_data=
 *data,
 					     u8 fan, u8 cmp)
+	__must_hold(&data->fan_lock[fan])
 {
 	u8 fan_id =3D NPCM7XX_FAN_INPUT(fan, cmp);
 	u8 reg_mode;
 	u8 reg_int;
-	unsigned long flags;
=20
 	/* to check whether any fan tach is enable */
 	if (data->fan_dev[fan_id].fan_st_flg =3D=3D FAN_DISABLE)
 		return;
=20
 	/* reset status */
-	spin_lock_irqsave(&data->fan_lock[fan], flags);
-
 	data->fan_dev[fan_id].fan_st_flg =3D FAN_INIT;
 	reg_int =3D ioread8(NPCM7XX_FAN_REG_TIEN(data->fan_base, fan));
=20
@@ -317,8 +315,6 @@ static inline void npcm7xx_fan_start_capture(struct n=
pcm7xx_pwm_fan_data *data,
 		iowrite8(reg_mode,
 			 NPCM7XX_FAN_REG_TCKC(data->fan_base, fan));
 	}
-
-	spin_unlock_irqrestore(&data->fan_lock[fan], flags);
 }
=20
 /*
@@ -338,19 +334,25 @@ static void npcm7xx_fan_polling(struct timer_list *=
t)
 	 */
 	for (i =3D data->fan_select; i < NPCM7XX_FAN_MAX_MODULE;
 	      i =3D i + 4) {
-		/* clear the flag and reset the counter (TCNT) */
-		iowrite8(NPCM7XX_FAN_TICLR_CLEAR_ALL,
-			 NPCM7XX_FAN_REG_TICLR(data->fan_base, i));
-
-		if (data->fan_present[i * 2]) {
-			iowrite16(NPCM7XX_FAN_TCNT,
-				  NPCM7XX_FAN_REG_TCNT1(data->fan_base, i));
-			npcm7xx_fan_start_capture(data, i, NPCM7XX_FAN_CMPA);
-		}
-		if (data->fan_present[(i * 2) + 1]) {
-			iowrite16(NPCM7XX_FAN_TCNT,
-				  NPCM7XX_FAN_REG_TCNT2(data->fan_base, i));
-			npcm7xx_fan_start_capture(data, i, NPCM7XX_FAN_CMPB);
+		scoped_guard(spinlock_irqsave, &data->fan_lock[i]) {
+			/* clear the flag and reset the counter (TCNT) */
+			iowrite8(NPCM7XX_FAN_TICLR_CLEAR_ALL,
+				 NPCM7XX_FAN_REG_TICLR(data->fan_base, i));
+
+			if (data->fan_present[i * 2]) {
+				iowrite16(NPCM7XX_FAN_TCNT,
+					  NPCM7XX_FAN_REG_TCNT1(data->fan_base,
+								i));
+				npcm7xx_fan_start_capture(data, i,
+							  NPCM7XX_FAN_CMPA);
+			}
+			if (data->fan_present[(i * 2) + 1]) {
+				iowrite16(NPCM7XX_FAN_TCNT,
+					  NPCM7XX_FAN_REG_TCNT2(data->fan_base,
+								i));
+				npcm7xx_fan_start_capture(data, i,
+							  NPCM7XX_FAN_CMPB);
+			}
 		}
 	}
=20
