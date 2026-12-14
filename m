Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259284;
	b=2Td6k7twCRL2RDS/jr96o+piuWzEYQCQbAsiZtxvjQ84cpk9S7Wy23tE0HBmlriIOO7a
	 mdDnO+S4M6sZOjvdJtGu3puSuf7hmhJAhYoo867+xTUaL6P6oIqW3T34p0SvFh5EqRA4o
	 qIqmJgwLukTBy6/sE+1xQCzwL4u7SRTp5Q+33Jk0tlmr5up6Isphni5b3rgDNYoxBI4k5
	 YDfeODjouSV/4KdDF7isSRg3fZFiJ/SDV/DZqel+hXCsUDtS80rdXgAUacAI5mhJTdeqf
	 Ib4Z4kqUrgl12nzQy9T2Qr4XdtKrQOhnObgQnbFcQVZVbv/zNbT2yXnmfV8tomMPa3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=U5rREZM6k8gcsuabsIGIFNXogkBvTnfBOMvxf9IL7X4=;
	b=t5uXlJhdT2bNM602RNVWOOsrv2w74kNa1ormkc78EiKog9Qfxb95PAqa3tTSvUyxLFBv
	 lQzc/7ih6HFm+7aGAHe6Nkh1es8yY0LHeDsvgHoqbvlkCOM/KwtNVvuin7yGSea18fi5c
	 tgeLQXFxkTIAWmieI+PezXprtqJOEMhKmvHohX0+sgKkcLiFcr1Tv0VI0JAlWRGTYt/42
	 TL1/nZYsHOMQWvAjwspyEH/VTPTjbuGKyOlrU7LD65s9RVv9H2qCyqivBHUX5VS//wXN9
	 bE5O1croFSjubl2mdklEgefzQioF1Fw6VBlhLaOPliXmIpTlYSnZwy4OVVyTGM1A7pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fWFocWja;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0163A606A32E
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 14:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0163A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fWFocWja
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso17868225e9.3
        for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 06:41:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797259282; x=1797864082; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U5rREZM6k8gcsuabsIGIFNXogkBvTnfBOMvxf9IL7X4=;
        b=fWFocWjaNWUyI2cdNF0GNiPbRrtowtu0apCJ7X1UK6LAPE3D4S+Tvd+pcu9CfX8CBs
         32NVsiV990Uww17Lgd+hi1hqhQXUDxxa+qe3RcU1pNqPkMQc6Y8HEPGwNO1VrPdiTJXQ
         x5CAJ7RIZaR/5pn5v+BspOiYcyZX4Bv7cU2u3RsTqF6BeMNbTqpbhjdLtE2+jAzvvvoH
         wGd+iXhuQxQySYcT1wVeDVi+nrF40wfFWY/prbd0yQmssknDF9aojMNWOOU8iyulnaM9
         UQ0mAdCTtTmjpynmmqtqeLvwoprVVmLHlSzJVbYBSxKRMtrN0Cu7ZBNg7eSSJIxINCC3
         6ivg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259282; x=1797864082;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U5rREZM6k8gcsuabsIGIFNXogkBvTnfBOMvxf9IL7X4=;
        b=bAY10Z8zxvYGt2EdIxeisI2zgK7M6P9EdHy80gEq2sY3UUo1VgRk7Co/J8ag9ugZmr
         l0VYz3fhuQMDo76gUpK5DT5DeJ2DJQGDniC4S0fjSEfUrBUpDzW7S0rE0aUZnKkJPbR1
         4kESLMXnKzpUCJH/5IGQcpC5Ttnf4wS7Khk5tA07nRVS5/bIOjooM0Mz99kUl1PumGG+
         7G7VvAl/TXd+8/LjowgVjQkshg+drPWCpb1isOmj9TMnlCvYGdbLEpwsnOm3Kh+zQyjP
         l4jwBpeOpXnAEi7V0wIjbUVemyiRVW/LMHqH/d0Hm6idBLecMNf5CJeNWocHLtUf08D0
         RqdA==
X-Gm-Message-State: APuU4Z8f9tdWmHuR9EqB9hKAncA1DqCqFgxpoY8QIQ1y29PSUv4/YJ8w
	UmvT3hbW01gvKOc/wX1Zl3824IY5cu0EmSPRBJIMqbQv65f7aEuWdeU2pQiUUuJzAaM=
