Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607778;
	b=cksM/1v7+v9udsvI/Vuv1SrDzZitsAObwJirdeEVIF51mfouPoFvvr6TgzinKwseXkZG
	 x5yIO7BMBYCl582LvSN56/fx2RAi5ypNQUCCmj/BOPk/H9P3Q/dNrARldqmqgHI0ugJHh
	 KHCVuWk0Y79gcdWHInBHWnqI9H7afBTUSdzVOIIuQyP2DN9pzbB65+nvQota7k30rl+cQ
	 IxQJuAEdaqo76dAB9CHHdrByWQbh1CXXqPvMJdON6xhaXT+Q0075K+R7QxEYXBgA4ItiU
	 b24jbzMaUjKMYohp6pqHg1HxQsObLbZaqhzCx12G5lFKoE/30HCrqQ/tF7rn8ADCcjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=6Vmy2AUjdx+BF086fZm+ZcnOaS/4Ha6J8n+41NXwut4=;
	b=zN+xYFUxeht9HHYP57fiHM7pLGg2dEM6jBYtfJyFXNvR/jFcSiVg26ukPCSZX1eih6Uj
	 5vL6aa/9JCbxPxWGYHCGl+N6uzRMxeLvWDzXzaamOCV7dL9mDxn7oyZWzKS3bYMI1kCsJ
	 1qz0na4c88pAQ5Fmepf5E1HZ0MX7vzc2JHP8/pnnzemsLFgxqg9AziG5LO6YOypqzhEZ7
	 2haTP9HXtDRGSD1zTxek1yJpcSpaRKAX5ccSqd9UHDgrFnWvc2pKMfMjXX7SwQfoDucoE
	 YeoBeNkySAB98hXUPC171R6RvAgNPQrzxYPbzPII+KlK8PvLz3AdisJ0CDsFffGLpAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="EZbm2J/9";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 844F8606A684
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 15:29:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 844F8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EZbm2J/9
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso15861275e9.1
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 07:29:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797607775; x=1798212575; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6Vmy2AUjdx+BF086fZm+ZcnOaS/4Ha6J8n+41NXwut4=;
        b=EZbm2J/9dmvEGFtAp5oBB5fY0WD1E+EtzPn8yX+FYI3wFySg/8i0TEX+bOCQQ7B1qm
         IgxMw+33abrjpgL5Uh0UC0/EcFdTXPlBQaJKNy1kf9RpPmUqnPjiN1ynh//OmsuxYLX2
         1m9b1VZ9i+xtRhBhH8VybZS2aVgH+3QRgrR7kpWMnZQOoXUnK6xcWU920zLyUECBWnWw
         zGVNOs3QCV6Cbe1K7VQPFli6B7kctYrSIQGHzWgM3gBzCKDrA096K8zek6dpqHtIJY4+
         r6Nj73zlRzy8r/APXpMti9WOMCMap7XcfyJtEHRw7j4rguNPwdE2TDKERl31GhbhUsxu
         vcGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607775; x=1798212575;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6Vmy2AUjdx+BF086fZm+ZcnOaS/4Ha6J8n+41NXwut4=;
        b=fU6Ajh31P899i2NBchvLzRuLGg//QpHgoSLv1rPHgTTSK9vtDJUcfU0M4X462dQEIb
         WYoIYkms8Sn6hEJ1AmihgxNr/qxTI5KRU8YXvqN8Ba1NGDiQ2DaZG5cQ/vGbJlX92s5Y
         QhHvOaystJy4dh+L+UQvjfZkupr9s/RngLXKQ621NAaowhxbJVOAs7UC7jozU7WMToWh
         UBUerZYej4lzmlAGkkiIsago4vuJNzLWvJJb7o/rxJV3RT1TFIrueYRtMXQhfs8BxQwK
         NbTL34foB8UlqcrAl4SWj7V9p2gVuR9Uj/JUTsi9RrqulFj9n24OKaQjR6SnL+jRNdet
         kU+g==
X-Gm-Message-State: AB4q+uEzJMUWb4lukNybBHQSuvTVjASO6SBM1zNvlcNLrIvSzOpInnXa
	TFCR9hJS7bFb4sgIblFaFuq/fXxdELSB2o/5iK3+61hGqD4IAWcPKXlnf4qDzU2n4TpXDug5LO3
	jn1QkDeI=
