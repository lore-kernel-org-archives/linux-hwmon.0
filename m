Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607786;
	b=ZP/rgup7/ztHx5Tf8LNU2E5I31J6dqRv2dRmw6LV+AQquS1EfiAGCKkV79ZHWX3ABEO0
	 wSnMQFwnwaUX7ASFAFaz0e+5CC8xpjLCAvb69KbP/zpttcQB1iHxHXS4bobvXuthqvq+A
	 W0q+CuSb8tOT6UgCNmeNWRifX27imWMmCCHJXbwd6y4irImGe3++Lu1jrrwL9lobgDB0H
	 lEdF9clUu5X2QFM7A4grG8NQyVzr7GcYEMVZMTHRbC1apRiI8k8moGfsiIc1KKfxPsa4z
	 xrRNCB2a/aDOQ0/Sl9I0EnJasjUanT54mR8MgTcsHmhsCRmS8rgXBcIjp6qec/qga7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=s10mvcByzTXYc87yQsY5ug9Miyd/wDZxX/1a2eRFkFg=;
	b=qYNC9sgXrfZRruYOVmZvBS0wREM4TgpxCEy8RDKi53Qiz+aLwsZw60qa783ND+G5dH+2
	 n3YLK2ljXt3z2KulAtpW3SLv4F+lAvAcQ5m8keALcufpPrBLOT6YSQ+UFPtIctIvB3L2Z
	 P+UquOU7pWE2ym3mU5MZbLFgplIUNH2zx2DfAbrrS/mnRDp0W+HQAx8hNI0LTWdvfZ3LP
	 r1RRPxZKYBbOKwvEYk8ZwFrp5+Ph2z22JC2I4piHdpTX4743YWgsEx0lAEjUDIQJtpwS7
	 5S5g/1Zx6yqxC0sdrcsIK0mE/IzxkqD7p0FAs/qsRWxKjCFClkET9CNa4UcZfdxM6ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Nkjo+lZO;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2612606A686
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 15:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2612606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Nkjo+lZO
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so15015405e9.2
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 07:29:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797607780; x=1798212580; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s10mvcByzTXYc87yQsY5ug9Miyd/wDZxX/1a2eRFkFg=;
        b=Nkjo+lZO5UYsuCCkXQ9FkmA5/PJdy6llUqvVsFcF8PWrRRj8rcvIq+7v021BxSjvZd
         BMnHjHfM6zCMq0xk3OgjalcO25+XSQzc4u6Krp3u5xfXPNBGjM/4AbOXSNndzPkCvq8V
         w9GWO/I1uPLNmuC7/i0jE/HG+NArFvzIOROlk/AzI6cnPYzm5fPRxEXDD+08X4bappau
         tUfHbVBn1aK2A1qnPTdcRgKKu0VbN56u1tfBiOV2nIt6hI4GL7xAUDrlxg6GLDwCuLL/
         pHpj9+DCSSfEE6poVBzgGClAn3pmXHQuIWDsXvwtFOqVxaQQiHx96bGpL5cYU05oLqXd
         DMeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607780; x=1798212580;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s10mvcByzTXYc87yQsY5ug9Miyd/wDZxX/1a2eRFkFg=;
        b=G+I2+VE2xnw37fiuMBcfHyGuvIyoheriuKWeci0WtDmEuMbMzqNhPhuv92WBy0a4Dn
         bdOXC0/hYTORGMhbodqmAJIS5/vdgSA6eMRrMJoMWIfzw/zun1mMwaHpsGRS5SdqxB9b
         2QW3i2ogJbe/SelCIzb4nob3g9KyrG7lvnpbJATHub7dzF2otEnDoqAsXwQ/ePLA02yK
         /5lwsU9sQMj54OHvkqU7cYXBPs/OakhHR/EgJI7FfGzLAJEZdl78KXZAIzrTWfWGBFTJ
         FLZz4xV1urnd1ZgobK5ASbaW6lYNouJwRBQEdJEk2GvnXpSreRu9LuzuPmFUt8nQz5V1
         oO+Q==
