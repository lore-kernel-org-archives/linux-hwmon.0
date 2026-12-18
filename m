Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607790;
	b=3R5D0QnHWJnOC7ctNFHMAD32V7dqzYeJJ/YnFR8FkTbbSiW0SWDWXoJcrB1SkeXWGBta
	 IzKg8XS/UwMRwHu9eBPzQGjrI17F/ibvr7LDibG4o+II8INaIMiuhkOuCRc4kZ1zxEhPA
	 IGFwvlSPQS7y+lg6ckR0wCYjj3lyEZIXsPHTD86UoA8HM3pUX4Q4S42yWOz0JltF0vlZh
	 RP9o+y0Y41uKu0JUmsxBWqVZXDB6ORcI1eMof52s3o/MV8i0YVzR5x8WEctPmQ9vBTW8V
	 Hcdm47WpglOP9DHU3fWbzWWYU6ET3mLqUnJqKbXxQuCpohVnrztQau/IKKzBIqC+1Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=ti1jWguI3UHLlDH7MjH6AsrS1qILQnzZxtXh55jHVJo=;
	b=XzWk3D8RKnb6yP5UOm+zJvsEb6GjkHRs1x14P3N3efGyZ5efB7pI7jnv3y0ydJrR8GAJ
	 SEOZzDTq3QvSgpZ9L2yrl7c1X9p5T6nZOYySZv3OlNNBgaYimOg7rLJLLcNIBTPLIU6UX
	 H9o4LoFgSXJMP+/O2H8dj0Byt6gktG5wEZgxOADWt/WXVHYO0FJk2nOg7cQUzo64YVUWI
	 IweyBoLm+71mYfBirAwa/rYB9UR1phAtMa5VaS3EJdSjRHEG4PyW26mp/2iKoHgFWzwZy
	 g9LfFMvBYdVpN3ENzcxRZXJTZS6yJxWNc8T4XCGdogxIweIcXCpKpuWB7raRuzKlI4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nOg8GP2b;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A2D606A686
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 15:29:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0A2D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nOg8GP2b
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso1359786f8f.1
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 07:29:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797607786; x=1798212586; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ti1jWguI3UHLlDH7MjH6AsrS1qILQnzZxtXh55jHVJo=;
        b=nOg8GP2bLOCSh6xbg/Btj1ZqenN++Lisr6Y4/almtMoGATOISdqEz2A3MgeATQdPnC
         vckCLF0mwrSKTDal049XxjG5hGOuQRVS+MX9/YK8q3IeLhM8JZx6vBGEwJnHASk/T8gN
         wKn9rNA4NNuxzuAdb7UqjGmDMAXy/u9exw2fiAUK9xHwpiTrhrzvuFQDjvXe2SoGjSrg
         HOuD1xM3h0nyEj/Brk+9Ri/FapyvLFooWPMpKwremITl2dVff4bSX4OzTRD9KoTJ/WYp
         CCXqBQPb3i5z/8k1aAXUQwGUsJWmCpdZphFt0qxMNIjsQ7RjaGuW+qGRDXTWjNkOkiEw
         4/xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607786; x=1798212586;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ti1jWguI3UHLlDH7MjH6AsrS1qILQnzZxtXh55jHVJo=;
        b=ciZDbTOGMziqhls3BTgYkXOM414ll+vdyIo4Q8VIPmaGv4f7MfA1tbfHpx+uxkItJf
         fZ1ioTcOmMwQkpL6y/EXy0BDtmT8XHQ7WynrKAeyzz+zcl6th7Ma9pcPus8HCrQ3DSjS
         tF+XCnh7xOd+HzCrVhwLUTLORa9e5Ah0yP/6K59FUAOV1ZKFuiKxgyGKs+39CghAzk7f
         zdUcGf3zu232UiEbciweZ/CTzqjwQ7jwoMn790/X9KaTqFteGDaoWmujs59Ra0IcBp/s
         1RoLl6vpO6DmkJzAonJdO50LUqKyZ1PhyNQUkcIPTPDwVod7elExJM3Et7ngiF7/U+uc
         0Nzg==
