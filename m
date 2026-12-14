Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287665;
	b=vQjO0Pu77xPazSK29CZNnAgTrXfUhfyKcvolAAYZfRBLS0lLFd2yNXsg/t8o0JW/mtKx
	 4/T1PW4EzPs5sPqbar9VtNFTd5D+MQwV33A2vMfUqwiOlfk+ObvTwhl4AIsz/z9veq7G/
	 Deermz58WsLt4TFoTRHjxiT8mrfC7fUGWOM6DKUpftpRPtp7pASlGM+GXGkCMhcXchQFB
	 LSIB4Nn5CsD/R09Er/vVB26bOlPJ7w55T6uETl6ty0JPyAA3/UE8Fh9wjkZbivAuD1Yc6
	 famPgFGbY2xg3XZvFLtCtiwXaU+T/voRB/VeRWmeGnFuZ2taHkMTRn2XanooW6o/+iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=gOpMUjIqzYxJliCg/QjzeppMwThRvBq6LwRC4qmxFSw=;
	b=amkqw0YeRkCZrzEIeyT+MzCJMFZSr/0ROU4V6ZtAel2I/IvVvKtWc+k8Eb4zZNXvzIcj
	 h9Aq3y1bNs0REZ+FDyYv25fDuDbhZDO9AjgZFRLY6Rlwdb1tlD6aw60C5eDUX1UQdvpz8
	 VqjRTMV32SHjjAUzDbnX9e6v88VfiWaoSoNzdOByOI/k1+o9c3a8wNvXJG9s9ECdQldks
	 BJcfnPFopDxKAv1JnjGoejSDeQD8PYCXc17KxwpT2KQFLqtrN0dxX34spbgkZB5Ptr2ES
	 lKjF7DgDXBW5e/52nQfF//4jpERxxLQDnEIo3qvCWLIuYQONLmkuuThs1hSzzCe9EFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=OPnI942p;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44CD8606A324
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 22:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44CD8606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=OPnI942p
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNJ6gqBzlpJ4d;
	Mon, 14 Dec 2026 22:34:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287661; x=1799879662; bh=gOpMU
	jIqzYxJliCg/QjzeppMwThRvBq6LwRC4qmxFSw=; b=OPnI942pfQJPyoH7ujL93
	9wF7Hhr+KJh6YRbmZVQeMW2snAWe7ojfWKDVmKGQ6NEx4wXntY77e12Xr/Ul0jDM
	XgEMuqnWLlW1Q2CZhshnjYXErUY7B7l0ApM+egcoz5QyLJka+Y9hhIaz80usooRp
	1Whnwe25+J5rW77/ix5f18NprEHiH0o5DUluBJIikynKAAiJM6ozJuQeqIcEMSTa
	4DyzujheKJfUDy6SSJnRRixPm4nDyWZOdiMDLzj6ilpah/MWSqyCROG6GAEbiHca
	tLWUUw/eWrdWMBlyVFcwWhhb+JcxHhV+i2LmaAqLKD27WLK6M/RsTl51vqozSrBm
	w==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 3ETJ0aetjv79; Mon, 14 Dec 2026 22:34:21 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFNC1XRtzlfcsN;
	Mon, 14 Dec 2026 22:34:19 +0000 (UTC)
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
Subject: [PATCH v2 08/23] hwmon: (npcm750-pwm-fan) Validate fan-tach-ch indices and loop counter
Date: Mon, 14 Dec 2026 14:33:49 -0800
Message-ID: <e84cde6197d126314447cd7270a23904ab97c140.1797287344.git.bvanassche@acm.org>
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

npcm7xx_en_pwm_fan() indexes data->fan_present[] and data->fan_dev[]
using entries from the "fan-tach-ch" device tree property without
bounds checking, and iterates over fan_cnt using a u8 loop counter
that wraps at 256.

Validate every fan-tach-ch entry against NPCM7XX_FAN_MAX_CHN_NUM
before updating driver state, and widen ch to int.

The bugs were found by code inspection and have not been reproduced.

Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index cafc6a58ebdf..fa5daca38d4e 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -981,8 +981,8 @@ static int npcm7xx_en_pwm_fan(struct device *dev,
 {
 	u8 *fan_ch;
 	u32 pwm_port;
-	int ret, fan_cnt;
-	u8 index, ch;
+	int ret, fan_cnt, ch;
+	u8 index;
=20
 	ret =3D of_property_read_u32(child, "reg", &pwm_port);
 	if (ret)
@@ -1013,6 +1013,11 @@ static int npcm7xx_en_pwm_fan(struct device *dev,
 	if (ret)
 		return ret;
=20
+	for (ch =3D 0; ch < fan_cnt; ch++) {
+		if (fan_ch[ch] >=3D NPCM7XX_FAN_MAX_CHN_NUM)
+			return -EINVAL;
+	}
+
 	for (ch =3D 0; ch < fan_cnt; ch++) {
 		index =3D fan_ch[ch];
 		data->fan_present[index] =3D true;
