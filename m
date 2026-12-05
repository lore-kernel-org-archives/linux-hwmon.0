Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796451197;
	b=gNlwDiL/blDyUKQ03/XAsqXLN9KMPVqLJqedpVvapLp2hgzsPwLRx5gd1C5TxlomO4z3
	 DDXZ0PsxbKxB7uCIFclUI+TSZgRjvAyJf/iwHunjue3lnjvEWDugldEqJYybR/AByxQSf
	 z/f+9tTFwmBRZ/qY3GDfRs/crV95frX6Fn1u7cMy/vnoA9rgFRUH2IxcsKjch++AwE6U2
	 AYHKVHiaHSs5yuoCT4mTOS/vwSHaUxdR1RXJPFgkt0WuG7ObrxZwYvxZn1Cu94rcZHxI+
	 DMmV0uRuq7ZiAAF+0Iz3RBBL4c6h9JddhOQP1RQaIYsMpisVoiOPXJInZsZob0IHhTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796451197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=OUnuCcTPhkdESXoNcd/o3zbnyVi5emaVZ9n7AMwL3sY=;
	b=pYoRbHuQXKl5ItUFDeF61Axei6yq4ctnFoUqlfRoHh1MB/XuXaIfT1ZXO7T/uQ0zBB+I
	 EHdPrDCvwSObaI74S9ml2cMwHZFgTRqj9Qv292WXGa+U9QyLPWGtyk5SaMGlp0jKCagra
	 hkZV+7E+wiRXzq7tkLi/Zz4MTA6TRamiUgFQPPLTOoDd1VA3PJB2NDgL2Vl/LU9TZai4t
	 v3uqygw/XnT2/6FuBuU9w0KYJBZP4gyBPBskPk8kLiyxZF05YOrGEZkoXE4fVqfScLAsl
	 z+hvbUC0xVZ4gbmBOyGUUnY7SrongXZm807M+reiEzEmY7wg3Yw3rY+PVhLIvm/te0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BsJ98FjO;
	arc=none smtp.remote-ip=74.125.227.198
