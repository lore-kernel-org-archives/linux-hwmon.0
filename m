Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034480;
	b=pFwWuIhzsQ2aXv/6kT5+Xy1HfJxN9TbVb+Ht+EHKu+dPWRAntdmS5glqfnGsDfBytjA6
	 EftZX2CwTKidppbEmoHalyZeIbV7TgHXuhwrVdgnu+Sfh0b80B45yT+5qfVW5uJ++Ny+B
	 rS9OnGqI3C/9x6cGlWVB6e5qltJUAfijK5vF42mcRooU6ucE3QZvT1RPMmEkNboNwv7CR
	 lMxkqrxH0FUkmB8+G2sw9OMjrkgIH0ZnBdyZjFSiGuafph2dQo7y0p9/x0fnkOwtzMw7y
	 /vh3xXrU5UHYBRC59kiJR6msMUKLqo+G36fbD53TtKM0agHIHedDOkmHDfhi34YsWEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=4WzJaqnaYXxtPzp2GFGCM4eZu5v3OD4Bz03gN6ZCnnA=;
	b=BNdl0vJ2TavSBbfw4kt8SN83kAWhqE6tRe/8hhS9TF9LbWG63yva9q2I0OXftD6E1ImS
	 pFk3EpgSAhj0xAKCkWn/RZA2sbOxlxdbeWseHM4NYc2XEo04N7qC5PCZ2ieAskp9C3VN7
	 AuxJ2Rm61ObipVEdMfkfTufUDPAgJwSwtfUytpCA2Ico29S7SZ7svZIu9uleGHMt4/r5t
	 Y1srfwxyGh4p3kn3tHNpn60iYuKkdN+PMXw+Uwo/FC9+I/H0ZGfcVD1sHiMT5ZUEdAjrE
	 JnF9E0OD0B5eIV8vw1AfWUIhv/SbWheH/EsCD8B2EdFoguo3I0gCg77ftdhKYsqDfQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=144sqB3v;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF340606A32F
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 00:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF340606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=144sqB3v
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRlG48Jgz1XMYJT;
	Sat, 12 Dec 2026 00:14:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034470; x=1799626471; bh=4WzJa
	qnaYXxtPzp2GFGCM4eZu5v3OD4Bz03gN6ZCnnA=; b=144sqB3v9TXA+18niDgOi
	Oz+sHodrzuppD1fNPTaLVMuR/EKO9ZmrnQWiogMbTRNom2ur2PPUnfQk4vlihHDJ
	SFKDZqdl8I/6Hxf+VG84cFEzhKzUphniRnMMqqQohnc+cwl2iYSVi1TIl2wmxTN1
	jCoNvzUBEXXUtrBp0LEeRX2fpInH03o8Y5jpoZm4WuefUZqKkuoGG/2mjuo19961
	ogS/ZzqD+RC85bi9G6JC/l04BFSgIlmOS6RE2wXXn1poodeFPS0eZ0s7zg4k+8DL
	npZIiqfR/NuQ5D7/FQOnRgC2UygSmEpz+8mJEXsaElqMV86/P1EuM3bswKPLBvur
	A==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id tSyp4WZaC5pg; Sat, 12 Dec 2026 00:14:30 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl76lZFz1XMlXJ;
	Sat, 12 Dec 2026 00:14:27 +0000 (UTC)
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
Subject: [PATCH 20/23] hwmon: (npcm750-pwm-fan) Fix identifier typos
Date: Fri, 11 Dec 2026 16:14:01 -0800
Message-ID: <7f4c8403a398b3dcf6b79ddc9a544d76ee35980c.1797034230.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <a069dd5c4cd061ec1a7b8e5a7380decf3152f0a5.1797034230.git.bvanassche@acm.org>
References: <a069dd5c4cd061ec1a7b8e5a7380decf3152f0a5.1797034230.git.bvanassche@acm.org>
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
index c5721f2265b3..b00a1495437f 100644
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
@@ -1132,8 +1132,8 @@ static int npcm7xx_pwm_fan_probe(struct platform_de=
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
