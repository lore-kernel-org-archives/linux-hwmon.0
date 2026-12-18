Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607774;
	b=Nmg/CldcQ9exiLWKO8Rz5wne9dSVw76iANVU5NTvd6t5oWHyVuC2LTP7rx/J1Uxbwtgy
	 6DGDry+MvKZShYK3IQDaHmPFFLYIk9utRocPq+a0TtM/nIi8Kcz4PRgL8obocRUz3J2fn
	 E5ipRStCyd0N8LaNXKSEhQ7of7457iMhuMvqPU8lk9WNMJbT4gYQTxB2NcdiXGLNPPej7
	 av0LJpmnaUEd2NqFTz0QBY8OTp5XpQkW812phmUCcBLyBObtiO3W9X23lzrv8tTTggk44
	 o1GetebKTdPEJmtRvL4d9jRGgimvrPnNu/LRdFbkrAuhcClnzK5Xzbv9G0UW9QOEB3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=enhrI1kjSc5TuI6hGmDbHFrqm9rKqcxsgAA8BuI8Qb0=;
	b=eVGbYfvkoBbOMqI+iuBQkdj7UhgVHMhNpd/P14DVLR4To4Bv0lswEY8z3mzhbKKBa0VQ
	 OceSEl1lv5pWCEXPRHNC2tHRL4VIr31jPU8wNNIKVnPZvDWHUNwQ9FeVSGSXvz3GrQ2kF
	 nVG/PpnZ0rgvK0WYG+fG2nKFlguCIwa0A7O5/98uTyuYhksXH9Bo5KB/48+IA3LESXu+5
	 ABOp1mjesMjDVB9/hHghdgoZKSWv5MoiJAUUnztBU4Gbvzh9OOdazHnLDTHMxB1HE+hMY
	 5fF4YlNSxuKSUeEZB1mfK90KwxnBoQuH2Ec0wfDFKkIBM5WiFXrUyCkrTjGUt00rRgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=h95May+5;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEFC5606A33C
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 15:29:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEFC5606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=h95May+5
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so20878785e9.3
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 07:29:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797607771; x=1798212571; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=enhrI1kjSc5TuI6hGmDbHFrqm9rKqcxsgAA8BuI8Qb0=;
        b=h95May+5oxrJzpVYg6urKKIoaL6y0ysua1Fi6Oxcw9fpDqSFMmP15PNj4hJ8abUxGk
         iUj0DKPUAYgU3I1lCJFRAMqFZp1W7LKWydnQss8c35Y6zt+7jZW0Eyu9rH54eOLCXYPm
         Rtld/fY4gLkMbnZdS8etCa2UEkQT2jngyI6C3964A2d+OSRsgKoVTJC5UtN/Sb1wgqz6
         GWKSBsy9Oi6qb5a2MZSDIPs5ep5d3A09ON/D9Pi8B5yEStMBhQfA4mbTYdXE6BDsJ6rZ
         za7Y71f5RnyNel4hYRjFupjW4HhmMgynSDZorxifw4Qx+yXHo7aEA+XWX9ddWe3Zxen+
         vV6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607771; x=1798212571;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=enhrI1kjSc5TuI6hGmDbHFrqm9rKqcxsgAA8BuI8Qb0=;
        b=jW9HS5hUjQ5Rr5SAPDKW/WnSqdjKZEvVNFh7QWTF7sUvoHKmCoF1NNVqgCAaB7El5+
         GCqupNk0Tfy5wt5tIBLj86NmFUL4VqUkicdVLR/Zchofe9vmlLPdlezYH64E3xTtavZ3
         HnlOH4heXYwTGVbgpLWiAXoeL1V0HJhNWnTyQIDl5AS3O58KTOISZVoxovDPJHkLH2hJ
         wnBkBuOFa55uk1ARH3kg6u+s1WrnBFSXdaDS8Rhz+YgxWm75GM9OUaYo2XyWHF7Mkuw3
         8wH+BpIm5CARipVODj7BnlVAQ7eabVvNbsk7l3trncFogv1oZtqxyf7CxYLXQe74rtPL
         IZ1A==
X-Gm-Message-State: AB4q+uEEKy2R8jpudODCbYAZPD9pmfOvWqtAFFTpVlX8VJbO4waRxcvL
	j9WybfavUulBzQHbyOUEtPn1eByk+zSDxBO3LyMSXoRKQRaU90ypOFmMCv4cVCu86NE=
