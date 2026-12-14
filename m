Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259286;
	b=JSTgDYjGSvWROkDM7v8oI34qbqDrNZopSiaqkzYMOwORp0r0NEio5W/8E/1N5861TObd
	 bRHb6cz4cxNmSDWHMCTDONO/x/v1jPwXH5+XI1Rn0/AJ0jOCcdK7hafRLgW18kFk+cwsE
	 sBhF+s+u+8ozc2RemWGNyznx7EZ7qK1iQZasG5zxO0Bx34slQ83c0Pv6bmCfUeSBydr6e
	 UTPLHkbIDpAiJrtetF3xexBU/nbBRgY3eihSEys7AW/Mnra/pYJI7VgRZlvoMDwbRo78y
	 iRSx19ZOoFxrTLN4FZBmjylAPqo6t3aj8y311EzP4PhxBmcYnhGs3ooAMwJQJHiab4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=MwSrJYPTp1BF+gdQHe1i21CF+syGHD+0cnH3jQLs6XE=;
	b=A9zvz/D9D7byRSSojI++fb7n7bCiwXbM6q3aeBormXkh+4AdI3dSaQkdOfXWZjKl2aXo
	 5mv+LYPi42awxMQ0j3msw69aids2xPDjsdByrJ4gwytwlXxNOToBq82rtvBVAL9eEkSNL
	 s4gC1GuOPou6SWwWwffuilu2c82OjuEP8TjAOYegzYmj2wv8WdoiIM5/22ht84F2kh112
	 weKPm+ARzmBXDeA5C2OUmpARvnpr07Ws8NrP2Jd9EhUMOJmF+k3wQT7fcKogRTI3jis2+
	 SNVSpuCx0s+EkUC0ACXXPku1rK+w8oYboCXjCeE+L87Q+qp6NE0Wa18Q/J7UlHUuB7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Xgl2UQNH;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E99A606A334
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 14:41:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E99A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Xgl2UQNH
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a9be758734so1826973f8f.1
        for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 06:41:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797259285; x=1797864085; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MwSrJYPTp1BF+gdQHe1i21CF+syGHD+0cnH3jQLs6XE=;
        b=Xgl2UQNHTyXuJ2mDyN1BnFdICegMNXc5R4Gmsba28bfQsmcig/zZK/GctUSUoX/Tyi
         fZetfWudEYpwwsGpw6mw/UVS8g57CwXRhX4s5anGiTsWaKdngMUg/S6DHQe1R+0F7EDL
         ZzNH4heJNatK76u3R9sbLlElXdE/4MTXwweE+B7M2BfZYqnVHYGp7WzprOJPLXcGk7rH
         nwHuSAXbSA+Vlexdu5cGGnEUFoJ+7XPBRhR0+OoNqsg14PElfoZg7mvBDngrn6E3vOGr
         BgqlfLqC+whWklucwd4uYCSmbnaojj2sWrHFVpRlXZEd/eseFuv6lJRo8A9SoLDiv3ZK
         sLyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259285; x=1797864085;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MwSrJYPTp1BF+gdQHe1i21CF+syGHD+0cnH3jQLs6XE=;
        b=gFEd2lnqUg+7jZjELgkDpQjgMdV/1TkTcm62OZD+my8YP4s4dvPSwlk5s6No17d/RM
         s9fx0GNFPqEj5K8WvZgR/ZDb+soT/InrOo8M5PVk4CJibbDfzYeMteuXfYjXmI9JsZdr
         I1ORaVGUqU088/3dA2leRG5mO+74na+HU07BWt71UIFP3FxX7dTIQLh3p+Ace9HFUpSg
         m3Z4y69limbsPg6wGug7uTunJzTRHUNzb+UOhtqZnxsYUlICrRdON5IQiRc0xejl9lxu
         CgZFcpBC/axR4jUyd1COa3XgsRQDKO14LHkqI+w6OX2nXqyT8qrUXH0hIHbHq5yhfNpF
         uzlw==
X-Gm-Message-State: AB4q+uGdMe94jJualWGArUUVQusldLiwsAmCZ3chCyLRhy51eqXOvJbc
	g3oJFvsnn6IuUstPe66wUXSZZ+IowifZ+fguYixLPk3mqd9a0uqpEEBIqyFaArQox2c=