X-Forwarded-Encrypted: i=1; AL+hErHIBv/YcC6aY1soYkUeZ0pRHBOMGmjMHwmwrbjbx8LFm4JSd7nMP7AzhIDxfyEtmOZW7VewlCoHAr3XOw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG8919nymKev5RTZw3d1iX/3cuD/kcO8iuaTKNj95z5VlQ/H9xP
	0ge99Tx6lBQv3Q07mdZH3/vd8pZfEbVZq+kiNztC+JjECe9mcS0Ns2Uw036vj8npn4kysAKDNUb
	+PoJjjlc=
X-Gm-Gg: AZFdTZe/6hxOmKPuoFQqOwHd/T1GXAfBibwMuAwE8DXYy/U7xj9mnPw4ww0WT4R3x6u
	Q8G5Z1ZOJ1Qf/KxU/vQ+gfVcti9D2pFrgMO7TBkT31svMMczztIh4Y35er61DvuvHn3RTmPrKMr
	zYBlp+GKh+jg35MnSw6tJZl2JUM6errv+wkgzgXpmw9IvVKmABSgtwZaW+b9vwt/ifBudEjjRvk
	/r42s56F5IqSHixA1I8/TpRFBCbgQT85559d5+HbVqansyTuXgOyIgHOoIvSC16cv5i2fPR+O+4
	jltHOAE0lLBwKB5/ePvm8KQF6dTsbEUyb/5sE4Vt78rJk9gK+hDiVcuYn2UlyZKejdQZsbomkwV
	5fMw3MpCZuwI6Sv02VcDZz0ZLO4768maum00rt+QyiYeQpcLPcwz5SI3nHsSu0NRieGgpAMGNzV
	7rL1vF8OFMWx5ipUIRzvSHCPtceeqJLjkwsgbZNFv+6rnBTCwUX6BJT2iA9XhuSxksVGP5Uw/4N
	ETGwSHb+Pi7ThydDu72nepU83ugGmAMUY/Qtl81eTJcm0RekpFSmR3TI9jhYZx9q0fLd5sz/EFv
	ON+7mt9XFq+Grx24ai6RpsFaIVFF8Mxvd7SFceifdTEUoXn52rYmNDNyIS72Rg7hP4GqkTo8tqb
	2HewAytxkCfVCLQb8qaALp41ORQTqH80v0opJtQ==
X-Received: by 2002:a05:600c:828a:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bd9e0ee19fmr97878645e9.34.1797607780445;
        Fri, 18 Dec 2026 07:29:40 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2c381dsm2525075e9.12.2026.12.18.07.29.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:29:40 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Henrik Rydberg <rydberg@bitmath.org>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH 15/20] hwmon: Use designated initializer for dmi_system_id arrays
Date: Fri, 18 Dec 2026 16:28:11 +0100
Message-ID:  <f61b78a831ee85b164b6fd45fe22f2533fe8cc6f.1797606280.git.u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3739; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=JHj/Ey2+0ohJhJ1qMVrPiE5pzYQ2cbKCJ7en0g+cDio=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrJVEwGWy8iQ0mZCIxZ2rA8K8a98pscbl/RYWZf 8lXJfiFqYSJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayVRMAAKCRCPgPtYfRL+ Tqf/B/9CtYvSkdQaSPRU1sCiaqwfYoe5lCS9CNAO9IdusNgKadkf6YZeKBNZ+XAWoQuxJ2T1BaI wp7r9CocZ2bg/6HZGfBo/utOqOzHgC0pBVX9nKPMYN4XN4lmKCPiM3vIBn2vNIhjJcXFYseBH8F rlgkxbYNV+gB2Ghf49J1QyeZ7138h0567cBYA/LSf+KKlsryHsdrj/ptYZz5GZai+Hr5sSoVuUh T5y9a8y/fDht3moJitTb5V6CWa0yL4/LfOmZpkL38m9Je0nBY2RuQDH0Es0qY6S6+rknkRXqR55 EgIiVe4VZwzv74hB9/T454waU+Kg8xW4xRerePwGkTS0l+aa
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Named initializers are easier to read and more robust to changes of the
struct definition.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/hwmon/acpi_power_meter.c |  7 +--
 drivers/hwmon/applesmc.c         | 78 ++++++++++++++++++++------------
 2 files changed, 54 insertions(+), 31 deletions(-)

