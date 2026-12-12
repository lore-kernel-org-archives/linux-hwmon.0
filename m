Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034474;
	b=rq/hnwe6lNXah/ScTiaNKrknrUPi1NxVajqnAYXxk5ohWf1gPLxFqkI2kq0UBQyDJZaS
	 Q8vLEQ1V+EDkaq5AiCvXmVPlHvu4mgJRcMU+VKeM8qFVNppNBNIZm+++x0hWQ8J28siss
	 bvb7XTU1uXQIbQ0blGmOTDd8LtJfE10Mpc6KnXX5v73sZhWF0ioEDEfYMvhVazBkjzo4R
	 hm/1sVBcUr0NbgeyqRNQPFOh7b0Va0qwPJysPdxnoTBGgKAhdgWiGAYBzLpcg8jczraks
	 S2UsA8vapicMCG5LDSbQ/ZlMbboKnuK1yURT8taCgqSE92fcyi/5gkSCV9j8GtCQyBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=aRmk860XX+m0tS0qhwgXPDNOMS3eqaPopzrr4LXLJ+Q=;
	b=J5gnQyPfGX0koShAXEj2gZxf/5rpCPKDFOnkPoqAFeti9A6fbkbkFZ29Iala3WfO8NZb
	 fZcrGCa3Q1JwsXRai2C1/G4KtDV6/GlTN4+LW2vTv/3ppkVyxJbl/qWbLB+T3NHSfS8+J
	 uJmosIhAkBMR1D0eSe/DGuc0CnShLAGQG86V2w3jwTbS7rq4yEsIBWKEQpSL6RhRLs/gi
	 VfXu/m+ziD8AllhyTq7Wezb8yiZyW4vgApj0ziwIVZeT1iHi9+rbUEphbR9oWYXDpmxM4
	 CqbmFuM5CttcZAWDyYjMg00yAsl+U5L9nKXa4y6retpD3uhduTP/dlEvybHQFdG3dEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=zOl5TtcZ;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABEF1606A31A
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 00:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABEF1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=zOl5TtcZ
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRlB0CBhz1XMlXR;
	Sat, 12 Dec 2026 00:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034466; x=1799626467; bh=aRmk8
	60XX+m0tS0qhwgXPDNOMS3eqaPopzrr4LXLJ+Q=; b=zOl5TtcZ+oP/J0OYa7QLe
	Nb2hdCgNnPtOAuoTa716d8bF++2LRNcZxnRbf2YJL+b10aMy7XXz7gieF3+tdOqe
	spmxiZ98aMdpNj6MMiIS9rD+Xtw/2pNKIY9HPAnTSVuG2kRU7rrrV4r3w4eEkr9a
	s/nKInEYA1RnpgjrxzC+eL1a8RTT54cRlxuxXxRGVcr76tRfc8/OtIE+y2xfeeKR
	+gpNWQEP51Cdr01omPdvE/+GtPnxZEwET0WLpOjiLp7s962rRj9USBulpXc5U4Ts
	651dfePduVm6iWqTjEA31+GOuFn025JaEsf3E3XhHEC/IAl69VwiAQuYAl89oY0P
	g==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id wboGGeIO0K4H; Sat, 12 Dec 2026 00:14:26 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl15cmmz1XMfsZ;
	Sat, 12 Dec 2026 00:14:21 +0000 (UTC)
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
Subject: [PATCH 08/23] hwmon: (npcm750-pwm-fan) Validate fan-tach-ch indices and loop counter
Date: Fri, 11 Dec 2026 16:13:49 -0800
Message-ID: <e941c696228984db83670e716d7b182a87fc267c.1797034230.git.bvanassche@acm.org>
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
index fc61265383ba..788e3f954f08 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -978,8 +978,8 @@ static int npcm7xx_en_pwm_fan(struct device *dev,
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
@@ -1010,6 +1010,11 @@ static int npcm7xx_en_pwm_fan(struct device *dev,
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
