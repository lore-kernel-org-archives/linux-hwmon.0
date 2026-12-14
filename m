Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287666;
	b=BWPHqwQd3IOogY5q+ZJt0sB/PmE+YuL5PMp+9LHbIyMuktcG7VIyZhLX9doC+EsTdx2x
	 z5/O/golDMalcQU6ez9NHmAARu4Z7zHJSxdNesBd7hLaRnGgjuVT6slHj2nKeZDL9mkzF
	 7nPlQDXJNpFbcXZo+4IoKnugsIBg5cphDGZOUoTYBY+2li1OImw4CYy7dFGKz5axMbXHZ
	 6gJdj/Jrga4i8y+duZKy4AtyCA68bb1j6KnubaVvyeGc6pbS/RwhEt2fwpc/0URdnpN3p
	 K4hoxz9ZiZ/BgK/ixGZhNCbo5GhAmiic0dWkg8ZQqh7rE5AZ9i2F+ty8EEto7rHmUgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=EpM0gy4watbn2t7oOW4W9qBoBZqsmPi+EcDET1y8+BI=;
	b=i3GtUpxC0vklNvWSBnymR5DR6rhYBhy6aJzP7i1bag3cMAInsKnuGNZUD3pFYRotDcI/
	 LXe38gu8R69Yd5cj+JOPNabBcjObkOjOs+9gR6zeSlBLjK8cNACQqnqPN/1xScqP8RKTi
	 7JNLGlJ3jd2WlXL/YMuujLvu/St/IkJkIWgvmHduriQvdw+Hrq1kCZLaVkXHp/HLkZAY1
	 v7l91plMsxHWpY2WW5GfXPsHGuPIt52s5w01VLAbq+ExJdKYg4Pue3r0PHmUxPdnwFYh1
	 SwnfRd1T1yeAxbrnkOIIxhnTivY1DLH/ZGW8EsaVhQcM2Z7GRehGX1CTgNTqyumhnUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b="nneLI6g/";
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A8D606A32E
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 22:34:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54A8D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=nneLI6g/
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNL0Vf3zlfl5d;
	Mon, 14 Dec 2026 22:34:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287663; x=1799879664; bh=EpM0g
	y4watbn2t7oOW4W9qBoBZqsmPi+EcDET1y8+BI=; b=nneLI6g/BRXXJLyJrYa3o
	s5b6QoVFC9j9cpMX2IWe7dRcxZBJkGigGVBC+EFjjc+W3jyTTVIxP368h5wRZco3
	k+sZadI2+TlDGX7Yj2BoYM1LqmXEeXGqQxV2uoj3vNpVr8bgrdsZiheKyvljMSM3
	43d2dam7M8GNTr3BfP845sDStjcbYrcVKBfwqcAQxAbt/SddDmjJh1gLpHnsapDs
	WB/eMLhSI/TZIv05dQj9RrNCFtMZdb/Hdwow9FdgpwVGNgHB77tRPJPlTiBXMely
	3n6uC8r0p655gDTb7CdwbxuRl04I/rHEY36CnwzZSHqe+zcea3rs/xmt4RJbb7n8
	w==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id ItM93h13tgz3; Mon, 14 Dec 2026 22:34:23 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFNF1wjlzlfvqD;
	Mon, 14 Dec 2026 22:34:21 +0000 (UTC)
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
Subject: [PATCH v2 11/23] hwmon: (npcm750-pwm-fan) Use guard(spinlock_irqsave) in npcm7xx_fan_isr
Date: Mon, 14 Dec 2026 14:33:52 -0800
Message-ID: <065fca3e7a05d09df358104c5725667a748bb275.1797287344.git.bvanassche@acm.org>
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

Simplify npcm7xx_fan_isr() by replacing manual spin_lock_irqsave() and
spin_unlock_irqrestore() calls across both return paths with
guard(spinlock_irqsave). No functional change.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index de73112f13c2..7bfcaa9d73a6 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -492,23 +492,19 @@ static inline void npcm7xx_check_cmp(struct npcm7xx=
_pwm_fan_data *data,
 static irqreturn_t npcm7xx_fan_isr(int irq, void *dev_id)
 {
 	struct npcm7xx_pwm_fan_data *data =3D dev_id;
-	unsigned long flags;
 	int module;
 	u8 flag;
=20
 	module =3D irq - data->fan_irq[0];
-	spin_lock_irqsave(&data->fan_lock[module], flags);
+	guard(spinlock_irqsave)(&data->fan_lock[module]);
=20
 	flag =3D ioread8(NPCM7XX_FAN_REG_TICTRL(data->fan_base, module));
 	if (flag > 0) {
 		npcm7xx_check_cmp(data, module, NPCM7XX_FAN_CMPA, flag);
 		npcm7xx_check_cmp(data, module, NPCM7XX_FAN_CMPB, flag);
-		spin_unlock_irqrestore(&data->fan_lock[module], flags);
 		return IRQ_HANDLED;
 	}
=20
-	spin_unlock_irqrestore(&data->fan_lock[module], flags);
-
 	return IRQ_NONE;
 }
=20
