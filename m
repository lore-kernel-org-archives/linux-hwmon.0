Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287670;
	b=49YXdxj7hVakzbOy5W5xGiecq9M+epHXqbDC0/kgVF9ikhTL1/HlS64ftFNNtBRnxbZt
	 +VvqXqbe+QCN+BYUAJock8ikq0hUV/TufrPzFJAOmrod2wkaiF6/hsvP2GC8u0fHZ1l5l
	 1CzIAjAYsoL9G9Ms69v3XkGb1E9z4msg7LeO+5iWqLhx2z8HHlOsMY8M49QqV+yXP5pxw
	 6wdFDwdHVbsG9gKUxTmfzeRxnqP36LBtOFl46KbBD7lxYtFacQLueAy5H8fSwmVbzj/Ko
	 0iHXPQV150kNbd1Ab6m5CV1WU7Q4acvZzc1sjcO8A8cG2eWIx+lQ3H0Pw0SI+O1iBpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=HQS2t2Y7MO9XBd7B9InGhKvV6WCqovk2S9FFA9E85s0=;
	b=K28xJCq3X+WQePFmG8Vf6CJ66LoynGZ1u8lvHmAlgyjv6nYmjVZ5ZytcMWw2Az7wmYXJ
	 1DeQ2nKLIWdwcEujK0YQ4r+Sl+saFJVH0DEJVD1QQsnr31NzrsOT7AbF00smJJsW7FuEb
	 QM3dvzg+UZQtIeHX7W62GuZFXHRoBF+rdXwtSNOUTPf8LdMiShP6QKZq1hpbYNDdJAp6x
	 yy+WE/8FnbGmz9G1Wt9MD6K1zgVmz35/Lbi8iwz14d/Lp+XoOV/+YoERJXfTpEkZqrhcT
	 lpZaRM1yiiV5FxwpThW58zrqcyDWoe2C3BVntJLj/jD2/dotqkbQveqAIO5Y+JP5rzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=CFGZ54Fk;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2D93606A31F
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 22:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2D93606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=CFGZ54Fk
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNP2sVJzlfl5h;
	Mon, 14 Dec 2026 22:34:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287665; x=1799879666; bh=HQS2t
	2Y7MO9XBd7B9InGhKvV6WCqovk2S9FFA9E85s0=; b=CFGZ54FknmumHyVkS9b4K
	Nym48F2/Dwc2taV61slbepTkuOnaKI0s8mz1LBVbKH5ixy5z0gv5m1bKITRb9YAi
	ThOnNJwskFnQb7hmkv70wVzGa2ZRsDygBKuweFC9zdPUuFdKaoNGMMS4L1l1cvGf
	X2CvHoz5tfu5xuaTC2uVTU1df5H9ooQEjcUrUZhM1kzeUKkokWZJTiWpUfmhBhvK
	M07B3my4YL7Q6LA6O6Y+A4GYVC3vul0TpAdFMv/hEM/xy0lkoFl5Jm4ewQsWr4q1
	8WO+OebjdT9I4TU8PAmR7yCCTo2uqzcKdx0okBBXWrdBqQSpod2WsAVYO7MCLoCz
	Q==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 5On-hLRlfHsZ; Mon, 14 Dec 2026 22:34:25 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFNK2pHqzlpJ4h;
	Mon, 14 Dec 2026 22:34:25 +0000 (UTC)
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
Subject: [PATCH v2 17/23] hwmon: (npcm750-pwm-fan) Remove unused register and bit macros
Date: Mon, 14 Dec 2026 14:33:58 -0800
Message-ID: <54e9cfe21ff7f3c8ab917168ac68abb668302085.1797287344.git.bvanassche@acm.org>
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

Drop unused PWM and fan tachometer register and bitfield macro
definitions that trigger -Wunused-macros warnings under W=3D2.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 19 -------------------
 1 file changed, 19 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index 30038b5388b4..923e64246834 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -27,10 +27,6 @@
 			(NPCM7XX_PWM_REG_BASE(base, n) + 0x0C + (12 * (ch)))
 #define NPCM7XX_PWM_REG_CMRx(base, n, ch) \
 			(NPCM7XX_PWM_REG_BASE(base, n) + 0x10 + (12 * (ch)))
