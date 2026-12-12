Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034475;
	b=N72tntsTR4Ph7GGNg3KwSqBofM/DQcKeFx2Pn8YuwM50z5uQ8VRj03plI+lyMEkIsQom
	 5Npnvn6JDL+XKUKN4mZ33542Jgen/bG07snA02HshHsXLNLzg1Wit7SSfT60LCng6t6h5
	 dGqbnTjE4xdL+QMUTMj7AGng+zk/3TlHL2Php7nLs93eZK7RcAMi6643GFnRcd4NOYUvr
	 IaaUPAnh7vNmk0N8/DmEeCqox4EsvgOoMUGFyp7d6Fk9H7BRda84inG3plFIj7hMUNu2Z
	 Ubz8cVPvrv+GC+PB/ZdysxljSGpF0nzHVck1cgcHQWiQ2uSWk4mzhA2djA5DxezepQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=H0QWL4KlZtaD1OEO0FIySdTdxtqZ8fIlUPZuV4uO7IY=;
	b=leJCEOsQJfeD1maFYIUeImy88JRqPro3oLdXLRkt1lbtaAlRG9FDPIsxgd2Us2Fs/ePd
	 4uEtmxfydm0OKCGaIRlH+XqQZFGKnJ1QxYiscXI7m9xmrnnHmP6BHqLQOOTkMFQI4nW9q
	 /gG/GQ2yS7VtFZBzCPcSSqzefTEjePQ3cwDYHZiFjTYFmzNR0FbGJckHnvcjAjNWlds/k
	 6f7kkr7gC9e6F8LFbi+Bpj0MiSzgiqSg8Dat2ATM4qVp2jMyVQ9OuEPC2BE0IVpwCabCs
	 qZELEWHdx8uT3SBnVsetOFjkik7qHDjTF1hcR/yHr3skUhB48eMo/TznPVPgGptOtCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=yYTGQ8Fk;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 950E6606A31A
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 00:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 950E6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=yYTGQ8Fk
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRlB0lSLz1XMfsZ;
	Sat, 12 Dec 2026 00:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034467; x=1799626468; bh=H0QWL
	4KlZtaD1OEO0FIySdTdxtqZ8fIlUPZuV4uO7IY=; b=yYTGQ8FkVsW3X4BlLozbF
	fmz2EAs5sScgVCJWKN2y+aQgJWdm1EmvJikJBEVG172flFScAu8w8ohLqnDbcvK0
	Ari2gYT+7Zria6UVsCiBpympPKU2bl1D4bO4fwUx7gxTrf83ByUACVuMT+F20qLk
	bWvHiE4AJ2yI3icpYBieOXzkZqEg6EKoabliruG3rLKD31XB5XQ7AMGGQK4GYSwI
	sZXAUm1fe0CL4bBRnf0sXRWhZwahD+9bkUZjYkaeb41KP+kamJwE8YB+iyzOgupa
	MHZVz9X0U1gzmLd2eSmHkDf1bDsnEFszXJGR5DrH2dtsMJpSbH9osnGnco/LURmj
	A==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id JKnQKWPYtUyQ; Sat, 12 Dec 2026 00:14:27 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl25vrLz1XMYJN;
	Sat, 12 Dec 2026 00:14:22 +0000 (UTC)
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
Subject: [PATCH 10/23] hwmon: (npcm750-pwm-fan) Hold fan_lock when enabling fan channels
Date: Fri, 11 Dec 2026 16:13:51 -0800
Message-ID: <4f0fb607366be8909c129a41bdaae86a6a9a35b9.1797034230.git.bvanassche@acm.org>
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

npcm7xx_pwm_fan_probe() requests the fan interrupts before iterating
over child nodes with npcm7xx_en_pwm_fan(). Protect the fan_st_flg
update in npcm7xx_en_pwm_fan() with fan_lock[module] so all writes to
fan_dev after devm_request_irq() hold the per-module spinlock.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index d050ac84ff74..c2beb31bafe4 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -1018,9 +1018,12 @@ static int npcm7xx_en_pwm_fan(struct device *dev,
 	}
=20
 	for (ch =3D 0; ch < fan_cnt; ch++) {
+		u32 module;
 		index =3D fan_ch[ch];
+		module =3D index / NPCM7XX_FAN_MAX_CHN_NUM_IN_A_MODULE;
 		data->fan_present[index] =3D true;
-		data->fan_dev[index].fan_st_flg =3D FAN_INIT;
+		scoped_guard(spinlock_irqsave, &data->fan_lock[module])
+			data->fan_dev[index].fan_st_flg =3D FAN_INIT;
 	}
=20
 	return 0;
