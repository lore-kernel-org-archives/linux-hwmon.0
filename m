Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034475;
	b=kzlmDsYyprtaTWplnr0bETFAOh3w/GOewdwaC4gsWgj7EQ0DBDoxz8AUPW/xByNBAKke
	 aaojEukLm+xTP68s0OoORaUjFoflsgwv+mwVlBNOrRVH9cSxKSZZf14TcZVfUR9HSV74/
	 Ubo6LcJLzDg1ciWDc0emHpiDyA2SB3uzmc8BWCYS5nB6EmrX9yRFB8pHfSvfu2RWI8GeE
	 YCD8sqIt87M4M29d0KLdpv3NBIKM7O3sKnoKpchfwyMJLyvmG5YdtIEpmGDcvEYkpNzDq
	 mD/SVjwwzXR1P2Dti6bqqAvob54+yWc1Ol2DhPUDFgs05NbxqqhNljiwfybbRFjoa6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=k9YkA9qHzWDdY+nvbv9VQLCJBiyz+z3zWdcRAKRWLos=;
	b=Kau9Sfp0ALsQY8eT6O5FZ89e/xKBhFSkK3yJta2Iimei5xtLGazfsM3w4foqhnwg3fjO
	 lW7GfAgxITnZZgasrBtxlHwUbW6g00HcEleKQ08RG/K8TnmiMrzzLU31b5DLZSM8t4CNW
	 VTBtJMRO7hWigejhOZ2gjR3QOImcCA/87R5HS9IITvogtp65XpAw9MrFffULMo2YwMwHB
	 44wX6H41HrHPetINYCkP0Q+Z2EDfiMuir0lrWr9XEEOy5/+AUtH+jQfF0mErmCVr68eBz
	 AlFpmuw0gBLAj5groe1u/oO2Z5AVR15K6Ck5yzalEU2mAjCXmGuUsWVc1jZZ9NpYfdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=hSm2R2vh;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 732FC606A31D
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 00:14:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 732FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=hSm2R2vh
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRlB2k31z1XMlXS;
	Sat, 12 Dec 2026 00:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034467; x=1799626468; bh=k9YkA
	9qHzWDdY+nvbv9VQLCJBiyz+z3zWdcRAKRWLos=; b=hSm2R2vhpsGEu0HdMiCj3
	xFtPMSKIzQ5KUcMVXv9aj29NYn6T7rLFngr62SqL4gzvbyqfSzOfqBO2AXJmKAOc
	rRcH5ZnLU3vguLl5Nx66Zi1NtOKdqdYXJDMdJY4lFBF3oo0ae2/TO7F/MPduTJvt
	UoiIb3JY0Lu4WfTAikhNnB5eRkZ+qq9YR0hLOzHHJXAOYLxp9P5aEbmDScL7+Ype
	FGGYozybWoT7VEnmLlkebgPDQjO9453o4uKK0+yVMZbrtN/Ug8tAJYHXCfGt27n9
	ybNRSLDOnAmfkGlJnO+6kJmfuCNeNhw0CLv9Myti525YESDoJgC67uy5X8oFtL9c
	A==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id i6kHBvrtzSWZ; Sat, 12 Dec 2026 00:14:27 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl32Qj0z1XMlX6;
	Sat, 12 Dec 2026 00:14:23 +0000 (UTC)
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
Subject: [PATCH 11/23] hwmon: (npcm750-pwm-fan) Use guard(spinlock_irqsave) in npcm7xx_fan_isr
Date: Fri, 11 Dec 2026 16:13:52 -0800
Message-ID: <7f59107726f47ba4cdbd766cffe1244f9be43306.1797034230.git.bvanassche@acm.org>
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

Simplify npcm7xx_fan_isr() by replacing manual spin_lock_irqsave() and
spin_unlock_irqrestore() calls across both return paths with
guard(spinlock_irqsave). No functional change.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index c2beb31bafe4..6fb701eb5f78 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -492,23 +492,19 @@ static inline void npcm7xx_check_cmp(struct npcm7xx=
_pwm_fan_data *data,
 static irqreturn_t npcm7xx_fan_isr(int irq, void *dev_id)
 {
 	struct npcm7xx_pwm_fan_data *data =3D dev_id;
-	unsigned long flags;
 	int module;
 	u8 flag;
=20
 	module =3D irq - data->fan_irq[0];
-	spin_lock_irqsave(&data->fan_lock[module], flags);
+	guard(spinlock_irqsave)(&data->fan_lock[module]);
=20
 	flag =3D ioread8(NPCM7XX_FAN_REG_TICTRL(data->fan_base, module));
 	if (flag > 0) {
 		npcm7xx_check_cmp(data, module, NPCM7XX_FAN_CMPA, flag);
 		npcm7xx_check_cmp(data, module, NPCM7XX_FAN_CMPB, flag);
-		spin_unlock_irqrestore(&data->fan_lock[module], flags);
 		return IRQ_HANDLED;
 	}
=20
-	spin_unlock_irqrestore(&data->fan_lock[module], flags);
-
 	return IRQ_NONE;
 }
=20
