Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607762;
	b=fibyywdiJkOX7aMoKYeQWpB2NHGEgYGWEVERj/V2GADq20NWKUWgWRKltXPXJHzSirCd
	 BiAS88lt6P8I5q6T9Hy/ekAJMH9SBe+a8ZNEdCiaaoGw/WixjrPEtSOmmxWKmjUCgVzwJ
	 rYdrE49A22c8Nzy8J1IMfu+BP262BWvMhIZxaBulrk+Q096/edY/jNpaxr+233twfPBvm
	 pxCYCNvzrBG60MVPMjiw6DNk1ESMAXx/I0loFT2BNdLQ4FdQ4Mydme1+uiCS3Ra3CYSJD
	 6mJAHy2VZDy3Mlx0AjKAz8hWGOJ8M7nzc6z8NwhcXPWSsDgXUm5lHcff0z0nZIbz9XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=BlYVhONY6tVdohwjgP5U8saALs4AiCQRZNM918bgZaw=;
	b=2uXszmR8AfBxZJzEDUoA9t7tUa+YS4lR/Eam6IG9wlVS963F/kFppRf+XEuwrpRaRumU
	 CwkPGokBAobGyzPevlhS0FxETLiqeUTheBGrsoxt9z7iP5GqU/z70qRjLhGWpEzOR2d7e
	 ck1QH2rWHUGAgrAKyEsCHiAsaNncMH/SBTzHx5YOS43AvCv37oiFjoSJN2nq4ISkR7TVI
	 wAFNH1Z3NBRZYmEmKhPboVxsOp+Bb93ofyFFoO5PsXnU0Tz4CmJJgr79lN8chXuCOMaCV
	 PY6o2PVLlOTYHXfLREBkfXDyR+Oc3h0CpksKfB9xzlrD/0CC0bra+vAvM6UotaEz2lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AyUQkpSm;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE48606A338
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 15:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFE48606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AyUQkpSm
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso17883345e9.0
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 07:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797607758; x=1798212558; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BlYVhONY6tVdohwjgP5U8saALs4AiCQRZNM918bgZaw=;
        b=AyUQkpSmFQg3CKNkWa01BcS58di7jWuUCosf/x+OHpBBz79LiSb895IeFoZTfgKfxz
         DhG76hO85OyZNsxHYwkTsN7rqCHEaqNDy4/8mA0PNPe026wlOFsIQtHvozt9UATS54UR
         psHdWDZlZJ0lDAosTiBmjzMvnvN7l9zqWh5hmeJAd/Dp/P1SS3S0T1JByjhoGW5JLmHF
         IsbeqQQCfFz+A2CojDs9CzZKemqo9QkpmY+IHQN57PIKOZwOkKsCjbDs/if3PAzInabU
         Hzl8iEgdWpnByShS4KRJviYFsu6T2kyqHTlE6vfGG2CqzlpAsN4keob4llhy4YK0EVuc
         zOPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607758; x=1798212558;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BlYVhONY6tVdohwjgP5U8saALs4AiCQRZNM918bgZaw=;
        b=24VZcSYSHCeuRGZJ6aj9RBU/e4sj9Uph8vxrSY8iVmbO9xtdbb2fMBsLzaIMGP4FFQ
         sBjP0l92LXRxEqF3JpzTKGcjVfVVw7TXmuJPbbLn7/jBUkjCiwMDrQqHcflXexPM+oTe
         xF8P3BQLVBbE8TLxcP+8BeBEIkHECjtk0f7jJfBdhF/iqN8TOqu0yueMeVyXTt7cTg9Z
         8TJyr7ksZxPAA1wkvtgfy3EY/32hYKWCO8wjICMJamcz6p5ZDUNOhI7Vi0/aIhRNfu8e
         BnH9VMdiyy83z9mWECqXwYS/0qBDR/X0tg+Iz/fW6mvdsaQveEWrZ3U7yw/9TXIn+frf
         4ZpA==
X-Forwarded-Encrypted: i=1; AL+hErH4BaDGcBWiZYN30+a7VAgGrK6LlHyHVCNJr55zJwNxiW+sq/cyYMjcuf9HlrR5dZ1E+sjOD2Hpc6fpTw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEp77i7ZZCSSseRAtQVYNxPjJMdoJ7zYo+5qwPuZWKZUtLXvdyS
	onHziiAZiD3rXiSAX+Ga9fke4drnZ2wxcMoDZfNPb8OOBxbTLIgboZNFuwzdw+eDDj4=
