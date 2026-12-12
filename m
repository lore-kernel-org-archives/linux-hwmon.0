Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034477;
	b=I+Yngc7glibR5yMW4PvM/AL41zbBoowGx+TV2Ycl1BZLpgdIMCPB2IXWLMr5mM4Al3nm
	 1f4RI8C1Z60ZNRoyYC6HTtsUg0Ye9J4fLYzqcE3XuD9DLSNty4DH18LeG/wvWDnmNWhW7
	 +zq/NiyXJ8Zl31FnF3uuV9zoilVhAUwOS2PRp0efIXep9OUCpJYkBsaRJuwhNrYaO1cKs
	 4ObpqBJCVYcfDok+rIHPGI+IdVBOsIN0NBUCZv57mA4bcb9caVfuIZIgF+AuCzcHPtVg8
	 ADETiF8LbgTcS8nO+pwTpXB9yBf+wVqQuz5yJVfjb/DqVjg6X5KkNyFhyTfyFGT8f3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=KJnQBW/T6L3U8KRB9G0POwsGfqxAvLwpSklmBaPVKaw=;
	b=4R6eJiZ2ESpXZcaojqga6aDUsPH53s9rVdbMFiD8691wCVnea3moazQf7QfavVE+9Dko
	 T0GHsY7wWBGuHhNHp1GBdOoF0VoTAAuZieEWFCD8UJK8nEZXnRWW97iM8dYREzXI99YGX
	 Xg2tmyMsCDor9paSBSzKYQRRrq1IrZhM6VkhCqnRJuqc1P+463hrQxMUG+TiTrDxoibYK
	 ZLYBOowlXYS5mNK1OzWKo6KuvT1gYtMAa8Gi46lZqE1xUK0szXvhCHTJSAgnMCwFsewTp
	 X3RAEb7uajgXfGgidbn/RDhpStFF63HyOU/KvSfSAkUtOkG/MglyZ+Upf/4MMYnKr+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=P3B9993V;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E84CF606A31D
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 00:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E84CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=P3B9993V
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRlF1TKCz1XMlX8;
	Sat, 12 Dec 2026 00:14:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034470; x=1799626471; bh=KJnQB
	W/T6L3U8KRB9G0POwsGfqxAvLwpSklmBaPVKaw=; b=P3B9993V4vPLyng5xFaM/
	9/8JWHHZrxblev+2i8/EIFZVf/31wQrCMPms2NOd04C0NgubNvBk85Sx0iuBJvKo
	M8Ss+D9OGUzWIBeCT3y49CpAnoFf7EQbIDcoK07npClqebIhR8eYZjpuGbobB3eP
	8b530MnqycoJUzfOvCrx6UFfwlv/HxoJGVDuHRPxMVcT8Bv8E37du/Wfei2UmTph
	A29CGg0sSE4T3zxwFfQW1Fj7q+RHguXLl8/NhE+q0smKaDrMidQI+soWETzCXq6E
	X9p9qm2VQdqvK/yHFuzzc/mSksNYnEOvTtlvA9olWeYR83xjWATLDBCcjeRD9WHb
	Q==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id LXtwpH1irS5b; Sat, 12 Dec 2026 00:14:30 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl7370Nz1XMYJY;
	Sat, 12 Dec 2026 00:14:27 +0000 (UTC)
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
Subject: [PATCH 19/23] hwmon: (npcm750-pwm-fan) Use dev_info() and %u for probe log
Date: Fri, 11 Dec 2026 16:14:00 -0800
Message-ID: <b335a73f6d82fc4f8c3b7bc4ae47c733fae02b4e.1797034230.git.bvanassche@acm.org>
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

Replace pr_info() with dev_info(dev, ...) in npcm7xx_pwm_fan_probe() to
include device context, and use %u instead of %d to match the unsigned
u32 frequency values.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index a98d8ba07851..c5721f2265b3 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -1124,8 +1124,9 @@ static int npcm7xx_pwm_fan_probe(struct platform_de=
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
