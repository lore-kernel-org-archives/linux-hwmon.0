Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607766;
	b=qLlYVbNEqRp98IAIx31aJTBYxpoxYnskyIe8qu1LmD9AuJfgUKNJxuNtFoHYZUT/zajA
	 l8TIp8NmEcjN5sCYDGYO/NAtDCH214YAM6nahu+4teSkdTlq621xzIKYR6uHpjKJQwaJ2
	 P79KYtxw2y/MHX4v4+zGvZvCNJrn9njitBiFV+RsvJKBHxIEYENzQBGFUgyk5MHkcCtYU
	 taqqqg1fb/dLFhC3R67RPSd9k5U37niKC5Pe8t7D+kAS2+PvVhUfKqUXeM3ouAELWm4rh
	 jHVTofFtTJ6t+4b4QRzBTQzf2pDHedIiHDCUpGOtpwbq/mGFQ1NGoZqhaTxU8mPMQRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=lKi8XU2XW42nNSAuq2kXtiu7QQF77it8la7h+dJzXiE=;
	b=sXSzN9TxlkqnKvvSYKUT1iqxDAE7vRe8ZGdRjTh5gRDPkPwliQdPwCxTkw0F+ZmiUHds
	 DjAML1o+Ca4I8YvNmL2pug4Sr2cZo3MrHoPhIoJBPoOiR4Ol4PNW61eSWl6kJTkyRBMd2
	 Dz8Meog66qiMKU0gknB0rYt0IZsq5iwLNi/pF8t38k4aZd/t0HFIrnSsEshgKKTmUzuPD
	 VVUserAkZ50oRedz8aJgkhAH1kHC58BOBmqsHfQ+E3uNJ6DrJUmPqfRaYhgbrtW16HXbU
	 0bj/MupgPmXQQS+B6E0klYoBUEEn76gtvySkFRKXEC6zFuwjeBP8aL4+MgCsI5vWb1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bPnLt1iR;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72DA6606A681
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 15:29:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72DA6606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bPnLt1iR
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso19548935e9.1
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 07:29:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797607764; x=1798212564; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lKi8XU2XW42nNSAuq2kXtiu7QQF77it8la7h+dJzXiE=;
        b=bPnLt1iRnzc8+QjV5byFnlOFNU+l2F2UEtXIh0VEsbugGk+aPBHuivNk9GvPZbL7tC
         Z7IzvReabGY63NRN2REhn7R9SJFwDeTvjBzTPEQXmUthaIwMmMVE6D8Luiwb97+Ba6aj
         0Gtm6cqef7hrixudz79Ag1sxSZXLfGNt0rElEWfpOb77azt04ORmz3THEYH8XjGtqZQz
         DhJq460GJ00ujGIHEQNCS14Ee+Xj5hGau1VQwnQOAungDIVdu7tt3TBl1mG/SZUYVUrn
         pID0rlXFPu7zlmjCWhpuYRZtLmFAcmJHg8aR6nHENH1mZf4tw5e/tOGiTIEszfgVJJDm
         GbBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607764; x=1798212564;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lKi8XU2XW42nNSAuq2kXtiu7QQF77it8la7h+dJzXiE=;
        b=JXKHwORg0fsW2mbgtZavGOIpcnXUgli74atbAVhEGL3s8jnZHFmsw19YwaQncEE132
         scds2RC+jrpTXK+DZVoYypmQS7kIr627ozYMSKi2ZcwIgZeJTRfE98Grwms5TpG+77KW
         xmt+J2D0bqL++EMMXRu7GgDFJgVHtRtzF14Q8Kgjw6tT3AumB0eKWyhOqczxXnMrLJ3U
         TgWWKy7Xi7bFAzmBnq4z9BxbOref2jpWKNtfnQPke7bPKaIjlQAegMTX8hEBqhwnbVPp
         7BVaSFO+WnIUMEGK6BzpSJrHO7kga1Zp8XtOzWQ/o8Q6BcHaq830ewt/owfhe87CtQYc
         sUSQ==
X-Forwarded-Encrypted: i=1; AL+hErGSNZwU3PvI16IcT5DI80fpLYhpC45kty+3/j9aArKGaMJsI6v5/LfbIxK/QCsZIAepX0t61yARUaZOTA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFL1e5o22vWz0uPQLluj8eUUZe6EEwWFiz4YzMPjIoA1gmZg4Fi
	GHa37ZtQwgTVo81wb37qY4VuUAHP4AZgOcLB0G79a9iTh3692Wonor4/t4Y7Z6+r0+s=