diff --git a/drivers/hwmon/acpi_power_meter.c b/drivers/hwmon/acpi_power_meter.c
index aae0a627f847..7df3cae05b2f 100644
--- a/drivers/hwmon/acpi_power_meter.c
+++ b/drivers/hwmon/acpi_power_meter.c
@@ -1057,9 +1057,10 @@ static int __init enable_cap_knobs(const struct dmi_system_id *d)
 
 static const struct dmi_system_id pm_dmi_table[] __initconst = {
 	{
-		enable_cap_knobs, "IBM Active Energy Manager",
-		{
-			DMI_MATCH(DMI_SYS_VENDOR, "IBM")
+		.callback = enable_cap_knobs,
+		.ident = "IBM Active Energy Manager",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "IBM"),
 		},
 	},
 	{}
diff --git a/drivers/hwmon/applesmc.c b/drivers/hwmon/applesmc.c
index e01960019aaf..4a004cb55b80 100644
--- a/drivers/hwmon/applesmc.c
+++ b/drivers/hwmon/applesmc.c
@@ -1159,35 +1159,57 @@ static int applesmc_dmi_match(const struct dmi_system_id *id)
  * So we need to put "Apple MacBook Pro" before "Apple MacBook".
  */
 static const struct dmi_system_id applesmc_whitelist[] __initconst = {
-	{ applesmc_dmi_match, "Apple MacBook Air", {
-	  DMI_MATCH(DMI_BOARD_VENDOR, "Apple"),
-	  DMI_MATCH(DMI_PRODUCT_NAME, "MacBookAir") },
+	{
+		.callback = applesmc_dmi_match,
+		.ident = "Apple MacBook Air",
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "Apple"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "MacBookAir"),
+		},
+	}, {
+		.callback = applesmc_dmi_match,
+		.ident = "Apple MacBook Pro",
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "Apple"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "MacBookPro"),
+		},
+	}, {
+		.callback = applesmc_dmi_match,
+		.ident = "Apple MacBook",
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "Apple"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "MacBook"),
+		},
+	}, {
+		.callback = applesmc_dmi_match,
+		.ident = "Apple Macmini",
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "Apple"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Macmini"),
+		},
+	}, {
+		.callback = applesmc_dmi_match,
+		.ident = "Apple MacPro",
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "Apple"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "MacPro"),
+		},
+	}, {
+		.callback = applesmc_dmi_match,
+		.ident = "Apple iMac",
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "Apple"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "iMac"),
+		},
+	}, {
+		.callback = applesmc_dmi_match,
+		.ident = "Apple Xserve",
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "Apple"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Xserve"),
+		},
 	},
-	{ applesmc_dmi_match, "Apple MacBook Pro", {
-	  DMI_MATCH(DMI_BOARD_VENDOR, "Apple"),
-	  DMI_MATCH(DMI_PRODUCT_NAME, "MacBookPro") },
-	},
-	{ applesmc_dmi_match, "Apple MacBook", {
-	  DMI_MATCH(DMI_BOARD_VENDOR, "Apple"),
-	  DMI_MATCH(DMI_PRODUCT_NAME, "MacBook") },
-	},
-	{ applesmc_dmi_match, "Apple Macmini", {
-	  DMI_MATCH(DMI_BOARD_VENDOR, "Apple"),
-	  DMI_MATCH(DMI_PRODUCT_NAME, "Macmini") },
-	},
-	{ applesmc_dmi_match, "Apple MacPro", {
-	  DMI_MATCH(DMI_BOARD_VENDOR, "Apple"),
-	  DMI_MATCH(DMI_PRODUCT_NAME, "MacPro") },
-	},
-	{ applesmc_dmi_match, "Apple iMac", {
-	  DMI_MATCH(DMI_BOARD_VENDOR, "Apple"),
-	  DMI_MATCH(DMI_PRODUCT_NAME, "iMac") },
-	},
-	{ applesmc_dmi_match, "Apple Xserve", {
-	  DMI_MATCH(DMI_BOARD_VENDOR, "Apple"),
-	  DMI_MATCH(DMI_PRODUCT_NAME, "Xserve") },
-	},
-	{ .ident = NULL }
+	{ }
 };
 MODULE_DEVICE_TABLE(dmi, applesmc_whitelist);
 
-- 
2.53.0

