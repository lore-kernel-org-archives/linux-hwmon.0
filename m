Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607787;
	b=s/MUL2naMGWWD26z9R6YxCGNCOsjBz0/xqCRDhwHq1AMSuNKEFHN3iL8IAN5Cu1RBkj8
	 rINW4gQWC8MXz16cWIR2fydokkcVvL/ath03iIiFv50u7NzvCO+0+Gv8VnoRSQzpvh3T+
	 hg9/cjsbnpO2cCbg9swpLbsmZMtlg8x1LEZH0DX15f246PtSEm6Wnm36zPQlstaOdmvLJ
	 vS9uaNwVOd2N57k4GjaEwBhTjUiEky752wR8Y/lzE7e6EhlyoKXhA2IcLvQn3WXhq/uQQ
	 KXL8R4cjPs05IXz+V7weqtVmUaRt/226y6eBY9Ptw06CU01shHTP9fvNvXwjp6338Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=qIyVW4diuLKF7Ky/CDg1uZggjJy0XEfg6jbXg7hGj0s=;
	b=Ce+cJiYIaX/1bPp7da8rKTKzIfXwSHLKGGI6UwMboHYo7RObmownbGPgkI/jdyTOw61F
	 Z9fwnNQKSShp0LZgu2TNewT6k8pG9LOeCjNAhKhStEHCKINMp4+UoSf/OlWp2qhTbJAMw
	 D07zr6VtCdan/1sZ39no1Qf86ECx94z1hPaCu843ZPX8lhac0NukNVykmDyR6soutiCIV
	 fO7GZyjllqBU1kIu5Dz4WHOAGfri0+dtEJLAX7BNc4Hw96Tr1CUXsw8XVdMM9swRrahDp
	 fSiTIiJXk415ufYwhcKujmbus5jvu4CknkLBfg6mv/lo6MbpRqFdjeXF+yuP3auxCkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aWGOIt6O;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A78606A684
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 15:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1A78606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aWGOIt6O
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so16653915e9.0
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 07:29:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797607782; x=1798212582; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qIyVW4diuLKF7Ky/CDg1uZggjJy0XEfg6jbXg7hGj0s=;
        b=aWGOIt6OYn5AhdSoNoKLoqtRGh4Hnzp/B8U45pYUFm7K3cw0S/6ivuvk9duwGvjnuU
         AwhcSMcN4Rc0KCg9tjOA11NC2oxJg2WVTxcE0hwp1O6kJwtqLMLJlmOn4OyDTiu3O/Pl
         DcjJ+1M4menjYRDlQaiJR6qCQ24cp8tfAZs/pAfoQGq5505FuauqkCw9uAIHgojXBDPG
         Sjc9gwwNdsv1imlWExXEQ0EFkr0a3Qx2FvMChUH8YTYQ5c4zDMH2Rx1PHYVZDRDOfvUA
         cIjDmphNVYbZ50Qpp/SO+KGSDqzBmAWTTlz/v9byySa4MsiP+Di/IdGZVNi6TY3RzUva
         00XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607782; x=1798212582;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qIyVW4diuLKF7Ky/CDg1uZggjJy0XEfg6jbXg7hGj0s=;
        b=LCWc9gmt74Z274bXP2/1G77AfXgQyGO1YIWDLxpmc7asrOAubtZPhw0WxJb7y3zEMB
         qj5JIia/ecC9tO+nlt/zravhyWH8qWnirMeyIgc7/1TSsEa8sFV8FU6bWWPr3vkqKLEj
         A5+Rz8aHw9sO2WmkptKIZvlZmVcwJS61p3hon1ZQZ4GWOT2OJUDc4R7CrGvAwveto0hE
         GTdnqyUGc3oS0v3pHpJvp3r+4E0NSMH0PbvuejQutKXWvC85d4oTzhk6nLUu7CrqNpeY
         QvpP9R1Hm1ypZygKVBUCp0e4ruv0nuVW0Yfuu6NPFE1CoPTvzSbquPx+kogOmCBLPUh0
         50uQ==
X-Forwarded-Encrypted: i=1; AL+hErGi0RMO/esafwi/W5wbcPHke32iVYeuIu8YIBhQ18P6hfEpTG+i9MJuhxXRlGMN9VvoFY6DyYO30KzZEw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHjXB8+t6k28rM6g+JuU0UbP8HlZdXi/OnXGQfn2+Xt/aF4VcCq
	C2Y/Q5mxtz91dUx9wiMyJyyQnlKofKCrTG/neJDw+Tcri/110uP9g1CPjlJ9L/aIvRvrsFTpQLo
	P/jhs694=
