Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607761;
	b=I+WG6dBZkuW6dTvj53F4OzjmpiohtzNcNqeV/esxMEDVag2VcwrnehnX9av6SIc8onKr
	 swDo8E0q1uyeg2eqvWeIcEekSoxu3DC8hmTXAOdfDjimZJr+QQbHDCyZg/6NOOEpumgM0
	 mqNQJrv66PfloUguFvLebHv/vBaohYD5ujZypS51lgs8vCld6lxGv8BBOGx/XNqnt5Sme
	 SwoxFPhEeWLiuu56FDcCTBkJNFLo8C15KH96a3EI9YFHO+u/F/yKKCrWMk2UR2fJ1LfYp
	 eojUIVQXW5YoAiYcMHEPeHWfV4UdvTSXLEI5x/kJ5lz10XB1U3Lywx5gslamIYnkv4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=kU5uQqxZMpN7QoNrZeW/LKRYQifwEGdeVTQuFE63qzA=;
	b=exym4wU6Fgz+WZdY1K3oSwnI0V1LHIKqNhuz5N4EE5w0bVlsqDRaMpKXkJT0DxC/23iT
	 t1GMiP9G6Rem2oOelsyrfEn3w/Zetp7KBtr5Qp8IpEsrO+CPat97SqQhZ7LJRr8pykcxa
	 FCfLDevPhBKSQXYXM+yttIUyRZHO6zivKCc/zsaw66VOBlb4/3IVBkG+BjeEkFKPQ1gjo
	 q0MA+HCfkxJ9GT8ZBn0WhB0NkK/+CZH2pws9zauQgtogwoOumSRcF2AbJsueb3jSsf5vR
	 gN7e7jCNf4G1Ex/par1j07m5c0DNtbKgXDcLEiKD66aRTdAFVi+T6yPj9MTM33sZSmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cpLsPOdO;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 282B7606A68C
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 15:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 282B7606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cpLsPOdO
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so7710655e9.1
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 07:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797607754; x=1798212554; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kU5uQqxZMpN7QoNrZeW/LKRYQifwEGdeVTQuFE63qzA=;
        b=cpLsPOdO9x6aJMsOrOlmXTLqjQ00cZVST3w0SxWSDZ447aMU1KQRj+atVqjcsxVyru
         Rv5gt3Hr+xcpJLoFIDYP1OcBT5oUxMAlVtodbMV66wKlGjvgu+5br5OxPgUkrUUIKp6n
         hz5QZOA9L4zmFcui606PCrcyZYpF3SKBObZBqRgeCLCTPfWo8D9OGgylQY6dtPV3Blw+
         MKqDKxZcdcLoWTiaDMZum0BRjz2ZymLltija3edmZGx4vqkywmojb0rGZPG1h4UhkXO1
         PZGLRJGHTqtilAufPzppieLWtzMb8bd4BHQ5VGZS44omXVYNaZmcnVrGpHTKgEApf2mk
         29Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607754; x=1798212554;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kU5uQqxZMpN7QoNrZeW/LKRYQifwEGdeVTQuFE63qzA=;
        b=uvPnIeArbEkcMzPcvZYuSFQxRrujfzdUhliwWalgz4OMw9CugNOPBAfO05/nU5Hrt2
         9nROlYM4FnaBoTtXQjyY/JqQSq6h4YMv+liYyNQZuSjs8rDlPSJ4YYHWBkegW9a3vqPJ
         eOzLNmBZ2TxNaNHX4ESbFFE629q2JBrpnALxXemwv0fr3TJDRSEypDPIJ1auewIW+wvh
         s6bf61FKQNE61c2O5TEWpIWBVeGv/qcMJLmzFnVRUGZI6IGcnSsfrKmm+U6XWF2u+cxz
         O9Xla0gVyqlhnW0XXrFR5wouqxeXnYaBoSIcy6b7hLELN74F0w7+0FFS0idVfEBCbKFg
         PVmg==
