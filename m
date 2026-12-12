Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034470;
	b=2Nhx2nYXnuvQxpLlq1OLpfgSuyJu2BC9zUxJKiOqr9BxZFVBuiWHTq3J7lVJDusSJye8
	 xd+DqO8QmY28/80ThHSVI3AE29VdXcTB6UfdW6ZvK+TVuGlC9CLdR2+t0jCTajnkqkQwL
	 Nc+Od7dn9azHtL9vLlP7I42K/iQa8hvlMDRg1oNMvRt7kFgqe4FsV4TuhruESHTDg6Qqr
	 qTeLT1ErRdIJmL0678e7rC1Yut+h94Hz8pQmcylMvo7LNm+TDpQUhIfBoLqIMZTxFqTEC
	 S951uddG8+4gXXT8MfGrSTqH9KJ34BobVKRaT9TQyiDuzvwyqd18CLEjiK4LS4urElg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=FBYxtatQ6TihEJFuEtQ68DurTjDthF4bVjvFwGO6Qx4=;
	b=pE6QDZ1+nZumnYSR+vNkH8S5cUDVI3xWNUCsrhiohNxn4UQRQ6UKQqsejlGWOzIDfJEP
	 jCzqYCiOtMRf6EycdsyiZGgf1G+JNBb2Y9TWCySkP5V1cKbVWEKSA/miN+CU8BaOhRww5
	 5PP25zay9fz6n3KWgj3UR9co53WEApJor53O8flCnzmMTEUrlLRKcCGRoy9B5qWb4EhEH
	 sID9Ex+LALUh7ln53/6T2496zW43dkXev6ebcPPn06RnuMDVoFynq4P/G3c+65tV0wKfc
	 bInHsVaRgC0x8xAVUzrGZ9I5KnWB+rTeJ0Z7JtV24onN6srWilJiMyCly4bLdK8kHjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Q+ludMrK;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD9B606A31D
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 00:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FD9B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Q+ludMrK
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRl65km8z1XMlXK;
	Sat, 12 Dec 2026 00:14:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034463; x=1799626464; bh=FBYxt
	atQ6TihEJFuEtQ68DurTjDthF4bVjvFwGO6Qx4=; b=Q+ludMrK+Bt2ep0CChcxS
	0R0ikE06Lz8BbwtYxN0joA/gUiVGqkzYywadyD4x0syoGXkOBJEZ62liErSc2WlI
	Pb6ETwEJ71uputsBGgWRNDQudxFc0Y5SRbgVAsF7vDZbhVh4YlND9u0TCNY+pl4U
	DiOatVqvxN0Qa8hU9gjrVn/qoCv8SQ2dO0+XuQX2KzmT1ZgzfDeblvnh47lrtaxO
	y58TACu94fmTj5qT3ubVFwP7Az/M0YiV0c1CA0SIaMpSBIZeuHDtq2QR0mmWhH9z
	HexHIo34z7dcCHyOrSXAUxuPgxeaazyQiC8e+thTRFoY6Jkom3MktM0/mzsaIewO
	g==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id d3lDgsivnRlo; Sat, 12 Dec 2026 00:14:23 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl01jzdz1XMfrq;
	Sat, 12 Dec 2026 00:14:20 +0000 (UTC)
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
Subject: [PATCH 05/23] hwmon: (npcm750-pwm-fan) Set cooling device fields before registration
Date: Fri, 11 Dec 2026 16:13:46 -0800
Message-ID: <0a500e066737900c0b89bbdd307dcd9dd1d385b7.1797034230.git.bvanassche@acm.org>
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
