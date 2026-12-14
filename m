Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287670;
	b=UN1tFNnXBlDxvAvzsqLS3xuPF9GeK34nmpk+DAoB8Gr66gx1QY4vxdjb2v4vZuryDCvh
	 vMwa/T8b5z6Vij/nCfqce35IQaP/v5ONxzthDbIKIeKqZ7LUz8Cuv9ckoYh//bYl4Ru0P
	 OV8jqI5qrYWEvw7bhx4vpx7LlqnZmTwkHCsoeiwfUeZXFJi18XqBHxqywgYU6bFu11K4q
	 42jPYukm3WrGZXCh052BA1nJYBaS7Ji1M3ClQWd1hilxDj+MRtXP+nPgJjNB7n2WetDui
	 ltl0oH30iTDOGbgTdHWfHufv0s1vCKL/XCPP7+uWRSu+VGJfupNeNwwhbJtGsm4g62g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=esqdvoKUZuuv873dkwgwOeIiL8i1GwJedcmKAxKBa7I=;
	b=Ay8nKjFGHrF2mr/+5N7JkqvcfsunkmERxst3ioBXG20WFYkCs2wR0/mCfb3kenxBn3w2
	 EUTFrZn9V4HkleYJ3FgNltJl0NYodURAk67Ylz7MUY5nLFandKxY8xniba7COZyItCNI2
	 weWLOtzdy/pHwFkBOkrsgY9rQM4HYINnB9JjIZFmVpti2xv7R57mAAv/8zFZ6+EqIOnS2
	 902MsPgggLZuKcfKBUoHDDWLpk9NWjD7EYQzHjm5XGMYnGojU5YHR07Y9C6KRQlL/BVfI
	 Yexna8K6Zz4gEfL+Q41T8DjYHYEBQ9Fh4LwRgfeaKi+zFbF3NVBJCnxqxYs6kRB1NGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=47liMyvI;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA88606A31D
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 22:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DA88606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=47liMyvI
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNP6L7wzlfhPd;
	Mon, 14 Dec 2026 22:34:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287667; x=1799879668; bh=esqdv
	oKUZuuv873dkwgwOeIiL8i1GwJedcmKAxKBa7I=; b=47liMyvITlYX0OC3SwsGA
	SiKMreQRqPS/xoWZYj9U5ToWlatRkYjuwp9aY5TgRvlYPF8ivYEA0nrVdfpXkG5M
	9eWODPNFM8f0SYGr15yAqs4PQw+OtmoTUVtrckdz9F0DixyA3j3MqmX5KBqdXbto
	6DOvKQXqgv/cRakH3TidFfJEi2tPvcTrMi+kQn9okV4qCoQIpnYpQP9oZq5LJumV
	N+v4ABrFo656saHpFDZp1v532DrWW6ZWFMguzWcFXncCov+UJD5jzPPXIYcvaWhr
	SENgrDWAKArtLtfEkw77wYDhkjyk4m6sYUnTCPuR84S/dYe7Zk6ZN2GuV1hqf9zb
	w==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id CugeLquDlYHm; Mon, 14 Dec 2026 22:34:27 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFNL5TvPzlfl5s;
	Mon, 14 Dec 2026 22:34:26 +0000 (UTC)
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
Subject: [PATCH v2 19/23] hwmon: (npcm750-pwm-fan) Use dev_info() and %u for probe log
Date: Mon, 14 Dec 2026 14:34:00 -0800
Message-ID: <cbb5558e41cee97daf11a450c1c5f3ee5619bdfb.1797287344.git.bvanassche@acm.org>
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

Replace pr_info() with dev_info(dev, ...) in npcm7xx_pwm_fan_probe() to
include device context, and use %u instead of %d to match the unsigned
u32 frequency values.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index 0626642d6226..50c6bec0a97c 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -1127,8 +1127,9 @@ static int npcm7xx_pwm_fan_probe(struct platform_de=
vice *pdev)
 		}
 	}
=20
-	pr_info("NPCM7XX PWM-FAN Driver probed, output Freq %dHz[PWM], input Fr=
eq %dHz[FAN]\n",
-		output_freq, data->input_clk_freq);
+	dev_info(dev,
+		 "NPCM7XX PWM-FAN Driver probed, output Freq %uHz[PWM], input Freq %uH=
z[FAN]\n",
+		 output_freq, data->input_clk_freq);
=20
 	return 0;
 }