X-Gm-Gg: AZFdTZeh6XAP279/r9DI+3/pu1MTlVUigRRfF0bO7jtRW35O+DlNLmcrZ5M4eay+EOO
	c5DN5Th0dyXW7nnyPdN+b1FM3d/DQ2hRQ+aYi3QMf+WklBSq4JsGuBvj5BeLGnXLxaAy6jxkrFT
	rsGJ0sSc/keJJ5ZNOM2NIQZsD7s3/u3M30uTo3Fl+KeNH3NkxH7e/Nyv0n8GgdswCNr8qQuauC7
	GSDeJAW4PQx4bxIU5/UrT8km/p97esDxhJR07fStGb3MaO4Fws7R0iUbPCEpk/ggN3AaPPrYN+w
	yV4q4FP9Z3mSp81Zoyemn74KtNfxsfPeYEPRc6FsjCzuwSUuum9oR5TwWwEixEzuWc054Cox1VV
	GWJG8FnOt7IhdiGAcr8NawuMvyl0+xaM8/muHrux+JvDwHmSc85qrdzyyr6oRiOJ0RGl6A11g6U
	5WhU/9t6v29p/Cw1N8rehUjYC4yaIAJSiu2QOSdMWAU31Ck1A7wOU41j4Aj36h/xLavErgRGMBL
	VZfSJH4H6wyXZF6GgftWPVu6z41Ion9O8F5r6QCi76KJ3c0b0cHSCZK5rZIQTW2g47oevoVUtEa
	RVq56PXlo4pNgm7DLpXsg8BkC+kGmuNqPioaRwOZX8FJFUJedlV3rwkGrmn7H6KtYaMLiXje5tN
	IhSxG2aEAsPN7jUJ9hGqe0ZemHP7t68Yq84FyZg==
X-Received: by 2002:a05:600d:1b:b0:4bd:ae52:3308 with SMTP id 5b1f17b1804b1-4bdaeb07a81mr119615e9.20.1797607782229;
        Fri, 18 Dec 2026 07:29:42 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm3554515e9.0.2026.12.18.07.29.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:29:41 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-hwmon@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 16/20] hwmon: (raspberrypi-pmic) Use designated initializer for platform_device_id array
Date: Fri, 18 Dec 2026 16:28:12 +0100
Message-ID:  <764917b01705fbc4ae8814068c06a598bcd13fb9.1797606280.git.u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=779; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=C/HMbM3dKlASUymQsc3nkW34XRW1zBdXVo1lpE9we1M=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrJVEzboy9leiQ0q/UNxa6Yw3Qzb0UUyvtvi4X9 Ym6Qh57uFGJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayVRMwAKCRCPgPtYfRL+ TmkBCACohFjWj2/H/u29epR2h+vB1v3z2eqcH/ACDO6Q9dJu1RPwlxtBHAS7rbJcgvj3V5sZItq kJhrxlSdKazbiWJ8O85n9qJhSfZHnMo22A38VDUksIUEO4IJZzFU0OsYLNoraT2bfON/IoCfDlT YcP1ZB5Hg00YCkQxRK9Jwflt+IwUOSreN6OdPCAFyvRUiHiDU/nNYKwFYur6aj0yVyw+tuPmYmI Kk91VkMhBzE3dpxdhfVR9muzC5UEQBfer2lvyXksQe9wEhZwUB3ur+pn1KpO9wSGC2aZ38Q8MI5 G4mm+3ODwMoTUbjoTQyT8ggLdvLQtFrTL9k13l4h7U/IKf6e
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Named initializers are easier to read and more robust to changes of the
struct definition.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/hwmon/raspberrypi-pmic-hwmon.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hwmon/raspberrypi-pmic-hwmon.c b/drivers/hwmon/raspberrypi-pmic-hwmon.c
index dd9ab7a7e74e..d0304d6fbcb0 100644
--- a/drivers/hwmon/raspberrypi-pmic-hwmon.c
+++ b/drivers/hwmon/raspberrypi-pmic-hwmon.c
@@ -279,7 +279,7 @@ static int rpi_pmic_probe(struct platform_device *pdev)
 }
 
 static const struct platform_device_id rpi_pmic_id[] = {
-	{ "raspberrypi-pmic-hwmon", },
+	{ .name = "raspberrypi-pmic-hwmon" },
 	{ }
 };
 MODULE_DEVICE_TABLE(platform, rpi_pmic_id);
-- 
2.53.0

