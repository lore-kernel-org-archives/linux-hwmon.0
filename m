Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607760;
	b=3Lk22jXFCe2lj99vvBcLxGSFlHP++dvbivQJT/smshX+BHFw/8g4L3++Sg2F3OvNsr2j
	 Qx1KhPy+UXa4HMU/ZPzcsCM2RI00XEa8obGIvIF8DX0rf1ZnhRfe6dgw2iKOL05rPfOd+
	 aAN+Do4++/81Nh1bAY/ibXkssCnfEUJ+r5D6UyCg5rgwZjk7+XoJFqcKdXcNEWr7hk/Yt
	 vAMIMJj4fv48m0ZFZGFGZdrFMJaHRFj8j+6SyyI5itgD3serSxKAmFOr97j10u8Ir3Dlt
	 3Fh24qInqkBLRAyv41VIHE2TBudOliUOTwDQJZMRLeew3Yv7h1qJ2fIWoFEqgcbDIMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=QPY3yBmISqDaQmYsHsQpdSt/ZAwhe9ZwWjTPIxW5rnw=;
	b=KUwl7HUgcWVKGXyRCT3hwbMiX1d74cNiVBNcVbpdsURBME2JWjuG3CFLkt1QPD+7f/BM
	 Hypqv/1BNa4KWisnGFjexBrOZCYhm0a3c4Kk/lqX/+IP50ZdJMk9CphX4oY+VRR/+BQpZ
	 fL3D2EKWpCUJET9aSmm1QHS0P9n7kln6pgYrQR7rKledqkgZqGsLKb/6mLb39V1eXFY7z
	 XsLXstBGh49NS1Tv2ekKZj0bkdOfzCW+2loOTSCbWtZ9TR+aMtB9B3QFT3uIdIwZyoU7a
	 9wOtQpPxKhHOsr8y+ToRrxKdLGQAAWTGLW6gwRRBvRQSsRgpbq7uQKMNGNBME3rZVtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CiBqdEUR;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56200606A683
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 15:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56200606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CiBqdEUR
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso17883145e9.0
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 07:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797607757; x=1798212557; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QPY3yBmISqDaQmYsHsQpdSt/ZAwhe9ZwWjTPIxW5rnw=;
        b=CiBqdEURKl0eYpHeFKm1q9eiW5aSN2sY14Ui9FFAJeK5Zi/QmPCIAjVldk3gH0d1X2
         9kMXeGnglvPW74tN+i/cljhfZZ642Xh3MsJoN0TyT5QeUdl/kvly0GNFHzWLAbWhzR4p
         M8P9uI/JEgZBchdy5oNdowHYxwR2e3cM1Fzz7nyNGoMynYtUWej13Suk7HP8qUlRowxY
         RfstKdTWHd+3ydKl7bc0GL9vEkSsDh6zT1WvWoWT2hA8mcRvqKAh73zuBc4MIKjXDx+2
         ujNnlYjKUyHtc/o7vM54scmE/mtee/AoHyljZdC8SyXJu6SX6vNwJd9cO3P+idZ3ITtf
         GaTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607757; x=1798212557;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QPY3yBmISqDaQmYsHsQpdSt/ZAwhe9ZwWjTPIxW5rnw=;
        b=ysBgY5ITgXc8xQcgVbh3NOCmZ1P/RQCPlMYTRSJIRZ33F/FZ8KoFFGeMuBYjIOnkU1
         PAJ59bnXyRKpXs7p+2c25CXgmKYGB5mDt8AzIq2FcTdaHLHE8Kahop3Dzv2RUOcWT/Z5
         OTBUzUMatX2Xs2YI8m+gsayCvE6We25+FnKYUubDnlt7GN0Ftz3xL1wUoeu2PsLNFQyC
         1CHRJ0tfla5Z9dE9gYEBAdHoGQ9GuCUyKVTYxBXMObTQZxMqjyK3NsHtPmxAQrdplAtB
         44xyDKQd4NoPTT1rBDYhZw0fACfH2SjXfOF1QDaa8MAwwUw9G+CxEqqf7tIISTGduQmF
         8m5Q==
X-Forwarded-Encrypted: i=1; AL+hErEUXwT2ro7C7ZPMLcrnbHrenbAKmU871HHHwf7Au8LLhbhxcIoCwCri3PIhAssVd+9B66JiXrcykjo1Vg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGhptnA+gw4tlTXgax22+KleWKLeGfwdHzOqr6sVc9iADcmXCAA
	rApqVsDheClSogGmha0b/p9JKXKsucFfTasP5i0lxCTzh7dXzjOS4AcDEJCF5EWDNUE=
X-Gm-Gg: AZFdTZfuikbCGlDcnBc8FsLzJzHcs+hYD022210y+vPnsbgzyhdjyPzWRkNitqalqNZ
	WSFsvGCJlg9LHN3VfIVvKjqrQPGUDWFUxXQQL2s/AcN7bsilRmNrD9PYoexD+KoaklvCsFSwfOg
	dR8er1WFNIcXQhgnb0mUfIXOJfydILArIwWlHK0lHeVkOcpRISIJO7MUYUt/iSsR33XpTpx6ZN3
	yNrU7ZdnxoO159jYOUrdw8angt+llmXb8Ey9hKoDC6SUvJf5QXLo5oQYHTkNSFTKLwR+SJ44cQF
	W3nRL9ht7J5GctOrxheYI0QRZ/tCGSaSgCopcaZb8ll6K+FIZT27nwE1lAZziw31dNYpeSXbjIz
	0SXj2HNaF/qHmqTc2nhmwdbWBZrXHeVJF6yLuhe2X/x9w6jVz48buvdPSULpohqLp2xVBYgsWD4
	xwwIt9XrmccukQZ/GPXt5w/62zOeh00jXCI4rz+rDmiqCH3dyxraKX43EZAejJ4ln7cPVHjSFcj
	jQePcW0GT9STuGglSkFTnI1/JSWxBRF686lG6Mqq/yHeOr2s0NIbWhh1QAi202L1ABseex75lg5
	QYUmnIqts9Vc+g9C/v/oc/frO4BJSQ2+vxnWdvmM/9nEQjcoeuPWb0Ie0q18KJl4zgeLamsR2Qt
	xtE2KRBwjTZFdQ7VCtYlQFv60wnibGzu3DWxCdQ==
X-Received: by 2002:a05:600c:4e90:b0:4bd:940b:dfa0 with SMTP id 5b1f17b1804b1-4bda5f671femr43857705e9.25.1797607756458;
        Fri, 18 Dec 2026 07:29:16 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm2510155e9.7.2026.12.18.07.29.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:29:15 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: =?utf-8?q?Carsten_Spie=C3=9F?= <mail@carsten-spiess.de>,
	Zev Weiss <zev@bewilderbeest.net>,
	Robert Marko <robert.marko@sartura.hr>,
	Leo Yang <leo.yang.sy0@gmail.com>,
	Cedric Encarnacion <cedricjustine.encarnacion@analog.com>,
	Noah Wang <noahwang.wang@outlook.com>,
	Wensheng Wang <wenswang@yeah.net>,
	Cosmo Chou <chou.cosmo@gmail.com>,
	Vincent Jardin <vjardin@free.fr>,
	Duke Du <dukedu83@gmail.com>,
	Luka Perkov <luka.perkov@sartura.hr>,
	Igor Reznichenko <igor@reznichenko.net>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH 02/20] hwmon: Drop __maybe_unused for various *_device_id