X-Gm-Gg: AZFdTZe855Tgm6tJu4LVE2VKSyY483CkVitDephTIxCPrVHp3FjyLXFBuLDMSZDCHq6
	ghZzDoURJnlBsAg1xHQ9NgUuvIJjBKLOTwZ6buqHNNkcZf8DpLh4LuAd0ko+ajrOlVHbgeN2PPU
	kX23uSmKZ7kVVTxRqj0Wgu5uC0raTI6LzCtUt7t/AiB6Qevz6sTZ5gv7VTcPIPKJ+PE4rqEYgNS
	8I3YXBWi4Zyel1YfF1NhT3Fgwb597iZIqYdd1z4ZR7BRt9d3l6NKCBdfCsAlnbFUXMTH4prhLlk
	U7Kle7G1xYnr0UJi44aeGpxxZhOaFw6ryl3JRH48Sr2hGow1K0oFoXXs66OeWzCcclLQVSmBGiQ
	q+qXqln5UNR+uWxcvLtmj+YQ0ukBWJ8zRn9GyzBdOipmJBJ4Ei+2Uklq1Gs1ARVP5XckMdxZ1if
	fzyt7EH+G76jW3qlv5mK0N8honE9sLpmMwi79SjpL9OGIhCE37ziR1of0sois5rJL3hnDwih18U
	1bOgjxFAunCIuNm/6q21l0bWJK2dd+emOCr8cvBqJB6x09CwYJLvldwfEzaoEaDGilqw8nn15DX
	Iqxp2zSVvswsPCBrLKXQk6qPT+2NI/G7rVsqMtx+RD7FWMEliIHfutn9SaRSBUFpnRYhPQi+m8j
	NklIiPccqfBRE6O0vgej4xcwEileS0IbwyOa5Jg==
X-Received: by 2002:a05:6000:2207:b0:4aa:5396:a7ad with SMTP id ffacd0b85a97d-4e4e7707e97mr14587761f8f.31.1797259284601;
        Mon, 14 Dec 2026 06:41:24 -0800 (PST)