X-Gm-Gg: AZFdTZdbqW/3i8CfyCSWgRP082ARY/+Mx4/vYW92CkyMAVg2I5sJW8mXqUfAj+Dvtk9
	64fRLk76KNT1KgKhrrHfWBG+IMGl4nibwLG/jwRGvr1n2omspHCp9rgLodekg1ms20I4Lh89CtD
	2EV3Xlu/YN+v5lby2nBimBmMv0RzsyGUzQS2xIMY9J/IKKL87NOiLugndjOf7M52y02H5vJ7MkJ
	qtCwPOo7h712R/pe75dh4Rl392zTXhNRjUKAeZvYFUnSaIPUui0GwK0U2dBChga2v3ehgJYYIZH
	Obl9WudIUHt2QjQZ77H4ubykfCl39Vg2gNGCJtINnos2Cbtk8EhMVDcI/li8pboeqd9qkrJ3Vpz
	TNNcMLucTnblzpwJaowFHjxrOSixBjm0xu8j4ku9JkSQkA5TfsA4Pb/V+Sz+0cljddaPq0+O9Zv
	IrYQjbf60koEsmKlH9hOLVgNLO8Ux3TPMbuvP5gFH2PVcwM9cNIMa2oMU5Qh8YGRYAgJzuCqmXf
	YBM42ndXWktkrDNtadop/lKq/sWMDQ2xrrY9IMUfmunLt/zC0mfJKhjT6HtGHdtP/1O3TVnGe8M
	/l5EzAX22B90X/aMr8EO5UpI7mCUAFKe6yQppJ28SVgczsvRq9WtBXgIry8hqVJinlrz81A/5tn
	v3qWuoOlAVj+b0V/dYK0TSqvI4ZQI2yHhVyAjiA==
X-Received: by 2002:a05:600c:a086:b0:4bd:a6ff:a2c8 with SMTP id 5b1f17b1804b1-4bda6ffa53amr42025655e9.7.1797607758386;
        Fri, 18 Dec 2026 07:29:18 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm19577907f8f.43.2026.12.18.07.29.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:29:18 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Debjit Ghosh <debjit.ghosh@hpe.com>,
	Georgi Vlaev <gvlaev@juniper.net>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH 03/20] hwmon: (pmbus/max20751) Unconditionally reference of_device_id array
Date: Fri, 18 Dec 2026 16:27:59 +0100
Message-ID:  <2ae9f7d56c598661367e9af104704591ce0d6c75.1797606280.git.u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1087; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=oCBAsHZEpgs0D5UDlnrr6RuqOl2Fic0bHx266R7CbD8=; b=owEBbAGT/pANAwAKAY+A+1h9Ev5OAcsmYgBrJVEHxqkFID9XdIvB7h+wlwFMTfcAmqRSbL7nh RNOFHdfrbWJATIEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayVRBwAKCRCPgPtYfRL+ TjpJB/dHzqdjcRb1fl0NkQ4aIylcY0toTe2elY1H7xhiH8qFsUL5RwACl/NRns+Ux+eJWd5cbLj 29aKWVkFIO1ijWKEBrmpXGuIUoFgxYQBnTydEchbrUaIOSfmT5Y8H+sj0RbjJ62C/DAyf0Es+qg DefRk05zkoJBD35nhPzFCDhnSqH3U6EKkHmEArx7rV/bX6QMDa3icv1t2Vb2blj+piEvKfP19vM GQcFhvsbc3yY+USPx/MRAmW1VQi2DKbIfR9EfCpgZfkYJQibsilB0hEwtWRRmQOUDjunDK8rJ0A MVy6leh6b9OOYLzzsdrhuWsB2fHCA1jkY6Hd2GCT0p/6/s0=
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Commit bbb8f767c345 ("hwmon: (max20751): Add OF device ID table") added
an of_device_id table that exists unconditionally and only used it in
the driver struct if CONFIG_OF is enabled. Given that the array is
available always there is no overhead in using it always and it might
even help in some situations as ACPI can make use of the of table, too.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/hwmon/pmbus/max20751.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/hwmon/pmbus/max20751.c b/drivers/hwmon/pmbus/max20751.c
index 58785c858cc7..71a1f7894cb1 100644
--- a/drivers/hwmon/pmbus/max20751.c
+++ b/drivers/hwmon/pmbus/max20751.c
@@ -68,9 +68,9 @@ MODULE_DEVICE_TABLE(of, max20751_of_match);
 
 static struct i2c_driver max20751_driver = {
 	.driver = {
-		   .name = "max20751",
-		   .of_match_table = of_match_ptr(max20751_of_match),
-		   },
+		.name = "max20751",
+		.of_match_table = max20751_of_match,
+	},
 	.probe = max20751_probe,
 	.id_table = max20751_id,
 };
-- 
2.53.0

