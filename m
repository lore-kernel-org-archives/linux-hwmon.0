Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607772;
	b=rzk8qFddO6mqKKQ0WwiTb9vYmQgIUjTyWTeMO/Rd/IveDZlNO/M4z59UjaBoHu8uyY9q
	 6/EobU6NLtt37Agx8RbtNDpE9IeDkobByhuJC0d7rgwoG0yqq4OFb/yv7blf22z42PZrb
	 bnBhNH3M4h/bIwhWGK3t1vHYg2BUGHcKiItqfSMbq2VrjzfLBy1ruM8vluOqjh4yGcFMS
	 3N4q5lBYGAxmOlik6rRYYkX9ZtV1cR4eEDPHJrirZLfLrh3ULdjprzrhn84/4WInEQL+P
	 N5EalVC5K87mcLKCE9c8GRR4T1PlONTWmRZD5+eiF5H1T/46Z5JG7KmqeXWNr4uNYuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=IcQSuxzaO9LGekHzJ72o/FE/K6yeU5PXSWA1dGclWBQ=;
	b=cUCKwRr2XOnei3uIAox6XhgOLVtRxHBODe9aK9TyiYu5rRTqHMLQShfzpe1m/7QAAsw2
	 6jGgH5DePNuIb8T1t5fwBy954iW+sZ5ScTezTnaYkNLabO6Lxaa1t/L4b3o+4S0tRsvud
	 aftTxgjyRhIL4ynsucyPobSroBd2SrR4Rby5KZwz7c16XsLSTL+o34lSIsGuCBWBwd+/p
	 29m54/c5oGQ7pAmtICbMVYf0+LNBdlWXDsAQ2DqvHNEXmK9J4/9NIj8qbYrxIPyOY5Pie
	 rc0FeJPRsM7T0ftUk1+j56cnSzDM5h0glnmT0BsbNdXRVUtd0QRAHg1r/wn9LTrof9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fyNHCes5;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08490606A686
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 15:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08490606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fyNHCes5
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so6648255e9.0
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 07:29:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797607767; x=1798212567; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IcQSuxzaO9LGekHzJ72o/FE/K6yeU5PXSWA1dGclWBQ=;
        b=fyNHCes5aXsxrJ5ilJRtYTUvCMfAqLeDYd6Rp5zb+yHjN3qqkxfvD3dfa15RZf2zSQ
         TCQd3qVyaydxX2eu2sQtn5y+AFL7OP11NMHMgQ8xm3xrX+Vsra6OH8j5vxWbMqINmHgo
         w/YI0QbypmtjSuweoDRtA1b4rDKgi1hixaLJpS6dQurngd9nFTh3mVyo43DTno49lhUl
         N+D6hntXvWDaNdzEJo+NZMrYJUCXnp0ynsqYXAkk9P21KGjP2Jm+ZeSQEoJETG6jIUwA
         teDLGlfaD1uo2L8inBIlCWctqx8aM63JVEwXGtDny39A3o2gnfFvG1dZwr4BoOfjKwvv
         k9OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607767; x=1798212567;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IcQSuxzaO9LGekHzJ72o/FE/K6yeU5PXSWA1dGclWBQ=;
        b=zj6tlXdYGl/RcYy723YmBF3K80BvA1viGgk/Jv94+LN/9nt46ZW7+chBr11jaIsUni
         WaFEsaFF8n4lXgSj2aOgzlddyab3KAyKqTZ1MdkL/wAurszJfZ1XxUFy+EtHo+A8RFyo
         gdSXgpNsHIM5cHGh1cQHx0liCjLHs9Vi9dfAuR8Y+FEWCiYN8VtITcrMvd1NWmEUqxLp
         2Fe/ZcYxAhsb+h/6+9ofb8YVe7vupllOzIjKkDjFyi4bbHAh3cQ7RCOiFPQzCtvuvxv5
         OrIgo6EeOMY/jCHBDaDJYyvPWH1Mc4XT0AEKguf5pi8K8A703BdpFq0aNjZqzQgKbdZ9
         M+zQ==
X-Forwarded-Encrypted: i=1; AL+hErHgMntMaqEOtvhPanaklteRiaEU4Lq1BMtnINzLB3fMmBqaSUxjX2wOkl0D+AWEdGLaNDcv0b5wSa240w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEUba+tGj0od6Ia93CtSVHtL3QcHrmNr1R/G2BLgwn0mw+SS7cj
	bmIu8+E40RapESm02q4AZxfoZI9u6OdEzCpGWhIGaY/A/uHEZ626r9HJ5n/p3gWKoGGV6IwKhhw
	hQXt3B7Q=