Received: from mail-pi2-f6.google.com (mail-pi2-f6.google.com [74.125.227.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F405C606A322
	for <linux-hwmon@vger.kernel.org>; Sat,  5 Dec 2026 06:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F405C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BsJ98FjO
Received: by mail-pi2-f6.google.com with SMTP id 41be03b00d2f7-cded697ba4cso661305a12.1
        for <linux-hwmon@vger.kernel.org>; Fri, 04 Dec 2026 22:13:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796451196; x=1797055996; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OUnuCcTPhkdESXoNcd/o3zbnyVi5emaVZ9n7AMwL3sY=;
        b=BsJ98FjO2K86WHqal3dxMaeDXdpf4Dhv8nHCcPKfkFy2hOKrx+ujk+DT3EILywOw+Z
         mV5qng3bnTrUDc/9C1lkoV9FNT+yMmxSD59pB5M6oSRuvD8T5HAWmhVDhp2h9+f+lu48
         Ghb5WCu3O4IYtN7Do/ZdoPozW4RVcN5i86W1cRc11vTUHQ3mA6umPim+WS3JrsBjnBtl
         U5I2AFexAk52Yj0FYfR0e3n0QI7Wy9MjpB8aipTGAyFY9Fg7vHTHxI62Ilp76k69ODD7
         ZWgH9tYR6X+/EarDAclDpIs+ZWOnpQ4dqzaW6J9PK1ANJfCNct/A3c5GjX/7hH07Wtcx
         3DqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796451196; x=1797055996;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=OUnuCcTPhkdESXoNcd/o3zbnyVi5emaVZ9n7AMwL3sY=;
        b=ARqLDK3q236LDTETT0MK42mBsleq6zcza3iFIks9Aex/XIZdLhOXY0BaXjkYYJq/yl
         WPnYW2BJNnmJ/7gJJnKirpxOfY4dRW1MWFDw+nsjRJpLacg+SjmPpkbonPpQmAphYpz9
         U+DSLU3xroR9vQjnh4o4BAbPeIsxeP3QyttqE1UqM/OazN3nT6fI2Ciu4VU5Ixjos8Q7
         C6pSmQN9s26oMXhrwwhfK+tRgjeEM5MytjIdciLhuWqyi5YaNGPEbhp2sEc1CJ65WyiL
         OX1pTVOEJaMbmwBGj/jlPWhXq04qQPd8kqGH4vPNepsc5IurOVVMP/VI2S7oTnZahjhf
         Iq/g==
X-Forwarded-Encrypted: i=1; AL+hErHSAHGrb9sO/itIpJbsQBujmbjV9W+/lqyhwKyxFBw5a3ZqOCJDNwsMWqZVnUTD1wxBh0QVgyWEoG8OGw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/HgvhZvePztYSLhDzG+FQIbfNMsi9agaw4K1CS/XaatjpBezfE
	siOFuJvmXmfPDwzrm6gGCClM2oRjYhGT7nVkbWEBRPKi6bCrJTZyKeBu49oQZx78Hes=
X-Gm-Gg: AZFdTZebdXVIz6hhZ3qmBB86OfR/pzco+7AtTnL5Jrv900gCqsTLTdvPYzNbaK60ZdK
	vUWUw1L0RP4IDQ+WwUKlpw0KAXRWozKCBxmZhbtUM/fTirqHdO7Erv/hqwPMJQtG6mSyVwkeOIw
	TQZuh/JDB1+ZzcWCZmG/NMyFllTUWr0+6z/GqNsFrrNFZNTtEaVx83bQyy1kXJI0aks8tQjDJvg
	u45J0YozappBMmMWuQADecF72dYkX54KaYdXxvhJjBKrB/PkTS9syrgm6IjSY/ysHzJkjhP3q9o
	VbyXbNRubMyjt4bkdeDagN0jehbGkWHJnPxfGw2+OIYgoEBQBfD9jr8MrqIhWHNcNC+0oTUOps9
	HCd3cAkQaU6MnMw5mp+pYQs5T8g3TxqrLotYCV1P/bU/1Obd2VjTaKKn5zhWTNRCzHknIEEv1KS
	8dFgs43zOh6gzfUA5SxrvS3agZjhix91bojvY00cmZMDHM8OWY8uor6dAJxcU8UZD5rl2D3BR3E
	INT3B58hRbucjlATHGvkDFBUs8QTHim02as9Y4QsIPUDDahHISLUnlw4m2A6UTk0gyDs8IYRK/g
	Gxxbovdo4lYi1W1oRdzJ6oS88V+jqMrJLgTiCirol7BHCwaHY7BpehcJY0x2CGFtHDhE+1rsjEe
	xMsNyFtguJo4g7uQAFBc0ndABbQYk4GQWJ21LlCn6cNKsdkxdpzFnJo+fqIbT5S0=
X-Received: by 2002:a05:6a00:4086:b0:89e:3ccd:b3c7 with SMTP id d2e1a72fcca58-8de2d917f10mr3663874b3a.33.1796451196313;
        Fri, 04 Dec 2026 22:13:16 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1348d14bsm2789588b3a.45.2026.12.04.22.13.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:13:16 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Sat, 05 Dec 2026 17:12:43 +1100
Subject: [PATCH v2] hwmon: (coretemp) Fix missing sensors with uneven core
 counts
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261205-coretemp-core-limit-v2-1-e10810df5a3a@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQ6CMBBEf4Xs2cZSQBN/xXhoywprbEt2qzEh/
 Dst3uZNZt4KgkwocGtWYPySUIoFzKkBP9s4oaKxMBhtLq3Rg/KJMWNYjqDeFCirHnvdOT9eXTt
 AeS6MT/od1vvjz/JxL/S5qurCWUHl2EY/1yoxTRTPwUpGhm3bARx0Be+XAAAA
X-Change-ID: 20261205-coretemp-core-limit-4e403bcd7b15
To: linux@roeck-us.net
Cc: asafbertizlioglu@gmail.com, linux-hwmon@vger.kernel.org, 
 sashiko-bot@kernel.org, bakshansky.lists@gmail.com, 
 sashiko-reviews@lists.linux.dev
X-Mailer: b4 0.16.0

topology_num_cores_per_package() returns the core count of the package
with the lowest APIC ID. If another package has more cores, e.g. because
the BIOS disabled cores on only one CPU, the extra cores get no
temperature sensors and "Adding Core N failed" is logged.

Use num_possible_cpus() as the limit instead, and allocate the array
with kvzalloc_objs() so large systems don't need a high-order
allocation.

Fixes: b89e1255c92b ("hwmon: (coretemp) replace hardcoded core count with dynamic value")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/linux-hwmon/20260516121622.1E9DAC19425@smtp.kernel.org/
Tested-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
Reviewed-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
v2: Use kvzalloc_objs() as Guenter suggested, and state the exact
condition in the commit message. Kept Asaf's tags since the allocation
change is small.

Only tested in QEMU, with 2+4 cores.

v1: https://lore.kernel.org/r/20261205-coretemp-core-limit-v1-1-a7020e0e4208@gmail.com
---
 drivers/hwmon/coretemp.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/hwmon/coretemp.c b/drivers/hwmon/coretemp.c
index 96d57fe12de6..936c16310c10 100644
--- a/drivers/hwmon/coretemp.c
+++ b/drivers/hwmon/coretemp.c
@@ -491,9 +491,10 @@ init_temp_data(struct platform_data *pdata, unsigned int cpu, int pkg_flag)
 	struct temp_data *tdata;
 
 	if (!pdata->core_data) {
-		int nr_cores = topology_num_cores_per_package();
+		/* Packages can have different numbers of cores */
+		int nr_cores = num_possible_cpus();
 
-		pdata->core_data = kzalloc_objs(struct temp_data *, nr_cores);
+		pdata->core_data = kvzalloc_objs(struct temp_data *, nr_cores);
 		if (!pdata->core_data)
 			return NULL;
 		pdata->nr_cores = nr_cores;
@@ -531,7 +532,7 @@ static void destroy_temp_data(struct platform_data *pdata, struct temp_data *tda
 {
 	if (is_pkg_temp_data(tdata)) {
 		pdata->pkg_data = NULL;
-		kfree(pdata->core_data);
+		kvfree(pdata->core_data);
 		pdata->core_data = NULL;
 		pdata->nr_cores = 0;
 	} else {
@@ -659,7 +660,7 @@ static void coretemp_device_remove(int zoneid)
 	struct platform_data *pdata = platform_get_drvdata(pdev);
 
 	ida_destroy(&pdata->ida);
-	kfree(pdata->core_data);
+	kvfree(pdata->core_data);
 	kfree(pdata);
 	platform_device_unregister(pdev);
 }

---
base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
change-id: 20261205-coretemp-core-limit-4e403bcd7b15

