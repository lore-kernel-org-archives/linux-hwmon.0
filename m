Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259289;
	b=DLQE49rDvwlRY6qF3ZKpAp2OG2viTa1ZCyztx+98c7xNI+2zb61D4vZeIrENP+L186mG
	 bkXc/lA3XUp7HsBYM1N9c7D3b6qhDDLgUdViZiE8FW00KYW5Ags/tnUnWaIjGnZ6EEgPJ
	 Mkj49lwwd9o5MUkMtmdGGee+IU7P3M+UvliAmSg0pDyIpu00njlPexXJ2v2YJfRgNRpWu
	 qadk9/Pka+qcfDJz11UmoAAG1itWQSMmTKYfZqf+fFjW79DvUeBDU39hXhSaS8lhp3YAJ
	 zSYsG1wjv5/rvCaJ4WwjdZHTShymgbrONQjvD1OOyt/QpYh2QudzCpsguBFr8bVTi4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=K4ott9pZkxWQCz99d0gI6T1Q8WkmZfc1Wm3l2uLf/2o=;
	b=2ufukT2Yr28CfNoBqngtNzJ83NaIGVcaQ2KoAsdx/R4b1XD14TQ4KxsreAhB910iFhAe
	 I8SoTFjXtaI1Rvx9u91WYDKws7B8JLW/0nWFx+JUbQlLbRMBjq/thVFW5oOd9y+6smJmj
	 LiDgyX+1BpDF9gRHPiJk0ONmTLAozyHS3rIxZLc7aJbrxUjlieDlgZ08uF/IeX7TYgAmr
	 pvfMKn4hdYjmEC0hP3JfpUvDMc5llXvrRXe6xhM6JuAXqQI2Kko1IpXPUQf5NyO+KswAE
	 TJMM/KjVf0DwHsrT4uKHtyUksg3koDBiG1G8QQyUMrF/wMw872oHxs0myxT8VwOw9jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HP0Y81iK;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4224606A329
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 14:41:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4224606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HP0Y81iK
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48e09aa5264so1914490f8f.2
        for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 06:41:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797259286; x=1797864086; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K4ott9pZkxWQCz99d0gI6T1Q8WkmZfc1Wm3l2uLf/2o=;
        b=HP0Y81iKcO0ax/oOzI5q7Y1L/1311vq/mB0kRhzehZ2NyfYlXEvzXOLkay772oonUx
         6ek34VZzqnhq1gLX9PdZxrS3EvkHFdMkyLN5GeIOhBDg63dDswYKF9tOTE12D+XgACIk
         gStMniqKJHroM9ksBU/bgGFlipDu550OeBkUugmQGNp9B2YvyHpCokYzinoVmb1aeUQG
         detBCAcTZ6uWKe1urJ1f4aCT6aaEbTJds+33AMJg9miutZlAkytrZv/mfiXBUsXqDstr
         h0m7WP3Aa75hC/fqtQwwBCyCF+h9jsvyvlrcdK1Ntm33u9Nn7zLlEh4wh6ilEbBvT3et
         g85A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259286; x=1797864086;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K4ott9pZkxWQCz99d0gI6T1Q8WkmZfc1Wm3l2uLf/2o=;
        b=OJ9jXl8SNCdvI1chd8aoD2RW5/87xYoQABAVWyC6DxiDIP2fmgs64N9q+v/bfC3w53
         FwtpGOL5NVejOmC9FcSCU94zHQ184aUV++P08BdDgUhDWx+pPvkP1+WNNVMV4RS7OVFv
         Ql9TzJ/gci360m8FljPC7yD0Z4zJW2mb+Jp8OFQ6xUG2X14E9wUr6VOpGrU7Xb6pN3Tz
         E2OdlkK5PWy1nATNvjdJ4i2cQhQHspq4QLDQAh4CDAQoZ8PESNkx9VAfP3tNoaGglG8b
         KVvxQNP3enMzWyX2lrdZgn35hkDh/CpjUt80v6RCRZGsBNXmaQz1WyO9ACRUlja7hMtk
         w8Nw==
X-Gm-Message-State: AB4q+uEvmnA4FOwI1Nmnvisu9+jbxBQlelnZYi4diko0WuEmUUn6j0jT
	7qF9GyaKNbxrr8Jt1Tn+8L0CQNkkywQfSV4N2Tkj2fcuNwUxwMTOlJRbaVZjXN1BJQw=
