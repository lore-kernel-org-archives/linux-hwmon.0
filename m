Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468699;
	b=RoSWGsaLZWlQ/kAKgmKr6fZ+SQQtRVDY031t2kqoBU8XQ7M4t3injOruJmdr0TPNpOme
	 eeppX/bDCLlQMAlFCD8XnpXvVaxISjH+ZJW+y4XSpbdxb0woAGaM+KP5+bub+anY6pcah
	 0k3HXOJghReRHFIXv88ND7Sq/U6Zb5lOQKiBMUJYCPGAR+VS8GVTshss3E4bXzPtPbutt
	 GTFERns203LwcGPbEObNv95OSona4MLuYxLCzxrtSfQAdmc9E5dRIva/VqjN6eEqakGBk
	 hEZ0GrxiznV/mTuHY2tG2IjXWg5I1CcnWE0wzqw2EOBZpnuSmh9XOKjbUEQzC2TOpsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F3ZBH8zqsOugPCSjZtTFDyNcjoRbt0/luOB+j4APYA0=;
	b=hGg9KDskZJnJnFiccOdwTO6X94K6WJ9tJbO9Ddug3BHpRVZqb48Ocm0ziOzOJeflJg4g
	 qbmlma70rRx/6LLFwKEFEyAJKDN9Zn4uf5EtKceC+Ik70qokVKiSEnt3Hl3Xv8kcLQjgn
	 I6uCDvUApK6tiZ3qkQSRTmI7ClhYzYdezTG37vGIbObG0SfoKCyNldkUy4GTdzL7uuLFp
	 H0kje7vFZpj88NbE5Fq82l4poDdR3Up2ekzlFaeJVTRDje+MM3ylwV/C1U87yyp5zI+Vb
	 Qvc6P2wesni1DcWCi3NIIda5RDAUivY+IC3+36pDk5FNxUUSgEz0xP9sOTMsyB8zQiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r528HrcN;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9826606A31F
	for <linux-hwmon@vger.kernel.org>; Mon, 28 Dec 2026 14:38:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9826606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r528HrcN
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so37018955e9.0
        for <linux-hwmon@vger.kernel.org>; Mon, 28 Dec 2026 06:38:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798468697; x=1799073497; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F3ZBH8zqsOugPCSjZtTFDyNcjoRbt0/luOB+j4APYA0=;
        b=r528HrcN419Y6DbK7N+TA/jGFfZeY9SC5rVir2E8gs+CO+WGQHkTvl36/Ras7Ss1s1
         440KMc3j8m6tijOrvfoxl72XFJsB5FDlIOLLZoEApERg1+RVtYHfd7QMqEW3bvYnY8/K
         ehz6ggc4dLon4Knk6ITbJvZMWHZdUhQmhHKgayFhUoKsRqKwY13iyLPOIbPbf8dDG5Nf
         oGYTVm61bt8XxhH/j7s9BFCVTvaBDa4RQt1SJYCPYg1wImjKNWJVsgmdvbnrzIIq4oyt
         8CAr1ISPwR8ohHN0gchiUhE+GYyVhYB2eM3Qqyq/ELGrijO8qADJYGdFmdTpHxYLFKuK
         CA5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798468697; x=1799073497;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F3ZBH8zqsOugPCSjZtTFDyNcjoRbt0/luOB+j4APYA0=;
        b=L9/J2PbIbNO0q7OYdUSEhNUktOC+k0AoUKfwdFddzEqygr016nnDgXwI0Whie42WnP
         XA+TJl37kXmMkNMKn5s2iAp3DnmKsx7OstkQ/OYyZF96VhctOWRk7tzkjiGy+Qxt2Fsx
         9IZO4IuB5+sr2UmDuZ6s/q9yEkHtQO7Vn4rxaAC8nrRJg49SjVyoiy9yehVcBFDKGX4O
         mPQ4GAvUhZDaRCkK02H7KtsBSQPgWLrN2pZLjAUYTT9ai0lVJtklnyVldgY7y+9/j5PR
         o6czzaqepAxIN0gWnKl0/eHA6+q/aDVEcOubWVttNtYdz6Z8YkwKObk961I/kUG7uZbW
         sKSA==
X-Gm-Message-State: AB4q+uFMcTjPUk25BOCdpvzN5Ho9n61Jp7Bvbwo0yETESYr1bPAAzgSr
	AKqwUKh7EvL076YwM15M5K9lMAxv3tjg2OcObAOaWjsZ7VpN7WGKbWSwTqE3K3/n
