Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287672;
	b=R7NNXsBqiGVi54z+bTSXdI8axEwwoojP/6bqNhQ2siYBHFqlKazwN0+swzkgQfkxbJxO
	 ZwWQ1M41IPvr2/m1uIem/yEOBY75vE6OsLL7D4T73uUzR48+b5OGqFmzdg2LsRyemuOl3
	 M368cNsstwKK8ZBUYSGiSBQ2A0SvhrS2G73krROInOgY/zm1IO4mFDX1QIh2Ku+MBxWQW
	 zJWL6gKo/N7jHTQbeBLEYrk0mVkQRwWBN1AfMQXNEhYGWyUZStruHR7kEI3Xl3BZtzrgk
	 Nf0Tr/+spYFpgpPjUMEIa9Xo0Wflp8GwLUNEjZmPAg4E3x2rlOR2e0TN/kvL6K+z6xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=MjNHirMzrKQwwpJLkUSnHBBva3NneAACWpYYL6Z+zes=;
	b=kvk/sh6dTByW8oqgn6lB69z7HHf2KBchKaY84IimOvv7sQ99+WNqjPaOyYZll+untsb9
	 dt4lGRkCJPz+1gl7xqwigK8O5eKBjeoglBu8dpmlgyBaPXEFW8MXRkOd7CRigYErNdYOh
	 EZPUIDpvbM21+iS9yOFQMERdol6aTi0QAiAQJR7yy9qsH38l8d7WlSA24LI2AWioq5//6
	 8rerSWCAcXJWtiErFRkfeu36zudojeBIXL/eqSfC0GrG0C+MIfGlPczIKQUpfD/0A189F
	 LZdnZcl78IfSYSiWP9OfSC9GAQXl3etrYWeJ93kWQgOAZXEaYkdrf/3F2NByqjhANig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=fGcohX12;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B194606A327
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 22:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B194606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=fGcohX12
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNR4C6rzlfvq2;
	Mon, 14 Dec 2026 22:34:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287668; x=1799879669; bh=MjNHi
	rMzrKQwwpJLkUSnHBBva3NneAACWpYYL6Z+zes=; b=fGcohX12+B/q3djTxAK4F
	BoPyUdghNAjnIP9aD19dSMX1Nq0XvvH0xAQIVn/CThDUaIEh7AFy/Cfp/MtNku3N
	Gyk5ApN7yzj4QYZQoUkmO52hNcZg2MAfUG6WCD5MdV9G+f9mZrtKzCPVl7T6kU6G
	AVOD92Jinz7QYg8KGFIymcD/VWIoR2xgbAcAsh2djU3rNBhSyx0eDg53NBQ+sLkG
	0uIvgxLWbEzKhd+mgij2g0ERzmrGs8uQt7NRo5Bw2wCayNMH+Gco80Gvz1rPDvbU
	QFW7pm8dr6Y8aojy8S5ryOdJLviditYut4CpGb5LKmsScwbYp6x5eYFNNRwpZR0/
	w==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id cKPOW0y59K4c; Mon, 14 Dec 2026 22:34:28 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFNM3FvCzlfl5t;
	Mon, 14 Dec 2026 22:34:27 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openbmc@lists.ozlabs.org,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH v2 20/23] hwmon: (npcm750-pwm-fan) Fix identifier typos
Date: Mon, 14 Dec 2026 14:34:01 -0800
Message-ID: <ceb4b6ca87b3bb2197ee89885fefaa573e937455.1797287344.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <cover.1797287344.git.bvanassche@acm.org>
References: <cover.1797287344.git.bvanassche@acm.org>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Rename misspelled identifiers PWN_CNT_DEFAULT, pmw_ch,
npxm7xx_hwmon_info, and npxm8xx_hwmon_info to PWM_CNT_DEFAULT, pwm_ch,
npcm7xx_hwmon_info, and npcm8xx_hwmon_info. No functional change.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index 50c6bec0a97c..448acd2330de 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -60,7 +60,7 @@
 #define NPCM7XX_PWM_PRESCALE2_DEFAULT_CH3	0x4000
=20
 #define PWM_OUTPUT_FREQ_25KHZ			25000
-#define PWN_CNT_DEFAULT				256
+#define PWM_CNT_DEFAULT				256
 #define MIN_PRESCALE1				2
 #define NPCM7XX_PWM_PRESCALE_SHIFT_CH01		8
=20
@@ -493,13 +493,13 @@ static int npcm7xx_read_pwm(struct device *dev, u32=
 attr, int channel,
 			    long *val)
 {
 	struct npcm7xx_pwm_fan_data *data =3D dev_get_drvdata(dev);
-	u32 pmw_ch =3D (channel % NPCM7XX_PWM_MAX_CHN_NUM_IN_A_MODULE);
+	u32 pwm_ch =3D (channel % NPCM7XX_PWM_MAX_CHN_NUM_IN_A_MODULE);
 	u32 module =3D (channel / NPCM7XX_PWM_MAX_CHN_NUM_IN_A_MODULE);
=20
 	switch (attr) {
 	case hwmon_pwm_input:
 		*val =3D ioread32
-			(NPCM7XX_PWM_REG_CMRx(data->pwm_base, module, pmw_ch));
+			(NPCM7XX_PWM_REG_CMRx(data->pwm_base, module, pwm_ch));
 		return 0;
 	default:
 		return -EOPNOTSUPP;
@@ -665,11 +665,11 @@ static const struct hwmon_chip_info npcm7xx_chip_in=
fo =3D {
 	.info =3D npcm7xx_info,
 };
=20
-static const struct npcm_hwmon_info npxm7xx_hwmon_info =3D {
+static const struct npcm_hwmon_info npcm7xx_hwmon_info =3D {
 	.pwm_max_channel =3D 8,
 };
=20
-static const struct npcm_hwmon_info npxm8xx_hwmon_info =3D {
+static const struct npcm_hwmon_info npcm8xx_hwmon_info =3D {
 	.pwm_max_channel =3D 12,
 };
=20
@@ -682,7 +682,7 @@ static u32 npcm7xx_pwm_init(struct npcm7xx_pwm_fan_da=
ta *data)
 	pwm_clk_freq =3D clk_get_rate(data->pwm_clk);
=20
 	/* Adjust NPCM7xx PWMs output frequency to ~25Khz */
-	output_freq =3D pwm_clk_freq / PWN_CNT_DEFAULT;
+	output_freq =3D pwm_clk_freq / PWM_CNT_DEFAULT;
 	prescale_val =3D DIV_ROUND_CLOSEST(output_freq, PWM_OUTPUT_FREQ_25KHZ);
=20
 	/* If prescale_val =3D 0, then the prescale output clock is stopped */
@@ -1135,8 +1135,8 @@ static int npcm7xx_pwm_fan_probe(struct platform_de=
vice *pdev)
 }
=20
 static const struct of_device_id of_pwm_fan_match_table[] =3D {
-	{ .compatible =3D "nuvoton,npcm750-pwm-fan", .data =3D &npxm7xx_hwmon_i=
nfo},
-	{ .compatible =3D "nuvoton,npcm845-pwm-fan", .data =3D &npxm8xx_hwmon_i=
nfo},
+	{ .compatible =3D "nuvoton,npcm750-pwm-fan", .data =3D &npcm7xx_hwmon_i=
nfo},
+	{ .compatible =3D "nuvoton,npcm845-pwm-fan", .data =3D &npcm8xx_hwmon_i=
nfo},
 	{},
 };
 MODULE_DEVICE_TABLE(of, of_pwm_fan_match_table);
