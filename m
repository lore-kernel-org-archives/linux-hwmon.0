Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544417;
	b=5kk9+D77Ebur5M9Ngjm0+iRZ6Qsj8v7fJNTU+0F+tiWCvkfNa3ymGfCvgBLpJS3dSPCO
	 BlK8Ko2ALagLwR9o0r6KQiHV+Lsn7pxRfnUnmLZK1As/gsr38a937DuoQaarDgqQgZv6W
	 Gx+6h0yPUfUngLJz86awaTYB8m9+HYUuxbdZRcCiX9U913+AjAoyFG4tWmvS3sFwN5NZh
	 YSiQrYfrGjT01BXU9Pd8eyISVmOgwTpwoCEAOAtDXWGaX5/gkaXb78n2hh+Bito5eApKW
	 eEXrfC1jboGNqzYue49a+fGUuCd2/13WNtSM9mUQC2JyWbow+WCdgu6JsOQWmhj0SDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544417;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Or3xbrXhjmuHRia80Vm1e/sB8Oopve83Hm/3lly87EM=;
	b=jYM0mjMf5bfcG9bhoFKz4JN27NrY0B/L+guW4e25SMNtiS/lmKS9C7P8l3x3PXM61JHF
	 ZSUmbedHUd2UaCbpcJf/3hFoSrMOVGb7TcZYgAR/VQ3+6RntmFaXpdnSIu7CAdTWb2hCu
	 JgqbvXUhwYz17bea77Fuh5mes424WTI7z94G9+wZD0brafl4OraEbNTmHe7mZ86/Qy9z4
	 HCLdk6jJOJo7VhUEWiWZXtKpH0ZVsYKKM8ye3d4o5Xev4JvsNbOAWh86oWRGA5EbM1m5o
	 1sDgCncTs9zau82REYQc/VddfsA7aFp5vG7ObHkiMTIjRCs87K4lFrqGFSVJ68zl88A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=T6AAlT6A;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FF30606A31F
	for <linux-hwmon@vger.kernel.org>; Tue, 29 Dec 2026 11:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FF30606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=T6AAlT6A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Or
	3xbrXhjmuHRia80Vm1e/sB8Oopve83Hm/3lly87EM=; b=T6AAlT6A5Zfi9PUcGx
	nXL2i1rDb+hamjlBO72Mwb98/1Ivr0RP4CGV/juaNg3drdae259FCTpmNJH0zYi/
	Z3WZLGuINPGZu2j0jaEZhCfL8aZSlyWVKBrE0Fzo6kUB2yHONV8usJw3c1h8386U
	4gZt3XRRDru4fAyoR7Ysu904c=
Received: from shaos-yushu.wingtecher.com (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgB3Q3UMnDNrW5WvOg--.20052S2;
	Tue, 29 Dec 2026 19:39:57 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: linux@roeck-us.net
Cc: linux-hwmon@vger.kernel.org,
	Shawn Shao <shawnq1@163.com>
Subject: [PATCH] hwmon: (ultra45_env): set drvdata before publishing attributes
Date: Tue, 29 Dec 2026 11:39:56 +0000
Message-Id: <20261229113956.943697-1-shawnq1@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:PygvCgB3Q3UMnDNrW5WvOg--.20052S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZrW3Jr1DWr1xJF1xGr1fXrb_yoW8Ww17pF
	Wqg3yrur4DKFWjqwn2yayqvF10yr4FqayUCr1fAws5Z3ZIqryvvrW8JFy2yF42yFZ5Gr13
	Xr1rAr48uFZF9rJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUbyCJUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8g3R32sznA36nAAA3e

env_probe() creates the sensor group before setting platform driver data.
The group is usable as soon as sysfs_create_group() publishes it, and the
sensor callbacks dereference the result of dev_get_drvdata(). A read in
that interval therefore Oopses on NULL.

Set driver data before publishing the group and clear it on the probe error
paths before unmapping the registers.

Fixes: e04180882faf ("hwmon: Add Ultra45 workstation hwmon driver.")
---

Tested: KASAN x86_64 synthetic callback test: the baseline fan0_speed read produced a null-pointer Oops. The patched callback returned 0 without a KASAN/Oops. The patched driver also compiled for SPARC64.
Reproduction: https://gist.github.com/shaos26/618e1076522646ab923decc77838d189

 drivers/hwmon/ultra45_env.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/ultra45_env.c b/drivers/hwmon/ultra45_env.c
index 1b6dbfb2ccc7..8edc465371bc 100644
--- a/drivers/hwmon/ultra45_env.c
+++ b/drivers/hwmon/ultra45_env.c
@@ -266,6 +266,8 @@ static int env_probe(struct platform_device *op)
 	if (!p->regs)
 		goto out;
 
+	platform_set_drvdata(op, p);
+
 	err = sysfs_create_group(&op->dev.kobj, &env_group);
 	if (err)
 		goto out_iounmap;
@@ -276,7 +278,6 @@ static int env_probe(struct platform_device *op)
 		goto out_sysfs_remove_group;
 	}
 
-	platform_set_drvdata(op, p);
 	err = 0;
 
 out:
@@ -286,6 +287,7 @@ static int env_probe(struct platform_device *op)
 	sysfs_remove_group(&op->dev.kobj, &env_group);
 
 out_iounmap:
+	platform_set_drvdata(op, NULL);
 	of_iounmap(&op->resource[0], p->regs, REG_SIZE);
 
 	goto out;