X-Gm-Gg: AZFdTZeyiEhFo+gf3ScHjEfVHi/2lTqpYRjgPnUTYqVzLi0dSFHwEkmWG3SoBx8XQ40
	K5U+gkF2kdUA9g7GsGEjMmbv0lnkt1OG4vtS0ANON77dVUybNjw3SOOfLbIUrhLZFNdNh1G6zPs
	nh/A1WjlkEaroIwC8VRD9DWg8Q6z2ItPcbhr3Ubuj9P0WfQXHfjm8SH2/WTK6S/5HwmlvEEey1/
	FPE24GIzNQH/TJCYRIxK+aI0st3g5bzD/0ekmXJ4i6bZ2gajwaUXjr9k+3mYc7QMvw+uV0lwXZB
	Hny51NNIiyYk3hKFQ0sbfpIDrOsIe5NY2yTHDZN84FJpYEljY+dKR85uCqqwjHrDlWo7VgO1H8G
	AwK4E4c5vkFpvo4rQK/PlijlflVc8/sOlsa4apWG9s2aq+Px1WahoY2fNUPYdXYYS9NL5+Xxv7W
	XOxqoqGMGFbsnbbcce+aheMG57RWKU4QMSFGs7lb0E17n5bkNK751WgelSFf57u6Mru4mR/nDod
	uXKkMz6mCQcqkofH9/xgKc4T8LaaYUkNEQ96Jrz1ayXcBVyN39z0cH+0GzXmENlP/8u7T4lvipM
	M5pp+bR8R9WgxZa5xcrWUpV8pcrxAv8VF+93n9gKs5UdAXeMLYPNHbQfca72QT/gqxhmxD122Kr
	hppq0J1h4QY9jt9yVLa3NPErgqHDSdXUd3bGiOQ==
X-Received: by 2002:a05:600d:1b:b0:4bd:ae52:3308 with SMTP id 5b1f17b1804b1-4bdaeb07a81mr113795e9.20.1797607774864;
        Fri, 18 Dec 2026 07:29:34 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2cc7bdsm3028295e9.14.2026.12.18.07.29.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:29:34 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org
Subject: [PATCH 12/20] hwmon: (max31722) Drop unused assignment of spi_device_id driver data
Date: Fri, 18 Dec 2026 16:28:08 +0100
Message-ID:  <c52a450742243dfca0049d9e4e35e3e9af3d099a.1797606280.git.u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=966; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=Yaua3fI+YndTsnkY5ae0+lZxGMM2DEazGZG865Z/ZD8=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrJVEnrWDBHjwQWOqo3Vbu93IrsCa5Q/lhXvSCg F5CMTPDgZ+JATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayVRJwAKCRCPgPtYfRL+ Tgw6B/4jBtzHNXhJnqFW8M+RuWuADTK4xt2WoxT6VxWBSurcCaoP8rMvsqoIegV8puv8HhR7BZm 08csYFrtauwZW7K3ooNJchh4FjKPPYd3n8ds9WRvAtfHpcKAp/3WESlt1KTwTpuqsK5j9MFQMUt cs94W/EQ8Mb2127CN3TKuOydaYlcgIrTriR/A07Ckp40cl5Oyv8Ul8LyLxLl2hbsVJ2Vl8gcwlx PqIEVgOLpzm1JZMTqkDty+gH+Y7U9N2sLmCwJHkoH9vRtXD2+EGjc7DCIlDwLosTBqq3bYSxBje xNGKutEdwoWLs0DnPwjM00RbFMWwDKSm3VoYnm6Fbwo45sme
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

The driver explicitly sets the .driver_data member of struct
spi_device_id to zero without relying on that value. Drop this unused
assignment.

While touching this array, assign the remaining struct member using a
designated initializer.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/hwmon/max31722.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/hwmon/max31722.c b/drivers/hwmon/max31722.c
index f360148cc412..011385b999c5 100644
--- a/drivers/hwmon/max31722.c
+++ b/drivers/hwmon/max31722.c
@@ -133,9 +133,9 @@ static int max31722_resume(struct device *dev)
 static DEFINE_SIMPLE_DEV_PM_OPS(max31722_pm_ops, max31722_suspend, max31722_resume);
 
 static const struct spi_device_id max31722_spi_id[] = {
-	{"max31722", 0},
-	{"max31723", 0},
-	{}
+	{ .name = "max31722" },
+	{ .name = "max31723" },
+	{ }
 };
 MODULE_DEVICE_TABLE(spi, max31722_spi_id);
 
-- 
2.53.0

