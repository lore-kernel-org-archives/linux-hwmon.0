Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607770;
	b=JiZNEsBSt+rw35s58QjNGPXHBwlHVEfHYXyaq0FetK2B6fil2h77JL87J/5guhvfNlsS
	 dImclU9GTKwWqGDqIZkYIa8Qy9ysWr9x7dF+Nxe1N+ziXIwjfZSofMGDu0iIWZ1gxmm6L
	 2d3P5Bwvb7f4QJgsIHKa8EiOGKAbU5oFfjJZL3hRKxcGrJnqRfn8UewwuEEFjS6BnSNlm
	 GFjHUoVss4wi2yPvCJCZAHUR5vXeDfe4WFNyR9NTrEnt0C6vR8jsMu5LgPmwmxazQ9uc2
	 bmAaOU1w7SI2Id83tMYCk5l3rveHG6MIbYGJ++L6kd5okfvSZSZlbDBQd9wDUVXHicQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=5cb+zkI1nwV+G9SElKcT3EFMdhmJSE9HTPIUVQG7KQ0=;
	b=mETyrw0Iu088xI6v3gfeNPK/QabdAXqjRGhYqNg72U6VAJTyXd1+VVcgeEkqM4xKQ2bz
	 BkOHXw4GdSspPd9IcQ0AmZr2BkP9+I0+O/RZJVPcG0+xkrzBIYgz4Yf7AC0Rb+H3AD2gG
	 08cmCqSErcHxDReolYnkXm9P78E72gBPqyeNHmIVkKvJ9yawozl7Lm2Kk+V8JbK6cvGZg
	 G8XxiJfl1UisAppuM2DxyEthgXUylrxSAOOzFyrKddOC+PoQvyAF5v0sPb3sdxt0ktdCX
	 aREsbQdtXc3t3fWBZehq9IWRFEThuEvr3qEfj0zso/5kWoN7RwPlC9fGz1kIXuouv0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="GoYJn/Ex";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330A0606A682
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 15:29:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 330A0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=GoYJn/Ex
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so14936295e9.0
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 07:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797607765; x=1798212565; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5cb+zkI1nwV+G9SElKcT3EFMdhmJSE9HTPIUVQG7KQ0=;
        b=GoYJn/ExRqGglVc9Yq2MIB+zvn/hFr3W6RRGf0e71xBESJSGfSL1REmkJ+c1JXITjD
         oDWwqGm4jYkYivGpl22wMAJOy/FEkA4xc54ALUV1VTY/Bw/v9uD4+dEwu1K3v1b1UhSW
         rCT0JVSe8HewES2EWwZty35CZFX1u+/G7WHCD7peL9imCsIGQyOAp5ukN3ixVW1QHzr2
         kZRAx50kHl4/JmDwN/hXtzIc6/BbK25LYFhj6sgdTj7X+LJrSLd6GtPcXJFbadQbB8CV
         fArTbjSCKBoy89dPQPtlNvGvuNYSP2E+WG5VK0HaLhU5BO4VHEGOWBE/1Nlitu5aAZ7c
         Tmww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607765; x=1798212565;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5cb+zkI1nwV+G9SElKcT3EFMdhmJSE9HTPIUVQG7KQ0=;
        b=cg15X5QXDfOkMKRFnayU9hHGIbQ4CbcRYecMHcaTz4FVQOCuDtHWokDsEwdap3Gb2r
         D7e33FmqTF0EZPtDQeFIu9mlSz2T1KkT+mbQ9SmQhAfic11C6lyyu+KGLus+vdIASJye
         HfwCvQetvhAisG4ifQRtCrzTf+ddchZqnI1NU1Ssyjde4GvwXIaKwUGUuTAl6xZ8+gqo
         yfChSpDdKbGOqzs/TPhtJH86rYr/3emG4zSeEpX7N8NXU1x62nGoDrGNlnsblLIDNkC3
         6ttJxlUDrNNxEi4HRWetbh7Lt3S0l7+G+vp63briOEhmn4M6wrngD9XJCSPvwzRh09bs
         p2xg==
X-Forwarded-Encrypted: i=1; AL+hErG9dwKDxRgPn8wMpyTsD1Y5MmwLbaOCd69pvCJjA6twxv13fbeNECbFZBWLnxI+VFyziBTNVPgDh2XdwA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGT7uMAF8+i9jrkuVdzNs9u9zdX/icr6AsJnaQy+TkR8hawf1Nb
	XzgW0Jstz8DaopF53I2Mk8gAQliQZvE9hkDUb5oXE5fdhdxD3jZ/Znfy1qiWVp08j44=
