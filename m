Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287674;
	b=HkI612YXKWscUgqWZZ2ImuG+gye3je4phETiL7ty7Bo4tUbC4+0fXsq0sPv5iXGM/KBn
	 zrZVihMdIXwjTQfwh4qeJu5XRlQdDvhb2O4v2wrwo9N/lvb/xHYIXjwOykCvnxqpJj4Tj
	 JGJPClpcc8aCIsOLH+onk16nKyBXGecIzgZNyOGk+JN+BNTCXwGmb1KNgSI9TreHDtC6d
	 4V369UQWMJF1rDLPWDuzkIHLjZv0NjNy9hKufwQOaMYOnSY+iezl+dUYp7eunhD4oria1
	 h6dcNrAdUf5V2ZomkH8wq71qfm1fdfo2hPu6Zt6IQELEve+FbzcAeUAtx5GgLMXz1qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=53wU/79+RXJdWW3DD8pdGzDUDByQyWysNbiT2RFiJYU=;
	b=mM//J1Nq19naTnxMs5rXscLFvv2TU9c5rhMGjQm/8zZ84FEHW3DWIW1kZODE0FXExU7Q
	 mRbwtciQC4UUEuuicci2Jx3qvbz6XGYUYHwKUXFC4dhd8bVXa7HhjBvvausyCwh8FPlTJ
	 dcRIstuxImeCmHiu3BL3BG3ECuYK8W5+MAMwPB2cUhMwvXIOi/QH33/l72dXD4VwQwx9T
	 LdfjxocbwhkhS6tL1k52wVCSB9gef8ah5SaoAfzcH4wHQXVXLx57W5ceq3JaAJ1shUo8t
	 LqFelgX+c1Prm+CNvqZZEYmvKSRe5C6Zg3hirqGmpxlsGRoOIHB7PwrwOVjFRvz/1Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=FejPGgf1;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AAAD606A329
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 22:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AAAD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=FejPGgf1
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNT10kczlfhPT;
	Mon, 14 Dec 2026 22:34:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287669; x=1799879670; bh=53wU/
	79+RXJdWW3DD8pdGzDUDByQyWysNbiT2RFiJYU=; b=FejPGgf1HkXE378xgQL3h
	kyIL5CcgLfV/TpmZCCHFTvDy8uRfFufcK9AS8s0yl1ijVv7Ip+m5zRYOnOqHijlA
	rS48CniVOkSlVfle1Fx45oHEi9AsJxxFXFB02HjCIQTvvwqrh/LEw6PLA/tZrpjt
	KSXkwt96Au+GGZGl8Njxb/X23ESz8CsJ9Qzvkp6aoaU9OmztXqy5u1GDryZFvzX2
	g0YWNlgJUgW139V9QJpnmOX149M2qIZED5toE/g7U6wgHkE3Uixq7UyE03p4X9TW
	xd/zdgPssazAg17rUUjYnDR1ZQwgn260SokUeJfVAhi7lyBzPFT5kd3uE8dfVG1s
	A==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id NOovQrdxLPfS; Mon, 14 Dec 2026 22:34:29 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFNN64CGzlfvpq;
	Mon, 14 Dec 2026 22:34:28 +0000 (UTC)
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
Subject: [PATCH v2 22/23] hwmon: (npcm750-pwm-fan) Add lock context annotations
Date: Mon, 14 Dec 2026 14:34:03 -0800
Message-ID: <ef5d424bf3a8c691a6e9dee007309298931a59aa.1797287344.git.bvanassche@acm.org>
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

Annotate struct npcm7xx_fan_module.dev with __guarded_by(&lock), annotate
npcm7xx_fan_compute() and npcm7xx_check_cmp() with
__must_hold(&data->fan_module[fan].lock), and move the per-module
spinlock initialization into npcm7xx_fan_init() using
scoped_guard(spinlock_init, ...) so compiler context analysis can verify
all accesses and initializations of the per-module fan state.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index 957d93bdfdf7..db5494f66412 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -168,7 +168,8 @@ struct npcm7xx_fan_module {
 	/* serializes @dev and fan tach register updates */
 	spinlock_t lock;
 	u8 module;
-	struct npcm7xx_fan_dev dev[NPCM7XX_FAN_MAX_CHN_NUM_IN_A_MODULE];
+	struct npcm7xx_fan_dev dev[NPCM7XX_FAN_MAX_CHN_NUM_IN_A_MODULE]
+		__guarded_by(&lock);
 };
=20
 struct npcm7xx_cooling_device {
@@ -357,6 +358,7 @@ static void npcm7xx_fan_cleanup(void *timer)
 static inline void npcm7xx_fan_compute(struct npcm7xx_pwm_fan_data *data=
,
 				       u8 fan, u8 cmp, u8 flag_int,
 				       u8 flag_mode, u8 flag_clear)
+	__must_hold(&data->fan_module[fan].lock)
 {
 	u8  reg_int;
 	u8  reg_mode;
@@ -417,6 +419,7 @@ static inline void npcm7xx_fan_compute(struct npcm7xx=
_pwm_fan_data *data,
=20
 static inline void npcm7xx_check_cmp(struct npcm7xx_pwm_fan_data *data,
 				     u8 fan, u8 cmp, u8 flag)
+	__must_hold(&data->fan_module[fan].lock)
 {
 	u8 reg_int;
 	u8 reg_mode;
@@ -763,11 +766,13 @@ static void npcm7xx_fan_init(struct npcm7xx_pwm_fan=
_data *data)
 		iowrite8(NPCM7XX_FAN_TINASEL_FANIN_DEFAULT,
 			 NPCM7XX_FAN_REG_TINBSEL(data->fan_base, md));
=20
-		for (i =3D 0; i < NPCM7XX_FAN_MAX_CHN_NUM_IN_A_MODULE; i++) {
-			data->fan_module[md].dev[i].fan_st_flg =3D FAN_DISABLE;
-			data->fan_module[md].dev[i].fan_pls_per_rev =3D
-				NPCM7XX_FAN_DEFAULT_PULSE_PER_REVOLUTION;
-			data->fan_module[md].dev[i].fan_cnt =3D 0;
+		scoped_guard(spinlock_init, &data->fan_module[md].lock) {
+			for (i =3D 0; i < NPCM7XX_FAN_MAX_CHN_NUM_IN_A_MODULE; i++) {
+				data->fan_module[md].dev[i].fan_st_flg =3D FAN_DISABLE;
+				data->fan_module[md].dev[i].fan_pls_per_rev =3D
+					NPCM7XX_FAN_DEFAULT_PULSE_PER_REVOLUTION;
+				data->fan_module[md].dev[i].fan_cnt =3D 0;
+			}
 		}
 	}
=20
@@ -1076,8 +1081,6 @@ static int npcm7xx_pwm_fan_probe(struct platform_de=
vice *pdev)
 		const char *name;
 		int irq;
=20
-		spin_lock_init(&data->fan_module[i].lock);
-
 		irq =3D platform_get_irq(pdev, i);
 		if (irq < 0)
 			return irq;