X-Forwarded-Encrypted: i=1; AL+hErHglKJZDSEL7Y4zgHbVeYYDNaVy4AzG72KivIIPZm0j1PeNZ+hJA6vFufitbP+ZFe16WsVafUVXmRSVJw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFoH1q+6h8VQMK9dqUfi2mxQ23X8/4ZcW5Om9i9yVK8N4Y7U13g
	304bz1mbzzrKNPyrKcmUIibojCjPzUVV3UQBcHsd0WelVGEGcYUcmeOqs+5/A8FJZadDWNAqJgD
	AS2qRqQA=
X-Gm-Gg: AZFdTZf7w28tY5by3jMJoXdz0+UnsUZoLtfEpf4diy5izxVVq/eJZ7u8SOSHz3UUlvN
	hWxnaWHdCAHHUSsTFTgHIiJ+5ECnFMI7oXPFNXHymQI5OAHlJHcngze5YamBlpaoK806fkFIC82
	XBJHBlm0Nk6MDy2LGAm+fvTxI4tFQHOsVoREGWWBHic2UPkRFgpwSkTs6+59Iv1Z60dH4N9FExw
	4UNEBsneEG3LQBg4U1Pog2xv/xK83JNrpayxlape1rRExWLU1frCjf26IqYtCgtNoJo9LBshEh6
	5NqOH6+pWY37Zp7RSUWI1JdlFdUwzTjtYB2LX1H2gb63UfJ+Csl0ZYrexmGKwQXIK5NztRlrys9
	0XJe3YQhVkBnbIY1YwaV+AZ6iP8VcAb+UfGFUfxzLJaRlSoTDk5NCEZqD2D5CZffS9/uAn3oICa
	iYixP2RoRs8T0xhFjvZAwHNuAG23xVw8o+w7pgecltzxOwOi6t5cCI112MSDoDRXgllfRnToRF9
	0CE6cRuSbwkdm23YqDgnwh2vjHYrtwa9jQhtsN6qBLgArNYh6dIs23Rh21zPXelPxLdotLdfhFt
	jNoeLeWmxl7XDGhwGyK+iLxsQwoWTDTcnXftsZNJOckwBAJUNojuZXndng76Rc4LCKzd9OoyDL7
	5HpTZyElEnEIChe8RZHeoczLGaNE3QzW3MsIdbA==
X-Received: by 2002:a05:600c:8b75:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdadd750aemr6126905e9.0.1797607754466;
        Fri, 18 Dec 2026 07:29:14 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm2792025e9.8.2026.12.18.07.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:29:14 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Charles Hsu <hsu.yungteng@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH 01/20] hwmon: Enable device-tree autoloading for various drivers
Date: Fri, 18 Dec 2026 16:27:57 +0100
Message-ID:  <7d9f680b3d5ba55c2c2e7778f855986185bebc84.1797606280.git.u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2980; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=f/g8IFUB9H5ydxewie1ml/Ss2l3CZMXQvSVybdDF0FI=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrJVEBmiB0LP0MLw18BNKFS40T4ZZJ1w4Hf2Q8R kD8TgAzkK+JATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayVRAQAKCRCPgPtYfRL+ TmmiB/9rFnkXG2zg2XD6a3uYXrJ+Zb4l/lEKFi4BUM6JUmKUWYUy+LJ7yGf4WIIW/0vjT1rZ4WT /ImrggIwUZhG2G45IL7Ap0ekSlbH9GnWoeWwvqoOzGQklx0YMZbehqxrpAumyRUH4+TfNvz3Wf4 gfET1MRL1bU1VWlEXkzOG1rEpIgE4xdfmR70YB1/ybWTFPG9gHBvuWHtf81p5Hpe+pkB0gw/vGb G5E7rLrpBCdRJb5GNsDe59Q+2KZsZtofjLIEfmZn6T5MIrlIRXC7bZ68GPqGE876HAz2a1kwpSV orq3LPynQhb8Qi2M5RLL2WDwrBNgK3pGWcIE9Bvq1Oqvdtwz
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

