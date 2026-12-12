Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034479;
	b=N+uYFXZjS6ZdchysiKkCxg6JQu4ndCyLjNRTl93QT4reNGxnVdtINnttIH9hTs7Th4n/
	 wHvVtL7KX9PUL1goaega35HdIn87dLzsGscP2ZCCODu5iISEteyyv2UrSxG2PRSQ54um5
	 bbKmYkiJfh5iDbIA8IX7oGxz+2cRCBfdtl0JHEmHOu/zNCgmtNhqevBoIjl6WsbquSKmZ
	 XHtdfgqP/ObIZ8NPJGt59IdeF/77AfTkKM6u9IZIlTc+RNMbcycJH9DgLZwHKfLXAAqMb
	 +ok9trnlC2bQID8z7Ao6x90nQfudG2O+gEcBrPCiuc/h39cw/oPxERq8jtXJ1fUcY7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=XbJZLZg63CPegS2urVqsZ0msi1+Hn6jRz5XogLbcsds=;
	b=gkDW4qKC/rpGFH3h2+hd0ja3CCYl3MrrwMtPU6HJOYTLZeIpr7bMEcSEPNRNovrMFsrW
	 UltB2UcV4us0UWPQxdgT9zGWv8R7tICcRFd7ant9xtB2QRipvQVZCpZgVxGLB2+OgQQSd
	 GJ4IDmigydoCHX29hiqBTsxK4s9G0K9fXKTwcWv7ZGyKgJXOZTO22aKjgVuuZXaQfIhyx
	 KFWZpaBIjvwKXa5yE4//CrrXlmo9cH9Ij2T8PKArBrrocwqJNgAUxmswlEs1PbZ8CeEfs
	 b3XpUGVMgGegNtEAuM0gruSzi5lwJMWJ7nlP0+E2fMpHUw1/KwAg4dQAFItAp/VppWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=gewusHmo;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D06B606A32F
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 00:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D06B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=gewusHmo
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRlF4Gnlz1XMfrp;
	Sat, 12 Dec 2026 00:14:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034470; x=1799626471; bh=XbJZL
	Zg63CPegS2urVqsZ0msi1+Hn6jRz5XogLbcsds=; b=gewusHmoBAkcH1quN2vPk
	SkSebx9z8ooTIsvLrgohtvNkLtCD4u1FcMepwxDW+7SF3BE4k+LjLNHAB3HXyUSF
	wEB2OYw8cXky+9CWbwj77Fk7R8ORYoqkpHgD4Z/7SihKN1rmN85OKAWpopsL9kMS
	mzznLjo5MFwWdHThkgenkB95+cMuWCZTiUxwjDak4psBcZydEluCEKWUM8M9LpcU
	S1/JLxhurIxbn0rplBIQR0Ac6vPHJh+oBLd7zYKx+rtNRDuF3di6IXQK202Ge/jA
	CGEpVHE4i8NzpvjPjjYGjymqAOxMSv/55LTILVXnUuWvrdgoHuirGj9TVB4ZdiIC
	w==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id K9gi8Y1Nli5q; Sat, 12 Dec 2026 00:14:30 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl56ShRz1XMlXF;
	Sat, 12 Dec 2026 00:14:25 +0000 (UTC)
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
Subject: [PATCH 16/23] hwmon: (npcm750-pwm-fan) Rename _data parameters to fix -Wshadow
Date: Fri, 11 Dec 2026 16:13:57 -0800
Message-ID: <21fbd1169d7d0ad35349a96469814ef74f23ea2a.1797034230.git.bvanassche@acm.org>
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

Rename the _data parameter in npcm7xx_pwm_is_visible() and
npcm7xx_fan_is_visible() to drvdata to avoid shadowing the global _data
section symbol when building with W=3D2 (-Wshadow).

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index 8b3a46643596..9dec123bd68e 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -545,9 +545,9 @@ static int npcm7xx_write_pwm(struct device *dev, u32 =
attr, int channel,
 	return err;
 }
=20
-static umode_t npcm7xx_pwm_is_visible(const void *_data, u32 attr, int c=
hannel)
+static umode_t npcm7xx_pwm_is_visible(const void *drvdata, u32 attr, int=
 channel)
 {
-	const struct npcm7xx_pwm_fan_data *data =3D _data;
+	const struct npcm7xx_pwm_fan_data *data =3D drvdata;
=20
 	if (!data->pwm_present[channel] || channel >=3D data->info->pwm_max_cha=
nnel)
 		return 0;
@@ -586,9 +586,9 @@ static int npcm7xx_read_fan(struct device *dev, u32 a=
ttr, int channel,
 	}
 }
=20
-static umode_t npcm7xx_fan_is_visible(const void *_data, u32 attr, int c=
hannel)
+static umode_t npcm7xx_fan_is_visible(const void *drvdata, u32 attr, int=
 channel)
 {
-	const struct npcm7xx_pwm_fan_data *data =3D _data;
+	const struct npcm7xx_pwm_fan_data *data =3D drvdata;
=20
 	if (!data->fan_present[channel])
 		return 0;