-#define NPCM7XX_PWM_REG_PDRx(base, n, ch) \
-			(NPCM7XX_PWM_REG_BASE(base, n) + 0x14 + (12 * (ch)))
-#define NPCM7XX_PWM_REG_PIER(base, n)	(NPCM7XX_PWM_REG_BASE(base, n) + 0=
x3C)
-#define NPCM7XX_PWM_REG_PIIR(base, n)	(NPCM7XX_PWM_REG_BASE(base, n) + 0=
x40)
=20
 #define NPCM7XX_PWM_CTRL_CH0_MODE_BIT		BIT(3)
 #define NPCM7XX_PWM_CTRL_CH1_MODE_BIT		BIT(11)
@@ -103,41 +99,26 @@
=20
 #define NPCM7XX_FAN_TMCTRL_TBEN		BIT(6)
 #define NPCM7XX_FAN_TMCTRL_TAEN		BIT(5)
-#define NPCM7XX_FAN_TMCTRL_TBEDG	BIT(4)
-#define NPCM7XX_FAN_TMCTRL_TAEDG	BIT(3)
 #define NPCM7XX_FAN_TMCTRL_MODE_5	BIT(2)
=20
 #define NPCM7XX_FAN_TICLR_CLEAR_ALL	GENMASK(5, 0)
 #define NPCM7XX_FAN_TICLR_TFCLR		BIT(5)
 #define NPCM7XX_FAN_TICLR_TECLR		BIT(4)
-#define NPCM7XX_FAN_TICLR_TDCLR		BIT(3)
-#define NPCM7XX_FAN_TICLR_TCCLR		BIT(2)
 #define NPCM7XX_FAN_TICLR_TBCLR		BIT(1)
 #define NPCM7XX_FAN_TICLR_TACLR		BIT(0)
=20
-#define NPCM7XX_FAN_TIEN_ENABLE_ALL	GENMASK(5, 0)
 #define NPCM7XX_FAN_TIEN_TFIEN		BIT(5)
 #define NPCM7XX_FAN_TIEN_TEIEN		BIT(4)
-#define NPCM7XX_FAN_TIEN_TDIEN		BIT(3)
-#define NPCM7XX_FAN_TIEN_TCIEN		BIT(2)
 #define NPCM7XX_FAN_TIEN_TBIEN		BIT(1)
 #define NPCM7XX_FAN_TIEN_TAIEN		BIT(0)
=20
 #define NPCM7XX_FAN_TICTRL_TFPND	BIT(5)
 #define NPCM7XX_FAN_TICTRL_TEPND	BIT(4)
-#define NPCM7XX_FAN_TICTRL_TDPND	BIT(3)
-#define NPCM7XX_FAN_TICTRL_TCPND	BIT(2)
 #define NPCM7XX_FAN_TICTRL_TBPND	BIT(1)
 #define NPCM7XX_FAN_TICTRL_TAPND	BIT(0)
=20
-#define NPCM7XX_FAN_TCPCFG_HIBEN	BIT(7)
 #define NPCM7XX_FAN_TCPCFG_EQBEN	BIT(6)
-#define NPCM7XX_FAN_TCPCFG_LOBEN	BIT(5)
-#define NPCM7XX_FAN_TCPCFG_CPBSEL	BIT(4)
-#define NPCM7XX_FAN_TCPCFG_HIAEN	BIT(3)
 #define NPCM7XX_FAN_TCPCFG_EQAEN	BIT(2)
-#define NPCM7XX_FAN_TCPCFG_LOAEN	BIT(1)
-#define NPCM7XX_FAN_TCPCFG_CPASEL	BIT(0)
=20
 /* FAN General Definition */
 /* Define the maximum FAN channel number */
