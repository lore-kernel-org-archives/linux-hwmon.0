Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974194;
	b=TcLSsfsC4jFRQ4Ut3yoY80mrdpf7ZaAHQARov9C8D7EOazXxDXI+y+b8Rkeb51Ib5HsO
	 nOy6Q6U7IIQ8SC11HCSFcmpDpSI+Onis14H+6xSyjbahWmhc3SGgJ01zsNsZJUm4ss8Ro
	 dq70WI79PDxEbeBNvo09IPpMxy1n8XfPasRzaGHlPGpyFyjFZ/amPtH6XcOxeqC9v3m76
	 39hKXxcxeNt9DGhpN4MDvsNhM51MubB8ed/XRCey0pBbSoR8pWhtyg2A4rAdNY/YneI56
	 8fBRe70RdTLavikXUyyavL2qsOVQjrKcv/YJdOJS6uIeeJpEaCaBM/JufbnXnBycu/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974194;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=lGjoEO+As6JO0MI7fhZoR+Nr17Dz6cADb9n0eIje3hk=;
	b=HPXWt+mbs/6EcWo5h7WES58irXMfWjU6wNeXBl099yJP+Ji1NMRINYYDWWkgnx11udnI
	 reZwlZPr3GZyYuqaMQMD5VgEqIbXuhlmkNkIrVuRhcTa+KeVzPUU/jc58HmobwCasMmxr
	 osO0ELPQcQtEhIS2lk6wofSDm/IVgWIGHOP5zSHql3ZEFm7DXS/Wxg49cQXPlvzy4Ef6v
	 pQODbF4OJfeZj7i1NmjCPMZYCmNPeZo03ulp//+PjNdOy1fPwU74w2T+b4WWtWrUNnuA4
	 TG9Ff1k/V1JOtSZqwJkvcT2YWnHnthRkLzCQ4wWB69ZK+6in+vykphHxPDEXzdYEx6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bojanowski.me;
	spf=pass smtp.mailfrom=bojanowski.me;
	dkim=pass header.d=bojanowski.me header.i=@bojanowski.me header.a=rsa-sha256 header.s=MBO0001 header.b="rl8LAS/R";
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A78606A323;
	Sun, 29 Nov 2026 17:43:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03A78606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bojanowski.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bojanowski.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bojanowski.me header.i=@bojanowski.me header.a=rsa-sha256 header.s=MBO0001 header.b=rl8LAS/R
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jcvd91JgHz8sqG;
	Sun, 29 Nov 2026 18:43:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bojanowski.me;
	s=MBO0001; t=1795974189;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=lGjoEO+As6JO0MI7fhZoR+Nr17Dz6cADb9n0eIje3hk=;
	b=rl8LAS/RSijb6x9J3BP9ZugaTu2073yAKdqw1MJoNK+RDXpKyjAaIOzYU229GvDkbyCYhT
	JHbKEc+12WNBh3Xzc5YjjSMiSLeHNVXllDwrucUXfoqI1/xDAyXgdmC71CePvmMHo82j+n
	Pj2JOV1oR34vXaI8sXaQ8eCg69dOW6DrKGb/dXP66schw6fXaz2l3/6x/CSxcRnEVDGvek
	UEwjcHAHJU/SOEd3Nw4cen5sGqbhk0pstGednyLwq+x6p81LeN5r6JNwG0UubIFQaZZs3v
	TlY17TpCt+9L/pmjlD0MmEmaVyWe2GZB1LdzrWOcWsuVAWNS5GRy7hspg38rWA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of tomasz@bojanowski.me designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=tomasz@bojanowski.me
From: Tomasz Bojanowski <tomasz@bojanowski.me>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	Hamza Mahfooz <someguy@effective-light.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] hwmon: (nct6683) Return -EBUSY if a fan curve is no longer supported
Date: Sun, 29 Nov 2026 18:43:05 +0100
Message-ID: <20261129174305.813063-1-tomasz@bojanowski.me>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jcvd91JgHz8sqG

Before writing a point of a fan curve, the driver checks that it still
supports the curve which is set in the EC. If it does not, nothing is
written, so this is not an I/O error. Return -EBUSY instead of -EIO.

Writing pwmN_auto_channels_temp already returns -EBUSY if its check of the
current temperature source fails.

-EIO is still returned if the EC does not take the new curve. Document
both, and that the check includes whether the curve sets a duty cycle.

Compile tested.

Signed-off-by: Tomasz Bojanowski <tomasz@bojanowski.me>
---
Proposed in: https://lore.kernel.org/linux-hwmon/20261117071645.587863-1-tomasz@bojanowski.me/

I used an AI assistant (Claude Code) during development, including for
the test scripts and for comparing the EC register dumps. I reviewed all
of the changes and take responsibility for them.

 Documentation/hwmon/nct6683.rst | 11 ++++++-----
 drivers/hwmon/nct6683.c         |  2 +-
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/Documentation/hwmon/nct6683.rst b/Documentation/hwmon/nct6683.rst
index 1afdf4788d82..bbed349e03a3 100644
--- a/Documentation/hwmon/nct6683.rst
+++ b/Documentation/hwmon/nct6683.rst
@@ -89,11 +89,12 @@ temperatures and the duty cycles of the curve do not decrease and the
 temperatures are at most 127 degrees Celsius; otherwise they are
 read-only. They can be written in manual and in automatic mode. In manual
 mode, a new curve is used after switching to automatic mode. Writing a
-point returns -EIO if the curve no longer meets these conditions or if the
-EC does not take the new curve. Temperatures are clamped to 0-127 degrees
-Celsius and duty cycles to 0-255, and both to the values of the adjacent
-points, so the points have to be written from point 7 to point 1 to raise
-a curve and from point 1 to point 7 to lower it.
+point returns -EBUSY if the curve no longer sets a duty cycle or no longer
+meets these conditions, and -EIO if the EC does not take the new curve.
+Temperatures are clamped to 0-127 degrees Celsius and duty cycles to
+0-255, and both to the values of the adjacent points, so the points have
+to be written from point 7 to point 1 to raise a curve and from point 1 to
+point 7 to lower it.
 
 pwmN_auto_channels_temp is writable if, when the driver is loaded, the
 curve uses a single temperature which can be selected; otherwise it is
diff --git a/drivers/hwmon/nct6683.c b/drivers/hwmon/nct6683.c
index 36565afe8297..ac47cb9d7691 100644
--- a/drivers/hwmon/nct6683.c
+++ b/drivers/hwmon/nct6683.c
@@ -1342,7 +1342,7 @@ static int nct6687dr_curve_set_point(struct device *dev, int ch, int p,
 	/* Do not touch a curve which is no longer supported */
 	if (!nct6687dr_curve_read(data, ch, &old) ||
 	    !nct6687dr_curve_valid(&old)) {
-		err = -EIO;
+		err = -EBUSY;
 		goto unlock;
 	}
 

base-commit: 8d0f79f49fb10c9f07fee6720551113272a1812b
-- 
2.56.1