A driver supporting device-tree bindings should create a module device
table to support autoloading. Add the respective MODULE_DEVICE_TABLE()
instances. As this macro references the array unconditionally, also drop
__maybe_unused and make the assignments unconditional.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/hwmon/pmbus/lt7182s.c   | 5 +++--
 drivers/hwmon/pmbus/pm6764tr.c  | 5 +++--
 drivers/hwmon/pmbus/stef48h28.c | 5 +++--
 3 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/hwmon/pmbus/lt7182s.c b/drivers/hwmon/pmbus/lt7182s.c
index 62e180dd5dbf..56911fb1ad10 100644
--- a/drivers/hwmon/pmbus/lt7182s.c
+++ b/drivers/hwmon/pmbus/lt7182s.c
@@ -175,15 +175,16 @@ static const struct i2c_device_id lt7182s_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, lt7182s_id);
 
-static const struct of_device_id __maybe_unused lt7182s_of_match[] = {
+static const struct of_device_id lt7182s_of_match[] = {
 	{ .compatible = "adi,lt7182s" },
 	{}
 };
+MODULE_DEVICE_TABLE(of, lt7182s_of_match);
 
 static struct i2c_driver lt7182s_driver = {
 	.driver = {
 		.name = "lt7182s",
-		.of_match_table = of_match_ptr(lt7182s_of_match),
+		.of_match_table = lt7182s_of_match,
 	},
 	.probe = lt7182s_probe,
 	.id_table = lt7182s_id,
diff --git a/drivers/hwmon/pmbus/pm6764tr.c b/drivers/hwmon/pmbus/pm6764tr.c
index 613654b15b4a..228c6c0dc423 100644
--- a/drivers/hwmon/pmbus/pm6764tr.c
+++ b/drivers/hwmon/pmbus/pm6764tr.c
@@ -53,16 +53,17 @@ static const struct i2c_device_id pm6764tr_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, pm6764tr_id);
 
-static const struct of_device_id __maybe_unused pm6764tr_of_match[] = {
+static const struct of_device_id pm6764tr_of_match[] = {
 	{.compatible = "st,pm6764tr"},
 	{}
 };
+MODULE_DEVICE_TABLE(of, pm6764tr_of_match);
 
 /* This is the driver that will be inserted */
 static struct i2c_driver pm6764tr_driver = {
 	.driver = {
 		   .name = "pm6764tr",
-		   .of_match_table = of_match_ptr(pm6764tr_of_match),
+		   .of_match_table = pm6764tr_of_match,
 		   },
 	.probe = pm6764tr_probe,
 	.id_table = pm6764tr_id,
diff --git a/drivers/hwmon/pmbus/stef48h28.c b/drivers/hwmon/pmbus/stef48h28.c
index 6aa536c37c75..59e2c82874d5 100644
--- a/drivers/hwmon/pmbus/stef48h28.c
+++ b/drivers/hwmon/pmbus/stef48h28.c
@@ -52,15 +52,16 @@ static const struct i2c_device_id stef48h28_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, stef48h28_id);
 
-static const struct of_device_id __maybe_unused stef48h28_of_match[] = {
+static const struct of_device_id stef48h28_of_match[] = {
 	{.compatible = "st,stef48h28"},
 	{}
 };
+MODULE_DEVICE_TABLE(of, stef48h28_of_match);
 
 static struct i2c_driver stef48h28_driver = {
 	.driver = {
 			.name = "stef48h28",
-			.of_match_table = of_match_ptr(stef48h28_of_match),
+			.of_match_table = stef48h28_of_match,
 			},
 	.probe = stef48h28_probe,
 	.id_table = stef48h28_id,
-- 
2.53.0

