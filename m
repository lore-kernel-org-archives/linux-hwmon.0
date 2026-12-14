Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287664;
	b=qCQrUhc6JAFhVurn+r9DLWHOYMK4CJVQLLrcC7qfGMGdWlHGaPdGtX33O4kETwDomPNc
	 MlSei+AIcdhFD+0cRjVozlOL+fccAo/Ng/ycCg+vUOLy9ocS+tFF4JsCtFYyK3hy0NA9a
	 BZ0D9HZulcRKQ7BlZdnGr686C4zznZ8Zhx83QTslFPz7FvygGJak1fpiCXgQHMRscnEAI
	 mHafAMSZ0w4SuVlPeyeQUGhQ5G0jFGpx1gb75bLpDFrAGf0Bj55sXa4HKWdIl/UX1iF7d
	 Jti+jOet+iY57gaGNbqUqBR5uDUB4fypyvGDIeytAW/HRISMPvSJhqKpO9Rbhq4iD3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=FBYxtatQ6TihEJFuEtQ68DurTjDthF4bVjvFwGO6Qx4=;
	b=O4oKtphsX5N4WAdHL5eiTGm3Xx1aEicpgOd7lo8JVI0DIJjh4cc5O/VjR84URtznpnro
	 kDZh1/K7rrMdkxw2f7pu+Dhy7L6wY/dwFbLZlACe4zS/MIMKNp8320fcsO1s/9K3l1LWd
	 45OQPqIRKjlxQW9oCoV4qkDWUcjRCZxvvicdsaYkI4r9Z0SFt438Y+EdHbWI9RrItPgSO
	 ef5zmQDzMPv2402ULDvu0eaYzuusIQ1DzinXrZNSOd9c1eVcYReoVAdUjOysT6WgzXtuS
	 pQJHYe54nlRGMkaXvW3dxqHoZM7QXO4ovG+/FoMnuJBkenyZCLYgX0yG7/pLbu9yabQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=FDa1xtzM;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54274606A327
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 22:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54274606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=FDa1xtzM
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNJ00wKzlpJ45;
	Mon, 14 Dec 2026 22:34:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287660; x=1799879661; bh=FBYxt
	atQ6TihEJFuEtQ68DurTjDthF4bVjvFwGO6Qx4=; b=FDa1xtzMJ7N5HHWtiIBUo
	CXwha2wl+X/tdhRsAFJjPYm4Uyfv3APQEPfGznBoHr1pZRHDGuuTwVostyYCEI3E
	OjvTuzy+XU8/efJp3rxsvrS0xpZFVOp2xW1wyhGdis91cEg9CVJ07dIsWNMLu1bI
	GFjBNyenYp0Qc2NKKEi8d21EPLbyvbzVvv0+5FQgj/D/HcPnhhqjI68sLpm1Uqji
	y6fFZhEoADSTwcb9+m/ijUcrRgLrM8sw2nk+yggDtjB0n9c1v5CS+z2+B1z/w8an
	mUt4jMamoF7h1aZElHMtNoUJLZtBXbDiUQpjDy2maTqn05QrV7FwHQT4PUrFDVk8
	g==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id O-_azMi9Lg9t; Mon, 14 Dec 2026 22:34:20 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFN90vq3zlfpMn;
	Mon, 14 Dec 2026 22:34:17 +0000 (UTC)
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
Subject: [PATCH v2 05/23] hwmon: (npcm750-pwm-fan) Set cooling device fields before registration
Date: Mon, 14 Dec 2026 14:33:46 -0800
Message-ID: <a079476999bcfc5485ceeada1d3845c9ace9cd66.1797287344.git.bvanassche@acm.org>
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

npcm7xx_create_pwm_cooling() assigns cdev->data and cdev->pwm_port after
calling devm_thermal_of_child_cooling_device_register(). Because the
thermal core can invoke cooling callbacks such as
npcm7xx_pwm_cz_set_cur_state() immediately upon registration, those
callbacks can dereference a NULL cdev->data pointer.

Initialize cdev->data and cdev->pwm_port before registering the thermal
cooling device.

The bug was found by code inspection and has not been reproduced.

Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index 3c7c472eb568..a01933018936 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -871,6 +871,9 @@ static int npcm7xx_create_pwm_cooling(struct device *=
dev,
 	snprintf(cdev->name, THERMAL_NAME_LENGTH, "%pOFn%d", child,
 		 pwm_port);
=20
+	cdev->data =3D data;
+	cdev->pwm_port =3D pwm_port;
+
 	cdev->tcdev =3D devm_thermal_of_child_cooling_device_register(dev, chil=
d,
 								    cdev->name,
 								    cdev,
@@ -878,9 +881,6 @@ static int npcm7xx_create_pwm_cooling(struct device *=
dev,
 	if (IS_ERR(cdev->tcdev))
 		return PTR_ERR(cdev->tcdev);
=20
-	cdev->data =3D data;
-	cdev->pwm_port =3D pwm_port;
-
 	data->cdev[pwm_port] =3D cdev;
=20
 	return 0;
