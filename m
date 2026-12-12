Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034476;
	b=1BdKkAUScuKHM3UdU51anO7s0vh7bKuzlBfQWbHe15cd/s9g+OO4XV9VcwP+XHkwsqdC
	 mqwDArKdYeeAObKj0lLiwey753bH/9Lorbs+wWzJhOqAtC1ZfJoFMT6ROPDCtEqAw6FVV
	 7LaAH13kia1DgOZ4dfCy+q52yxo2b4eWQTj3K3Ez+eyjgSy1cbu6YU9SI6yueJAB4eXFL
	 VZflfrHxfQiaRtR1HxhyMkuDfv0uW14btKDIB01oKkuxgnZktvIW1+HOrKNehSykQMePn
	 xyad1T6vm4k8cBwJrQj8IQeHfPFVdXs9JbrNorCeSN6Qh+Hxw/CokUd4mFCdbj5hVvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=MF+0Bzr0RCxQ25YBIXO6mCHPxz29wZ3kHmFM2rsxxCo=;
	b=CmigrhzEqxz7iph72rz2bopAfsY8BIvwVr0jo2roCvwgnecrfZO3W/qpLNwuvHwRNfzt
	 86YW4myzdxOfnekG2edC0RTqVFD1/KvQOmYLuJZgBubmNaasHdAvjrKBWmwwDGKxQq2dz
	 aQHFcu7zq6Y5AcTFfqgqKGvKwsK4eCOvXqyuSRukYJcwjCiJPGYKGRkC2aOfE7FhAhFY6
	 6eGRrj5vyGMBff328Tk5d5dgLvpdWW1XE42oVLRYylR1yrPYWQnQlgn4KqS8KA8n+KDAa
	 mBiYrSqQDu/Coce4tlwMZokbbGdPW7LLuP2VvXlKG2X3Vgstqze/m5zBe8SXVmfRp5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=QiEwKJ6q;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36C41606A31D
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 00:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36C41606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=QiEwKJ6q
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRlD2GKCz1XMlX9;
	Sat, 12 Dec 2026 00:14:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034469; x=1799626470; bh=MF+0B
	zr0RCxQ25YBIXO6mCHPxz29wZ3kHmFM2rsxxCo=; b=QiEwKJ6q4vO3vxFXYtwni
	Bkh0+Ux8Xdsatq7wnf3Miop0txBb9X5RRlBPxK/Q9f7fLTNCW9MCe09xzYN4VRwr
	FsRPbEHz5zTSSFfvdGwcmeYNOONOC9nhLYGktRv69XK8lr/pSyTK+g6P1n8lSShu
	ULMbh5Q6OPCy8Jz4hEmGmlzmz8nYPT9/xfJNIIfnRdxVCQoWSHYi2j+mn5WeYWOH
	gL3lZ4yRPzQ3u2GX93pGoEnM3bLSJN+mzDwJDEsGlLBGLzIjIVuswyv0fVsF7EW/
	6yRULLDdYVFlYAIGqGyLxCEJliIc6/tJrZ6HYpR56/KCmB9/8+EZrASJF0dIF7i4
	Q==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id OJAQFeB78V5v; Sat, 12 Dec 2026 00:14:29 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl52qXSz1XMlXD;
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
Subject: [PATCH 15/23] hwmon: (npcm750-pwm-fan) Remove write-only cdev array
Date: Fri, 11 Dec 2026 16:13:56 -0800
Message-ID: <9f298209a6a86d5ead4591c8d3d37cbc77bb4952.1797034230.git.bvanassche@acm.org>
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

npcm7xx_create_pwm_cooling() assigns data->cdev[pwm_port], but that
array is never read anywhere in the driver. Drop cdev[] from struct
npcm7xx_pwm_fan_data and remove the dead assignment.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index fac98046fed7..8b3a46643596 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -212,7 +212,6 @@ struct npcm7xx_pwm_fan_data {
 	bool fan_present[NPCM7XX_FAN_MAX_CHN_NUM];
 	u32 input_clk_freq;
 	struct timer_list fan_timer;
-	struct npcm7xx_cooling_device *cdev[NPCM7XX_PWM_MAX_CHN_NUM];
 	const struct npcm_hwmon_info *info;
 	u8 fan_select;
 };
@@ -963,8 +962,6 @@ static int npcm7xx_create_pwm_cooling(struct device *=
dev,
 	if (IS_ERR(cdev->tcdev))
 		return PTR_ERR(cdev->tcdev);
=20
-	data->cdev[pwm_port] =3D cdev;
-
 	return 0;
 }
=20