X-Gm-Gg: AZFdTZfQTXDHMPwMJLx0Xr9ZFOmATweiLhTq/Gip3P23tAuRcuTpUjFIQhtvCJA6+zQ
	sshs9qwgQkzxheQHPVgLqrXivdviUH6YI928zOeVl1SMTM+jip5Y+7NcGGWAiOB94VJ1KAdPeNv
	NKOOLr+Mj1muf5CFRrSvEU5Ef/HXi+SbWDLifjEky5XeVG9blForTSTgEf7lNS2IssPMU5+3OB4
	qci03VA4IVxGdOMVV37+vX7FWng8O8PibzzoIK+6cq/9NE0TW4iQCGYjZkKBqfqMRiTpaAN/YG6
	vxTSwb8gs3wVc1UillUcY4f72j8h0oemUGViWK7uIhX56cj29BG/rteNMXyO1YI4aGpmI+7gSRf
	l7uU4xDlMV/UAJsQcabNEzxbElX/xpgZPPtQWDXkhm8TWGURe2VH7TTqi3rLw486wgxqmkzmQ4D
	+hdVOdtb95rq3zE9cP2+yUfmsTUC5Nrqo09IcrVVq8VxcP9DisqoFAd8tOXsscEDGZ8FFV+3uOr
	AGtNUGXXlbRrigMpzPyNKrArxAt0o90tDroq83horaBYgHY7OzRZ5dvCz+UtPya6N17pmp07Jnx
	f9qIab9Hs7/kg2F0qai+q9aROurndWG4kS1k2BxiugaAN9/OCQdjWKM42um/eHnG28/o3h6IieG
	aH0C5A7WPUU7C+iC23Y85K5e5Lk0knZYydeHt0g==
X-Received: by 2002:a05:600c:3ba7:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bd9e0b0e2dmr97884555e9.9.1797607765660;
        Fri, 18 Dec 2026 07:29:25 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm15453815f8f.25.2026.12.18.07.29.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:29:25 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Wensheng Wang <wenswang@yeah.net>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH 07/20] hwmon: (pmbus/mp2985) Drop unused assignment of i2c_device_id driver data
Date: Fri, 18 Dec 2026 16:28:03 +0100
Message-ID:  <8d9001a9b5df1130a29a177173a4995d7f3dbfa7.1797606280.git.u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=828; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=bgRQF1RgaFx2rM4Szwzy5yhO15XtmO3WIVA891ZFj/E=; b=owGbwMvMwMXY3/A7olbonx/jabUkhmzVQPFZTG/ith30rDx03vPlMc6504U3bnR98K90B8tyl ekxqcZBnYzGLAyMXAyyYoos9o1rMq2q5CI71/67DDOIlQlkCgMXpwBMJCmE/Z9ujNKOWTqzshiq Jn7OODTnmPJ6hpWT71ha7XaVCvW6z/y5K9ZBvP7gGfV8i/e/cjccFmP6dCq+4E5089JN0X+UitQ 5eLRrFFlemCVVFq9bbtr0Jff/HLYU9esqdWaxP4zP2qvKm4VV/NkyyUDVYoFS0UJVEfFvaopNrP 4NF0OqchWiuLfEFQqwzrmxvUlv7bo5ITYZ8Z6ySb3zJy3YXjPp1g7POTybLs1qySxNu64xc+Zem TtLY/Vyy+cVe9g/jWpf2PXywmYBr8xdrTyz/D6Ir6hq5r3365z/nY6ybZ5WXp5R0w7u0b4ZEyUp dYejLMbmhXCRseO5o9kmSzfyxL/cd5WffYVPRtK0GUU7AQ==
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

The driver explicitly sets the .driver_data member of struct
i2c_device_id to zero without relying on that value. Drop this unused
assignment.

While touching this array, assign the remaining struct member using a
designated initializer.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/hwmon/pmbus/mp2985.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hwmon/pmbus/mp2985.c b/drivers/hwmon/pmbus/mp2985.c
index 082de0408f5c..6f9d7f8be822 100644
--- a/drivers/hwmon/pmbus/mp2985.c
+++ b/drivers/hwmon/pmbus/mp2985.c
@@ -374,7 +374,7 @@ static int mp2985_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id mp2985_id[] = {
-	{"mp2985", 0},
+	{ .name = "mp2985" },
 	{}
 };
 MODULE_DEVICE_TABLE(i2c, mp2985_id);
-- 
2.53.0

