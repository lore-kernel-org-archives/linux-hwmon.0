Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795995782;
	b=AFzmB/K1Dd8wKhen4igpDUxAG6UJ64KZEd/uQn9UlnTEaWiWyqnvA//ORUzOWZqQFEwE
	 7zWLzS2FzwbMLbpkHkYFX1JxxCufyfQh2GrkezJOy/+C726l7U5/cvN5IbzvHB2o+zkL1
	 Uk3W06ewJtznbPWkSR8CF4vpL5HSluBqwNhgZGGpwWOHxToixNBZr7LuS+W52r5aAQUZh
	 GTjjzT514m5XkPiUjkSGa84Up/cXbrJ785kEDhAZwZqPF3QGym8IWYxEG+Z9ARmwQQ2Dy
	 75I2lnkRYIY8xzLFg4BPy4Jf5krvTgG4EiNw1we5UJw7g9CJTTcRsfQp8n8MuwQCl/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795995782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ljY0tNW9PNr1fGhjdZp6ICL7iiLx13ukpHdmwRBVFiw=;
	b=skL3YPzv3ONgZrB5j4DvKaKTswPpaVvjgS+vWYAlwgBm0t6igHYQ7/G9gZhahzhEt45E
	 JW7tRwm85pUY+3kyb0aL56Al+IgIKJbKsYO32+L4q6dhvumT2e6fU9vHmPCGwr6vIp6b3
	 ysHqBOU5U8Kdq4Af09LYVy/PR7UQMD3toDQG15XCip33K9iR6an0rBxaDIflqdAQ7bfVR
	 ZtkRWTjO2Ns7EZvqYGaSZ6P1fMqq9v8ZOCHruKAfkvKDSsT0ePuc2LXn7ONHCUtRAnvOV
	 ZeiDSgH9hlB7uag0fhwpMENnDP2Vgpkwivn41Xh3zWCXq9PJcs8eU0MimhnsOtl95UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lfzds1aP;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4752C606A327
	for <linux-hwmon@vger.kernel.org>; Sun, 29 Nov 2026 23:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4752C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lfzds1aP
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso51759945e9.0
        for <linux-hwmon@vger.kernel.org>; Sun, 29 Nov 2026 15:43:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795995781; x=1796600581; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ljY0tNW9PNr1fGhjdZp6ICL7iiLx13ukpHdmwRBVFiw=;
        b=lfzds1aP92waBsacFjmWStlSPRReiDmMwIMJtlQu4SN/1DDuRuGu6B8U8NQ2hdokyH
         GTroQniRzJmF7jqn6NUawIBHiQitzSuOJ4+Pt6XcbzBpUx/cuXIxHnM2sDieGg4JwkSR
         QIb6AG5vcjWL8Z0qqx4sceIpm1Z/qnwJ7REJmJcpZxQJ6EkBC7sZ/k9a/C5ya5+OGYS2
         QfTsTf7jbrj/V3s31bbKnzKbj+Sz9n5qms/Bjm2tiXAHjdN0qf/c7l6JksI6gSE8CLs2
         HZ7zIG+A2qg5aHugU4bOccURDAwtWW9K3pf8lIWIol23JSP8wjJDBOs0ISD+6DVouWpK
         wrBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795995781; x=1796600581;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ljY0tNW9PNr1fGhjdZp6ICL7iiLx13ukpHdmwRBVFiw=;
        b=T495u4Vxz6EulBIbAeB6sQ+tXUKnkQZrFJRcIwL3VB5HZdA0kjBYp7DbqM7EsO7zNH
         3jLj3W9tIFTU6BdFZsyv9YFTuGC+jqBrp9rx6qNAwmLIsFoOJfznlE3PwWm+3/nyGjuk
         YvRFlAs4cIrog0abVRLceU5sgp+ypYhx3ayOSdPMKYtm/iz0YLZgk/LfLoFizWH2KARN
         NpbcMp9W/327a1UrejzvBISkmb+VLMw5xMkwPJKQQX0LuZmqOBfaECfyDg4DpBlzdMJm
         2D8OBQ/YVVrWq3h2a79mv2iRwU61h+aebnj446gRoViTCwr/NzEdRZdMPFs99hdyorFD
         c+aA==
X-Forwarded-Encrypted: i=1; AL+hErH83VaodqwLuvUedjdUzfxDTlQQ9tyd214/W8jvXW08OpSmUrg2YHJ8hQUUn/DRLU55w2iYmWplgVdrfg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8fPElbNRLUlWVQJoB7KZNBXHA5IqTX3E8N3A0O6QzgtJimfm/u
	HoidNP9imTLeAt2sTo1ZYekGBU0fAuDXbYe2Ogj+adAu32T7qLJk2Mse
