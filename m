Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287662;
	b=xLio1IRIFXZ/ruFDGgCVB2BwvA9UqEuYA9MFlRTjTKns0L/u1sSiCOibouS4eLjEpjns
	 cZJHFqwQkBtXe7uBc8f3DeZdGaR0udLSQmL5QZ/JKCez/1rP70b9QdAuDMva0eZayRtIw
	 9oi3AvjSm+3sDduEeHS5p+7twEE7uCj1Ro80gSI7U9aJJZp3HJxsI9wR/mEdFWxIcBglL
	 jGnlNtqjBHFH+lMZ0DBXpuaBfmLvHN6eAI88Uc927Uch9aIEi8wf64yk4P24xGdX8Zbbq
	 i6oomLVicXpKO+Ay2BNagzxHtLBxQcDniNkFV5URmWVZs03SV54pBZBLLALFpgmkL+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=ZtjNdSgVroXlfYjp5Pj3oZME0vX9Tpj5W3Ulh5TzR6o=;
	b=gimiwsIO3+YlNhrk1WU3mIEj9yg2QD1PBDGtowIXSooQOj6C7SdvLinCK2Ayx0KbmD1B
	 yg43Jq3cWnWT3KcswBApF720ukuicOnwANKi/npjhSKzUjyurIflKBaiyQ3QwJUxnWotx
	 5TNlabnj+T2ia0Y4Mm+xNGbWW3K/+kkt0pFh6D/xT5B4zXdgeV74T1Tx8oEOYdKQhZlvN
	 /ubPqVX6Xhej6eUTRAVx0O5SIO8gspnVbvWuRRUVp9gwUBUVrXJS0pBsSFp7oZAPf40Xa
	 IlZ/xMj61P2h/7vFKfNZVcZjCgLRvpBpPtgRfnAb82SkBv78lJ4Z/hQYol8SdatoLFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=GbQL5Kfk;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 450FA606A31D
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 22:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 450FA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=GbQL5Kfk
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNF6SXTzlpHx8;
	Mon, 14 Dec 2026 22:34:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287658; x=1799879659; bh=ZtjNd
	SgVroXlfYjp5Pj3oZME0vX9Tpj5W3Ulh5TzR6o=; b=GbQL5Kfkju4fJRmk3iKdP
	yTXYzIIjOicHMSKmnKXN8LSJ0cfRWxyztAUTwzWBRisRvx0Ncpqm58rk2OKTdhNw
	e8UoUDGiieP11wZ6Xb5q7kUp4nd4p5aVicMCf91dorAhCA34E35Otrv6S8KswHz+
	KPU84T4sMzF8FtzILjxSY91rdPneff+taO/5murkZtDG1amQRivxnZENkOERZ9JY
	AvaGkQYb4DAi3H/++aYCZknvv1IOX1ck9YN1T77uxRnHiJRybYHk1M57inAWZd5t
	8aqh2S7bZ2vsrsD2visH2Q/gMvBnU9XF22tkbYB8Qoco0jqnh9CL+lZxo/LBLevW
	Q==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id cv1vlmaqcLtF; Mon, 14 Dec 2026 22:34:18 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFN70dsVzlfvpx;
	Mon, 14 Dec 2026 22:34:15 +0000 (UTC)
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
Subject: [PATCH v2 02/23] hwmon: (npcm750-pwm-fan) Serialize fan_cnt reads in npcm7xx_read_fan
Date: Mon, 14 Dec 2026 14:33:43 -0800
Message-ID: <e09e2a9fc96eef1ede7e02c0f97de91291108385.1797287344.git.bvanassche@acm.org>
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

npcm7xx_read_fan() reads data->fan_dev[channel].fan_cnt multiple times
without holding fan_lock. Because npcm7xx_fan_isr() updates or zeroes
fan_cnt under fan_lock[module], a concurrent fan timeout can zero fan_cnt
between the > 0 check and the division in npcm7xx_read_fan(), causing a
division by zero. Similarly, a concurrent update from zero to non-zero
between the <=3D 0 check and return can cause npcm7xx_read_fan() to
return a positive value instead of 0.

Read fan_cnt and fan_pls_per_rev once under fan_lock[module] in
npcm7xx_read_fan() and compute the RPM using a single assignment.

The race was found by code inspection and has not been reproduced.

Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index c8686bbd10f2..6e7a38a875fe 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 // Copyright (c) 2014-2018 Nuvoton Technology corporation.
=20
+#include <linux/cleanup.h>
 #include <linux/clk.h>
 #include <linux/device.h>
 #include <linux/hwmon.h>
@@ -565,19 +566,21 @@ static int npcm7xx_read_fan(struct device *dev, u32=
 attr, int channel,
 			    long *val)
 {
 	struct npcm7xx_pwm_fan_data *data =3D dev_get_drvdata(dev);
+	u32 module =3D channel / NPCM7XX_FAN_MAX_CHN_NUM_IN_A_MODULE;
+	u8 pls_per_rev;
+	u16 fan_cnt;
=20
 	switch (attr) {
 	case hwmon_fan_input:
-		*val =3D 0;
-		if (data->fan_dev[channel].fan_cnt <=3D 0)
-			return data->fan_dev[channel].fan_cnt;
+		scoped_guard(spinlock_irqsave, &data->fan_lock[module]) {
+			fan_cnt =3D data->fan_dev[channel].fan_cnt;
+			pls_per_rev =3D data->fan_dev[channel].fan_pls_per_rev;
+		}
=20
 		/* Convert the raw reading to RPM */
-		if (data->fan_dev[channel].fan_cnt > 0 &&
-		    data->fan_dev[channel].fan_pls_per_rev > 0)
-			*val =3D ((data->input_clk_freq * 60) /
-				(data->fan_dev[channel].fan_cnt *
-				 data->fan_dev[channel].fan_pls_per_rev));
+		*val =3D fan_cnt && pls_per_rev ?
+			(data->input_clk_freq * 60) / (fan_cnt * pls_per_rev) :
+			0;
 		return 0;
 	default:
 		return -EOPNOTSUPP;
