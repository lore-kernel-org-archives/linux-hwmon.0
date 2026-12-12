Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034479;
	b=qx8pdKbgIJVfPvCfMqUqYHcxwo0JLR99BWwJr165xEGSOgdG8SHtAFovLjmGP1p9iJwy
	 v6yJI5oLUy/mBVRd9eGvZkyoVBTwxQ7vcipFAw6qfEeiUofsa1bA9hlFZM5sQIJZCiXv5
	 4Z2vJRIIw10d2Maktw+RMGP4FoT08CPtt62vA34WZEInN+JhaOvHyxLA3fJQrbHzIK1+z
	 4kWpPZGvwuJ2r4PTthXbpEMSLvGfnOk1/cuhhMs2YPB8ZwvQx1S7NeYpffsqeXmOTRETq
	 7Jdh1xq8w21m/sMBfJLoaQMnAotKl8heRpxbtQIhnQW5nOSKZDeLWw/pjhp673Omjmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=eX3EYvOy0IfFB8RTSMYAnJpbqCrKLRL2pRHg1dDJing=;
	b=crTXC2THmqOteYVp9RumgF5+aYb1O1qD2PEjMs9ZJhgCv+133t0pb+iTAixh3+hTtykH
	 ezyuvT7hH+ezw8KYcujHTymsL9GdvunJKSqGYfZ/+6iugHt6SJQCzguLh77t+1byIzc9a
	 PcpBkVVrWS8XBL6m6duNC+dLnAFW1AUOya4a9S3xjbnKHfiyd66x61t5juU+ghVo2Jj8J
	 4K007K58A1B3hilRasTa/AHIOf6kWaaOgKTbK9H8CoKbTgNeFtFFRnLG7y583+pgYBZkW
	 rjcqBSDzmzvSD07efqrZklGCcwEHVkyASNRD3Y8yEvPHziKqagGo6O9wmcBGux9AxQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=1QpwoKik;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB8F606A31A
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 00:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CB8F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=1QpwoKik
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRlG1Vmwz1XMlX4;
	Sat, 12 Dec 2026 00:14:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034470; x=1799626471; bh=eX3EY
	vOy0IfFB8RTSMYAnJpbqCrKLRL2pRHg1dDJing=; b=1QpwoKik749RfZL1Q6/CC
	QjphxYDtNzbsqe14QMz4UqsGDvkkuy+Xa8pCsbgTq68xcwEtH7z2MHCg+wCKq9UW
	lT2GJE71k4n1nEqW3S7yB5d7ySJuuIaOQ+7mqGoIAeDMTJ0bAQdejr7LTMJpw3Iu
	+oYwklSciuW5IwcTdWEH1b/TywkcUFfDXm+nd4xV9zjctRCYqUaT8M5z6fy6J1hB
	0snlLYoxlBc1P/qQmTYBDT/RxFBGTA2NhYU7iP6e9C896/vMO89ysHEA9niDXOkk
	c3ouDVissmufJIrY5ZDGjoNy15aow1bFZlP/RH3VZFs4Ugvb2d0qrQqxASS2Yymg
	Q==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id ygTR-z5ll3D5; Sat, 12 Dec 2026 00:14:30 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl630Wqz1XMYJT;
	Sat, 12 Dec 2026 00:14:26 +0000 (UTC)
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
Subject: [PATCH 17/23] hwmon: (npcm750-pwm-fan) Remove unused register and bit macros
Date: Fri, 11 Dec 2026 16:13:58 -0800
Message-ID: <eb2b14d08aa0839f15bdc39f4496c406cae234ef.1797034230.git.bvanassche@acm.org>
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

Drop unused PWM and fan tachometer register and bitfield macro
definitions that trigger -Wunused-macros warnings under W=3D2.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 19 -------------------
 1 file changed, 19 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index 9dec123bd68e..ae26ac2dc771 100644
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
