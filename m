Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034477;
	b=l4zj3kNPnJvykkogGJLtJCnvyCk9KIcbja/9Cf1CgRvNyJDaiTju5MzpTkOTSoMi2uSw
	 aDw3WUlZzpiu4PNdgfqe680qpv3wCwwmtjZtEyWqiPBgAUZjYEUiHq7acdVc4T902Zbuw
	 x13a5eDzHESNK783yKdid7ngREYWySGJ8OfYjDEZ4vL1yYP4sAb8pwkuPKmDzHrNcQjmr
	 E8YLz6+YVlqm9pjre2bHy+sEkIk23gAnKx4bQOTqbDxIDRjXZDfUFMvnmf5K3cwDvK1Ik
	 uC9caP1votxYD1NT/1CuM343SEkqele8xLZUuwmct5C8+nyI6nHGHl8lR+MkDL7yTxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=rHOpDxpXMZaYVkyibgHrMa6sBlGiNGqyYs8eG/EiiEE=;
	b=GUKj3owag+RfK2NXb/Rt8BlMU0bYGmCsK/Rj0UFaI8KVnqAxSkWPaS47KMlhKxQ82KgB
	 sEN3BZCVPDYUJ2NzHKLpb3bFBi4VvM5FP//iH0jWZr3auB4oIAQjpx2fhvGqS956JnW+D
	 jrJ4wkEw/uQa+WL8xAKm2GRXuz315T7S9qKc9lIynsT7rLCSB3NiNESoo1gy21ubyBx9d
	 1CtZPIq1/mimDg1zNbfJ7qTyLcJQbmK2L5T5Wb9CRBZ7cP2uenjnkxBKY5pYW17iOjINm
	 6w99Wxa6hOFd8eDfsn9jtJopdaZhuXwSM/SG5C7OCCEYoliUklMv4R76LRrJlBwDRxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=3KPl5BK2;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C407606A31A
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 00:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C407606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=3KPl5BK2
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRlF0sDyz1XMlX5;
	Sat, 12 Dec 2026 00:14:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034468; x=1799626469; bh=rHOpD
	xpXMZaYVkyibgHrMa6sBlGiNGqyYs8eG/EiiEE=; b=3KPl5BK2SNhW8F1bIQ70a
	NnICoWrkAwWXO1KHFUGT51c4FC8YjCMB9o36eo9d7lqFxTWEIUqQbKcKEXdaZmPy
	5CJFiaf/5mBmbC9TprVkIt4ohtLVZoiYUqVuFabms9e5BZ5LYe7faRdYpqkdYyDv
	yf0WrbeQ9h3niZ9mZk+t1nFlT/eougIz6m0Puyenkpm+Iwqm8GoBw8kpIFQkYcDB
	v9jORqnLlg9S1xXb7m4mTu7FplvQLmRzUoqSeEwg6BOO7070nZQkV2KW9FvWmqZH
	RImXBgP5KoDNP9YWFwxdmAl7ntq1jCWCxuW0bzMOLPL9CF+ZOPTFTjrzWvvRm2xE
	g==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id OjfO7gYS9UcF; Sat, 12 Dec 2026 00:14:28 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl42dYrz1XMlX8;
	Sat, 12 Dec 2026 00:14:24 +0000 (UTC)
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
Subject: [PATCH 13/23] hwmon: (npcm750-pwm-fan) Pass fan_module pointer as IRQ dev_id
Date: Fri, 11 Dec 2026 16:13:54 -0800
Message-ID: <d8910966e2b9436e2d3774fb1c5ea763ac877b98.1797034230.git.bvanassche@acm.org>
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

npcm7xx_fan_isr() computes the fan module index as irq - data->fan_irq[0]=
,
which assumes Linux virtual IRQs returned by platform_get_irq() are
assigned sequentially starting at data->fan_irq[0]. If virtual IRQs are
non-contiguous or lower than data->fan_irq[0], the interrupt handler
indexes out of bounds or locks and services the wrong fan module.

Store the parent npcm7xx_pwm_fan_data pointer and module index in struct
npcm7xx_fan_module, initialize both before devm_request_irq(), pass
&data->fan_module[i] as dev_id, and drop fan_irq[] from struct
npcm7xx_pwm_fan_data.

The bug was found by code inspection and has not been reproduced.

Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index 42bd4f9b43d8..729c24ddcfc5 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -182,8 +182,10 @@ struct npcm7xx_fan_dev {
 };
=20
 struct npcm7xx_fan_module {
+	struct npcm7xx_pwm_fan_data *data;
 	/* serializes @dev and fan tach register updates */
 	spinlock_t lock;
+	u8 module;
 	struct npcm7xx_fan_dev dev[NPCM7XX_FAN_MAX_CHN_NUM_IN_A_MODULE];
 };
=20
@@ -206,7 +208,6 @@ struct npcm7xx_pwm_fan_data {
 	/* serializes CMR/CR updates from hwmon and the cooling devices */
 	struct mutex pwm_lock[NPCM7XX_PWM_MAX_MODULES];
 	struct npcm7xx_fan_module fan_module[NPCM7XX_FAN_MAX_MODULE];
-	int fan_irq[NPCM7XX_FAN_MAX_MODULE];
 	bool pwm_present[NPCM7XX_PWM_MAX_CHN_NUM];
 	bool fan_present[NPCM7XX_FAN_MAX_CHN_NUM];
 	u32 input_clk_freq;
@@ -491,11 +492,11 @@ static inline void npcm7xx_check_cmp(struct npcm7xx=
_pwm_fan_data *data,
=20
 static irqreturn_t npcm7xx_fan_isr(int irq, void *dev_id)
 {
-	struct npcm7xx_pwm_fan_data *data =3D dev_id;
-	int module;
+	struct npcm7xx_fan_module *fan_mod =3D dev_id;
+	struct npcm7xx_pwm_fan_data *data =3D fan_mod->data;
+	u8 module =3D fan_mod->module;
 	u8 flag;
=20
-	module =3D irq - data->fan_irq[0];
 	guard(spinlock_irqsave)(&data->fan_module[module].lock);
=20
 	flag =3D ioread8(NPCM7XX_FAN_REG_TICTRL(data->fan_base, module));
@@ -1094,19 +1095,22 @@ static int npcm7xx_pwm_fan_probe(struct platform_=
device *pdev)
=20
 	for (i =3D 0; i < NPCM7XX_FAN_MAX_MODULE; i++) {
 		const char *name;
+		int irq;
=20
 		spin_lock_init(&data->fan_module[i].lock);
=20
-		data->fan_irq[i] =3D platform_get_irq(pdev, i);
-		if (data->fan_irq[i] < 0)
-			return data->fan_irq[i];
+		irq =3D platform_get_irq(pdev, i);
+		if (irq < 0)
+			return irq;
=20
 		name =3D devm_kasprintf(dev, GFP_KERNEL, "NPCM7XX-FAN-MD%d", i);
 		if (!name)
 			return -ENOMEM;
=20
-		ret =3D devm_request_irq(dev, data->fan_irq[i], npcm7xx_fan_isr,
-				       0, name, (void *)data);
+		data->fan_module[i].data =3D data;
+		data->fan_module[i].module =3D i;
+		ret =3D devm_request_irq(dev, irq, npcm7xx_fan_isr, 0, name,
+				       &data->fan_module[i]);
 		if (ret)
 			return ret;
 	}