X-Gm-Gg: AZFdTZdzRw3UpPkKyIHjSvod1rt1NPVL1o3yExCTzMpyxbDb2YpqjZaZGXnMmpR74fU
	60yZMaDgbzl+TgZEe0cfG08eo7Ha6susXag+Z0+TzgyPL/PH86W8vjSZ9oQV0CRwb5bX1FNfb5P
	iwrmZcN0yDkDTZDi6Yiu8WxRH0vHd9P7PsXPrNyQAPEVrHwSe4Y8tZkVJu+U0Kg6z5gCBgvP1x3
	PdthyfD0A5Bv/QTvCwxnu1pzd0ipJnRaISKR4QuC8pdrNKW1M9aGdP8Sr+te3i7jXMLSpO5P+Uc
	XjyYhqjnGK5b4a57A/gteVDvplm75uzY/FVRFP+760lXPwWWwaG8kjvBad7IHqBwGwoKGhZv+u1
	ftUdLTHcReNTy9zBiMINuqZQ9K8Z+dmNZTo7pIalc5dx0iXZ0qsI8LvtWne3nrmV9HF/5GSH9wc
	hDZBYaoGANWxEHr7lvHgF/PSIwCSjtCZ0xMr9T/HTF6b6iI3177Hma53pAFUt686mBwSlNnFP4k
	VocKzNbYfAA5/WrZgDHsoR3LjA/ro4KSYjBLPWQNEniZAfuZFYLONBvO3TbyQ5qxu5srMgjBDqF
	798PCZpo7ZDxnPPNUe3T9JCM2geKoxbIrkK9WXut1sWVNpBUkC9eqNXdYfke2bCnYTm3ZK64okY
	01G9BIapHxAs4uheYqaE/rMrOIoa5J3nxK2svQA==
X-Received: by 2002:a05:600c:6216:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bd9e0ceafbmr99604765e9.26.1797607771179;
        Fri, 18 Dec 2026 07:29:31 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm2001665e9.15.2026.12.18.07.29.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:29:30 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org
Subject: [PATCH 10/20] hwmon: (adt7310) Drop unused assignment of spi_device_id driver data
Date: Fri, 18 Dec 2026 16:28:06 +0100
Message-ID:  <2f3ddb11e29724a1467adf5b27fb855eba8b484c.1797606280.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
References: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=862; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=HdsI+ZhjcSIRkyEQSQuqFHFriOEpaZQpySePANEosGs=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrJVEhGL0wI1ntY06uLAJtOctX+bQtVfiXDzSg7 OkNfdj5A5uJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayVRIQAKCRCPgPtYfRL+ TsvlB/9rT719L3H08EI5dhE2Shr5Sk7U472LXklNOYBI+oJlHBBRuZPm8jWeBmCmYYZua/J/WGW C9LP4dn1k1oXpV7WCszuZJBs+QQycS6zA1rF14v4t/wb/t9U/pb5GyjQ1Gkk3F/6zd8yTotZGJ+ EPxBNwxgx3Nrzru5mNdSY6GZI4qB+P97Uffvz+GdOjdoK8Ao8C+GsM1Gqy+vubST7tbelJ6st8x fPi1RquW7K6s1hndcFkS3cUC3ACGM+dgcDBhjbjgPMzOEO9Oy5JMSkr7LNFImmgOCm8n8DLoH1A ABtyDqQZaUpY04KliZ6U/T726zePErscKNQThsDiRdwxKaU6
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

The driver explicitly sets the .driver_data member of struct
spi_device_id to zero without relying on that value. Drop this unused
assignment.

While touching this array, assign the remaining struct member using a
designated initializer.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/hwmon/adt7310.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/adt7310.c b/drivers/hwmon/adt7310.c
index 6a834a37bc65..cdcbe935d606 100644
--- a/drivers/hwmon/adt7310.c
+++ b/drivers/hwmon/adt7310.c
@@ -143,8 +143,8 @@ static int adt7310_spi_probe(struct spi_device *spi)
 }
 
 static const struct spi_device_id adt7310_id[] = {
-	{ "adt7310", 0 },
-	{ "adt7320", 0 },
+	{ .name = "adt7310" },
+	{ .name = "adt7320" },
 	{}
 };
 MODULE_DEVICE_TABLE(spi, adt7310_id);
-- 
2.53.0