X-Gm-Gg: AZFdTZcIUMftrmUibUPgmSKLxQ5gh4ZhakVznjRYQRCAwqp1tXrWBm5f12kJzd0M7N4
	Xj1TRwhHNBLfjRwA+0Lw80VpLbn8ZKvwry5IDNUow7LAooDrrTAqZW+WcfgB8l8srqmK/nBZFqT
	Wig9RglxrYx+IUv3duasipRUboAU8eMubcXpAL926eJEW9dfw9VWTrzV0WPp03WBVve6tqhwgaG
	EBh7kCG6AsPzYT0X3ORr6Z+liaL5S+/y2u3gtaVmv2NhY1h/geQqjQ3HoKX/AxTisnq4iaf1kHV
	iFFDwEHH+gvRnPiLixasquJh4qypHc9NqiIsQJCsOTtuBqZGm9uGXE6eBWBcwxn9+5zQlL4/bvc
	SbKF15wBoEuOWL3UekxuL/dHY/7aSzK3Il4J8HS079dbFdSnu+0rwICXhvrITfM8ihRuTMMzo+T
	oczwLuwwL09Ucj/i2VtGs9NL4mxNWIMVdTf/BocJSD2QFD339wynfl5zOyngtcjYwLV8qpUIBX5
	FqVxs9eLaek5akFGAJOW3jiI6iMW1R4wkqYwLEna5NdrBJfC+YOq2LOWa+oOkUTWKze3CUZIIZH
	2DGHHdbmeDct3io9csF3RaAKMYe6rSJjbUeEg5ilvX8yoVjNAO0p7HkbwLNTr09Krpuo+jv/6WZ
	Tz/3TDiocwwi6oMWFu5PDg4xMFN4qVw9PinrMAw==
X-Received: by 2002:a05:6000:25c3:b0:4e1:3add:2d60 with SMTP id ffacd0b85a97d-4e5590ce7efmr9900855f8f.56.1797259286094;
        Mon, 14 Dec 2026 06:41:26 -0800 (PST)
