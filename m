Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034472;
	b=HmHbX/yiMlEPc3t1GZOCEqPyvILFlG0WyMCPmo/A8wxWjO1k1wquQZKDsdmttd8oAy7Y
	 X/tm6ARHn5dFeCaTwSfB/S+gNU5iTmc9AMalEBxW4SE2uIPdxporvzuvQIZ3LwkxZmVxQ
	 vxKRlY6QA0zRg/6b/+S+ryU9oP9pZirVs+bLSIr4bvbxQ8OS8Q7RXzVrOKjPVobDQs1LY
	 QCxV//JynWbPVttF9w+9vVM2gONTHdiZhJGCFArC2pNKgxOO+rgDwOdIli718e8xK8Ki4
	 TKPZok16lBu4g2J29by6nE95ABpgf56v3vOqMhigm13LTYQRXTvgTtNuiYNC4sICqWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=qN8Z/Hlhr1rtCMw9ll+KVGmENKQAEMWBmZBfr6S5bwY=;
	b=yrrqRNT7ELOi6vpd5RxR9mYvlJ9x7/ANpffRN0XS/Wq9LBwJnUGJuSUSwFpGitE5HyZb
	 BO3I1eryFB5VLcCmb8ky6ejdz5k1yj8eeqF+NW5IeOoBJ+iJgLDvT7Yw5fwp2ZZ/jLnw8
	 LfYSJACTc9MD6D0RoBat+st5mDRU6W0WAAT5rpefg8lhZNTtnRjoCSkTg83NIRsYpkimW
	 hMrfy5ueXuEahBk56DqNt9EXnPv7efsDgJJL/48N0IGjiOaAODP4UrEkWSxaDKKkecwye
	 DnNZ3ccZo+VlQqSHQuq/olXqM1owu8u+yIxRBaKZzG/6TZevnXZYspDk2nThHxFQppA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b="u7dZl/ga";
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6A7B606A31D
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 00:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6A7B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=u7dZl/ga
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRl82LKMz1XMlXL;
	Sat, 12 Dec 2026 00:14:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034463; x=1799626464; bh=qN8Z/
	Hlhr1rtCMw9ll+KVGmENKQAEMWBmZBfr6S5bwY=; b=u7dZl/ga4lyP77KNuKi5I
	06kya5bgPsVG1xhl5kh1/+aGS0by46WsYAUmQuyw8Qrwmwff9UgAcJvspasceFpV
	iESWcR6eHjr0j49h0surMn5G1O/6A5IQIJFXzrHecWtqMfMEQwAvF4BNApPF9hw3
	97aobZr8RW9G0rFXdI/F002Dw8JvhrIeY+51Pq8FRpggv4Tzstd/3sA6C8Grv6wt
	xkxd8uZUmox1GjRkutZs7GiUwdzHe62QLph0hs2f10C8H63+0xCkjlVYIkPreuQ9
	+x8kglI+Lt3ye/8RlEZLj8J3qY2JxdswXlN6cad4Yh+HkuiL4pr9PdMIsIS7QGll
	w==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id eHRQqI7qpQQf; Sat, 12 Dec 2026 00:14:23 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRkz5BvRz1XMfrp;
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
Subject: [PATCH 04/23] hwmon: (npcm750-pwm-fan) Serialize fan polling register and state updates
Date: Fri, 11 Dec 2026 16:13:45 -0800
Message-ID: <fec6a8888b1bfa03a6d04fefe5b0f3a2497c126e.1797034230.git.bvanassche@acm.org>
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
