Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034480;
	b=VU2tqNX5OaFxiW7qQFr/3wRC8w9jJ7JeTo77FZ/kkl4pLl3BCy7T6j6/SRgTa97AEM+z
	 dpap3FllXRUj0zKCoYP9hdOLgLKUsSf0sLJq/nzaWRbFCzkvadCW3rA8K7Cz4Be4mFoA7
	 Y9HxaT+TI7RtqAUjsqGFeJXZ5CV/JNsC5KAfqzO5u6GgKLPVxNY1RBaX27QGfqiBBkpF4
	 ptD1lVnhqNpQA+bRmrkvHLdb7XzPpkXk8SxGJH5gdoFyY5ApsMlOGhGO94ngFTc6M5ZVf
	 acbu9eRUSOOkmeJIz5nNlsGQsDx0opS06FYshwijEQnYKfFqQ8InLZ15qrRPPLCkyOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=Wt82Xi30UqLdjhvZnUO4TKjPEyf+d++c8PpErSS0Scs=;
	b=FqFSPOePxozFJPAVGdX3WfbNR1sQP08p3DxZ+b9nZjKx5D/IUzoouGj2Kapa8+3stg4W
	 VatHwRDjOcKW9/SfliNTtiGSrjoAtv/kqpP93DKOz3A089dHZrgtax8ugT/0PJuGzQHlK
	 7dWJEQUJkRshYczu9ZXkn5SYLNnnTDEOwNR0s3F70WQBfqEmr+M8/RkStWUfhfnMoRmn7
	 VqvfcCFNLrH63fEXO4HpKUB+0s51PU1ZT99oNG01O7eL7gihxCOCpGh4+QXO7cqADI+Of
	 0thq/PUMiPtmWiIildVzft5i8IJnkGdW7ZZ/lGAL/xnKXZ43p49RdJjqStY9smuyCIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=0frypb+o;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 431D0606A31A
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 00:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 431D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=0frypb+o
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRlG4RGJz1XMlX7;
	Sat, 12 Dec 2026 00:14:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034470; x=1799626471; bh=Wt82X
	i30UqLdjhvZnUO4TKjPEyf+d++c8PpErSS0Scs=; b=0frypb+oBF4D8DDJEqwCh
	7pn0T96qnEb1nP4+M0QBb7v+I9TpD51NYyG+hMnmimdEIArAqs408L0MdfBG1CzB
	yt2L1X9A8Y+9QnPp2sw/6Yz91hrKx6K6PGZVtFfX3YFibamGR3TXoleYKihIFhDL
	AsjCFUgkAg9EZRKjxSnapFCspl/l7eaBFXUDVCpMa5MihfYxA40eOa9oanBUZ0Ws
	uz28I8X91PsiGjX1unn4ojkcbObTF73vrmQwUXopL8gNROt77jNGBSh9rZ52bkwH
	smyJHnnmYS2XGU0zk7ZM+MZJ4UnnD7ChT1YBdlxCyLNFUMrX6X2gh0T5BiX0h2x0
	w==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id LxVsg6CTPgN6; Sat, 12 Dec 2026 00:14:30 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl86wt3z1XMlXP;
	Sat, 12 Dec 2026 00:14:28 +0000 (UTC)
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
Subject: [PATCH 22/23] hwmon: (npcm750-pwm-fan) Add lock context annotations
Date: Fri, 11 Dec 2026 16:14:03 -0800
Message-ID: <7d1e02b1a9438238725a4afdee8ca99b08cdf98d.1797034230.git.bvanassche@acm.org>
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
index 7f1dbf3f8b87..09a47c5847b0 100644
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
@@ -1073,8 +1078,6 @@ static int npcm7xx_pwm_fan_probe(struct platform_de=
vice *pdev)
 		const char *name;
 		int irq;
=20
-		spin_lock_init(&data->fan_module[i].lock);
-
 		irq =3D platform_get_irq(pdev, i);
 		if (irq < 0)
 			return irq;
