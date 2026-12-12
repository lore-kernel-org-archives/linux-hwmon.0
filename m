Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034479;
	b=XhD8NorUK4ZtnvEqrXXDJkQfeHB4zalvxC3TwhGzstATIZrzOvph3kKC5w7t5BVqIeBD
	 +mAgLDzwjQNn67KvfFx9ipx2hNZslS51iSSxjmS7UX98KiBmPl635yc5VGbBWnXyd6Az8
	 RQiQIRP2QZZIbObIv2OwjfUUKgA8VJi8ZtpFV6hdeKiqvryZFmWmWNkS2A21TDaSUpsPp
	 GwPoB1cmn/0ONaI1MPfC5aZ5jJwh1IUgmDL/PpeW8msr5uowAY7UfhHrofziHJYipuGaE
	 Tt928rsT2K7TdWrvAdIyDHWv6mQ6QOmrIRSIpYoqCW6HQSAfAsK47zU/3AXq9hzRGDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=8TGiG+zrcP0B/KQ4H3YI7T6lMhn1taP+QM2MHnlFvfo=;
	b=k6JXMY/JYFXKINxIqQA3hTUMqHKVKqjNcbX+0rTo8a9eSHzPFbQ+zXTRYy5uQScHsqGG
	 8FWdUnK10NcaZQCLJRRa59dml3xCMPcLGYIIhPT4TyK4d+1DqsKsyiEc+kguZh6DcYng/
	 5hLMto1KQ+lzWQYG6XjL6kRbu1qFbXDp6nsUoLIXbKvp56hfJFgLuQMIuElqoONt/8H+0
	 M7igBkdl60/8wS5Vi4JJ0LK7HkLYDCVbIDmlQQ2ZV+6CKxG3kdXNhg98wAMNMHAxjSKLW
	 BaJ6MBq8v7HnmXLCTKlkFw6TbHkGFNsitfmOMbwGWiO5qvd1fqpoaWVqYEoESeBA7iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=fFRDrraq;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B97606A330
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 00:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7B97606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=fFRDrraq
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRlG088bz1XMfsH;
	Sat, 12 Dec 2026 00:14:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034470; x=1799626471; bh=8TGiG
	+zrcP0B/KQ4H3YI7T6lMhn1taP+QM2MHnlFvfo=; b=fFRDrraq4IK6oG/+O6WTG
	HjrSJHbEeNKdKLVdHS4AeZZmnL2F4lyPY6HOa0LDjs90IlCWCgDNd+NY9QcjCzsG
	YXVlzUSjNF7N2DQEBfpevSSK3+MFz1K7XfnY6dhO6Kjlj79cTFPuriteWxLskrQM
	8pQP4AgyZM4qvwXxcswxF95TYR7fNAD1F0yfpl40MmMtf7mOlZDocoknzg+XmEc9
	ah44bQcqE9w8+AMKqkodZmwZTs1NUXOVjZcRvMGeKY+wKOYnFdGHLxoFepUijQVH
	I3jfVANgldjBBXNCQuQXysUdQdZlP5xlaRpFvQWpewAIVOWbDFB+UyDSwvA9kLXU
	A==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id Oas9-oKp7yEV; Sat, 12 Dec 2026 00:14:30 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl66cBLz1XMlXM;
	Sat, 12 Dec 2026 00:14:26 +0000 (UTC)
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
Subject: [PATCH 18/23] hwmon: (npcm750-pwm-fan) Use dev_err_probe() for clock lookup failures
Date: Fri, 11 Dec 2026 16:13:59 -0800
Message-ID: <ea04d969dba9743b8841e975f8ba3ee3fc1bd3b3.1797034230.git.bvanassche@acm.org>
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

Replace dev_err() and PTR_ERR() returns on devm_clk_get() failures in
npcm7xx_pwm_fan_probe() with dev_err_probe() so deferred probe attempts
are handled quietly and consistently.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index ae26ac2dc771..a98d8ba07851 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -1039,10 +1039,9 @@ static int npcm7xx_pwm_fan_probe(struct platform_d=
evice *pdev)
 		return PTR_ERR(data->pwm_base);
=20
 	data->pwm_clk =3D devm_clk_get(dev, "pwm");
-	if (IS_ERR(data->pwm_clk)) {
-		dev_err(dev, "couldn't get pwm clock\n");
-		return PTR_ERR(data->pwm_clk);
-	}
+	if (IS_ERR(data->pwm_clk))
+		return dev_err_probe(dev, PTR_ERR(data->pwm_clk),
+				     "couldn't get pwm clock\n");
=20
 	res =3D platform_get_resource_byname(pdev, IORESOURCE_MEM, "fan");
 	if (!res) {
@@ -1056,10 +1055,9 @@ static int npcm7xx_pwm_fan_probe(struct platform_d=
evice *pdev)
 		return PTR_ERR(data->fan_base);
=20
 	data->fan_clk =3D devm_clk_get(dev, "fan");
-	if (IS_ERR(data->fan_clk)) {
-		dev_err(dev, "couldn't get fan clock\n");
-		return PTR_ERR(data->fan_clk);
-	}
+	if (IS_ERR(data->fan_clk))
+		return dev_err_probe(dev, PTR_ERR(data->fan_clk),
+				     "couldn't get fan clock\n");
=20
 	output_freq =3D npcm7xx_pwm_init(data);
 	npcm7xx_fan_init(data);