X-Gm-Gg: AZFdTZfPLYO0+j4/gtgKn2cjqXHnRFqL+BMjrLbjQZfUFfOBxFh/Ma18xg8RhMeJwax
	qToE50O2ziQLzeSIprM0JtXUrPIaLX5YTmtqL6mTKJcF/Z2mCS67qvglK8gSlG2pB08WSCZFwVF
	CtZzi7rDsBvxvGU1PxJvBnTWkXdLmWjrbB+WjfOfpAb8oCcRKVU3pbIvXHBV/GQ5m/V2/tmHJ1b
	cqXpRxzjgjPqmSxpvesQiqfSbnPFy7xkTz9QG1qeCrFA7MY4/cFT9gdZPmP/bIFFQC1LCw/xE+b
	iYF15FqXnkDuXoHa0m0kZj05akhI2gQB9Wc1UwKLnK1yQ4QGaaCK1HxGxPo+MxOBUlJrla0/ayK
	oYgwI5hBjBz9w5cgHE76z5HRiqKPFuv+FmudHYTgA/hj4o+wdTmJhdux8fns/5iNCgBAiqp5Grl
	/QkT87T3pnAWkx0xxdv1+Vhu15mqAI7J8fXsVUl3ZpYc2OISUyHDfZhwoLdphs24tN7f4Ls2dw+
	EbVzSIg6lJjt9eXXcGjES8URiTFIitGw0UjjZr8VYTGYBbwQaER5eqK6uxSWm7vIqADfiaQzOLZ
	Jg3AsnFnQldplOefZu4oMjdtBwWgUqNaPsBfJxd/N/RPccztB0jErYWzJCFzIGu1c+S4Zs47ScH
	Jwg41F2b1iUynN7S0lFXrFyPzil+y060lw6e1XhGc6wAxOIHONj76pmS/FTALeXJKdz2XquW6qS
	WJ6J+lp7U3SXCyshhRB6Mq8Fp2M5A7xGy2iD+WOmIMSF519tOzYFCSMw==
X-Received: by 2002:a05:600c:a47:b0:4bc:3a74:5ccf with SMTP id 5b1f17b1804b1-4bdcf8a1f4cmr327786305e9.17.1798468697044;
        Mon, 28 Dec 2026 06:38:17 -0800 (PST)
Received: from sergio-82n7 ([134.255.160.181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm578244685e9.7.2026.12.28.06.38.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:38:16 -0800 (PST)
From: Sergio Melas <sergiomelas@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sergio Melas <sergiomelas@gmail.com>
Subject: [PATCH 1/2] hwmon: (yogafan) Drop nonexistent second fan on Yoga 7 16ARP8
Date: Mon, 28 Dec 2026 15:38:13 +0100
Message-ID: <20261228143813.1546091-1-sergiomelas@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <MSG_ID_0>
References: <MSG_ID_0>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The Lenovo Yoga 7 16ARP8 (83BS) currently uses xiaoxin_8bit_dual_cfg,
which exposes both FANS and FA2S. According to Lenovo's Hardware
Maintenance Manual, this chassis only has a single cooling fan, so FA2S
is just an unused EC template field that always reports 0.

Switch Yoga 7 16ARP8 to yoga_8bit_fans_cfg to expose only FANS, and
update the reference table in Documentation/hwmon/yogafan.rst.

Fixes: 9c110a467686 ("hwmon: (yogafan) Add support for new Lenovo models")
Signed-off-by: Sergio Melas <sergiomelas@gmail.com>
---
 Documentation/hwmon/yogafan.rst | 2 +-
 drivers/hwmon/yogafan.c         | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/hwmon/yogafan.rst b/Documentation/hwmon/yogafan.rst
index b49dbb3ad..73856a2ef 100644
--- a/Documentation/hwmon/yogafan.rst
+++ b/Documentation/hwmon/yogafan.rst
@@ -108,7 +108,7 @@ immediately to ensure the user knows the fan has stopped.
  83RU           | Legion Pro 7 16     | 0x03/0x06 | \_SB.PCI0.LPC0.EC0.FANS/FA2S   |  8-bit | 100
  83KF           | Yoga Pro 7 14IAH    | 0x104     | \_SB.PC00.LPCB.EC0.FA1S (Fan1) |  8-bit | 100
  83KF           | Yoga Pro 7 14IAH    | 0x137     | \_SB.PC00.LPCB.EC0.FA2S (Fan2) |  8-bit | 100
- 83BS           | Yoga 7 16ARP8       | 0x03/0x06 | \_SB.PCI0.LPC0.EC0.FANS/FA2S   |  8-bit | 100
+ 83BS           | Yoga 7 16ARP8       | 0x06      | \_SB.PCI0.LPC0.EC0.FANS        |  8-bit | 100
  83RU           | Legion Pro 7 16     | 0x04      | \_SB.PCI0.LPC0.EC0.FASF (Fan3) |  8-bit | 100
  82KR           | IdeaPad 3 15ADA6    | 0x06      | \_SB.PCI0.LPC0.EC0.FANS        |  8-bit | 100
  81YQ           | IdeaPad 5 15ARE05   | 0x06      | \_SB.PCI0.LPC0.EC0.FANS        |  8-bit | 100
diff --git a/drivers/hwmon/yogafan.c b/drivers/hwmon/yogafan.c
index 6fb7960dd..0dcd8d07b 100644
--- a/drivers/hwmon/yogafan.c
+++ b/drivers/hwmon/yogafan.c
@@ -377,7 +377,7 @@ static const struct dmi_system_id yogafan_quirks[] = {
 			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
 			DMI_MATCH(DMI_PRODUCT_FAMILY, "Yoga 7 16ARP8"),
 		},
-		.driver_data = (void *)&xiaoxin_8bit_dual_cfg,
+		.driver_data = (void *)&yoga_8bit_fans_cfg,
 	},
 	{
 		.ident = "Lenovo Yoga Pro 9 16IMH9 (83DN)",
-- 
2.55.0