X-Gm-Gg: AZFdTZfsYTX/CKPW7VHc7fyDiJy+JlxxC2TFVGb6uF9OCOcmcnuCHNtcxbagONR8wm7
	0pDx77tSePi4mg/z5iSSZYcbuvW6WeQILjDMZaKJnt0/sk08+Qb3HHyCU3wyte2WpsorLKA8BrJ
	PsrJijYQK9xSBkXmVfE7pkG9qMshjr7RC4HcqpnvnCEYxLSdv7fkJlzyY2Su1mHZoTUQLfih2HO
	9wxPIAdy+7k1YC+1q+dqcCsf/+7m2hhMvzrZm1t2L1KrA5wApe05aepwCxzFZhkk5vodtupGSYq
	XZRd7JfXHb4myaFI/f54UV2Ppn09TKeFndnvBd1Il0NuYVGFegjKhOd7Ix3jV/DjPXN0PzjFWUN
	ICwt0ZCSFcwhOk3IPalEnwbTNI8dV22s7dDCmyzfD4iP0MaBPqvojhNVIJ/xYqFIUjhNtR/OaTt
	csVRCV86zr7aSL6t3E5bhDrmo4kmrlDBKeHLjmbOMwUcMJCAwSe/lVlpwTR1nz56VcWZIZqJURk
	TkTLXebyxggsr80vC6xBV+GiOxWKcX5WMQ2zEYfJKamHvsRH8Nngv9KOVxmcFVEqn5s9mKDzMES
	0q+wxHvu81g1grFL9+g0mJyRZbQjwuto3zSwwvJ2lMgLqrfBqiNWP9UYBCMp3gCDZXZkWViO0vm
	5xjhyusDokHi9uG2EPZQ+mAQ7M9uJjp0iBBzE8w==
X-Received: by 2002:a05:600c:45c3:b0:4bd:87f3:b2c9 with SMTP id 5b1f17b1804b1-4bdaddcd681mr5820305e9.3.1797607767415;
        Fri, 18 Dec 2026 07:29:27 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf5d87csm3173215e9.0.2026.12.18.07.29.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:29:27 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Yuxi Wang <Yuxi.Wang@monolithicpower.com>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH 08/20] hwmon: (pmbus/mp5926) Drop unused assignment of i2c_device_id driver data
Date: Fri, 18 Dec 2026 16:28:04 +0100
Message-ID:  <16e6f9cc7967ad419cf6c45e0d3afcf31f95d9a5.1797606280.git.u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=756; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=usoQeo47FsWwlQqKUcld9CUS5oI8QZlG2NUlQrFsulQ=; b=owEBbAGT/pANAwAKAY+A+1h9Ev5OAcsmYgBrJVEbnRzupgz5NQeqnd6xT+ij6JADytjlE5kJ6 zAYtwCz8QCJATIEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayVRGwAKCRCPgPtYfRL+ TvJ2B/j1cMEJ2KEjH/Fhr+6NR3Rvo8/irxXtH8mQu83Y4Tb4vwpyvu6Ms73RIrEkox5l2iWynaz iwy2ByVJwRRem5+j6aduFfl/0aSNKQDjoPf4D6wJ89WOB74CSQwnRykQgC//i1FrMptM0ErSh/P fXTqLjYKplh8xzeju8WJHQSsr+nyC2kexa/JWLMhJvOEZLYxSzC0QACTY/pc47FaoCaoog+Y88S gj2aW73asDmwftoH81aUQtMbN48X7DqiyN2YECgAt9Q21vAh8Gg/hUeytqL+e/LD1TVv0w6qYWU SSzt6BQ8YmACF1TmIOyaks11F7Cf49MTpGJrTBxxhQ5e8M0=
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

The driver explicitly sets the .driver_data member of struct
i2c_device_id to zero without relying on that value. Drop this unused
assignment.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/hwmon/pmbus/mp5926.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hwmon/pmbus/mp5926.c b/drivers/hwmon/pmbus/mp5926.c
index 6b5e2135896d..f984cf3f8691 100644
--- a/drivers/hwmon/pmbus/mp5926.c
+++ b/drivers/hwmon/pmbus/mp5926.c
@@ -156,7 +156,7 @@ static int mp5926_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id mp5926_id[] = {
-	{ .name = "mp5926", .driver_data = 0 },
+	{ .name = "mp5926" },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, mp5926_id);
-- 
2.53.0

