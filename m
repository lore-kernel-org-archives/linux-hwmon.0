Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034474;
	b=OUeaBsesdFhkCmskzac+LCksRApakfDl6D6WceNypXsSeXarOj0R/qlYCWhh6GSeEHXp
	 BgpA1cmrLDgfsrMk4GWh0H9W64p7sgoRsn0GqOBpTuFDj8g5KTH8uLbAdJ0GXmK0WnQdf
	 e+kFUeX4tsUgNsi/Mp9jGYm3KnD0ME5HIO4Avs3In9ZlQ64TmKssHUriIXbqBwYOr/Tx+
	 kqpaqh/h5EXWmhYpRQTW0IK+jHQHD+d7kNSJ2GddFFNv+iR1b61OTSqVcG5jaqocedDlk
	 GkflotCZVcPYodKuc23+JWZSB3n+TkIGOaytwZgMu/l6urQy8RekcGih5GMxDUk60WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=ZtjNdSgVroXlfYjp5Pj3oZME0vX9Tpj5W3Ulh5TzR6o=;
	b=oxd56fUaeuUqM4xSyLB+wRxPsI4MHXiELn+O80+ln0own3GkBhaoEGOzeUwbfIo0Ik+P
	 cxqqjElxjVyO/eHMroQLX67b/eLJSh+0y5uoykdGE0VbrJsDaiFofSvh3x4HYV3SNt/5g
	 tdnZKFo/pbjMglFiq3Y1ECatMZ9nFosZHfIn094RqJz476Yi20PQPBvYkifXcDuTeR+aV
	 kptG0ecO+b+lNaVCm22F0hG8RqQ/KdtPUaIFYfffRXa3Bgeq+zgulYZKvII2s7oTRM1Q6
	 KuyFq3/SS4KD4PIMXOUm7O59xRJ8rCxtLh/0I2EMDGN5SGDZWDK1JMCr0rgbyssTq3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=A0A181tu;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A6FF606A32E
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 00:14:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A6FF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=A0A181tu
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRl60x9Fz1XMlXG;
	Sat, 12 Dec 2026 00:14:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034462; x=1799626463; bh=ZtjNd
	SgVroXlfYjp5Pj3oZME0vX9Tpj5W3Ulh5TzR6o=; b=A0A181tuAZEfrWKwNYo0Q
	QwV9lNlynfilWEwnWnKnl3HIoDp3GXVvADRmI2jflpyJgAnpWDitV4mop0r6uON+
	sXJ11OIiZmX8w/WZIlzT8HvrkewGlEiQ+kaoe8prQ5xZ9TRqWTLxpYm2bJXq0Kt1
	cZlrrCW1FvVDLN032dazBhwZUSRKrXbNwBqi6N7XIivMabHpW7K65D9DMIlaJocw
	F5sIePLPHEvw/EyCQCaqyLv8bq8D3l3TDLHkR0UIWivK6upkM/m0WdqzLnfA8P3i
	XMpRM9Wd20M7EfP1DETAAL/jzb3mhfpMDlkF18ipoqoGTlrpZRgxjP3mTfuceB2i
	A==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id RdV1HhRan7Cn; Sat, 12 Dec 2026 00:14:22 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRky52Y9z1XMYJT;
	Sat, 12 Dec 2026 00:14:18 +0000 (UTC)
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
Subject: [PATCH 02/23] hwmon: (npcm750-pwm-fan) Serialize fan_cnt reads in npcm7xx_read_fan
Date: Fri, 11 Dec 2026 16:13:43 -0800
Message-ID: <5f811c41746f37d2ee11a7325bf8590b677039d6.1797034230.git.bvanassche@acm.org>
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
