Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287665;
	b=hsIFztdj2xpPzEI9D2oTw/yq3cFIDy/hhMI9QEmw8GItIei73/080M0mI8hRyAdRXBbS
	 Bu+FZdkpD363JKMTZrwZKJaeLiMV+lBHQXijShxK6xac6+5/Al29ViPoAodTNU4q/tYZ8
	 E8zaKN1UDAPfo7POZi7Qsmo6XHay/Jinuda8K5pnO6mBToZn7p35M4ugcKC2OsNhEeO+W
	 f0r3qaFDF0JDFAwCU5jVtIeJZZUlgWWoU2ngL/drrvGemcmfrL1E07iztGCVLS+NX9E7G
	 ytWk+2IamoamSDbeGLTLci/O7BPu0XRsNqiu66vR0oz8yC4BX/QdujX/NxkQK6BUyYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=TA7sJXTw1+i7XBZinPD91CunuO+2GBDia623wMyd2MU=;
	b=QcPChhC/z/0Y0Xb3GfaGDMYlS8TtuhGGvFFTgIwiaiLV8RCnmbohxEBqzFtCMS9L8eWE
	 6yQ4LPbD6gZkgYq5598QomL72V588UwtfsfJIGM8A5BcgR7s9jnSRFtTxwYlDvZ/TJHur
	 7VKbkWkxc0RsbUEF+Y+sFQmmY4EKz6k6MJ8eIRnP3AEF+a7EaLiMqG3gnr011R8TIiJe7
	 rb35fgybVonJvahT+y9KrqS/Np/6I4MclU9pQRjUjUbuocYi7MUwOKUkqFD+YZPrNVwNn
	 PrdIGbYpskyA7AlJkpj0mfihiaFXGtNf1ZjVCIKHuVEs5B82OqVapIiDRotjVIZGehw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=udGg7TIM;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87FC8606A338
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 22:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87FC8606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=udGg7TIM
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNK1Q08zlfvpx;
	Mon, 14 Dec 2026 22:34:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287662; x=1799879663; bh=TA7sJ
	XTw1+i7XBZinPD91CunuO+2GBDia623wMyd2MU=; b=udGg7TIMojUWMS2Gw/Kbb
	itZGVm0EmINn+mx+6P9cLaxTgMLfaHu0UYZqbUIMAe5l72/+VZD0Vg9rno/09kA+
	u12BiH83uTWiK+M1lVyddtE5c5YiMH5uPQUZ6ayaiM/gXCJzOhLvJNYNfg2+/Cc1
	skxAOsp4xllXdVveP16CW4PAa6g+CHEksyCQonqFvt84SYG7VAMc9zbPg0TCLhrd
	4xQ3QUcFoeyP2GsSX/B8qAzCAcwurbmzD1OrTqM1WN6kq0qHQkxaxEOWJw8IJ1go
	ijESEXHvfULumBs05PLoJ5GazhbIkV0L/Id8QZB7JjEpI1e6pmR1PwBhClPFt+OR
	g==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id TuQmVlEziPlU; Mon, 14 Dec 2026 22:34:22 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFND4815zlfftZ;
	Mon, 14 Dec 2026 22:34:20 +0000 (UTC)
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
Subject: [PATCH v2 10/23] hwmon: (npcm750-pwm-fan) Hold fan_lock when enabling fan channels
Date: Mon, 14 Dec 2026 14:33:51 -0800
Message-ID: <56ca066b236b8ba74a39754d8dfdad30998be98b.1797287344.git.bvanassche@acm.org>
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

npcm7xx_pwm_fan_probe() requests the fan interrupts before iterating
over child nodes with npcm7xx_en_pwm_fan(). Protect the fan_st_flg
update in npcm7xx_en_pwm_fan() with fan_lock[module] so all writes to
fan_dev after devm_request_irq() hold the per-module spinlock.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index 91b39646948d..de73112f13c2 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -1021,9 +1021,12 @@ static int npcm7xx_en_pwm_fan(struct device *dev,
 	}
=20
 	for (ch =3D 0; ch < fan_cnt; ch++) {
+		u32 module;
 		index =3D fan_ch[ch];
+		module =3D index / NPCM7XX_FAN_MAX_CHN_NUM_IN_A_MODULE;
 		data->fan_present[index] =3D true;
-		data->fan_dev[index].fan_st_flg =3D FAN_INIT;
+		scoped_guard(spinlock_irqsave, &data->fan_lock[module])
+			data->fan_dev[index].fan_st_flg =3D FAN_INIT;
 	}
=20
 	return 0;