X-Gm-Message-State: AB4q+uEbH75FGY/TeuQ4RQ1LC8lVC8QeAqg1z+wwTe+uuaYIqrx9L2qo
	okWYIYt0GVoUvCb5eImPOzlmcz/mVwg0GU3GDwNZmgp+3Y0jP/smy28h8YSkFsGCzqg=
X-Gm-Gg: AZFdTZeiZhah9SOX9uSuUVzbIkuZcYhPWomeWmrEbzp4VMAt4ymwRO0EYJ16BOPbT1Y
	70SoH7xm/OoRIYR4uyKVzIPnGr/ta3GmeZLInhvT7lnkf2khWGZXbN+q8r23QkFq8oxERs0vTEz
	HCyrHUjwBlrcMrNSo8JOlkNsa0wDlQBxWiPe80FTyHK2Z8/WLMQSVfVwlKv+5fANSBZRkeQlbZc
	rmBsueetPOGXfJK0UjD63YYpE5Wjr2TH+bN1yoFAWAqD9CMiZgFzfjgZlZR97+4PoDDHui/rzGE
	3VkKZh69oEcv5a+La96wfTsOgRlb/7k/35bYR0DUy3lmolf6gpy1epWJOwjaS6EeXK2OgaCeNfn
	KPHkOYF2jPLydOg4yA5qAoULD1xzJ3zWVDlBjb15NAREJ5J9PL81cbRvjjS0T+Og4dpWGjO5b+L
	4YQVh8KOz18W522U0iIwTgZsPWLI5anUe61hIFVI0oWjghOlcMrKj2JWVaG4gw7lepDQU6FBxTS
	ItuVAZItdefy1ZEIKpOwzHtrqxD5nH8qHHXRdN0UvepuhOSgtXwls88AyXLJnhZwZsIP5P2hs/n
	0iS2393SapAkJ1JIvfbaVe18F7986+v1BSdC9WLin6y1yr3ZIq2Q0iMIVKVtLZU4zQLyGBdfycA
	EK1cU9gKxlUy9g1JGZxm/+B0Z1MQhagdkxVZe1Q==
X-Received: by 2002:a5d:6f0f:0:b0:4ee:5c3:98e6 with SMTP id ffacd0b85a97d-4ee05c39907mr3032471f8f.33.1797607785931;
        Fri, 18 Dec 2026 07:29:45 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c6f2sm19311961f8f.27.2026.12.18.07.29.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:29:45 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org
Subject: [PATCH 18/20] hwmon: Use designated initializers for spi_device_id arrays
Date: Fri, 18 Dec 2026 16:28:14 +0100
Message-ID:  <de42f6579555261d4575bd999509e2d5ed2350fc.1797606280.git.u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3233; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=imeM7qNgPTUyv71q/ScNEh4D2b/+QOWY58lbIjuXvjY=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrJVE5NZ5lXahC50xsYVLzbxell54esGY3FCVkH c1wSKWy/hKJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayVROQAKCRCPgPtYfRL+ TrgJB/0TNXcOpGoBHytt+MfHbeEkM1pyA5q/Io85tTkSCs2kzvMTQQakiniCHJ68wU1uTamnTLj tNrx56fTm0VbBVP+uc6gdX8XouYR0oyOwrbNINyIDgUomE7gvbMXrNHif7PH6lU8R4i74nGJACs 0oKBnHfHGOdky/C/Uu3HUbI6ZVrcIaWEqvuEkfPToBaiGoOf9MaVADbcmVDBddNdf+5Wi3QucEH XmuVTQMmB86DJGX54GV1BmV7L//M6O4oNXaWO7Gve96nRkW6lrL3UGZJvLNgqPTJtVnqXO+/xGO PlQH3G0/+8c+MiCOE5J8qunvUN0d9wEcedf4809JLOVNEnZJ
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Named initializers are easier to read and more robust to changes of the
struct definition. This robustness is relevant for a planned change to
struct spi_device_id replacing .driver_data by an anonymous union.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/hwmon/ad7314.c  |  6 +++---
 drivers/hwmon/adcxx.c   |  8 ++++----
 drivers/hwmon/lm70.c    | 12 ++++++------
 drivers/hwmon/max1111.c |  8 ++++----
 4 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/drivers/hwmon/ad7314.c b/drivers/hwmon/ad7314.c
