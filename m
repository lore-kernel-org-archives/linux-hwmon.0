Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607778;
	b=cK/4pTGGFncY0TBre2FHBoEZUbLtuTn730OA3F23cZYOxNWNseWmdztc9zXikAQUE1B0
	 2TFgOLHTm4lurpmwN7XxkZMmORrV4aRTEPlFuzsvmOa+LLXsYUbCv6ANtn6Zj5JvXr7nw
	 38HavLZRiPYzihW05Kl17dzx1err2OLJwtEV70SeJMAAQg1RJOnMlZ6aGFNtTcZkbW/n+
	 68HsVqTkSqcGV9yExk2xYsyUrOQho9BwzEczk8MWaRhWWe1x9uRw/webMDWqezndERQgN
	 7N5pyMyutFRILse+vIg7dgi3FPIQ9tPyOwa1CQsZ6Xc+TYoo8DCKXoOhQW+N6cHN7TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=0eZZM0RB7cM8fF1bOfn8xy0IHgidz28WlPz6GqWhr0Y=;
	b=JKGrlFW1AyV0slr4j5bkSwQSUIXQz1RwoADSrWmCtW6JhyPA89n8LfX3kmavZ/a98NFt
	 JHq//IBFfXumdt4rwOBNOEW83eJvJLouEcWkZC6+1NIzyDGEx+Yv/gmoaoC+JAA9dpZ0m
	 yetfE3+0w8lISPivG4zftv7cRjOeXdusvl2t0Ibv6jGwJmGpe6JjpaGfdxibTsNKqPdOJ
	 +maKXq+gsqB7LienNeEAPoBWxv7aTp5P1k/Ta7pgFY+ITINWyNj7HI4gG0BkKdYqL/7Dl
	 CWpGBgoEtrK5RjXf9oEZZeBqn3zNjkycDX0Na8rFULZkVBy7THwYYcl7Pwb8M8HOZMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=T8ki4EL+;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332CF606A688
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 15:29:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 332CF606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=T8ki4EL+
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so7714675e9.1
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 07:29:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797607777; x=1798212577; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0eZZM0RB7cM8fF1bOfn8xy0IHgidz28WlPz6GqWhr0Y=;
        b=T8ki4EL+1hXC5JgS2NK6HtO/qWvR3NSQ6hGTkuNmtKK32tph69yqUowGUgnPa4PE9J
         a1HwVZ12UGsLdU+ZN72el/wmT91Sibiu14387D0ASrbI3cupYF8Te1/7dUUD+wKkV/Xk
         iRt3p+C+ecsLhxw2y5Qg5VTLVMI6Z4NBK1iB3wkWi3E2p4jaaqEUvU8xLOISNKKQHkop
         zyf2pzyzmcYyGusL4y8hJ5BjTZSBZHFTHGlSQ1tMb5yfR+O4WbV5ED/RhpnppPB0GB9B
         vW+m4D10gu7Gruh9UElL828S/3dBJvSfF8f/CE9p8/PDS9a7lOeMNS5guH8kdUOJnkLq
         Iavg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607777; x=1798212577;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0eZZM0RB7cM8fF1bOfn8xy0IHgidz28WlPz6GqWhr0Y=;
        b=DBvNmlYOR7quatd25ik9GRMd/s4bChOB3wVxF7clXMQuoXC33t6VfNPx4z/fdC/FI5
         PuYe4HVJY0P8b/f2aSFx65qt5aHvUTvJImyNCgYIOHPy1hZGrb8Z1jQsrBCQJSahcv7B
         jyqanTkz6QsiOL/giHynEAk3Uv0co9VWIkJhImZyU66jzvDNoV3c569NbdsKyUbwSan/
         EwPwM8Fe9rD6c98SX2o6tiTJeiCBHtHHCTw0QokcbKfpRXslIUS5HvLTwOyQMLbdyoZs
         NAHpnkMjAaQtM6jlYzAY8xawIS9FI+foSN8D/RYLH6gE5aLS1GnR+LYSnczewxKc8sH0
         sMKg==
X-Forwarded-Encrypted: i=1; AL+hErHbAuobhEDqKv4I2PRpVHZu4RoN6IUmVmQGVuReBRviA2oAYSilF8ownzW5PmKSWvO1IM1GP5Ucs06wIw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFtAEPxFeRrTutYLoJf+rWAwO06QDKYx9O0w441B7T/ObVNUMIa
	1pYQ61M8UsOWRMxmt4i6e4kzCNMJiBTbNV02GtEeWD36QFsSewDCmFVexTXyGO8DiJA=
