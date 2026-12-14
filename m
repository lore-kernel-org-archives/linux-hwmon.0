Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287668;
	b=UOqeqgMdDqEDb9XwTzx0wOYfRRuYrjiPW+2eGVjrTe8j8/Q1/fFHGzKNbSOz3/QDViJz
	 2iP1dmDJbFzhkufKgUom7KaH0YjV6JpV7wrFExEebWQeb0pbBcXBgvqgrkYWPEMByMicJ
	 cc35scXQ+cAS+DNYJMAsLJVpbJ2Wy2bJUSvhVtHN9RZG1RPgv+PZw10U9y1kHluJ6b5GD
	 +LQK4d6silYsp1tCwKNUk81p5Jjmy+yVRb/Aa2hhU6Nt9eMlJ+64zsywOLONp8Rcp98u2
	 k6DFCl0M1mgT8KF5M//vdBhHQ8UkInzxa2+Sv8jsILi5PpFoqjyZC5i/hBZJbU3eEIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=y5XE8rh6YbIpT7sY0ubR8P82WrLPa2YkigVwS4ZS0lY=;
	b=5hbd96OEwIGU9YC3ZQPoJ59DTBQfZEbXCyIsaMeN1Kj4uZYZwFRSAjsFbwjqNPd4vUwg
	 sOPrXmKfB7eDjNZkL9I/oX3l7QnJeqxixsj8YTzNcWMD55oZt32nsmjxK9WeqhsW5hORC
	 mzb9PDhV7Ba6DA/JzRIVC0vsDDQyg1D+n+JFtJp3t52EnbTvpQkHfrAblUFMDj6lB1d2U
	 cMEi5WJT2vJNNYgh1t8I7kpXWVOl4MdAdzw8CH3WncJzxTsrwNW5AkWy0pllL2vGXoeTx
	 XVSYEkZjiMnjY9vxXVSWAlWm2BmTnLXBI1x9edPy9EQg3r9AvXwO0Puybhmq0+zvfcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=EkFpYgTA;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD02606A32D
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 22:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AD02606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=EkFpYgTA
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNM5PfNzlfl5x;
	Mon, 14 Dec 2026 22:34:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287665; x=1799879666; bh=y5XE8
	rh6YbIpT7sY0ubR8P82WrLPa2YkigVwS4ZS0lY=; b=EkFpYgTAeIxeCns+ickOi
	hsnM/brD0Molc86LT+HT05+WFd766rMnyAnoQ0M2UXjzZ+3FVrIHQYFcqR9psCgL
	N4mQF6Kp0/bBNUTKYElYG2HkrG1Idt8wBCidg7hDxlh6bB11E/SaV8jwYJ6v+CXD
	LhKToKbxiiNv0OHp+tsMBr4aeMCoAjXsbGIc4vNq5WOKL9+0YqMHGXbot6zc45Sz
	3+9qpsF5spZkjTs9pDFgsjpWjS2cxixANe/Uu/Qb5EdUBmz/oNay8Jcy9YiTiCxN
	niPSDo5/dahISTvKn94rzeBRDZxY8rIG73SQsd7EB/TIqxiGZsitmbkuZLaRP/xW
	g==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id Lgc_hwoZyptT; Mon, 14 Dec 2026 22:34:25 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFNJ525Yzlfvps;
	Mon, 14 Dec 2026 22:34:24 +0000 (UTC)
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
Subject: [PATCH v2 16/23] hwmon: (npcm750-pwm-fan) Rename _data parameters to fix -Wshadow
Date: Mon, 14 Dec 2026 14:33:57 -0800
Message-ID: <5a2f981d207b7255b11f91a1ed976d37604d1cd9.1797287344.git.bvanassche@acm.org>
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

Rename the _data parameter in npcm7xx_pwm_is_visible() and
npcm7xx_fan_is_visible() to drvdata to avoid shadowing the global _data
section symbol when building with W=3D2 (-Wshadow).

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index ac0ccb6fae48..30038b5388b4 100644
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
