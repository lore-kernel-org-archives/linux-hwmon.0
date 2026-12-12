Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034473;
	b=wUoArTHslEcObiBtvzQfGu+kSFoJ3jsUcbP63S0H3jxm8lFoqBEOKoBDTRnNhGQkKqFO
	 ADcq05C/u3CuJRNqnKoWEdVEQZGXqcjRM+1tlSs1lGH21aYEyocsrTtsvVemnRqvKTrb6
	 B61IRl0Waw6u0DN36fc6yOV/xHCUWnmgLNh1cUtCVRhp+EoXqGN9ZTJbHPn9GiDBVn/4n
	 SsYiuBVobWRH3DgseZGlt4W5TNT4UB/+sum9a/f8yqIbcQwlGswTvdUXbZM8NZ2o+N3bi
	 y2PP7NuEDOxtWmcg73n759mthg5QvcAm7qn/PNQOBM3aFTvnZ7Hd7mrLHgnTt3KRpGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=81pZtY4ayMxdLvKzl7YHCtA9c5YlfCpH9ui4TDGsXaI=;
	b=2JiG4wXY22TH7QBVKa4LeDuSAosz2Eot8qfd4+3qfPj3gLVNi+bixLx8vU/kD5bzXgZC
	 6B39oFkaZE+UB+mTn/EEKpZi/FpImAvEWNMY65QDxr1gfeM+wCu+GJZ6eV/3gdjvwsCS7
	 i2UMU4CErhK/op0ad5k49w6S7OHY12b+vUfPsgeWZ/6APnUgC/3EL0qQG8iBhMeFdkvwv
	 3J36+9G43amwSUKk3A8OuyHXmbJ5NIWWp2XHb9GCkqHXef1u40I2P9pIccF+ujjf1e5N0
	 2/Rzr9xkEHh0GbX1vNRy/Mh2tTaxqQDPSbB6VdP+5WWF8QAZ6NfauNUABn06ibXpt0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=R94NsUxK;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B32F7606A31A
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 00:14:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B32F7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=R94NsUxK
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRl90sPQz1XMlXQ;
	Sat, 12 Dec 2026 00:14:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034466; x=1799626467; bh=81pZt
	Y4ayMxdLvKzl7YHCtA9c5YlfCpH9ui4TDGsXaI=; b=R94NsUxKU8ntv7AVe+HWf
	DC+UDj9nc+Gy4P0mvsFct3AnW0yxWqh7hb7U19Dn0b6NU73ASwmK4CR2RdEa9kLn
	Z/kZW3UZJHrCmIWyAQ1djY+CP+GCg/4vfDYaLhe7ZL+nV2oddQq5ng+JhOJCzx6P
	faPchJokFvF2PHsEdgzjUwsV6bP6kN9oIjmeN/ZqUvFM/0kKPzQDjqP2zSpe5UW2
	+xnEW0lyHCnKiC7dWEg7AnYitgMTtxq/EFTyAQgGXjwiMC58JtlXwRzMAu4Wnz6k
	VfePYM/zVkM9WGAb9pIUfWgO3D6b2g7dZHtnW3SrgceyyZpIGWd8PkX3N6s8SLUL
	A==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id OSS72eEyYsuw; Sat, 12 Dec 2026 00:14:26 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl11z5kz1XMfsM;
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
Subject: [PATCH 07/23] hwmon: (npcm750-pwm-fan) Validate DT PWM channel index
Date: Fri, 11 Dec 2026 16:13:48 -0800
Message-ID: <033fab9be5e29cb4bf22d69a6b3e244a3cceb047.1797034230.git.bvanassche@acm.org>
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
index 27072a7288f0..fc61265383ba 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -984,6 +984,9 @@ static int npcm7xx_en_pwm_fan(struct device *dev,
 	ret =3D of_property_read_u32(child, "reg", &pwm_port);
 	if (ret)
 		return ret;
+	if (pwm_port >=3D data->info->pwm_max_channel ||
+	    pwm_port >=3D NPCM7XX_PWM_MAX_CHN_NUM)
+		return -EINVAL;
=20
 	data->pwm_present[pwm_port] =3D true;
 	ret =3D npcm7xx_pwm_config_set(data, pwm_port,