Date: Fri, 18 Dec 2026 16:27:58 +0100
Message-ID:  <b096082b2e3ffeab9cd789e59e7bc715504c2506.1797606280.git.u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=48055; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=HKjxhmesF5iKFC2h75bkMnns8BhOavTnP1oCz+MMaYk=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrJVEDN4Ux8eXpCYsgNWjxib5W8ZNLCNFYOmFmj J+ARgjT4GeJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayVRAwAKCRCPgPtYfRL+ TtJDB/9mqR3zYPU28eG5PinWkwoOEIWrSo6qbCXthxyCD+3+/dzpjUdjghLcUv0+034AdVLVUlf 91aKga0jdIPfuoIskmVDM2P+rCeVrfZAnb4LmYFiRUyHNDK0ADWGtDD2SObUa2AgjHzyqkEWRH0 m7GCpntoQPDabIxzUEGK8X/YnESWhg1w7rmLQTTTWDePFa+aYa7VN2M1l27GEW0eM2weckbUxuF QBsFVCnv/WZ+ZGaS2cSt+M+WriTEGb6whpagZ+E0/DypY6eo72mQqpczaJRfRm8mQaQB17rHu7H ccbQHUog3No7BJ2c287Z5WyLhxRZf8guVYdt4eZ35+1YWt26
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Since commit 5ab23c7923a1 ("modpost: Create modalias for builtin
modules") MODULE_DEVICE_TABLE() is enough to reference a device id array
even if the driver is built-in. So the structs are always referenced and
the __maybe_unused never needs to suppress the respective build warning.

With these structs being around, it also makes no sense to not reference
them from the driver struct, so make the respective assignments
non-conditional.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/hwmon/ad7414.c                  | 4 ++--
 drivers/hwmon/adc128d818.c              | 4 ++--
 drivers/hwmon/ads7828.c                 | 2 +-
 drivers/hwmon/amc6821.c                 | 4 ++--
 drivers/hwmon/hih6130.c                 | 4 ++--
 drivers/hwmon/ina209.c                  | 4 ++--
 drivers/hwmon/ina238.c                  | 4 ++--
 drivers/hwmon/ina2xx.c                  | 4 ++--
 drivers/hwmon/isl28022.c                | 2 +-
 drivers/hwmon/lm63.c                    | 4 ++--
 drivers/hwmon/lm85.c                    | 4 ++--
 drivers/hwmon/lm95245.c                 | 4 ++--
 drivers/hwmon/ltc2945.c                 | 4 ++--
 drivers/hwmon/ltc4151.c                 | 4 ++--
 drivers/hwmon/max31730.c                | 4 ++--
 drivers/hwmon/max6621.c                 | 4 ++--
 drivers/hwmon/max6650.c                 | 4 ++--
 drivers/hwmon/max6697.c                 | 4 ++--
 drivers/hwmon/mc34vr500.c               | 8 ++++----
 drivers/hwmon/nct6775-i2c.c             | 4 ++--
 drivers/hwmon/pmbus/aps-379.c           | 4 ++--
 drivers/hwmon/pmbus/bpa-rs600.c         | 4 ++--
 drivers/hwmon/pmbus/delta-ahe50dc-fan.c | 4 ++--
 drivers/hwmon/pmbus/dps920ab.c          | 4 ++--
 drivers/hwmon/pmbus/ina233.c            | 4 ++--
 drivers/hwmon/pmbus/ir36021.c           | 4 ++--
 drivers/hwmon/pmbus/ir38064.c           | 4 ++--
 drivers/hwmon/pmbus/lm25066.c           | 4 ++--
 drivers/hwmon/pmbus/lt3074.c            | 4 ++--
 drivers/hwmon/pmbus/mp2856.c            | 2 +-
 drivers/hwmon/pmbus/mp2888.c            | 4 ++--
 drivers/hwmon/pmbus/mp2891.c            | 2 +-
 drivers/hwmon/pmbus/mp2925.c            | 2 +-
 drivers/hwmon/pmbus/mp29502.c           | 2 +-
 drivers/hwmon/pmbus/mp2985.c            | 2 +-
 drivers/hwmon/pmbus/mp2993.c            | 2 +-
 drivers/hwmon/pmbus/mp5023.c            | 4 ++--
 drivers/hwmon/pmbus/mp9941.c            | 2 +-
 drivers/hwmon/pmbus/mp9945.c            | 4 ++--
 drivers/hwmon/pmbus/mpq82d00.c          | 2 +-
 drivers/hwmon/pmbus/mpq8646.c           | 4 ++--
 drivers/hwmon/pmbus/mpq8785.c           | 4 ++--
 drivers/hwmon/pmbus/tda38640.c          | 4 ++--
 drivers/hwmon/pmbus/tps53679.c          | 4 ++--
 drivers/hwmon/pmbus/tps546d24.c         | 4 ++--
 drivers/hwmon/pmbus/ucd9000.c           | 4 ++--
 drivers/hwmon/pmbus/ucd9200.c           | 4 ++--
 drivers/hwmon/pmbus/xdpe12284.c         | 4 ++--
 drivers/hwmon/pmbus/xdpe152c4.c         | 4 ++--
 drivers/hwmon/pmbus/xdpe1a2g7b.c        | 4 ++--
 drivers/hwmon/pt5161l.c                 | 8 ++++----
 drivers/hwmon/stts751.c                 | 4 ++--
 drivers/hwmon/tmp103.c                  | 4 ++--
 drivers/hwmon/tmp401.c                  | 4 ++--
 drivers/hwmon/tmp421.c                  | 4 ++--
 drivers/hwmon/tmp464.c                  | 4 ++--
 drivers/hwmon/tps23861.c                | 4 ++--
 drivers/hwmon/tsc1641.c                 | 4 ++--
 drivers/hwmon/w83773g.c                 | 4 ++--
 59 files changed, 112 insertions(+), 112 deletions(-)

diff --git a/drivers/hwmon/ad7414.c b/drivers/hwmon/ad7414.c
index 55c3693ef7c6..b007c97b7e6b 100644
--- a/drivers/hwmon/ad7414.c
+++ b/drivers/hwmon/ad7414.c
@@ -210,7 +210,7 @@ static const struct i2c_device_id ad7414_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, ad7414_id);
 