X-Gm-Gg: AZFdTZfxZ2SFiqjPqXNAZo/77d4zNVtjk/F14Bjk1gKIFFmIKYeHX96tWDS6U6ofcR2
	7VAFSTKmBShmIciURiOWBhOFZK1+q34IfYMAZIcDxEGKuVK7nFWuqifdTmZBIzDf56d9bY8Xz10
	d6aV5BdND21IrgUmih4K0hGedkd7/DTWxu6P83+bREcgfzVrBNLcgGRDDYAK7YKoaqn0padRUI1
	0lPgRKORAwLbnajSf7WXB21srw1Nw6E1BbUlcLu74hHzPvz+1GT+T57xxgAHqPGPYnNSh8vlJ+O
	5i7OKK4jPxtTZtVcchV0o+TTt2Tuq7i69Ychw564NWPNudkzuW949ewAulyvlDGEI8Rq+dW44EL
	F7EyWyvbB6v2DK3Yk8c04jiIqd+Du0Nhtb0ZrBwf2+pRktVwAk1Atz8EWZtah/OszKcnOFvA/7i
	HWI4zYCw5hFJCxa7VnQCT5DvmjdEwxjhAheT4GCFGwNwNP8gym8UEwR+ajALk15IT96iA96fini
	q/mfnbZ2BquLzGvq1OQxXGBCO/d+G4QA/GWsT7gFLm70VnZQiyh/b9vnpP0/vOmzlXLdgEfGgat
	U8Q7ISDffmwMhS+UXSe1vPIuPk+vMJNr0IpBZeNk4xIBcpvTFem9CTpd9FtQ3UkDn7STXjH+KV/
	cMm8MNK8nwfe49ItEs9qMhKE1tFqVWMfzMXCn+te/ZMnoha0Dy3YKgZAwPy0=
X-Received: by 2002:a05:600d:110:b0:4bc:39f8:eaf4 with SMTP id 5b1f17b1804b1-4bc39f8ec8fmr73019255e9.4.1797259282144;
        Mon, 14 Dec 2026 06:41:22 -0800 (PST)
Received: from [127.0.1.1] (2a02-842a-aa82-f701-f108-e3a8-38fb-79a8.rev.sfr.net. [2a02:842a:aa82:f701:f108:e3a8:38fb:79a8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm10951910f8f.51.2026.12.14.06.41.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:41:21 -0800 (PST)
From: "Julien Panis (TI)" <jpanis@baylibre.com>
Date: Mon, 14 Dec 2026 15:40:59 +0100
Subject: [PATCH 04/10] hwmon: (pmbus) Add virtual register for the VMON
 average value
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-lm5066h-support-v1-4-d8d49ec150d3@baylibre.com>
References: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
In-Reply-To: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Zev Weiss <zev@bewilderbeest.net>, 
 Potin Lai <potin.lai.pt@gmail.com>, 
 Robert Coulson <robert.coulson@ericsson.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Guenter Roeck <guenter.roeck@ericsson.com>, linux-doc@vger.kernel.org, 
 linux-omap@vger.kernel.org, "Julien Panis (TI)" <jpanis@baylibre.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259274; l=1603;
 i=jpanis@baylibre.com; s=20230526; h=from:subject:message-id;
 bh=F7UCYUU/YbmL9fuSulx9cfAETnuolAxaRFQ2BQg0DRA=;
 b=6ilNwJzRly5PeTgR94D8sP/5LCePOojKVuky4pc5RvT7Sqec59BJGcjSCeKsPji27jogN6oWC
 XW/g/Z/gtxfD/XaNQ6RKEeq7SgVOfZESptg2IPfZUek7PuDIcfEeTGZ
X-Developer-Key: i=jpanis@baylibre.com; a=ed25519;
 pk=8eSM4/xkiHWz2M1Cw1U3m2/YfPbsUdEJPCWY3Mh9ekQ=

The vmon channel is the only voltage channel without an average
attribute, even though chips that provide an auxiliary voltage input
commonly average it the same way they average VIN and VOUT.

Add PMBUS_VIRT_READ_VMON_AVG and the matching in*_average attribute so
chip drivers can map it to their manufacturer specific register. Chips
which do not implement the virtual register are unaffected, the
attribute is only created if the chip driver returns a value for it.

Assisted-by: LLM
Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
---
 drivers/hwmon/pmbus/pmbus.h      | 1 +
 drivers/hwmon/pmbus/pmbus_core.c | 5 +++++
 2 files changed, 6 insertions(+)

diff --git a/drivers/hwmon/pmbus/pmbus.h b/drivers/hwmon/pmbus/pmbus.h
index 5525c048a810..120d324809d4 100644
--- a/drivers/hwmon/pmbus/pmbus.h
+++ b/drivers/hwmon/pmbus/pmbus.h
@@ -191,6 +191,7 @@ enum pmbus_regs {
 	PMBUS_VIRT_RESET_TEMP2_HISTORY,
 
 	PMBUS_VIRT_READ_VMON,
+	PMBUS_VIRT_READ_VMON_AVG,
 	PMBUS_VIRT_VMON_UV_WARN_LIMIT,
 	PMBUS_VIRT_VMON_OV_WARN_LIMIT,
 	PMBUS_VIRT_VMON_UV_FAULT_LIMIT,
diff --git a/drivers/hwmon/pmbus/pmbus_core.c b/drivers/hwmon/pmbus/pmbus_core.c
index 82dac2c6c579..34c65132aa46 100644
--- a/drivers/hwmon/pmbus/pmbus_core.c
+++ b/drivers/hwmon/pmbus/pmbus_core.c
@@ -1904,6 +1904,11 @@ static const struct pmbus_limit_attr vmon_limit_attrs[] = {
 		.attr = "crit",
 		.alarm = "crit_alarm",
 		.sbit = PB_VOLTAGE_OV_FAULT,
+	}, {
+		.reg = PMBUS_VIRT_READ_VMON_AVG,
+		.update = true,
+		.readonly = true,
+		.attr = "average",
 	}
 };
 

-- 
2.43.0