X-Gm-Gg: AZFdTZesHJf7mfcHJNAztayZ1GA7mKubfXEIWg1/3zDwxHhumMC1lLJRkSb8Y7loegF
	vfb5UBtFAJGKsRH+jwcLqjdi7r4ElrTVZtNIszvYGbe68Y67ggL4MCtrp+8AdC5/TrYyr+ZWAiU
	R2Xkxlyb6JbakGEiaPVX2WXXxuwYt9xI9bLL/cjIulCuKsjWqEfb0uus4dJxwUAfLUdeMxXRziz
	7UA6beja213Mu09VDlpLYVfRgpaijnR4wWcEwnwg+MUkwttnGBm5CFAHXK4vjhQEmd9UN6PEAXf
	E6FAeRkPbH+RQ964wC1EXeS+TLMBpyEwudsQ127Yn2JvCbj+6U4IBfkmUBZzIWrPny2DwhOQvBY
	6KIsHkMIoHagK40jB33bmKXAt3W4wxYxjvojCyt8wrZEdeW8J3lSbNRu254J4EC57yyqyhj83oX
	3Dq2tPdeibl2+0fOaDIScmbWAbw6Ya9x+mzhq/l/2pXnQDOEM2uO6JBZVCFZaRXX7V/Vyl7chC3
	lkLslnWPl2awGI6pnxAREGIedT5yNPaH0jNjt0snBwWIPjbMrClUL1WcCMpnoDPGgdTzBsisEFx
	kFBZ+xiwR70FNM5yvP+o
X-Received: by 2002:a05:600c:3555:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bb8881da76mr635575085e9.34.1795995780560;
        Sun, 29 Nov 2026 15:43:00 -0800 (PST)
Received: from debian ([185.57.100.179])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9066f6e6sm446591005e9.3.2026.11.29.15.42.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:43:00 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alistair Francis <alistair@alistair23.me>,
	Andreas Kemnade <andreas@kemnade.info>,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 1/2] hwmon: sy7636a: read the temperature only while the rails are on
Date: Sun, 29 Nov 2026 23:42:06 +0000
Message-ID: <20261129234207.138115-2-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129234207.138115-1-pmazzini@gmail.com>
References: <20261129234207.138115-1-pmazzini@gmail.com>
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

The driver enables VCOM at probe, which keeps the panel's high voltage
rails on for good. Read the temperature only while the rails are on, when
the chip samples it, and return -ENODATA otherwise. Read power good with
it in one transfer, so the value can not be from before the first sample
or after the rails went off.

Acked-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
 drivers/hwmon/sy7636a-hwmon.c | 35 ++++++++++++++++++++++++-----------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/drivers/hwmon/sy7636a-hwmon.c b/drivers/hwmon/sy7636a-hwmon.c
index a6b47452e29e..a8bfbf1716a1 100644
--- a/drivers/hwmon/sy7636a-hwmon.c
+++ b/drivers/hwmon/sy7636a-hwmon.c
@@ -9,26 +9,43 @@
  */
 
 #include <linux/auxiliary_bus.h>
+#include <linux/bits.h>
 #include <linux/err.h>
 #include <linux/hwmon.h>
 #include <linux/module.h>
 #include <linux/regmap.h>
-#include <linux/regulator/machine.h>
 
-#define SY7636A_REG_TERMISTOR_READOUT	0x08
+#define SY7636A_REG_FAULT_FLAG		0x07
+#define SY7636A_FAULT_FLAG_PG		BIT(0)
 
 static int sy7636a_read(struct device *dev, enum hwmon_sensor_types type,
 			u32 attr, int channel, long *temp)
 {
 	struct regmap *regmap = dev_get_drvdata(dev);
-	int ret, reg_val;
-
-	ret = regmap_read(regmap,
-			  SY7636A_REG_TERMISTOR_READOUT, &reg_val);
+	u8 buf[2];
+	int ret;
+
+	/*
+	 * The thermistor is sampled while ON_OFF is set, but the first sample
+	 * is only ready after the ADC sampling and conversion time (ADC_SPL +
+	 * ADC_DEL in the datasheet); until then it holds its reset value, 0.
+	 * PG is only set once all rails are up, after the first sample, so
+	 * read it in the same transfer and report the temperature only while
+	 * it is set.
+	 *
+	 * With ON_OFF set but PG low (rails still ramping up, or a fault), no
+	 * temperature is reported even if one may be available. That is
+	 * accepted: the display driver reads the temperature only while it
+	 * holds the rails on, after power good.
+	 */
+	ret = regmap_bulk_read(regmap, SY7636A_REG_FAULT_FLAG, buf, sizeof(buf));
 	if (ret)
 		return ret;
 
-	*temp = (s8)reg_val * 1000;
+	if (!(buf[0] & SY7636A_FAULT_FLAG_PG))
+		return -ENODATA;
+
+	*temp = (s8)buf[1] * 1000;
 
 	return 0;
 }
@@ -72,10 +89,6 @@ static int sy7636a_sensor_probe(struct auxiliary_device *adev,
 	if (!regmap)
 		return -ENODEV;
 
-	err = devm_regulator_get_enable(&adev->dev, "vcom");
-	if (err)
-		return err;
-
 	hwmon_dev = devm_hwmon_device_register_with_info(&adev->dev,
 							 "sy7636a_temperature", regmap,
 							 &sy7636a_chip_info, NULL);
-- 
2.52.1