index efb2b6b8c9b4..b8bce8b69aa0 100644
--- a/drivers/hwmon/ad7314.c
+++ b/drivers/hwmon/ad7314.c
@@ -122,9 +122,9 @@ static int ad7314_probe(struct spi_device *spi_dev)
 }
 
 static const struct spi_device_id ad7314_id[] = {
-	{ "adt7301", adt7301 },
-	{ "adt7302", adt7302 },
-	{ "ad7314", ad7314 },
+	{ .name = "adt7301", .driver_data = adt7301 },
+	{ .name = "adt7302", .driver_data = adt7302 },
+	{ .name = "ad7314", .driver_data = ad7314 },
 	{ }
 };
 MODULE_DEVICE_TABLE(spi, ad7314_id);
diff --git a/drivers/hwmon/adcxx.c b/drivers/hwmon/adcxx.c
index db00b88e01a5..d5fb2a51bd7b 100644
--- a/drivers/hwmon/adcxx.c
+++ b/drivers/hwmon/adcxx.c
@@ -207,10 +207,10 @@ static void adcxx_remove(struct spi_device *spi)
 }
 
 static const struct spi_device_id adcxx_ids[] = {
-	{ "adcxx1s", 1 },
-	{ "adcxx2s", 2 },
-	{ "adcxx4s", 4 },
-	{ "adcxx8s", 8 },
+	{ .name = "adcxx1s", .driver_data = 1 },
+	{ .name = "adcxx2s", .driver_data = 2 },
+	{ .name = "adcxx4s", .driver_data = 4 },
+	{ .name = "adcxx8s", .driver_data = 8 },
 	{ },
 };
 MODULE_DEVICE_TABLE(spi, adcxx_ids);
diff --git a/drivers/hwmon/lm70.c b/drivers/hwmon/lm70.c
index 66e332c3a0f6..c3eb415ce464 100644
--- a/drivers/hwmon/lm70.c
+++ b/drivers/hwmon/lm70.c
@@ -191,12 +191,12 @@ static int lm70_probe(struct spi_device *spi)
 }
 
 static const struct spi_device_id lm70_ids[] = {
-	{ "lm70",   LM70_CHIP_LM70 },
-	{ "tmp121", LM70_CHIP_TMP121 },
-	{ "tmp122", LM70_CHIP_TMP122 },
-	{ "tmp125", LM70_CHIP_TMP125 },
-	{ "lm71",   LM70_CHIP_LM71 },
-	{ "lm74",   LM70_CHIP_LM74 },
+	{ .name = "lm70",   .driver_data = LM70_CHIP_LM70 },
+	{ .name = "tmp121", .driver_data = LM70_CHIP_TMP121 },
+	{ .name = "tmp122", .driver_data = LM70_CHIP_TMP122 },
+	{ .name = "tmp125", .driver_data = LM70_CHIP_TMP125 },
+	{ .name = "lm71",   .driver_data = LM70_CHIP_LM71 },
+	{ .name = "lm74",   .driver_data = LM70_CHIP_LM74 },
 	{ },
 };
 MODULE_DEVICE_TABLE(spi, lm70_ids);
diff --git a/drivers/hwmon/max1111.c b/drivers/hwmon/max1111.c
index a2658db7628d..a3c5f335abc8 100644
--- a/drivers/hwmon/max1111.c
+++ b/drivers/hwmon/max1111.c
@@ -269,10 +269,10 @@ static void max1111_remove(struct spi_device *spi)
 }
 
 static const struct spi_device_id max1111_ids[] = {
-	{ "max1110", max1110 },
-	{ "max1111", max1111 },
-	{ "max1112", max1112 },
-	{ "max1113", max1113 },
+	{ .name = "max1110", .driver_data = max1110 },
+	{ .name = "max1111", .driver_data = max1111 },
+	{ .name = "max1112", .driver_data = max1112 },
+	{ .name = "max1113", .driver_data = max1113 },
 	{ },
 };
 MODULE_DEVICE_TABLE(spi, max1111_ids);
-- 
2.53.0