Received: from [127.0.1.1] (2a02-842a-aa82-f701-f108-e3a8-38fb-79a8.rev.sfr.net. [2a02:842a:aa82:f701:f108:e3a8:38fb:79a8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm10951910f8f.51.2026.12.14.06.41.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:41:25 -0800 (PST)
From: "Julien Panis (TI)" <jpanis@baylibre.com>
Date: Mon, 14 Dec 2026 15:41:02 +0100
Subject: [PATCH 07/10] hwmon: (pmbus/lm25066) Add support for LM5066H1 and
 LM5066H2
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
Message-Id: <20261214-lm5066h-support-v1-7-d8d49ec150d3@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259274; l=19823;
 i=jpanis@baylibre.com; s=20230526; h=from:subject:message-id;
 bh=3OXimOWxr5trAgLfbvWVmhKl5wxiyDp3KAFRdIsoZ6s=;
 b=mhHfBpu9LzIORmWDxoW0pAkJCgeD1WjLGI2rxqfRHHnCrywcm+g7FjU1c1IV6vHeivjx1jiAm
 8mdBB/NSV+mBrcC8uAYgmkt7uTg+DGd4iE5S7ReR6FFHt38scm44Al4
X-Developer-Key: i=jpanis@baylibre.com; a=ed25519;
 pk=8eSM4/xkiHWz2M1Cw1U3m2/YfPbsUdEJPCWY3Mh9ekQ=

The LM5066H1 and LM5066H2 are 5.5V to 90V hot-swap controllers with a
PMBus interface, the former with a single and the latter with a dual
gate drive. Both are the same die as far as PMBus is concerned, so they
share a single chip id.

They keep the manufacturer specific register map of the LM5066 for the
input telemetry, but add output current and output power measurements,
minimum, peak and average registers for most channels, and an auxiliary
voltage average. READ_PIN_PEAK moved from D5h to A3h, and DEVICE_SETUP
moved from D9h to CCh, which is where the LM5066Hx has READ_VAUX_AVG
instead.

The conversion coefficients depend on the current limit threshold, of
which there are eight instead of two, and on the full scale range of the
current sense ADC. Both are described by the new
'ti,current-limit-microvolt' and 'ti,adc-full-scale-ratio' device tree
properties, and both are read back from DEVICE_SETUP1, DEVICE_SETUP2 and
ADC_CONFIG_2 when the properties are absent.

Since PK_MIN_AVG resets the peak, minimum and average registers of every
channel in one go, writing any of the *_reset_history attributes resets
the history of all channels.

The LM5066Hx status bits only clear with CLEAR_FAULTS although it reports
PMBus 1.3, so a write_byte_data hook turns status register writes into
CLEAR_FAULTS.

The chip setup writes DEVICE_SETUP1, DEVICE_SETUP2 and ADC_CONFIG_2 before
pmbus_do_probe() runs. Writing byte data ahead of the functionality check
the PMBus core does itself is not new, the 'ti,current-range' handling does
the same, but extend the check at the top of probe from
I2C_FUNC_SMBUS_READ_BYTE_DATA to I2C_FUNC_SMBUS_BYTE_DATA while reworking
this path. Everything else the driver uses, word data and send byte, is
already covered by pmbus_do_probe().

Assisted-by: LLM
Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
---
 drivers/hwmon/pmbus/lm25066.c | 437 +++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 432 insertions(+), 5 deletions(-)

diff --git a/drivers/hwmon/pmbus/lm25066.c b/drivers/hwmon/pmbus/lm25066.c
index e6617f47ca84..8f0fba02fe46 100644
--- a/drivers/hwmon/pmbus/lm25066.c
+++ b/drivers/hwmon/pmbus/lm25066.c
@@ -1,11 +1,13 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 /*
- * Hardware monitoring driver for LM25056 / LM25066 / LM5064 / LM5066
+ * Hardware monitoring driver for LM25056 / LM25066 / LM5064 / LM5066 /
+ * LM5066H1 / LM5066H2
  *
  * Copyright (c) 2011 Ericsson AB.
  * Copyright (c) 2013 Guenter Roeck
  */
 
+#include <linux/bitfield.h>
 #include <linux/bitops.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
@@ -18,7 +20,7 @@
 #include <linux/of.h>
 #include "pmbus.h"
 
-enum chips { lm25056, lm25066, lm5064, lm5066, lm5066i };
+enum chips { lm25056, lm25066, lm5064, lm5066, lm5066i, lm5066h };
 
 #define LM25066_READ_VAUX		0xd0
 #define LM25066_MFR_READ_IIN		0xd1
@@ -47,6 +49,58 @@ enum chips { lm25056, lm25066, lm5064, lm5066, lm5066i };
 #define LM25056_MFR_STS_VAUX_OV_WARN	BIT(1)
 #define LM25056_MFR_STS_VAUX_UV_WARN	BIT(0)
 
+/* LM5066Hx only */
+
+#define LM5066H_READ_VIN_MIN		0xa0
+#define LM5066H_READ_VIN_PEAK		0xa1
+#define LM5066H_READ_IIN_PEAK		0xa2
+#define LM5066H_READ_PIN_PEAK		0xa3
+#define LM5066H_READ_VOUT_MIN		0xa4
+#define LM5066H_READ_TEMP_AVG		0xc7
+#define LM5066H_READ_TEMP_PEAK		0xc8
+#define LM5066H_DEVICE_SETUP1		0xcc
+#define LM5066H_READ_VAUX_AVG		0xd9
+#define LM5066H_PK_MIN_AVG		0xe9
+#define LM5066H_ADC_CONFIG_2		0xee
+#define LM5066H_DEVICE_SETUP2		0xef
+
+/*
+ * DEVICE_SETUP1 uses the same current limit setting and current limit
+ * configuration bits as LM25066_DEVICE_SETUP, DEVICE_SETUP2 extends the
+ * setting from two to eight thresholds.
+ */
+#define LM5066H_DEV_SETUP2_CL		GENMASK(5, 3)
+
+#define LM5066H_ADC_CONFIG_2_FSR_2X	BIT(6)
+
+#define LM5066H_PK_MIN_AVG_RESET_PEAK	BIT(7)
+#define LM5066H_PK_MIN_AVG_RESET_AVG	BIT(6)
+#define LM5066H_PK_MIN_AVG_RESET_MIN	BIT(5)
+
+/* Current limit thresholds, in the order of the DEVICE_SETUP2 encoding */
+enum lm5066h_cl {
+	LM5066H_CL_10MV,
+	LM5066H_CL_12MV5,
+	LM5066H_CL_15MV,
+	LM5066H_CL_17MV5,
+	LM5066H_CL_20MV,
+	LM5066H_CL_22MV5,
+	LM5066H_CL_25MV,
+	LM5066H_CL_50MV,
+	LM5066H_CL_COUNT
+};
+
+static const u32 lm5066h_cl_microvolt[LM5066H_CL_COUNT] = {
+	[LM5066H_CL_10MV]  = 10000,
+	[LM5066H_CL_12MV5] = 12500,
+	[LM5066H_CL_15MV]  = 15000,
+	[LM5066H_CL_17MV5] = 17500,
+	[LM5066H_CL_20MV]  = 20000,
+	[LM5066H_CL_22MV5] = 22500,
+	[LM5066H_CL_25MV]  = 25000,
+	[LM5066H_CL_50MV]  = 50000,
+};
+
 struct __coeff {
 	short m, b, R;
 };
@@ -254,6 +308,130 @@ static const struct __coeff lm25066_coeff[][PSC_NUM_CLASSES + 3] = {
 			.R = -1,
 		},
 	},
+	/*
+	 * The current and power coefficients of the LM5066Hx depend on the
+	 * current limit threshold and on the ADC full scale range, see
+	 * the lm5066h_*_coeff tables below.
+	 */
+	[lm5066h] = {
+		[PSC_VOLTAGE_IN] = {
+			.m = 4596,
+			.b = 255,
+			.R = -2,
+		},
+		[PSC_VOLTAGE_OUT] = {
+			.m = 4596,
+			.b = 455,
+			.R = -2,
+		},
+		/*
+		 * The datasheet is ambiguous about the temperature offset:
+		 * the conversion coefficient table gives -264.37 degrees C
+		 * for a raw value of 0, the register descriptions give
+		 * -256 degrees C. Follow the coefficient table, which is
+		 * the one the datasheet tells to use.
+		 */
+		[PSC_TEMPERATURE] = {
+			.m = 100,
+			.b = 26437,
+			.R = -2,
+		},
+		[PSC_VAUX] = {
+			.m = 13788,
+			.b = 23,
+			.R = -1,
+		},
+	},
+};
+
+/*
+ * Current and power conversion coefficients of the LM5066Hx, rounded to the
+ * nearest integer from the datasheet values, which are normalized for a 1mOhm
+ * sense resistor. READ_POUT shares its coefficients with READ_PIN.
+ *
+ * The datasheet lists slightly different offsets for the averaging registers
+ * READ_VIN_AVG, READ_VOUT_AVG, READ_IIN_AVG and READ_PIN_AVG. Their slope and
+ * exponent are the same, so the difference is a constant offset of at most
+ * 0.85 counts of the 12 bit register, which is below the non-linearity of the
+ * ADC itself. The averages are therefore reported with the coefficients of
+ * the corresponding instantaneous register, and no second set is kept.
+ */
+/* Input current, indexed by ADC full scale range and current limit */
+static const struct __coeff lm5066h_iin_coeff[2][LM5066H_CL_COUNT] = {
+	/* ADC full scale range = 1 x VCL */
+	{
+		[LM5066H_CL_10MV]  = { .m =  3792, .b =   10, .R = -1 },
+		[LM5066H_CL_12MV5] = { .m = 30333, .b =  396, .R = -2 },
+		[LM5066H_CL_15MV]  = { .m = 25278, .b = -209, .R = -2 },
+		[LM5066H_CL_17MV5] = { .m = 21667, .b =    4, .R = -2 },
+		[LM5066H_CL_20MV]  = { .m = 18958, .b = -246, .R = -2 },
+		[LM5066H_CL_22MV5] = { .m = 16852, .b =  -55, .R = -2 },
+		[LM5066H_CL_25MV]  = { .m = 15167, .b =   64, .R = -2 },
+		[LM5066H_CL_50MV]  = { .m =  7583, .b =  237, .R = -2 },
+	},
+	/* ADC full scale range = 2 x VCL */
+	{
+		[LM5066H_CL_10MV]  = { .m = 18958, .b =  461, .R = -2 },
+		[LM5066H_CL_12MV5] = { .m = 15167, .b =  622, .R = -2 },
+		[LM5066H_CL_15MV]  = { .m = 12639, .b =  121, .R = -2 },
+		[LM5066H_CL_17MV5] = { .m = 10833, .b =  251, .R = -2 },
+		[LM5066H_CL_20MV]  = { .m =  9479, .b =   58, .R = -2 },
+		[LM5066H_CL_22MV5] = { .m =  8426, .b =  194, .R = -2 },
+		[LM5066H_CL_25MV]  = { .m =  7583, .b =  282, .R = -2 },
+		[LM5066H_CL_50MV]  = { .m =  3792, .b =  415, .R = -2 },
+	},
+};
+
+/* Output current, indexed by ADC full scale range and current limit */
+static const struct __coeff lm5066h_iout_coeff[2][LM5066H_CL_COUNT] = {
+	/* ADC full scale range = 1 x VCL */
+	{
+		[LM5066H_CL_10MV]  = { .m =  3792, .b =   19, .R = -1 },
+		[LM5066H_CL_12MV5] = { .m = 30333, .b =  442, .R = -2 },
+		[LM5066H_CL_15MV]  = { .m = 25278, .b = -150, .R = -2 },
+		[LM5066H_CL_17MV5] = { .m = 21667, .b =   28, .R = -2 },
+		[LM5066H_CL_20MV]  = { .m = 18958, .b = -240, .R = -2 },
+		[LM5066H_CL_22MV5] = { .m = 16852, .b =  -51, .R = -2 },
+		[LM5066H_CL_25MV]  = { .m = 15167, .b =   58, .R = -2 },
+		[LM5066H_CL_50MV]  = { .m =  7583, .b =  221, .R = -2 },
+	},
+	/* ADC full scale range = 2 x VCL */
+	{
+		[LM5066H_CL_10MV]  = { .m = 18958, .b =  458, .R = -2 },
+		[LM5066H_CL_12MV5] = { .m = 15167, .b =  614, .R = -2 },
+		[LM5066H_CL_15MV]  = { .m = 12639, .b =  104, .R = -2 },
+		[LM5066H_CL_17MV5] = { .m = 10833, .b =  260, .R = -2 },
+		[LM5066H_CL_20MV]  = { .m =  9479, .b =   53, .R = -2 },
+		[LM5066H_CL_22MV5] = { .m =  8426, .b =  178, .R = -2 },
+		[LM5066H_CL_25MV]  = { .m =  7583, .b =  334, .R = -2 },
+		[LM5066H_CL_50MV]  = { .m =  3792, .b =  402, .R = -2 },
+	},
+};
+
+/* Input and output power, indexed by ADC full scale range and current limit */
+static const struct __coeff lm5066h_pin_coeff[2][LM5066H_CL_COUNT] = {
+	/* ADC full scale range = 1 x VCL */
+	{
+		[LM5066H_CL_10MV]  = { .m =  4256, .b = 6690, .R = -3 },
+		[LM5066H_CL_12MV5] = { .m =  3404, .b = 8003, .R = -3 },
+		[LM5066H_CL_15MV]  = { .m = 28370, .b = 4699, .R = -4 },
+		[LM5066H_CL_17MV5] = { .m = 24317, .b = 5764, .R = -4 },
+		[LM5066H_CL_20MV]  = { .m = 21278, .b = 4422, .R = -4 },
+		[LM5066H_CL_22MV5] = { .m = 18913, .b = 5378, .R = -4 },
+		[LM5066H_CL_25MV]  = { .m = 17022, .b = 6005, .R = -4 },
+		[LM5066H_CL_50MV]  = { .m =  8511, .b = 6868, .R = -4 },
+	},
+	/* ADC full scale range = 2 x VCL */
+	{
+		[LM5066H_CL_10MV]  = { .m = 22980, .b = 6692, .R = -4 },
+		[LM5066H_CL_12MV5] = { .m = 18384, .b = 7998, .R = -4 },
+		[LM5066H_CL_15MV]  = { .m = 15320, .b = 4711, .R = -4 },
+		[LM5066H_CL_17MV5] = { .m = 13131, .b = 5779, .R = -4 },
+		[LM5066H_CL_20MV]  = { .m = 11490, .b = 4418, .R = -4 },
+		[LM5066H_CL_22MV5] = { .m = 10213, .b = 5387, .R = -4 },
+		[LM5066H_CL_25MV]  = { .m =  9192, .b = 6026, .R = -4 },
+		[LM5066H_CL_50MV]  = { .m =  4596, .b = 6871, .R = -4 },
+	},
 };
 
 struct lm25066_data {
@@ -498,6 +676,108 @@ static int lm25066_write_word_data(struct i2c_client *client, int page, int reg,
 	return ret;
 }
 
+static int lm5066h_read_word_data(struct i2c_client *client, int page,
+				  int phase, int reg)
+{
+	const struct pmbus_driver_info *info = pmbus_get_driver_info(client);
+	const struct lm25066_data *data = to_lm25066_data(info);
+	int ret;
+
+	switch (reg) {
+	case PMBUS_VIRT_READ_VMON_AVG:
+		ret = pmbus_read_word_data(client, 0, 0xff,
+					   LM5066H_READ_VAUX_AVG);
+		if (ret < 0)
+			break;
+		/* Adjust returned value to match VIN coefficients */
+		ret = lm25066_vaux_to_vin(&lm25066_coeff[data->id][0], ret);
+		break;
+	case PMBUS_VIRT_READ_VIN_MIN:
+		ret = pmbus_read_word_data(client, 0, 0xff,
+					   LM5066H_READ_VIN_MIN);
+		break;
+	case PMBUS_VIRT_READ_VIN_MAX:
+		ret = pmbus_read_word_data(client, 0, 0xff,
+					   LM5066H_READ_VIN_PEAK);
+		break;
+	case PMBUS_VIRT_READ_VOUT_MIN:
+		ret = pmbus_read_word_data(client, 0, 0xff,
+					   LM5066H_READ_VOUT_MIN);
+		break;
+	case PMBUS_VIRT_READ_IIN_MAX:
+		ret = pmbus_read_word_data(client, 0, 0xff,
+					   LM5066H_READ_IIN_PEAK);
+		break;
+	case PMBUS_VIRT_READ_PIN_MAX:
+		/* The LM5066Hx has READ_PIN_PEAK at another address */
+		ret = pmbus_read_word_data(client, 0, 0xff,
+					   LM5066H_READ_PIN_PEAK);
+		break;
+	case PMBUS_VIRT_READ_TEMP_AVG:
+		ret = pmbus_read_word_data(client, 0, 0xff,
+					   LM5066H_READ_TEMP_AVG);
+		break;
+	case PMBUS_VIRT_READ_TEMP_MAX:
+		ret = pmbus_read_word_data(client, 0, 0xff,
+					   LM5066H_READ_TEMP_PEAK);
+		break;
+	case PMBUS_VIRT_RESET_VIN_HISTORY:
+	case PMBUS_VIRT_RESET_VOUT_HISTORY:
+	case PMBUS_VIRT_RESET_IIN_HISTORY:
+	case PMBUS_VIRT_RESET_TEMP_HISTORY:
+		ret = 0;
+		break;
+	default:
+		ret = lm25066_read_word_data(client, page, phase, reg);
+		break;
+	}
+	return ret;
+}
+
+static int lm5066h_write_word_data(struct i2c_client *client, int page, int reg,
+				   u16 word)
+{
+	switch (reg) {
+	case PMBUS_VIRT_RESET_VIN_HISTORY:
+	case PMBUS_VIRT_RESET_VOUT_HISTORY:
+	case PMBUS_VIRT_RESET_IIN_HISTORY:
+	case PMBUS_VIRT_RESET_PIN_HISTORY:
+	case PMBUS_VIRT_RESET_TEMP_HISTORY:
+		/*
+		 * PK_MIN_AVG clears the peak, minimum and average registers of
+		 * every channel at once, the chip has no per channel control.
+		 */
+		return pmbus_write_byte_data(client, 0, LM5066H_PK_MIN_AVG,
+					     LM5066H_PK_MIN_AVG_RESET_PEAK |
+					     LM5066H_PK_MIN_AVG_RESET_AVG |
+					     LM5066H_PK_MIN_AVG_RESET_MIN);
+	default:
+		return lm25066_write_word_data(client, page, reg, word);
+	}
+}
+
+static int lm5066h_write_byte_data(struct i2c_client *client, int page,
+				   int reg, u8 value)
+{
+	switch (reg) {
+	case PMBUS_STATUS_BYTE:
+	case PMBUS_STATUS_VOUT:
+	case PMBUS_STATUS_IOUT:
+	case PMBUS_STATUS_INPUT:
+	case PMBUS_STATUS_TEMPERATURE:
+	case PMBUS_STATUS_CML:
+	case PMBUS_STATUS_OTHER:
+	case PMBUS_STATUS_MFR_SPECIFIC:
+		/*
+		 * The LM5066Hx reports PMBus revision 1.3, but its status bits
+		 * are not write-1-to-clear: they only clear with CLEAR_FAULTS.
+		 */
+		return pmbus_write_byte(client, 0, PMBUS_CLEAR_FAULTS);
+	default:
+		return -ENODATA;
+	}
+}
+
 #if IS_ENABLED(CONFIG_SENSORS_LM25066_REGULATOR)
 static const struct regulator_desc lm25066_reg_desc[] = {
 	PMBUS_REGULATOR_ONE_NODE("vout"),
@@ -510,6 +790,8 @@ static const struct i2c_device_id lm25066_id[] = {
 	{ .name = "lm5064", .driver_data = lm5064 },
 	{ .name = "lm5066", .driver_data = lm5066 },
 	{ .name = "lm5066i", .driver_data = lm5066i },
+	{ .name = "lm5066h1", .driver_data = lm5066h },
+	{ .name = "lm5066h2", .driver_data = lm5066h },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, lm25066_id);
@@ -520,6 +802,8 @@ static const struct of_device_id __maybe_unused lm25066_of_match[] = {
 	{ .compatible = "ti,lm5064",  .data = (void *)lm5064,  },
 	{ .compatible = "ti,lm5066",  .data = (void *)lm5066,  },
 	{ .compatible = "ti,lm5066i", .data = (void *)lm5066i, },
+	{ .compatible = "ti,lm5066h1", .data = (void *)lm5066h, },
+	{ .compatible = "ti,lm5066h2", .data = (void *)lm5066h, },
 	{ },
 };
 MODULE_DEVICE_TABLE(of, lm25066_of_match);
@@ -638,6 +922,145 @@ static int lm25066_setup(struct i2c_client *client, struct lm25066_data *data)
 	return 0;
 }
 
+/* Current limit threshold selected by DEVICE_SETUP1 and DEVICE_SETUP2 */
+static enum lm5066h_cl lm5066h_get_current_limit(int setup1, int setup2)
+{
+	int sel;
+
+	/*
+	 * Without register control the CL pin selects the threshold, and the
+	 * setting bits are don't cares. The pin can not be read back, so
+	 * assume its default state, which selects 50 mV on the LM5066Hx.
+	 */
+	if (!(setup1 & LM25066_DEV_SETUP_CL_CFG))
+		return LM5066H_CL_50MV;
+
+	sel = FIELD_GET(LM5066H_DEV_SETUP2_CL, setup2);
+	if (!sel)
+		return (setup1 & LM25066_DEV_SETUP_CL) ? LM5066H_CL_25MV :
+							 LM5066H_CL_50MV;
+
+	/* Both 110 and 111 select 22.5 mV */
+	return min(sel - 1, LM5066H_CL_22MV5);
+}
+
+static int lm5066h_set_current_limit(struct i2c_client *client,
+				     enum lm5066h_cl cl, int *setup1,
+				     int *setup2)
+{
+	int new1 = *setup1 | LM25066_DEV_SETUP_CL_CFG;
+	int new2 = *setup2 & ~LM5066H_DEV_SETUP2_CL;
+	int ret;
+
+	if (cl == LM5066H_CL_25MV || cl == LM5066H_CL_50MV) {
+		if (cl == LM5066H_CL_25MV)
+			new1 |= LM25066_DEV_SETUP_CL;
+		else
+			new1 &= ~LM25066_DEV_SETUP_CL;
+	} else {
+		new2 |= FIELD_PREP(LM5066H_DEV_SETUP2_CL, cl + 1);
+	}
+
+	if (new2 != *setup2) {
+		ret = i2c_smbus_write_byte_data(client, LM5066H_DEVICE_SETUP2,
+						new2);
+		if (ret < 0)
+			return ret;
+		*setup2 = new2;
+	}
+
+	if (new1 != *setup1) {
+		ret = i2c_smbus_write_byte_data(client, LM5066H_DEVICE_SETUP1,
+						new1);
+		if (ret < 0)
+			return ret;
+		*setup1 = new1;
+	}
+
+	return 0;
+}
+
+static int lm5066h_setup(struct i2c_client *client, struct lm25066_data *data)
+{
+	struct pmbus_driver_info *info = &data->info;
+	const struct __coeff *coeff = &lm25066_coeff[data->id][0];
+	int setup1, setup2, adc2, fsr, ret;
+	enum lm5066h_cl cl;
+	u32 val;
+
+	setup1 = i2c_smbus_read_byte_data(client, LM5066H_DEVICE_SETUP1);
+	if (setup1 < 0)
+		return setup1;
+
+	setup2 = i2c_smbus_read_byte_data(client, LM5066H_DEVICE_SETUP2);
+	if (setup2 < 0)
+		return setup2;
+
+	adc2 = i2c_smbus_read_byte_data(client, LM5066H_ADC_CONFIG_2);
+	if (adc2 < 0)
+		return adc2;
+
+	if (!of_property_read_u32(client->dev.of_node,
+				  "ti,current-limit-microvolt", &val)) {
+		for (cl = 0; cl < LM5066H_CL_COUNT; cl++)
+			if (lm5066h_cl_microvolt[cl] == val)
+				break;
+
+		if (cl == LM5066H_CL_COUNT)
+			return dev_err_probe(&client->dev, -EINVAL,
+					     "invalid current limit: %u uV\n",
+					     val);
+
+		ret = lm5066h_set_current_limit(client, cl, &setup1, &setup2);
+		if (ret < 0)
+			return ret;
+	} else {
+		cl = lm5066h_get_current_limit(setup1, setup2);
+	}
+
+	if (!of_property_read_u32(client->dev.of_node,
+				  "ti,adc-full-scale-ratio", &val)) {
+		int new2 = adc2;
+
+		if (val == 2)
+			new2 |= LM5066H_ADC_CONFIG_2_FSR_2X;
+		else if (val == 1)
+			new2 &= ~LM5066H_ADC_CONFIG_2_FSR_2X;
+		else
+			return dev_err_probe(&client->dev, -EINVAL,
+					     "invalid ADC full scale ratio: %u\n",
+					     val);
+
+		if (new2 != adc2) {
+			ret = i2c_smbus_write_byte_data(client,
+							LM5066H_ADC_CONFIG_2,
+							new2);
+			if (ret < 0)
+				return ret;
+			adc2 = new2;
+		}
+	}
+
+	fsr = !!(adc2 & LM5066H_ADC_CONFIG_2_FSR_2X);
+
+	info->format[PSC_CURRENT_OUT] = direct;
+	info->func[0] |= PMBUS_HAVE_VOUT | PMBUS_HAVE_STATUS_VOUT |
+			 PMBUS_HAVE_IOUT | PMBUS_HAVE_POUT;
+	info->read_word_data = lm5066h_read_word_data;
+	info->write_word_data = lm5066h_write_word_data;
+	info->write_byte_data = lm5066h_write_byte_data;
+	data->rlimit = 0x0fff;
+
+	lm25066_set_coeff(info, PSC_TEMPERATURE, &coeff[PSC_TEMPERATURE]);
+	lm25066_set_coeff(info, PSC_VOLTAGE_IN, &coeff[PSC_VOLTAGE_IN]);
+	lm25066_set_coeff(info, PSC_VOLTAGE_OUT, &coeff[PSC_VOLTAGE_OUT]);
+	lm25066_set_coeff(info, PSC_CURRENT_IN, &lm5066h_iin_coeff[fsr][cl]);
+	lm25066_set_coeff(info, PSC_CURRENT_OUT, &lm5066h_iout_coeff[fsr][cl]);
+	lm25066_set_coeff(info, PSC_POWER, &lm5066h_pin_coeff[fsr][cl]);
+
+	return 0;
+}
+
 static int lm25066_probe(struct i2c_client *client)
 {
 	struct pmbus_driver_info *info;
@@ -645,8 +1068,7 @@ static int lm25066_probe(struct i2c_client *client)
 	u32 shunt;
 	int ret;
 
-	if (!i2c_check_functionality(client->adapter,
-				     I2C_FUNC_SMBUS_READ_BYTE_DATA))
+	if (!i2c_check_functionality(client->adapter, I2C_FUNC_SMBUS_BYTE_DATA))
 		return -ENODEV;
 
 	data = devm_kzalloc_obj(&client->dev, struct lm25066_data);
@@ -668,7 +1090,10 @@ static int lm25066_probe(struct i2c_client *client)
 	  | PMBUS_HAVE_PIN | PMBUS_HAVE_IIN | PMBUS_HAVE_STATUS_INPUT
 	  | PMBUS_HAVE_TEMP | PMBUS_HAVE_STATUS_TEMP | PMBUS_HAVE_SAMPLES;
 
-	ret = lm25066_setup(client, data);
+	if (data->id == lm5066h)
+		ret = lm5066h_setup(client, data);
+	else
+		ret = lm25066_setup(client, data);
 	if (ret)
 		return ret;
 
@@ -680,6 +1105,8 @@ static int lm25066_probe(struct i2c_client *client)
 		shunt = 1000;
 
 	info->m[PSC_CURRENT_IN] = DIV_ROUND_CLOSEST_ULL((u64)info->m[PSC_CURRENT_IN] * shunt, 1000);
+	info->m[PSC_CURRENT_OUT] = DIV_ROUND_CLOSEST_ULL((u64)info->m[PSC_CURRENT_OUT] * shunt,
+							 1000);
 	info->m[PSC_POWER] = DIV_ROUND_CLOSEST_ULL((u64)info->m[PSC_POWER] * shunt, 1000);
 
 #if IS_ENABLED(CONFIG_SENSORS_LM25066_REGULATOR)

-- 
2.43.0