X-Gm-Gg: AZFdTZc1eiel4LlyFyImolDCaA9poEmgSPMcTgLJFJbLzKsaXMARO0mewG40YTDVxCz
	2cSoZpfCEHY/mUdsA7x/yoZm4jUJ1DhqUjt6J8Ezl09iAjcUMlGXBR6LWHZNUskicbSPswxMQzf
	EowcshKXbL/zGdIf1c3xoMIkCZnHD46FBmzofJzqgpf7XQIVNNlwijjqaOUNKfgb1y3z+/IJOVM
	dHqStWY2r1AvuL70YIYI/LWXnBsZe/mvdFMQ+62ZncEbMVbxytH1sHuk/aWZJXRCyPfvzFL50in
	KQ/zYXKYK/GCwMcre+H1p+gzsEhInLUv3iC3TdGeVPafPpalRhXgAtWb5O2fKYVKMsVzCYr6RjC
	MoCmPEbnL4iX2xMSWzZIpjKDpO0DbRu0oCvitQcVbEnXmYsbN2WmlwE6jZXmen7X9b278p6gGP0
	X+96rY5LXEYUKjB5rdsvlw+/+YA5XSlwvPyH0e3E65IFE25TwLjJvsnLZB1/2w/k6BtvAwI6KHi
	xH7/0uzgSGmxwaY51LQ5CMR79duU9eWFOC73V66IPn9NYObrSveeSGHYPxhFF7V06cRTzEs+eSu
	F6fXp8PWWZ8QGYns4Ggo9TQSdKgWUoITN+DM6dQP4r4/gSwVxTyjUm25Saf4pY1bUrBCg3bW2nY
	cL7L8WBWej6z4WJd7cw4mCrds27fPhFliU89qBGfLy4CPHPufPgL62qrUQNA=
X-Received: by 2002:a05:600c:46ca:b0:4bd:8348:62c1 with SMTP id 5b1f17b1804b1-4bdaddf8e81mr5353495e9.15.1797607776704;
        Fri, 18 Dec 2026 07:29:36 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2b75d5sm2359745e9.9.2026.12.18.07.29.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:29:36 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Benedikt Niedermayr <benedikt.niedermayr@siemens.com>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH 13/20] hwmon: (simatic-ipc-ec-sensors) Use designated initializer for acpi_device_id array
Date: Fri, 18 Dec 2026 16:28:09 +0100
Message-ID:  <2951eb1af951e80f40fabaff5e333c30092e0a13.1797606280.git.u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=789; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=C0uzj/JJj0P/0jpSMpfsDBLhZl5xYwd0LazWRJwjyRI=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrJVEqcY36wdYdU3wxqs7lIMdfPUS0cRRAtZoLO zNYJzvLN1SJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayVRKgAKCRCPgPtYfRL+ Tt55CACwZrMAbYTt/pP1XetyD6aktnt+BAFwaRd0MOitimgPbc0GLwbryuQkXWQUwq/v3B7vgKK HK19CUZmdITFFgxr4ubB6+kN528b/oxYtcOZ8ZrmsI5xH4A6Jwhcxl4nb7EFU0vGdL4UhSvEOZc yHuzO3OEbJJgBuNH3ej4a04ub+ye6FKZMvz+fc37Pv04iwe82JqTNwexJey2znLUCTvtwZuwsib xR1MA66zgWSZN7zLm0R7JscVqDSIN1MVG2PkSKEWpVlVQrGGSe3jc4O4u5WB4HdCgVlCrWdL9wA XP8Lm2Paz4ch0auoDjS2lADGQGqWcELqhm9IJO3R91BXtd/Z
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Named initializers are easier to read and more robust to changes of the
struct definition.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/hwmon/simatic-ipc-ec-sensors.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/simatic-ipc-ec-sensors.c b/drivers/hwmon/simatic-ipc-ec-sensors.c
index e89d36ab8417..18970ee01e80 100644
--- a/drivers/hwmon/simatic-ipc-ec-sensors.c
+++ b/drivers/hwmon/simatic-ipc-ec-sensors.c
@@ -556,8 +556,8 @@ static int simatic_ipc_ec_probe(struct platform_device *pdev)
 }
 
 static const struct acpi_device_id simatic_ipc_ec_sensors_ids[] = {
-	{SIEMENS_HWMON_HID},
-	{SIEMENS_FAN_HID},
+	{ .id = SIEMENS_HWMON_HID },
+	{ .id = SIEMENS_FAN_HID },
 	{}
 };
 
-- 
2.53.0

