Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287665;
	b=rdKyhzJGv6YEjo+cVMDIhR63WadBOt9E+wgM/m/gj1Hzr/+tJ/OXfsIXbwqOr0v0LBhd
	 gCFL5Kiaar5uNHW9936kr+rIgSJ5ks3hEoINFG5F5uRQqDTICwPlOVZmG977noyB8SxMh
	 Utbesde2fvs7L+R1V8NDwaRLVlbMp42Uum32AkhZxCb9D2jxyYwIaiKrw48cegDrXQru+
	 qbTRcRoZ+6u3ADvEseTbbooT5q9MnLlo6nzedFDkLKAYk00PkbX3vpH8JYmsnwVKwqprt
	 5Mlxym+xHqxLRZZrmmniZ9sKpm//77G4koTjCiy3rWUdWwxVMJXMX0q10zpfEAaRR0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=hI2msnQKuBnMUd2v4ycPoWUirxd/zJ2s7wNidiCCzh8=;
	b=TVBRAL/D7N5YZGc1/Y45JvNIL0r5H4ePmaVKxQrNsywtFtChqdvL4RKSXD+YVlAmWyhz
	 rSWk9GyLY+B84h1ktHyhA7OwtjAD8JpSuIlltAs8bQQixekWAoP1e+/RFyYDgdap4wKHN
	 Bf1fBNOqV8r6fWhNBCW4ym9lkJOclylX7oVetGLI8e4iy/glBtAixLvcYS4viM93Bhd/b
	 mG/YTWvSRcDrSSClYL7tLM/yw7HhqOjIU/NN7o/d73wi8fG1/1cn5d68QM1NfIFo3nIdA
	 tiV0YvIYEZasHcIoPX/eR7K15YlTPP2sMA8ZcFxE2nn2c2kvKG5eVuTDWUJG8lq+Wkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=tqIYZ9ln;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C0E606A32C
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 22:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7C0E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=tqIYZ9ln
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNJ3lDkzlfpMn;
	Mon, 14 Dec 2026 22:34:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287661; x=1799879662; bh=hI2ms
	nQKuBnMUd2v4ycPoWUirxd/zJ2s7wNidiCCzh8=; b=tqIYZ9lnvctgGu7F69/We
	dMoLMwaphw9C5DlZaUrEGbZ6GPKh81FbLQgzp/jcmso+qPHlscdDJTap8rPrI7mA
	TTQIMbO0aALWVe1+pELCIZ6fz8AVtNXTBXTutxMEplv6OrIpJVoFBY7/ftj+JhFo
	PITR7NiAzRUcwJQr1S0rAH43EwqEQfEeAFem6RQ2rjkkpEJh6vqmMkM4fHA3LvEo
	nLb0iN9Dl94p/qw109cZsi/xeg0zlikfJA9fFEDSIGqZt3WnYGz/knd+buacgBj0
	kDtoxEuIteW2BV7qPokiMm6FrVGaQp8mPElpEmd4dP2YGT4UO5ii2pJBxdnlGUst
	g==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 7bkLQv7ps4LJ; Mon, 14 Dec 2026 22:34:21 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFNB3pd3zlfvps;
	Mon, 14 Dec 2026 22:34:18 +0000 (UTC)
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
Subject: [PATCH v2 07/23] hwmon: (npcm750-pwm-fan) Validate DT PWM channel index
Date: Mon, 14 Dec 2026 14:33:48 -0800
Message-ID: <ef807d532b17f49bbe5819b845b8d382dd0a96ef.1797287344.git.bvanassche@acm.org>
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

npcm7xx_en_pwm_fan() indexes data->pwm_present[], data->pwm_lock[], and
data->cdev[] using the "reg" device tree property without bounds
checking.

Validate pwm_port against data->info->pwm_max_channel and
NPCM7XX_PWM_MAX_CHN_NUM before using it.

The bug was found by code inspection and has not been reproduced.

Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index 3a11a7d6b3f3..cafc6a58ebdf 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -987,6 +987,9 @@ static int npcm7xx_en_pwm_fan(struct device *dev,
 	ret =3D of_property_read_u32(child, "reg", &pwm_port);
 	if (ret)
 		return ret;
+	if (pwm_port >=3D data->info->pwm_max_channel ||
+	    pwm_port >=3D NPCM7XX_PWM_MAX_CHN_NUM)
+		return -EINVAL;
=20
 	data->pwm_present[pwm_port] =3D true;
 	ret =3D npcm7xx_pwm_config_set(data, pwm_port,