-static const struct of_device_id __maybe_unused ad7414_of_match[] = {
+static const struct of_device_id ad7414_of_match[] = {
 	{ .compatible = "ad,ad7414" },
 	{ },
 };
@@ -219,7 +219,7 @@ MODULE_DEVICE_TABLE(of, ad7414_of_match);
 static struct i2c_driver ad7414_driver = {
 	.driver = {
 		.name	= "ad7414",
-		.of_match_table = of_match_ptr(ad7414_of_match),
+		.of_match_table = ad7414_of_match,
 	},
 	.probe = ad7414_probe,
 	.id_table = ad7414_id,
diff --git a/drivers/hwmon/adc128d818.c b/drivers/hwmon/adc128d818.c
index 2f48b87c0f85..d539cb64e125 100644
--- a/drivers/hwmon/adc128d818.c
+++ b/drivers/hwmon/adc128d818.c
@@ -486,7 +486,7 @@ static const struct i2c_device_id adc128_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, adc128_id);
 
-static const struct of_device_id __maybe_unused adc128_of_match[] = {
+static const struct of_device_id adc128_of_match[] = {
 	{ .compatible = "ti,adc128d818" },
 	{ },
 };
@@ -496,7 +496,7 @@ static struct i2c_driver adc128_driver = {
 	.class		= I2C_CLASS_HWMON,
 	.driver = {
 		.name	= "adc128d818",
-		.of_match_table = of_match_ptr(adc128_of_match),
+		.of_match_table = adc128_of_match,
 	},
 	.probe		= adc128_probe,
 	.id_table	= adc128_id,
diff --git a/drivers/hwmon/ads7828.c b/drivers/hwmon/ads7828.c
index cdb753563be1..c7764ed52b6b 100644
--- a/drivers/hwmon/ads7828.c
+++ b/drivers/hwmon/ads7828.c
@@ -174,7 +174,7 @@ static const struct i2c_device_id ads7828_device_ids[] = {
 };
 MODULE_DEVICE_TABLE(i2c, ads7828_device_ids);
 
-static const struct of_device_id __maybe_unused ads7828_of_match[] = {
+static const struct of_device_id ads7828_of_match[] = {
 	{
 		.compatible = "ti,ads7828",
 		.data = (void *)ads7828
diff --git a/drivers/hwmon/amc6821.c b/drivers/hwmon/amc6821.c
index 575b2492ec2d..85f7354e76c7 100644
--- a/drivers/hwmon/amc6821.c
+++ b/drivers/hwmon/amc6821.c
@@ -1089,7 +1089,7 @@ static const struct i2c_device_id amc6821_id[] = {
 
 MODULE_DEVICE_TABLE(i2c, amc6821_id);
 
-static const struct of_device_id __maybe_unused amc6821_of_match[] = {
+static const struct of_device_id amc6821_of_match[] = {
 	{
 		.compatible = "ti,amc6821",
 	},
@@ -1105,7 +1105,7 @@ static struct i2c_driver amc6821_driver = {
 	.class = I2C_CLASS_HWMON,
 	.driver = {
 		.name	= "amc6821",
-		.of_match_table = of_match_ptr(amc6821_of_match),
+		.of_match_table = amc6821_of_match,
 	},
 	.probe = amc6821_probe,
 	.id_table = amc6821_id,
diff --git a/drivers/hwmon/hih6130.c b/drivers/hwmon/hih6130.c
index 809b58bdba38..c8de12f88f1e 100644
--- a/drivers/hwmon/hih6130.c
+++ b/drivers/hwmon/hih6130.c
@@ -239,7 +239,7 @@ static const struct i2c_device_id hih6130_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, hih6130_id);
 
-static const struct of_device_id __maybe_unused hih6130_of_match[] = {
+static const struct of_device_id hih6130_of_match[] = {
 	{ .compatible = "honeywell,hih6130", },
 	{ }
 };
@@ -248,7 +248,7 @@ MODULE_DEVICE_TABLE(of, hih6130_of_match);
 static struct i2c_driver hih6130_driver = {
 	.driver = {
 		.name = "hih6130",
-		.of_match_table = of_match_ptr(hih6130_of_match),
+		.of_match_table = hih6130_of_match,
 	},
 	.probe       = hih6130_probe,
 	.id_table    = hih6130_id,
diff --git a/drivers/hwmon/ina209.c b/drivers/hwmon/ina209.c
index 0c0ce0ed8373..897748236ccb 100644
--- a/drivers/hwmon/ina209.c
+++ b/drivers/hwmon/ina209.c
@@ -582,7 +582,7 @@ static const struct i2c_device_id ina209_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, ina209_id);
 
-static const struct of_device_id __maybe_unused ina209_of_match[] = {
+static const struct of_device_id ina209_of_match[] = {
 	{ .compatible = "ti,ina209" },
 	{ },
 };
@@ -592,7 +592,7 @@ MODULE_DEVICE_TABLE(of, ina209_of_match);
 static struct i2c_driver ina209_driver = {
 	.driver = {
 		.name	= "ina209",
-		.of_match_table = of_match_ptr(ina209_of_match),
+		.of_match_table = ina209_of_match,
 	},
 	.probe		= ina209_probe,
 	.remove		= ina209_remove,
diff --git a/drivers/hwmon/ina238.c b/drivers/hwmon/ina238.c
index 49e3de561a1d..df56fc86ea99 100644
--- a/drivers/hwmon/ina238.c
+++ b/drivers/hwmon/ina238.c
@@ -1003,7 +1003,7 @@ static const struct i2c_device_id ina238_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, ina238_id);
 
-static const struct of_device_id __maybe_unused ina238_of_match[] = {
+static const struct of_device_id ina238_of_match[] = {
 	{
 		.compatible = "ti,ina228",
 		.data = (void *)ina228
@@ -1035,7 +1035,7 @@ MODULE_DEVICE_TABLE(of, ina238_of_match);
 static struct i2c_driver ina238_driver = {
 	.driver = {
 		.name	= "ina238",
-		.of_match_table = of_match_ptr(ina238_of_match),
+		.of_match_table = ina238_of_match,
 	},
 	.probe		= ina238_probe,
 	.id_table	= ina238_id,
diff --git a/drivers/hwmon/ina2xx.c b/drivers/hwmon/ina2xx.c
index 3ddc87986a42..1d3a2f40905d 100644
--- a/drivers/hwmon/ina2xx.c
+++ b/drivers/hwmon/ina2xx.c
@@ -1147,7 +1147,7 @@ static const struct i2c_device_id ina2xx_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, ina2xx_id);
 
-static const struct of_device_id __maybe_unused ina2xx_of_match[] = {
+static const struct of_device_id ina2xx_of_match[] = {
 	{
 		.compatible = "silergy,sy24655",
 		.data = (void *)sy24655
@@ -1195,7 +1195,7 @@ MODULE_DEVICE_TABLE(of, ina2xx_of_match);
 static struct i2c_driver ina2xx_driver = {
 	.driver = {
 		.name	= "ina2xx",
-		.of_match_table = of_match_ptr(ina2xx_of_match),
+		.of_match_table = ina2xx_of_match,
 	},
 	.probe		= ina2xx_probe,
 	.id_table	= ina2xx_id,
diff --git a/drivers/hwmon/isl28022.c b/drivers/hwmon/isl28022.c
index 2c04f73ac9e1..fcc45441f222 100644
--- a/drivers/hwmon/isl28022.c
+++ b/drivers/hwmon/isl28022.c
@@ -480,7 +480,7 @@ static const struct i2c_device_id isl28022_ids[] = {
 };
 MODULE_DEVICE_TABLE(i2c, isl28022_ids);
 
-static const struct of_device_id __maybe_unused isl28022_of_match[] = {
+static const struct of_device_id isl28022_of_match[] = {
 	{ .compatible = "renesas,isl28022"},
 	{ /* LIST END */ }
 };
diff --git a/drivers/hwmon/lm63.c b/drivers/hwmon/lm63.c
index 9ac2d7f744a1..384b7835a8ee 100644
--- a/drivers/hwmon/lm63.c
+++ b/drivers/hwmon/lm63.c
@@ -1563,7 +1563,7 @@ static const struct i2c_device_id lm63_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, lm63_id);
 
-static const struct of_device_id __maybe_unused lm63_of_match[] = {
+static const struct of_device_id lm63_of_match[] = {
 	{
 		.compatible = "national,lm63",
 		.data = (void *)lm63
@@ -1588,7 +1588,7 @@ static struct i2c_driver lm63_driver = {
 	.class		= I2C_CLASS_HWMON,
 	.driver = {
 		.name	= "lm63",
-		.of_match_table = of_match_ptr(lm63_of_match),
+		.of_match_table = lm63_of_match,
 	},
 	.probe		= lm63_probe,
 	.id_table	= lm63_id,
diff --git a/drivers/hwmon/lm85.c b/drivers/hwmon/lm85.c
index 45d1a69fabe5..13e728333217 100644
--- a/drivers/hwmon/lm85.c
+++ b/drivers/hwmon/lm85.c
@@ -1636,7 +1636,7 @@ static const struct i2c_device_id lm85_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, lm85_id);
 
-static const struct of_device_id __maybe_unused lm85_of_match[] = {
+static const struct of_device_id lm85_of_match[] = {
 	{
 		.compatible = "adi,adm1027",
 		.data = (void *)adm1027
@@ -1693,7 +1693,7 @@ static struct i2c_driver lm85_driver = {
 	.class		= I2C_CLASS_HWMON,
 	.driver = {
 		.name   = "lm85",
-		.of_match_table = of_match_ptr(lm85_of_match),
+		.of_match_table = lm85_of_match,
 	},
 	.probe		= lm85_probe,
 	.id_table	= lm85_id,
diff --git a/drivers/hwmon/lm95245.c b/drivers/hwmon/lm95245.c
index 9bd0ad310cec..3d37d2344222 100644
--- a/drivers/hwmon/lm95245.c
+++ b/drivers/hwmon/lm95245.c
@@ -552,7 +552,7 @@ static const struct i2c_device_id lm95245_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, lm95245_id);
 
-static const struct of_device_id __maybe_unused lm95245_of_match[] = {
+static const struct of_device_id lm95245_of_match[] = {
 	{ .compatible = "national,lm95235" },
 	{ .compatible = "national,lm95245" },
 	{ },
@@ -563,7 +563,7 @@ static struct i2c_driver lm95245_driver = {
 	.class		= I2C_CLASS_HWMON,
 	.driver = {
 		.name	= "lm95245",
-		.of_match_table = of_match_ptr(lm95245_of_match),
+		.of_match_table = lm95245_of_match,
 	},
 	.probe		= lm95245_probe,
 	.id_table	= lm95245_id,
diff --git a/drivers/hwmon/ltc2945.c b/drivers/hwmon/ltc2945.c
index 6ba07a34dd51..605e69b55730 100644
--- a/drivers/hwmon/ltc2945.c
+++ b/drivers/hwmon/ltc2945.c
@@ -58,7 +58,7 @@
 #define CONTROL_MULT_SELECT	(1 << 0)
 #define CONTROL_TEST_MODE	(1 << 4)
 
-static const struct of_device_id __maybe_unused ltc2945_of_match[] = {
+static const struct of_device_id ltc2945_of_match[] = {
 	{ .compatible = "adi,ltc2945" },
 	{ }
 };
@@ -517,7 +517,7 @@ MODULE_DEVICE_TABLE(i2c, ltc2945_id);
 static struct i2c_driver ltc2945_driver = {
 	.driver = {
 		.name = "ltc2945",
-		.of_match_table = of_match_ptr(ltc2945_of_match),
+		.of_match_table = ltc2945_of_match,
 	},
 	.probe = ltc2945_probe,
 	.id_table = ltc2945_id,
diff --git a/drivers/hwmon/ltc4151.c b/drivers/hwmon/ltc4151.c
index 91eb7b1df8b2..88a3e6d13d44 100644
--- a/drivers/hwmon/ltc4151.c
+++ b/drivers/hwmon/ltc4151.c
@@ -195,7 +195,7 @@ static const struct i2c_device_id ltc4151_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, ltc4151_id);
 
-static const struct of_device_id __maybe_unused ltc4151_match[] = {
+static const struct of_device_id ltc4151_match[] = {
 	{ .compatible = "lltc,ltc4151" },
 	{},
 };
@@ -205,7 +205,7 @@ MODULE_DEVICE_TABLE(of, ltc4151_match);
 static struct i2c_driver ltc4151_driver = {
 	.driver = {
 		.name	= "ltc4151",
-		.of_match_table = of_match_ptr(ltc4151_match),
+		.of_match_table = ltc4151_match,
 	},
 	.probe		= ltc4151_probe,
 	.id_table	= ltc4151_id,
diff --git a/drivers/hwmon/max31730.c b/drivers/hwmon/max31730.c
index 1d5bcafbd09b..f325e46cb3cf 100644
--- a/drivers/hwmon/max31730.c
+++ b/drivers/hwmon/max31730.c
@@ -350,7 +350,7 @@ static const struct i2c_device_id max31730_ids[] = {
 };
 MODULE_DEVICE_TABLE(i2c, max31730_ids);
 
-static const struct of_device_id __maybe_unused max31730_of_match[] = {
+static const struct of_device_id max31730_of_match[] = {
 	{
 		.compatible = "maxim,max31730",
 	},
@@ -423,7 +423,7 @@ static struct i2c_driver max31730_driver = {
 	.class		= I2C_CLASS_HWMON,
 	.driver = {
 		.name	= "max31730",
-		.of_match_table = of_match_ptr(max31730_of_match),
+		.of_match_table = max31730_of_match,
 		.pm	= pm_sleep_ptr(&max31730_pm_ops),
 	},
 	.probe		= max31730_probe,
diff --git a/drivers/hwmon/max6621.c b/drivers/hwmon/max6621.c
index 867a66b738fa..cbb979f786b8 100644
--- a/drivers/hwmon/max6621.c
+++ b/drivers/hwmon/max6621.c
@@ -542,7 +542,7 @@ static const struct i2c_device_id max6621_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, max6621_id);
 
-static const struct of_device_id __maybe_unused max6621_of_match[] = {
+static const struct of_device_id max6621_of_match[] = {
 	{ .compatible = "maxim,max6621" },
 	{ }
 };
@@ -551,7 +551,7 @@ MODULE_DEVICE_TABLE(of, max6621_of_match);
 static struct i2c_driver max6621_driver = {
 	.driver = {
 		.name = MAX6621_DRV_NAME,
-		.of_match_table = of_match_ptr(max6621_of_match),
+		.of_match_table = max6621_of_match,
 	},
 	.probe		= max6621_probe,
 	.id_table	= max6621_id,
diff --git a/drivers/hwmon/max6650.c b/drivers/hwmon/max6650.c
index da508f6ff927..29a31b2f32f8 100644
--- a/drivers/hwmon/max6650.c
+++ b/drivers/hwmon/max6650.c
@@ -125,7 +125,7 @@ static const u8 tach_reg[] = {
 	MAX6650_REG_TACH3,
 };
 
-static const struct of_device_id __maybe_unused max6650_dt_match[] = {
+static const struct of_device_id max6650_dt_match[] = {
 	{
 		.compatible = "maxim,max6650",
 		.data = (void *)1
@@ -817,7 +817,7 @@ MODULE_DEVICE_TABLE(i2c, max6650_id);
 static struct i2c_driver max6650_driver = {
 	.driver = {
 		.name	= "max6650",
-		.of_match_table = of_match_ptr(max6650_dt_match),
+		.of_match_table = max6650_dt_match,
 	},
 	.probe		= max6650_probe,
 	.id_table	= max6650_id,
diff --git a/drivers/hwmon/max6697.c b/drivers/hwmon/max6697.c
index a41cee06a749..9fdfcc8e706c 100644
--- a/drivers/hwmon/max6697.c
+++ b/drivers/hwmon/max6697.c
@@ -578,7 +578,7 @@ static const struct i2c_device_id max6697_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, max6697_id);
 
-static const struct of_device_id __maybe_unused max6697_of_match[] = {
+static const struct of_device_id max6697_of_match[] = {
 	{
 		.compatible = "maxim,max6581",
 		.data = (void *)max6581
@@ -626,7 +626,7 @@ MODULE_DEVICE_TABLE(of, max6697_of_match);
 static struct i2c_driver max6697_driver = {
 	.driver = {
 		.name	= "max6697",
-		.of_match_table = of_match_ptr(max6697_of_match),
+		.of_match_table = max6697_of_match,
 	},
 	.probe = max6697_probe,
 	.id_table = max6697_id,
diff --git a/drivers/hwmon/mc34vr500.c b/drivers/hwmon/mc34vr500.c
index 646ebb2332e8..84ec1f94d42d 100644
--- a/drivers/hwmon/mc34vr500.c
+++ b/drivers/hwmon/mc34vr500.c
@@ -240,7 +240,7 @@ static const struct i2c_device_id mc34vr500_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, mc34vr500_id);
 
-static const struct of_device_id __maybe_unused mc34vr500_of_match[] = {
+static const struct of_device_id mc34vr500_of_match[] = {
 	{ .compatible = "nxp,mc34vr500" },
 	{ },
 };
@@ -248,9 +248,9 @@ MODULE_DEVICE_TABLE(of, mc34vr500_of_match);
 
 static struct i2c_driver mc34vr500_driver = {
 	.driver = {
-		   .name = "mc34vr500",
-		   .of_match_table = of_match_ptr(mc34vr500_of_match),
-		    },
+		.name = "mc34vr500",
+		.of_match_table = mc34vr500_of_match,
+	},
 	.probe = mc34vr500_probe,
 	.id_table = mc34vr500_id,
 };
diff --git a/drivers/hwmon/nct6775-i2c.c b/drivers/hwmon/nct6775-i2c.c
index b1a2ee5e36a8..e6837b815f7d 100644
--- a/drivers/hwmon/nct6775-i2c.c
+++ b/drivers/hwmon/nct6775-i2c.c
@@ -74,7 +74,7 @@ static int nct6775_i2c_write(void *ctx, unsigned int reg, unsigned int value)
 	return 0;
 }
 
-static const struct of_device_id __maybe_unused nct6775_i2c_of_match[] = {
+static const struct of_device_id nct6775_i2c_of_match[] = {
 	{ .compatible = "nuvoton,nct6106", .data = (void *)nct6106, },
 	{ .compatible = "nuvoton,nct6116", .data = (void *)nct6116, },
 	{ .compatible = "nuvoton,nct6775", .data = (void *)nct6775, },
@@ -173,7 +173,7 @@ static struct i2c_driver nct6775_i2c_driver = {
 	.class = I2C_CLASS_HWMON,
 	.driver = {
 		.name = "nct6775-i2c",
-		.of_match_table = of_match_ptr(nct6775_i2c_of_match),
+		.of_match_table = nct6775_i2c_of_match,
 	},
 	.probe = nct6775_i2c_probe,
 	.id_table = nct6775_i2c_id,
diff --git a/drivers/hwmon/pmbus/aps-379.c b/drivers/hwmon/pmbus/aps-379.c
index a21213c21f7d..237ce3cbcc9c 100644
--- a/drivers/hwmon/pmbus/aps-379.c
+++ b/drivers/hwmon/pmbus/aps-379.c
@@ -133,7 +133,7 @@ static int aps_379_probe(struct i2c_client *client)
 	return pmbus_do_probe(client, &aps_379_info);
 }
 
-static const struct of_device_id __maybe_unused aps_379_of_match[] = {
+static const struct of_device_id aps_379_of_match[] = {
 	{ .compatible = "sony,aps-379" },
 	{},
 };
@@ -142,7 +142,7 @@ MODULE_DEVICE_TABLE(of, aps_379_of_match);
 static struct i2c_driver aps_379_driver = {
 	.driver = {
 		.name = "aps-379",
-		.of_match_table = of_match_ptr(aps_379_of_match),
+		.of_match_table = aps_379_of_match,
 	},
 	.probe = aps_379_probe,
 	.id_table = aps_379_id,
diff --git a/drivers/hwmon/pmbus/bpa-rs600.c b/drivers/hwmon/pmbus/bpa-rs600.c
index b562e1ea7ac5..aa375fea61ea 100644
--- a/drivers/hwmon/pmbus/bpa-rs600.c
+++ b/drivers/hwmon/pmbus/bpa-rs600.c
@@ -186,7 +186,7 @@ static int bpa_rs600_probe(struct i2c_client *client)
 	return pmbus_do_probe(client, &bpa_rs600_info);
 }
 
-static const struct of_device_id __maybe_unused bpa_rs600_of_match[] = {
+static const struct of_device_id bpa_rs600_of_match[] = {
 	{ .compatible = "blutek,bpa-rs600" },
 	{},
 };
@@ -195,7 +195,7 @@ MODULE_DEVICE_TABLE(of, bpa_rs600_of_match);
 static struct i2c_driver bpa_rs600_driver = {
 	.driver = {
 		.name = "bpa-rs600",
-		.of_match_table = of_match_ptr(bpa_rs600_of_match),
+		.of_match_table = bpa_rs600_of_match,
 	},
 	.probe = bpa_rs600_probe,
 	.id_table = bpa_rs600_id,
diff --git a/drivers/hwmon/pmbus/delta-ahe50dc-fan.c b/drivers/hwmon/pmbus/delta-ahe50dc-fan.c
index 2df655b20ea5..d5201e34deca 100644
--- a/drivers/hwmon/pmbus/delta-ahe50dc-fan.c
+++ b/drivers/hwmon/pmbus/delta-ahe50dc-fan.c
@@ -108,7 +108,7 @@ static const struct i2c_device_id ahe50dc_fan_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, ahe50dc_fan_id);
 
-static const struct of_device_id __maybe_unused ahe50dc_fan_of_match[] = {
+static const struct of_device_id ahe50dc_fan_of_match[] = {
 	{ .compatible = "delta,ahe50dc-fan" },
 	{ }
 };
@@ -117,7 +117,7 @@ MODULE_DEVICE_TABLE(of, ahe50dc_fan_of_match);
 static struct i2c_driver ahe50dc_fan_driver = {
 	.driver = {
 		   .name = "ahe50dc_fan",
-		   .of_match_table = of_match_ptr(ahe50dc_fan_of_match),
+		   .of_match_table = ahe50dc_fan_of_match,
 	},
 	.probe = ahe50dc_fan_probe,
 	.id_table = ahe50dc_fan_id,
diff --git a/drivers/hwmon/pmbus/dps920ab.c b/drivers/hwmon/pmbus/dps920ab.c
index 92c6ce2f0c68..6f503f59c2b3 100644
--- a/drivers/hwmon/pmbus/dps920ab.c
+++ b/drivers/hwmon/pmbus/dps920ab.c
@@ -185,7 +185,7 @@ static int dps920ab_probe(struct i2c_client *client)
 	return 0;
 }
 
-static const struct of_device_id __maybe_unused dps920ab_of_match[] = {
+static const struct of_device_id dps920ab_of_match[] = {
 	{ .compatible = "delta,dps920ab", },
 	{}
 };
@@ -201,7 +201,7 @@ MODULE_DEVICE_TABLE(i2c, dps920ab_device_id);
 static struct i2c_driver dps920ab_driver = {
 	.driver = {
 		   .name = "dps920ab",
-		   .of_match_table = of_match_ptr(dps920ab_of_match),
+		   .of_match_table = dps920ab_of_match,
 	},
 	.probe = dps920ab_probe,
 	.id_table = dps920ab_device_id,
diff --git a/drivers/hwmon/pmbus/ina233.c b/drivers/hwmon/pmbus/ina233.c
index 06c55920e9dd..65b7c57089a1 100644
--- a/drivers/hwmon/pmbus/ina233.c
+++ b/drivers/hwmon/pmbus/ina233.c
@@ -172,7 +172,7 @@ static const struct i2c_device_id ina233_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, ina233_id);
 
-static const struct of_device_id __maybe_unused ina233_of_match[] = {
+static const struct of_device_id ina233_of_match[] = {
 	{ .compatible = "ti,ina233" },
 	{}
 };
@@ -181,7 +181,7 @@ MODULE_DEVICE_TABLE(of, ina233_of_match);
 static struct i2c_driver ina233_driver = {
 	.driver = {
 		   .name = "ina233",
-		   .of_match_table = of_match_ptr(ina233_of_match),
+		   .of_match_table = ina233_of_match,
 	},
 	.probe = ina233_probe,
 	.id_table = ina233_id,
diff --git a/drivers/hwmon/pmbus/ir36021.c b/drivers/hwmon/pmbus/ir36021.c
index 58d8c4aac0d1..e0d16aad5ee0 100644
--- a/drivers/hwmon/pmbus/ir36021.c
+++ b/drivers/hwmon/pmbus/ir36021.c
@@ -48,7 +48,7 @@ static const struct i2c_device_id ir36021_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, ir36021_id);
 
-static const struct of_device_id __maybe_unused ir36021_of_id[] = {
+static const struct of_device_id ir36021_of_id[] = {
 	{ .compatible = "infineon,ir36021" },
 	{},
 };
@@ -57,7 +57,7 @@ MODULE_DEVICE_TABLE(of, ir36021_of_id);
 static struct i2c_driver ir36021_driver = {
 	.driver = {
 		.name = "ir36021",
-		.of_match_table = of_match_ptr(ir36021_of_id),
+		.of_match_table = ir36021_of_id,
 	},
 	.probe = ir36021_probe,
 	.id_table = ir36021_id,
diff --git a/drivers/hwmon/pmbus/ir38064.c b/drivers/hwmon/pmbus/ir38064.c
index 47ce88e9d13a..83ea4b258372 100644
--- a/drivers/hwmon/pmbus/ir38064.c
+++ b/drivers/hwmon/pmbus/ir38064.c
@@ -62,7 +62,7 @@ static const struct i2c_device_id ir38064_id[] = {
 
 MODULE_DEVICE_TABLE(i2c, ir38064_id);
 
-static const struct of_device_id __maybe_unused ir38064_of_match[] = {
+static const struct of_device_id ir38064_of_match[] = {
 	{ .compatible = "infineon,ir38060" },
 	{ .compatible = "infineon,ir38064" },
 	{ .compatible = "infineon,ir38164" },
@@ -76,7 +76,7 @@ MODULE_DEVICE_TABLE(of, ir38064_of_match);
 static struct i2c_driver ir38064_driver = {
 	.driver = {
 		   .name = "ir38064",
-		   .of_match_table = of_match_ptr(ir38064_of_match),
+		   .of_match_table = ir38064_of_match,
 		   },
 	.probe = ir38064_probe,
 	.id_table = ir38064_id,
diff --git a/drivers/hwmon/pmbus/lm25066.c b/drivers/hwmon/pmbus/lm25066.c
index 742244b86570..aac5823acd9b 100644
--- a/drivers/hwmon/pmbus/lm25066.c
+++ b/drivers/hwmon/pmbus/lm25066.c
@@ -453,7 +453,7 @@ static const struct i2c_device_id lm25066_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, lm25066_id);
 
-static const struct of_device_id __maybe_unused lm25066_of_match[] = {
+static const struct of_device_id lm25066_of_match[] = {
 	{ .compatible = "ti,lm25056", .data = (void *)lm25056, },
 	{ .compatible = "ti,lm25066", .data = (void *)lm25066, },
 	{ .compatible = "ti,lm5064",  .data = (void *)lm5064,  },
@@ -597,7 +597,7 @@ static int lm25066_probe(struct i2c_client *client)
 static struct i2c_driver lm25066_driver = {
 	.driver = {
 		   .name = "lm25066",
-		   .of_match_table = of_match_ptr(lm25066_of_match),
+		   .of_match_table = lm25066_of_match,
 	},
 	.probe = lm25066_probe,
 	.id_table = lm25066_id,
diff --git a/drivers/hwmon/pmbus/lt3074.c b/drivers/hwmon/pmbus/lt3074.c
index a7f9edf02511..142a0c9abb31 100644
--- a/drivers/hwmon/pmbus/lt3074.c
+++ b/drivers/hwmon/pmbus/lt3074.c
@@ -99,7 +99,7 @@ static const struct i2c_device_id lt3074_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, lt3074_id);
 
-static const struct of_device_id __maybe_unused lt3074_of_match[] = {
+static const struct of_device_id lt3074_of_match[] = {
 	{ .compatible = "adi,lt3074" },
 	{}
 };
@@ -108,7 +108,7 @@ MODULE_DEVICE_TABLE(of, lt3074_of_match);
 static struct i2c_driver lt3074_driver = {
 	.driver = {
 		.name = "lt3074",
-		.of_match_table = of_match_ptr(lt3074_of_match),
+		.of_match_table = lt3074_of_match,
 	},
 	.probe = lt3074_probe,
 	.id_table = lt3074_id,
diff --git a/drivers/hwmon/pmbus/mp2856.c b/drivers/hwmon/pmbus/mp2856.c
index 9415bb017c1a..4f7ac54c6ed8 100644
--- a/drivers/hwmon/pmbus/mp2856.c
+++ b/drivers/hwmon/pmbus/mp2856.c
@@ -441,7 +441,7 @@ static int mp2856_probe(struct i2c_client *client)
 	return pmbus_do_probe(client, info);
 }
 
-static const struct of_device_id __maybe_unused mp2856_of_match[] = {
+static const struct of_device_id mp2856_of_match[] = {
 	{.compatible = "mps,mp2856", .data = (void *)mp2856},
 	{.compatible = "mps,mp2857", .data = (void *)mp2857},
 	{}
diff --git a/drivers/hwmon/pmbus/mp2888.c b/drivers/hwmon/pmbus/mp2888.c
index 4d4e97983706..d460958338aa 100644
--- a/drivers/hwmon/pmbus/mp2888.c
+++ b/drivers/hwmon/pmbus/mp2888.c
@@ -384,7 +384,7 @@ static const struct i2c_device_id mp2888_id[] = {
 
 MODULE_DEVICE_TABLE(i2c, mp2888_id);
 
-static const struct of_device_id __maybe_unused mp2888_of_match[] = {
+static const struct of_device_id mp2888_of_match[] = {
 	{.compatible = "mps,mp2888"},
 	{}
 };
@@ -393,7 +393,7 @@ MODULE_DEVICE_TABLE(of, mp2888_of_match);
 static struct i2c_driver mp2888_driver = {
 	.driver = {
 		.name = "mp2888",
-		.of_match_table = of_match_ptr(mp2888_of_match),
+		.of_match_table = mp2888_of_match,
 	},
 	.probe = mp2888_probe,
 	.id_table = mp2888_id,
diff --git a/drivers/hwmon/pmbus/mp2891.c b/drivers/hwmon/pmbus/mp2891.c
index db315ff40b6b..31efa0fb9d40 100644
--- a/drivers/hwmon/pmbus/mp2891.c
+++ b/drivers/hwmon/pmbus/mp2891.c
@@ -577,7 +577,7 @@ static const struct i2c_device_id mp2891_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, mp2891_id);
 
-static const struct of_device_id __maybe_unused mp2891_of_match[] = {
+static const struct of_device_id mp2891_of_match[] = {
 	{.compatible = "mps,mp2891"},
 	{}
 };
diff --git a/drivers/hwmon/pmbus/mp2925.c b/drivers/hwmon/pmbus/mp2925.c
index b293996b39f0..49a0fbbfa920 100644
--- a/drivers/hwmon/pmbus/mp2925.c
+++ b/drivers/hwmon/pmbus/mp2925.c
@@ -311,7 +311,7 @@ static const struct i2c_device_id mp2925_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, mp2925_id);
 
-static const struct of_device_id __maybe_unused mp2925_of_match[] = {
+static const struct of_device_id mp2925_of_match[] = {
 	{.compatible = "mps,mp2925"},
 	{.compatible = "mps,mp2929"},
 	{}
diff --git a/drivers/hwmon/pmbus/mp29502.c b/drivers/hwmon/pmbus/mp29502.c
index 2f3a47bfcb93..2fc89164949d 100644
--- a/drivers/hwmon/pmbus/mp29502.c
+++ b/drivers/hwmon/pmbus/mp29502.c
@@ -646,7 +646,7 @@ static const struct i2c_device_id mp29502_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, mp29502_id);
 
-static const struct of_device_id __maybe_unused mp29502_of_match[] = {
+static const struct of_device_id mp29502_of_match[] = {
 	{.compatible = "mps,mp29502"},
 	{}
 };
diff --git a/drivers/hwmon/pmbus/mp2985.c b/drivers/hwmon/pmbus/mp2985.c
index 69c5763905fe..082de0408f5c 100644
--- a/drivers/hwmon/pmbus/mp2985.c
+++ b/drivers/hwmon/pmbus/mp2985.c
@@ -379,7 +379,7 @@ static const struct i2c_device_id mp2985_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, mp2985_id);
 
-static const struct of_device_id __maybe_unused mp2985_of_match[] = {
+static const struct of_device_id mp2985_of_match[] = {
 	{.compatible = "mps,mp2985"},
 	{}
 };
diff --git a/drivers/hwmon/pmbus/mp2993.c b/drivers/hwmon/pmbus/mp2993.c
index 3a6a6c55a1f1..fdee2ecaf934 100644
--- a/drivers/hwmon/pmbus/mp2993.c
+++ b/drivers/hwmon/pmbus/mp2993.c
@@ -238,7 +238,7 @@ static const struct i2c_device_id mp2993_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, mp2993_id);
 
-static const struct of_device_id __maybe_unused mp2993_of_match[] = {
+static const struct of_device_id mp2993_of_match[] = {
 	{.compatible = "mps,mp2993"},
 	{}
 };
diff --git a/drivers/hwmon/pmbus/mp5023.c b/drivers/hwmon/pmbus/mp5023.c
index c466d67e9a8f..0aaf4f37b79c 100644
--- a/drivers/hwmon/pmbus/mp5023.c
+++ b/drivers/hwmon/pmbus/mp5023.c
@@ -44,7 +44,7 @@ static int mp5023_probe(struct i2c_client *client)
 	return pmbus_do_probe(client, &mp5023_info);
 }
 
-static const struct of_device_id __maybe_unused mp5023_of_match[] = {
+static const struct of_device_id mp5023_of_match[] = {
 	{ .compatible = "mps,mp5023", },
 	{}
 };
@@ -54,7 +54,7 @@ MODULE_DEVICE_TABLE(of, mp5023_of_match);
 static struct i2c_driver mp5023_driver = {
 	.driver = {
 		   .name = "mp5023",
-		   .of_match_table = of_match_ptr(mp5023_of_match),
+		   .of_match_table = mp5023_of_match,
 	},
 	.probe = mp5023_probe,
 };
diff --git a/drivers/hwmon/pmbus/mp9941.c b/drivers/hwmon/pmbus/mp9941.c
index c940ffa14e94..df4a5656e2c7 100644
--- a/drivers/hwmon/pmbus/mp9941.c
+++ b/drivers/hwmon/pmbus/mp9941.c
@@ -296,7 +296,7 @@ static const struct i2c_device_id mp9941_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, mp9941_id);
 
-static const struct of_device_id __maybe_unused mp9941_of_match[] = {
+static const struct of_device_id mp9941_of_match[] = {
 	{.compatible = "mps,mp9941"},
 	{}
 };
diff --git a/drivers/hwmon/pmbus/mp9945.c b/drivers/hwmon/pmbus/mp9945.c
index f1c9907dca5b..2eb409556c8a 100644
--- a/drivers/hwmon/pmbus/mp9945.c
+++ b/drivers/hwmon/pmbus/mp9945.c
@@ -222,7 +222,7 @@ static const struct i2c_device_id mp9945_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, mp9945_id);
 
-static const struct of_device_id __maybe_unused mp9945_of_match[] = {
+static const struct of_device_id mp9945_of_match[] = {
 	{.compatible = "mps,mp9945"},
 	{.compatible = "mps,mp9946"},
 	{}
@@ -232,7 +232,7 @@ MODULE_DEVICE_TABLE(of, mp9945_of_match);
 static struct i2c_driver mp9945_driver = {
 	.driver = {
 		.name = "mp9945",
-		.of_match_table = of_match_ptr(mp9945_of_match),
+		.of_match_table = mp9945_of_match,
 	},
 	.probe = mp9945_probe,
 	.id_table = mp9945_id,
diff --git a/drivers/hwmon/pmbus/mpq82d00.c b/drivers/hwmon/pmbus/mpq82d00.c
index c8f7b5873e39..4237f3242e24 100644
--- a/drivers/hwmon/pmbus/mpq82d00.c
+++ b/drivers/hwmon/pmbus/mpq82d00.c
@@ -226,7 +226,7 @@ static const struct i2c_device_id mpq82d00_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, mpq82d00_id);
 
-static const struct of_device_id __maybe_unused mpq82d00_of_match[] = {
+static const struct of_device_id mpq82d00_of_match[] = {
 	{.compatible = "mps,mpq82d00"},
 	{}
 };
diff --git a/drivers/hwmon/pmbus/mpq8646.c b/drivers/hwmon/pmbus/mpq8646.c
index 67eea4327138..641c313de3ac 100644
--- a/drivers/hwmon/pmbus/mpq8646.c
+++ b/drivers/hwmon/pmbus/mpq8646.c
@@ -364,7 +364,7 @@ static const struct i2c_device_id mpq8646_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, mpq8646_id);
 
-static const struct of_device_id __maybe_unused mpq8646_of_match[] = {
+static const struct of_device_id mpq8646_of_match[] = {
 	{ .compatible = "mps,mpq8646" },
 	{}
 };
@@ -959,7 +959,7 @@ static void mpq8646_remove(struct i2c_client *client)
 static struct i2c_driver mpq8646_driver = {
 	.driver = {
 		   .name = "mpq8646",
-		   .of_match_table = of_match_ptr(mpq8646_of_match),
+		   .of_match_table = mpq8646_of_match,
 	},
 	.probe = mpq8646_probe,
 	.remove = mpq8646_remove,
diff --git a/drivers/hwmon/pmbus/mpq8785.c b/drivers/hwmon/pmbus/mpq8785.c
index bbde55028290..2409e67cd028 100644
--- a/drivers/hwmon/pmbus/mpq8785.c
+++ b/drivers/hwmon/pmbus/mpq8785.c
@@ -118,7 +118,7 @@ static const struct i2c_device_id mpq8785_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, mpq8785_id);
 
-static const struct of_device_id __maybe_unused mpq8785_of_match[] = {
+static const struct of_device_id mpq8785_of_match[] = {
 	{ .compatible = "mps,mpm3695", .data = (void *)mpm3695 },
 	{ .compatible = "mps,mpm3695-25", .data = (void *)mpm3695_25 },
 	{ .compatible = "mps,mpm82504", .data = (void *)mpm82504 },
@@ -179,7 +179,7 @@ static int mpq8785_probe(struct i2c_client *client)
 static struct i2c_driver mpq8785_driver = {
 	.driver = {
 		   .name = "mpq8785",
-		   .of_match_table = of_match_ptr(mpq8785_of_match),
+		   .of_match_table = mpq8785_of_match,
 	},
 	.probe = mpq8785_probe,
 	.id_table = mpq8785_id,
diff --git a/drivers/hwmon/pmbus/tda38640.c b/drivers/hwmon/pmbus/tda38640.c
index 8e67f3f0add9..ebe501424849 100644
--- a/drivers/hwmon/pmbus/tda38640.c
+++ b/drivers/hwmon/pmbus/tda38640.c
@@ -200,7 +200,7 @@ static const struct i2c_device_id tda38640_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, tda38640_id);
 
-static const struct of_device_id __maybe_unused tda38640_of_match[] = {
+static const struct of_device_id tda38640_of_match[] = {
 	{ .compatible = "infineon,tda38640"},
 	{ },
 };
@@ -210,7 +210,7 @@ MODULE_DEVICE_TABLE(of, tda38640_of_match);
 static struct i2c_driver tda38640_driver = {
 	.driver = {
 		.name = "tda38640",
-		.of_match_table = of_match_ptr(tda38640_of_match),
+		.of_match_table = tda38640_of_match,
 	},
 	.probe = tda38640_probe,
 	.id_table = tda38640_id,
diff --git a/drivers/hwmon/pmbus/tps53679.c b/drivers/hwmon/pmbus/tps53679.c
index e6c5fd630f86..476c260df6c4 100644
--- a/drivers/hwmon/pmbus/tps53679.c
+++ b/drivers/hwmon/pmbus/tps53679.c
@@ -433,7 +433,7 @@ static const struct i2c_device_id tps53679_id[] = {
 
 MODULE_DEVICE_TABLE(i2c, tps53679_id);
 
-static const struct of_device_id __maybe_unused tps53679_of_match[] = {
+static const struct of_device_id tps53679_of_match[] = {
 	{.compatible = "ti,tps53622", .data = (void *)tps53622},
 	{.compatible = "ti,tps53647", .data = (void *)tps53647},
 	{.compatible = "ti,tps53659", .data = (void *)tps53659},
@@ -451,7 +451,7 @@ MODULE_DEVICE_TABLE(of, tps53679_of_match);
 static struct i2c_driver tps53679_driver = {
 	.driver = {
 		.name = "tps53679",
-		.of_match_table = of_match_ptr(tps53679_of_match),
+		.of_match_table = tps53679_of_match,
 	},
 	.probe = tps53679_probe,
 	.id_table = tps53679_id,
diff --git a/drivers/hwmon/pmbus/tps546d24.c b/drivers/hwmon/pmbus/tps546d24.c
index 4222ff355e02..6ae18b88823d 100644
--- a/drivers/hwmon/pmbus/tps546d24.c
+++ b/drivers/hwmon/pmbus/tps546d24.c
@@ -47,7 +47,7 @@ static const struct i2c_device_id tps546d24_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, tps546d24_id);
 
-static const struct of_device_id __maybe_unused tps546d24_of_match[] = {
+static const struct of_device_id tps546d24_of_match[] = {
 	{.compatible = "ti,tps546d24"},
 	{}
 };
@@ -57,7 +57,7 @@ MODULE_DEVICE_TABLE(of, tps546d24_of_match);
 static struct i2c_driver tps546d24_driver = {
 	.driver = {
 		   .name = "tps546d24",
-		   .of_match_table = of_match_ptr(tps546d24_of_match),
+		   .of_match_table = tps546d24_of_match,
 	   },
 	.probe = tps546d24_probe,
 	.id_table = tps546d24_id,
diff --git a/drivers/hwmon/pmbus/ucd9000.c b/drivers/hwmon/pmbus/ucd9000.c
index 511c59af04f5..b8650f76db75 100644
--- a/drivers/hwmon/pmbus/ucd9000.c
+++ b/drivers/hwmon/pmbus/ucd9000.c
@@ -157,7 +157,7 @@ static const struct i2c_device_id ucd9000_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, ucd9000_id);
 
-static const struct of_device_id __maybe_unused ucd9000_of_match[] = {
+static const struct of_device_id ucd9000_of_match[] = {
 	{
 		.compatible = "ti,ucd9000",
 		.data = (void *)ucd9000
@@ -639,7 +639,7 @@ static int ucd9000_probe(struct i2c_client *client)
 static struct i2c_driver ucd9000_driver = {
 	.driver = {
 		.name = "ucd9000",
-		.of_match_table = of_match_ptr(ucd9000_of_match),
+		.of_match_table = ucd9000_of_match,
 	},
 	.probe = ucd9000_probe,
 	.id_table = ucd9000_id,
diff --git a/drivers/hwmon/pmbus/ucd9200.c b/drivers/hwmon/pmbus/ucd9200.c
index c8733faab891..c2a5f9321264 100644
--- a/drivers/hwmon/pmbus/ucd9200.c
+++ b/drivers/hwmon/pmbus/ucd9200.c
@@ -34,7 +34,7 @@ static const struct i2c_device_id ucd9200_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, ucd9200_id);
 
-static const struct of_device_id __maybe_unused ucd9200_of_match[] = {
+static const struct of_device_id ucd9200_of_match[] = {
 	{
 		.compatible = "ti,cd9200",
 		.data = (void *)ucd9200
@@ -197,7 +197,7 @@ static int ucd9200_probe(struct i2c_client *client)
 static struct i2c_driver ucd9200_driver = {
 	.driver = {
 		.name = "ucd9200",
-		.of_match_table = of_match_ptr(ucd9200_of_match),
+		.of_match_table = ucd9200_of_match,
 	},
 	.probe = ucd9200_probe,
 	.id_table = ucd9200_id,
diff --git a/drivers/hwmon/pmbus/xdpe12284.c b/drivers/hwmon/pmbus/xdpe12284.c
index ed93e17ce8d5..b29e60915bed 100644
--- a/drivers/hwmon/pmbus/xdpe12284.c
+++ b/drivers/hwmon/pmbus/xdpe12284.c
@@ -172,7 +172,7 @@ static const struct i2c_device_id xdpe122_id[] = {
 
 MODULE_DEVICE_TABLE(i2c, xdpe122_id);
 
-static const struct of_device_id __maybe_unused xdpe122_of_match[] = {
+static const struct of_device_id xdpe122_of_match[] = {
 	{.compatible = "infineon,xdpe11280"},
 	{.compatible = "infineon,xdpe12254"},
 	{.compatible = "infineon,xdpe12284"},
@@ -183,7 +183,7 @@ MODULE_DEVICE_TABLE(of, xdpe122_of_match);
 static struct i2c_driver xdpe122_driver = {
 	.driver = {
 		.name = "xdpe12284",
-		.of_match_table = of_match_ptr(xdpe122_of_match),
+		.of_match_table = xdpe122_of_match,
 	},
 	.probe = xdpe122_probe,
 	.id_table = xdpe122_id,
diff --git a/drivers/hwmon/pmbus/xdpe152c4.c b/drivers/hwmon/pmbus/xdpe152c4.c
index b557d2971d5f..69579a8b10fe 100644
--- a/drivers/hwmon/pmbus/xdpe152c4.c
+++ b/drivers/hwmon/pmbus/xdpe152c4.c
@@ -51,7 +51,7 @@ static const struct i2c_device_id xdpe152_id[] = {
 
 MODULE_DEVICE_TABLE(i2c, xdpe152_id);
 
-static const struct of_device_id __maybe_unused xdpe152_of_match[] = {
+static const struct of_device_id xdpe152_of_match[] = {
 	{.compatible = "infineon,xdpe152c4"},
 	{.compatible = "infineon,xdpe15284"},
 	{}
@@ -61,7 +61,7 @@ MODULE_DEVICE_TABLE(of, xdpe152_of_match);
 static struct i2c_driver xdpe152_driver = {
 	.driver = {
 		.name = "xdpe152c4",
-		.of_match_table = of_match_ptr(xdpe152_of_match),
+		.of_match_table = xdpe152_of_match,
 	},
 	.probe = xdpe152_probe,
 	.id_table = xdpe152_id,
diff --git a/drivers/hwmon/pmbus/xdpe1a2g7b.c b/drivers/hwmon/pmbus/xdpe1a2g7b.c
index 48f6f8081c4b..cbf99b17d645 100644
--- a/drivers/hwmon/pmbus/xdpe1a2g7b.c
+++ b/drivers/hwmon/pmbus/xdpe1a2g7b.c
@@ -106,7 +106,7 @@ static const struct i2c_device_id xdpe1a2g7b_id[] = {
 
 MODULE_DEVICE_TABLE(i2c, xdpe1a2g7b_id);
 
-static const struct of_device_id __maybe_unused xdpe1a2g7b_of_match[] = {
+static const struct of_device_id xdpe1a2g7b_of_match[] = {
 	{ .compatible = "infineon,xdpe1a2g5b" },
 	{ .compatible = "infineon,xdpe1a2g7b" },
 	{ .compatible = "infineon,xdpe1a2g7c" },
@@ -118,7 +118,7 @@ MODULE_DEVICE_TABLE(of, xdpe1a2g7b_of_match);
 static struct i2c_driver xdpe1a2g7b_driver = {
 	.driver = {
 		.name = "xdpe1a2g7b",
-		.of_match_table = of_match_ptr(xdpe1a2g7b_of_match),
+		.of_match_table = xdpe1a2g7b_of_match,
 	},
 	.probe = xdpe1a2g7b_probe,
 	.id_table = xdpe1a2g7b_id,
diff --git a/drivers/hwmon/pt5161l.c b/drivers/hwmon/pt5161l.c
index 832170fed642..51a8f4bba39f 100644
--- a/drivers/hwmon/pt5161l.c
+++ b/drivers/hwmon/pt5161l.c
@@ -603,13 +603,13 @@ static int pt5161l_probe(struct i2c_client *client)
 	return 0;
 }
 
-static const struct of_device_id __maybe_unused pt5161l_of_match[] = {
+static const struct of_device_id pt5161l_of_match[] = {
 	{ .compatible = "asteralabs,pt5161l" },
 	{},
 };
 MODULE_DEVICE_TABLE(of, pt5161l_of_match);
 
-static const struct acpi_device_id __maybe_unused pt5161l_acpi_match[] = {
+static const struct acpi_device_id pt5161l_acpi_match[] = {
 	{ .id = "PT5161L" },
 	{ }
 };
@@ -625,8 +625,8 @@ static struct i2c_driver pt5161l_driver = {
 	.class = I2C_CLASS_HWMON,
 	.driver = {
 		.name = "pt5161l",
-		.of_match_table = of_match_ptr(pt5161l_of_match),
-		.acpi_match_table = ACPI_PTR(pt5161l_acpi_match),
+		.of_match_table = pt5161l_of_match,
+		.acpi_match_table = pt5161l_acpi_match,
 	},
 	.probe = pt5161l_probe,
 	.id_table = pt5161l_id,
diff --git a/drivers/hwmon/stts751.c b/drivers/hwmon/stts751.c
index 70551027506a..312dae89fbff 100644
--- a/drivers/hwmon/stts751.c
+++ b/drivers/hwmon/stts751.c
@@ -76,7 +76,7 @@ static const struct i2c_device_id stts751_id[] = {
 	{ }
 };
 
-static const struct of_device_id __maybe_unused stts751_of_match[] = {
+static const struct of_device_id stts751_of_match[] = {
 	{ .compatible = "st,stts751" },
 	{ },
 };
@@ -820,7 +820,7 @@ static struct i2c_driver stts751_driver = {
 	.class		= I2C_CLASS_HWMON,
 	.driver = {
 		.name	= DEVNAME,
-		.of_match_table = of_match_ptr(stts751_of_match),
+		.of_match_table = stts751_of_match,
 	},
 	.probe		= stts751_probe,
 	.id_table	= stts751_id,
diff --git a/drivers/hwmon/tmp103.c b/drivers/hwmon/tmp103.c
index f13d24767575..f77ee2bfb0cd 100644
--- a/drivers/hwmon/tmp103.c
+++ b/drivers/hwmon/tmp103.c
@@ -199,7 +199,7 @@ static const struct i2c_device_id tmp103_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, tmp103_id);
 
-static const struct of_device_id __maybe_unused tmp103_of_match[] = {
+static const struct of_device_id tmp103_of_match[] = {
 	{ .compatible = "ti,tmp103" },
 	{ },
 };
@@ -208,7 +208,7 @@ MODULE_DEVICE_TABLE(of, tmp103_of_match);
 static struct i2c_driver tmp103_driver = {
 	.driver = {
 		.name	= "tmp103",
-		.of_match_table = of_match_ptr(tmp103_of_match),
+		.of_match_table = tmp103_of_match,
 		.pm	= pm_sleep_ptr(&tmp103_dev_pm_ops),
 	},
 	.probe		= tmp103_probe,
diff --git a/drivers/hwmon/tmp401.c b/drivers/hwmon/tmp401.c
index 7b645d982c9a..44a165512264 100644
--- a/drivers/hwmon/tmp401.c
+++ b/drivers/hwmon/tmp401.c
@@ -771,7 +771,7 @@ static int tmp401_probe(struct i2c_client *client)
 	return 0;
 }
 
-static const struct of_device_id __maybe_unused tmp4xx_of_match[] = {
+static const struct of_device_id tmp4xx_of_match[] = {
 	{ .compatible = "ti,tmp401", },
 	{ .compatible = "ti,tmp411", },
 	{ .compatible = "ti,tmp431", },
@@ -785,7 +785,7 @@ static struct i2c_driver tmp401_driver = {
 	.class		= I2C_CLASS_HWMON,
 	.driver = {
 		.name	= "tmp401",
-		.of_match_table = of_match_ptr(tmp4xx_of_match),
+		.of_match_table = tmp4xx_of_match,
 	},
 	.probe		= tmp401_probe,
 	.id_table	= tmp401_id,
diff --git a/drivers/hwmon/tmp421.c b/drivers/hwmon/tmp421.c
index 2020aba691d7..2393cf3411bc 100644
--- a/drivers/hwmon/tmp421.c
+++ b/drivers/hwmon/tmp421.c
@@ -65,7 +65,7 @@ static const struct i2c_device_id tmp421_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, tmp421_id);
 
-static const struct of_device_id __maybe_unused tmp421_of_match[] = {
+static const struct of_device_id tmp421_of_match[] = {
 	{
 		.compatible = "ti,tmp421",
 		.data = (void *)2
@@ -468,7 +468,7 @@ static struct i2c_driver tmp421_driver = {
 	.class = I2C_CLASS_HWMON,
 	.driver = {
 		.name	= "tmp421",
-		.of_match_table = of_match_ptr(tmp421_of_match),
+		.of_match_table = tmp421_of_match,
 	},
 	.probe = tmp421_probe,
 	.id_table = tmp421_id,
diff --git a/drivers/hwmon/tmp464.c b/drivers/hwmon/tmp464.c
index cf26cec6a5ab..b227fef2c896 100644
--- a/drivers/hwmon/tmp464.c
+++ b/drivers/hwmon/tmp464.c
@@ -72,7 +72,7 @@ static const struct i2c_device_id tmp464_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, tmp464_id);
 
-static const struct of_device_id __maybe_unused tmp464_of_match[] = {
+static const struct of_device_id tmp464_of_match[] = {
 	{
 		.compatible = "ti,tmp464",
 		.data = (void *)TMP464_NUM_CHANNELS
@@ -680,7 +680,7 @@ static struct i2c_driver tmp464_driver = {
 	.class = I2C_CLASS_HWMON,
 	.driver = {
 		.name	= "tmp464",
-		.of_match_table = of_match_ptr(tmp464_of_match),
+		.of_match_table = tmp464_of_match,
 	},
 	.probe = tmp464_probe,
 	.id_table = tmp464_id,
diff --git a/drivers/hwmon/tps23861.c b/drivers/hwmon/tps23861.c
index 6b31c9284fb8..7c90baa4f573 100644
--- a/drivers/hwmon/tps23861.c
+++ b/drivers/hwmon/tps23861.c
@@ -548,7 +548,7 @@ static int tps23861_probe(struct i2c_client *client)
 	return 0;
 }
 
-static const struct of_device_id __maybe_unused tps23861_of_match[] = {
+static const struct of_device_id tps23861_of_match[] = {
 	{ .compatible = "ti,tps23861", },
 	{ },
 };
@@ -558,7 +558,7 @@ static struct i2c_driver tps23861_driver = {
 	.probe			= tps23861_probe,
 	.driver = {
 		.name		= "tps23861",
-		.of_match_table	= of_match_ptr(tps23861_of_match),
+		.of_match_table	= tps23861_of_match,
 	},
 };
 module_i2c_driver(tps23861_driver);
diff --git a/drivers/hwmon/tsc1641.c b/drivers/hwmon/tsc1641.c
index 7dd298cc7404..a27f8ad2ac22 100644
--- a/drivers/hwmon/tsc1641.c
+++ b/drivers/hwmon/tsc1641.c
@@ -726,7 +726,7 @@ static const struct i2c_device_id tsc1641_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, tsc1641_id);
 
-static const struct of_device_id __maybe_unused tsc1641_of_match[] = {
+static const struct of_device_id tsc1641_of_match[] = {
 	{ .compatible = "st,tsc1641" },
 	{ },
 };
@@ -735,7 +735,7 @@ MODULE_DEVICE_TABLE(of, tsc1641_of_match);
 static struct i2c_driver tsc1641_driver = {
 	.driver = {
 		.name = "tsc1641",
-		.of_match_table = of_match_ptr(tsc1641_of_match),
+		.of_match_table = tsc1641_of_match,
 	},
 	.probe = tsc1641_probe,
 	.id_table = tsc1641_id,
diff --git a/drivers/hwmon/w83773g.c b/drivers/hwmon/w83773g.c
index 54224dac10ae..61e6df374d71 100644
--- a/drivers/hwmon/w83773g.c
+++ b/drivers/hwmon/w83773g.c
@@ -40,7 +40,7 @@ static const struct i2c_device_id w83773_id[] = {
 
 MODULE_DEVICE_TABLE(i2c, w83773_id);
 
-static const struct of_device_id __maybe_unused w83773_of_match[] = {
+static const struct of_device_id w83773_of_match[] = {
 	{
 		.compatible = "nuvoton,w83773g"
 	},
@@ -292,7 +292,7 @@ static int w83773_probe(struct i2c_client *client)
 static struct i2c_driver w83773_driver = {
 	.driver = {
 		.name	= "w83773g",
-		.of_match_table = of_match_ptr(w83773_of_match),
+		.of_match_table = w83773_of_match,
 	},
 	.probe = w83773_probe,
 	.id_table = w83773_id,
-- 
2.53.0