Received: from [127.0.1.1] (2a02-842a-aa82-f701-f108-e3a8-38fb-79a8.rev.sfr.net. [2a02:842a:aa82:f701:f108:e3a8:38fb:79a8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm10951910f8f.51.2026.12.14.06.41.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:41:24 -0800 (PST)
From: "Julien Panis (TI)" <jpanis@baylibre.com>
Date: Mon, 14 Dec 2026 15:41:01 +0100
Subject: [PATCH 06/10] hwmon: (pmbus/lm25066) Move chip specific setup out
 of probe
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
Message-Id: <20261214-lm5066h-support-v1-6-d8d49ec150d3@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259274; l=6193;
 i=jpanis@baylibre.com; s=20230526; h=from:subject:message-id;
 bh=qShtwQyzO32BvjWN7eWggUeSWoadShUH7z5rM4oLf/Y=;
 b=5VH7aqeY8J+rE4E1v0MU6YUHs3sVYx+jvTWsHJu1AZ65pi5j+o0xsWl0PnVyYgzWg6s8Mq9Uj
 pynepjPdOQGCE+lFkhYsbV+ww9PqAu5fbO0lSLKcF+zedDeNjLmIWKH
X-Developer-Key: i=jpanis@baylibre.com; a=ed25519;
 pk=8eSM4/xkiHWz2M1Cw1U3m2/YfPbsUdEJPCWY3Mh9ekQ=

The probe function reads DEVICE_SETUP, applies the current limit
setting, picks the callbacks and expands the coefficient table into
pmbus_driver_info inline. All of that is specific to the register layout
of the currently supported chips.

Move it into a helper and factor the repetitive coefficient assignments
into a small function, so that a chip with a different register layout
can plug in its own setup without growing the probe function further.

No functional change.

Assisted-by: LLM
Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
---
 drivers/hwmon/pmbus/lm25066.c | 115 +++++++++++++++++++++++-------------------
 1 file changed, 63 insertions(+), 52 deletions(-)

diff --git a/drivers/hwmon/pmbus/lm25066.c b/drivers/hwmon/pmbus/lm25066.c
index 90cc39773c61..e6617f47ca84 100644
--- a/drivers/hwmon/pmbus/lm25066.c
+++ b/drivers/hwmon/pmbus/lm25066.c
@@ -552,28 +552,30 @@ static bool lm25066_alt_coeff(int id, int config)
 	return config & LM25066_DEV_SETUP_CL;
 }
 
-static int lm25066_probe(struct i2c_client *client)
+/* Assign one set of direct format coefficients to a sensor class */
+static void lm25066_set_coeff(struct pmbus_driver_info *info,
+			      int class, const struct __coeff *coeff)
 {
-	int config;
-	u32 shunt;
-	struct lm25066_data *data;
-	struct pmbus_driver_info *info;
-	const struct __coeff *coeff;
-
-	if (!i2c_check_functionality(client->adapter,
-				     I2C_FUNC_SMBUS_READ_BYTE_DATA))
-		return -ENODEV;
+	info->m[class] = coeff->m;
+	info->b[class] = coeff->b;
+	info->R[class] = coeff->R;
+}
 
-	data = devm_kzalloc_obj(&client->dev, struct lm25066_data);
-	if (!data)
-		return -ENOMEM;
+/*
+ * Read DEVICE_SETUP, apply the current limit setting requested through
+ * 'ti,current-range', and install the callbacks and conversion coefficients
+ * of the LM25056, LM25066, LM5064, LM5066 and LM5066i.
+ */
+static int lm25066_setup(struct i2c_client *client, struct lm25066_data *data)
+{
+	struct pmbus_driver_info *info = &data->info;
+	const struct __coeff *coeff = &lm25066_coeff[data->id][0];
+	int config;
 
 	config = i2c_smbus_read_byte_data(client, LM25066_DEVICE_SETUP);
 	if (config < 0)
 		return config;
 
-	data->id = (enum chips)(unsigned long)i2c_get_match_data(client);
-
 	if (data->id != lm25056) {
 		int config_new = config;
 		const char *cl_setting;
@@ -610,57 +612,66 @@ static int lm25066_probe(struct i2c_client *client)
 		}
 	}
 
-	info = &data->info;
-
-	info->pages = 1;
-	info->format[PSC_VOLTAGE_IN] = direct;
-	info->format[PSC_VOLTAGE_OUT] = direct;
-	info->format[PSC_CURRENT_IN] = direct;
-	info->format[PSC_TEMPERATURE] = direct;
-	info->format[PSC_POWER] = direct;
-
-	info->func[0] = PMBUS_HAVE_VIN | PMBUS_HAVE_VMON
-	  | PMBUS_HAVE_PIN | PMBUS_HAVE_IIN | PMBUS_HAVE_STATUS_INPUT
-	  | PMBUS_HAVE_TEMP | PMBUS_HAVE_STATUS_TEMP | PMBUS_HAVE_SAMPLES;
-
 	if (data->id == lm25056) {
 		info->func[0] |= PMBUS_HAVE_STATUS_VMON;
 		info->read_word_data = lm25056_read_word_data;
 		info->read_byte_data = lm25056_read_byte_data;
-		data->rlimit = 0x0fff;
 	} else {
 		info->func[0] |= PMBUS_HAVE_VOUT | PMBUS_HAVE_STATUS_VOUT;
 		info->read_word_data = lm25066_read_word_data;
-		data->rlimit = 0x0fff;
 	}
 	info->write_word_data = lm25066_write_word_data;
+	data->rlimit = 0x0fff;
+
+	lm25066_set_coeff(info, PSC_TEMPERATURE, &coeff[PSC_TEMPERATURE]);
+	lm25066_set_coeff(info, PSC_VOLTAGE_IN, &coeff[PSC_VOLTAGE_IN]);
+	lm25066_set_coeff(info, PSC_VOLTAGE_OUT, &coeff[PSC_VOLTAGE_OUT]);
 
-	coeff = &lm25066_coeff[data->id][0];
-	info->m[PSC_TEMPERATURE] = coeff[PSC_TEMPERATURE].m;
-	info->b[PSC_TEMPERATURE] = coeff[PSC_TEMPERATURE].b;
-	info->R[PSC_TEMPERATURE] = coeff[PSC_TEMPERATURE].R;
-	info->m[PSC_VOLTAGE_IN] = coeff[PSC_VOLTAGE_IN].m;
-	info->b[PSC_VOLTAGE_IN] = coeff[PSC_VOLTAGE_IN].b;
-	info->R[PSC_VOLTAGE_IN] = coeff[PSC_VOLTAGE_IN].R;
-	info->m[PSC_VOLTAGE_OUT] = coeff[PSC_VOLTAGE_OUT].m;
-	info->b[PSC_VOLTAGE_OUT] = coeff[PSC_VOLTAGE_OUT].b;
-	info->R[PSC_VOLTAGE_OUT] = coeff[PSC_VOLTAGE_OUT].R;
 	if (lm25066_alt_coeff(data->id, config)) {
-		info->m[PSC_CURRENT_IN] = coeff[PSC_CURRENT_IN_L].m;
-		info->b[PSC_CURRENT_IN] = coeff[PSC_CURRENT_IN_L].b;
-		info->R[PSC_CURRENT_IN] = coeff[PSC_CURRENT_IN_L].R;
-		info->m[PSC_POWER] = coeff[PSC_POWER_L].m;
-		info->b[PSC_POWER] = coeff[PSC_POWER_L].b;
-		info->R[PSC_POWER] = coeff[PSC_POWER_L].R;
+		lm25066_set_coeff(info, PSC_CURRENT_IN, &coeff[PSC_CURRENT_IN_L]);
+		lm25066_set_coeff(info, PSC_POWER, &coeff[PSC_POWER_L]);
 	} else {
-		info->m[PSC_CURRENT_IN] = coeff[PSC_CURRENT_IN].m;
-		info->b[PSC_CURRENT_IN] = coeff[PSC_CURRENT_IN].b;
-		info->R[PSC_CURRENT_IN] = coeff[PSC_CURRENT_IN].R;
-		info->m[PSC_POWER] = coeff[PSC_POWER].m;
-		info->b[PSC_POWER] = coeff[PSC_POWER].b;
-		info->R[PSC_POWER] = coeff[PSC_POWER].R;
+		lm25066_set_coeff(info, PSC_CURRENT_IN, &coeff[PSC_CURRENT_IN]);
+		lm25066_set_coeff(info, PSC_POWER, &coeff[PSC_POWER]);
 	}
 
+	return 0;
+}
+
+static int lm25066_probe(struct i2c_client *client)
+{
+	struct pmbus_driver_info *info;
+	struct lm25066_data *data;
+	u32 shunt;
+	int ret;
+
+	if (!i2c_check_functionality(client->adapter,
+				     I2C_FUNC_SMBUS_READ_BYTE_DATA))
+		return -ENODEV;
+
+	data = devm_kzalloc_obj(&client->dev, struct lm25066_data);
+	if (!data)
+		return -ENOMEM;
+
+	data->id = (enum chips)(unsigned long)i2c_get_match_data(client);
+
+	info = &data->info;
+
+	info->pages = 1;
+	info->format[PSC_VOLTAGE_IN] = direct;
+	info->format[PSC_VOLTAGE_OUT] = direct;
+	info->format[PSC_CURRENT_IN] = direct;
+	info->format[PSC_TEMPERATURE] = direct;
+	info->format[PSC_POWER] = direct;
+
+	info->func[0] = PMBUS_HAVE_VIN | PMBUS_HAVE_VMON
+	  | PMBUS_HAVE_PIN | PMBUS_HAVE_IIN | PMBUS_HAVE_STATUS_INPUT
+	  | PMBUS_HAVE_TEMP | PMBUS_HAVE_STATUS_TEMP | PMBUS_HAVE_SAMPLES;
+
+	ret = lm25066_setup(client, data);
+	if (ret)
+		return ret;
+
 	/*
 	 * Values in the TI datasheets are normalized for a 1mOhm sense
 	 * resistor; assume that unless DT specifies a value explicitly.

-- 
2.43.0

