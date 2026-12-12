Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034477;
	b=1dQwPyEO4e+f3kIy4h5uBlWXLIzgrPJpl4pQwCnqJD6PzB4bKUSY4oDghCYxOvz9IxfC
	 18HQ3xqWXcm/DHn2PRunGwGQ7MvuQRCeIRkfq+oxN9F5o2LS9qUmIDjZ0Tf1L11ZPSpB8
	 5QKo4tC/T31OG+Xn9tbX0bVFMrW72U6CZzWUL0Cl32kSX0VKuSqkfuMh5Cal0FF4GszPD
	 bQJ8a5r9jfXRoPssjpqOJ5gSGTUaXFoA3lTXjXiasQKkvs2jrwyXJiBPPso8HhOya4sMA
	 jsZ7ovD/las0qQUoEka94hQtSmRTi8+Tazm+JYlfDGH08NYmhpqvrChWDuzUUyo/QOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=fANz608uqFvuR2F/bnc1G2xNgdvDuR4cD5bhzd45j1w=;
	b=D3Cw/Tt9DWXUHEDYoPHkaOJ7fNNtl33Qzz1l8KXH2sbUkskBJ3HFLdJqVkCfOCTyKDUI
	 5faQYjXsEUf3waGhMawXpVzby8+VHdIdZOMuWlCFLbkJz4EWuytpHWn+styo+TVbaHGoM
	 pcWqlS5+Y5IC4MmKcjgl+2kzwmLxoflUO0hpghhRKkgbSuvaQK1wcnhHekRd+C1BIUMOp
	 nOG0LNZTf/AgBHasKJNMrLsmGWspFsYSU23E6LQl+3VEk55eFQlpMaR05UJYCHJC+AAZm
	 hcxokAzkfkM1ZM90F2LiCHcvLvCgVzk43OOe8I7ly3xAP6sbVZNdMg9PkBU4ExqrOog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=HMZOzo88;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E959606A31A
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 00:14:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E959606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=HMZOzo88
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRlF1tTfz1XMlXD;
	Sat, 12 Dec 2026 00:14:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034470; x=1799626471; bh=fANz6
	08uqFvuR2F/bnc1G2xNgdvDuR4cD5bhzd45j1w=; b=HMZOzo883EFpKsic1nfa0
	0s2AqYSoAOlv0KPO9MIpLigsy3yNFQ7vaAQaPaafTEQKK+NsKZjrQ8D4HaqsIGgr
	OCzmyluOVd5Y+JdTBhxry6t9KC9UI9exbz+O89ckzzXnoy9fLIDVx4mEdtkHEj0O
	kqta9/d9FuYT9KG6sc60WGRCb7UoWZk6uvgcbfDtchANdQ7RkrfeWmfcPAmOiZuh
	SILiw4GeEEh3mZlTM7K2te+Tv1fryd11Y0c16eZz6sYclu5jAeln34lkVoBu4eP5
	e34VMhl49Hz2rspv8S+ijV9MaqNUK4BWOjJJr9sf2R5jmTARlflDWiJC+j5kUZtB
	w==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id mA6P_fud5Ezz; Sat, 12 Dec 2026 00:14:30 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl93Sdpz1XMfsM;
	Sat, 12 Dec 2026 00:14:29 +0000 (UTC)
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
Subject: [PATCH 23/23] hwmon: (npcm750-pwm-fan) Enable compiler context analysis
Date: Fri, 11 Dec 2026 16:14:04 -0800
Message-ID: <19d51e23a46af25f8bf739f641984757cb7f62dd.1797034230.git.bvanassche@acm.org>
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

Enable compiler context analysis for npcm750-pwm-fan.o in
drivers/hwmon/Makefile so the compiler verifies all lock requirements
and __guarded_by() annotations in the driver.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/Makefile | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hwmon/Makefile b/drivers/hwmon/Makefile
index d4c345ed7261..46e9d159d6a4 100644
--- a/drivers/hwmon/Makefile
+++ b/drivers/hwmon/Makefile
@@ -194,6 +194,7 @@ obj-$(CONFIG_SENSORS_NCT6775_I2C) +=3D nct6775-i2c.o
 obj-$(CONFIG_SENSORS_NCT7363)	+=3D nct7363.o
 obj-$(CONFIG_SENSORS_NCT7802)	+=3D nct7802.o
 obj-$(CONFIG_SENSORS_NCT7904)	+=3D nct7904.o
+CONTEXT_ANALYSIS_npcm750-pwm-fan.o :=3D y
 obj-$(CONFIG_SENSORS_NPCM7XX)	+=3D npcm750-pwm-fan.o
 obj-$(CONFIG_SENSORS_NSA320)	+=3D nsa320-hwmon.o
 obj-$(CONFIG_SENSORS_NTC_THERMISTOR)	+=3D ntc_thermistor.o