X-Gm-Gg: AZFdTZc7CkmNy/GuAjPUQmtj7UKVlGQDWuWImLz7rL0WgnwbX37BJwl8J5V12OtNeqj
	rgSH6VC1YEpa8MUN5XMnG6M1BpEXaZBbjLaW/RNp32PyuF8q4Yi3ORFDAXNI0RvB7SAqMLSHsKW
	uAlds2N/54uQY8uvtPgIemZE/cMYmLG92C+8M3iFVAPlKMXe/gdR7NegTrB96jft5z16DH4cvmY
	10qSL1WZjzSEJ8FncauRrTkMD33EHXe9KZy8WjKBHMYujKlHS7HBIFrd0/eX7ds2fzKn25O/8Ox
	OVHHGcDlkz45EnjjdrheELdc10QZASyR08kL/QpiSxe3bz3JD7WSYqLs+n0sBeGiDoh1XFnUA19
	z47oXfJr0KhYIdo1cFOmymKlE0ckuXMOOxy03rQICyZYppepwOH4EmExVNUHh8gbSxSu3cKhQ3R
	x33Ikht2lN0163kuDl709OhBLbAHF7cLjPrPnhuuGLKhowf+nqwSsGXUinC6H9ykpkTIRQqseAr
	ibv+xIrOYmBC0+cMhg8OhyL7L6JeZaZY5GztX+HMQD6ElOhr+kNWnZdYebdf2irFcPyr/awIdGh
	Qv0N+DUeK5Y94kkb9U8y1IG2ACYbMwQhWyq33QI5okDNS1KuR63MZbu+08aYLMdOHlO1AeZ4gd9
	WY4XfRw+ETMRJa9y8wmWsb6DVQYT97AgtfeWJnw==
X-Received: by 2002:a05:600c:4ecd:b0:4bd:97b3:51e6 with SMTP id 5b1f17b1804b1-4bda5f74e1bmr42648025e9.35.1797607763837;
        Fri, 18 Dec 2026 07:29:23 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ed325d63a4sm6136858f8f.29.2026.12.18.07.29.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:29:23 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Colin Huang <u8813345@gmail.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH 06/20] hwmon: (pmbus/e50sn12051) Drop unused assignment of i2c_device_id driver data
Date: Fri, 18 Dec 2026 16:28:02 +0100
Message-ID:  <69eb4c58acfc2869dcc6d5fc7836127f85a8324f.1797606280.git.u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1067; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=Xv5kK1SrkJHYckx3nPDI4kIZA7WxOmAXiTH7oTxk3sw=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrJVEUQDnYk6a13/TD79TtWUCcdovncf4BZyaiD zRUVXuggnuJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayVRFAAKCRCPgPtYfRL+ TvvFB/wI70zVhuNVjwmfSNuf7nl5UXfO+3RjWAM4LtrVBPyFr4mV7EocLTGfdh4elnYz62b/CUl TMiDvi/wHKl5yVjvdRX6/inTDrJ7c0EvbUj71JJ1FP5FZROx8Bq93lAuLsOA5K9El42Lm5kj92f UAZBSy5o28YyWqIrDIQ2rPYK9k4ML2rzx0QChNp+1KwnaFA0T2r0ARsw8IjGabMXjMo/LIbia6h U+70XhnXTC4ic7Fx5lHl3mM7gLgmYMVArOs4uEa9Ndd4ZAByBTb2IHxGquIGJ8sjWcVwmKXVYUF xh1Ur2q9uP9ZzPEpL4PjKObs9iHjoG9mLvn8/OmI5P1HZiiu
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

The driver explicitly sets the .driver_data member of struct
i2c_device_id to zero without relying on that value. Drop this unused
assignment.

While touching that array, use a designated initializer for .name and
fix the coding style to a more common variant.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/hwmon/pmbus/e50sn12051.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/pmbus/e50sn12051.c b/drivers/hwmon/pmbus/e50sn12051.c
index abad39bdbd37..cfbbf021bb1c 100644
--- a/drivers/hwmon/pmbus/e50sn12051.c
+++ b/drivers/hwmon/pmbus/e50sn12051.c
@@ -19,7 +19,10 @@ static struct pmbus_driver_info e50sn12051_info = {
 		   PMBUS_HAVE_TEMP | PMBUS_HAVE_STATUS_TEMP,
 };
 
-static const struct i2c_device_id e50sn12051_id[] = { { "e50sn12051", 0 }, {} };
+static const struct i2c_device_id e50sn12051_id[] = {
+	{ .name = "e50sn12051" },
+	{ }
+};
 MODULE_DEVICE_TABLE(i2c, e50sn12051_id);
 
 static const struct of_device_id e50sn12051_of_match[] = {
-- 
2.53.0

