Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034481;
	b=PaAwUr/HHeKGKc0yml76CGMACp/uwI8Mpb7bXOcOVMoFvVeQderoLbkSxN82maSGHQe1
	 +iNJ12n62QzKq8XoEa1GZCVPEBp6FsSoVEgWeF1QB6b7Id+5YVS2MYR4QznJ3UzNXCa3t
	 LpjbW/ixws+Ovb/HzMSuZ4QZjugwBCskK7ZktP2SNPf8PmcTY0p2oISuwd6/ZX5rJd5GJ
	 tVkUMEtK/KCz8PcB7R1hQ/BdutPaJrGr/mfhTuHzz8jSP6mfRS9j+tN5a0ddnJKKHa/o8
	 FTBB7V8UfAdEjknCg/IwLghP/wolId79RVkIncnXtG5HhkCowIByZ4iqcq/33vv2r6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=NVNn5gzXW3Yrq/3U122UUbMH7ojOa78m9L225sfTZbM=;
	b=yytQKjoBEXIPNoTtxXYh5vUb57KE9N32ywZXnzF2rCf+tTEoSU34g5QHnbGAc1qnR0MM
	 S7ohf2f9niaW8rp2l4pZEuX9ieyKYE8AYPp3V+QTpFIOBVLRH86UILfg1VvR2j9Rtz4xo
	 VhFy3rtloBegtikft4cy+BNmPqKLMrDC8jLh+xcFWTxjcOz8nWKgOjD3UC99g7GNoLLpk
	 74bQx5V5x92iWdJZN/2zUrcsePgua5d4ql0ksE/r8AeZBfQ4sdg51kvvjx6hZ4k1ASXDV
	 47gJp2SZo27JZBjVblK5rh9fUgTcMZFrK1K6NjuSgRwRUxow7lP5YeM5RqS50k7PCog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=KCQ5uWZq;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83079606A32D
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 00:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83079606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=KCQ5uWZq
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRlK6THPz1XMlXM;
	Sat, 12 Dec 2026 00:14:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034468; x=1799626469; bh=NVNn5
	gzXW3Yrq/3U122UUbMH7ojOa78m9L225sfTZbM=; b=KCQ5uWZqRpvTSWwA5pKw3
	wdYZf969GXYGfmB5erInm3UAzJ4CF5Xo92X+Uirp6Whogyed0vjBEi+YWBd44NDk
	SjK/znlA/J79F892DdUYRrB53c6lwn2JQcXE8U58XVQcuGCcJ62GrEzVW1WM/oqx
	IWLF2I9Ff6CVAU9N03BhND2FmTPrynq+uBPEPOCy+gfyPvxloxhvngiVU1OSD313
	Kmn4nJYp040uuDRcOrWuKlW+FehDJt7fqLDE4omUMMX704AVaLLhnsESNixW9LEK
	CBk0I9TlgEnLU8luiOH+IgejPcyuAFbcgWFrPLDMVvqKcYniWYiAUs6T9q91Qq0X
	Q==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id KjWFVRPuTpu3; Sat, 12 Dec 2026 00:14:28 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl364j7z1XM30w;
	Sat, 12 Dec 2026 00:14:23 +0000 (UTC)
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
Subject: [PATCH 12/23] hwmon: (npcm750-pwm-fan) Group per-module fan state in a struct
Date: Fri, 11 Dec 2026 16:13:53 -0800
Message-ID: <988e43219dae4d9d3b540146598b151597b57835.1797034230.git.bvanassche@acm.org>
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

Each fan module owns one spinlock and two npcm7xx_fan_dev comparator
entries. Group each module's spinlock and two dev[] entries into struct
npcm7xx_fan_module and replace fan_lock[] and fan_dev[] in struct
npcm7xx_pwm_fan_data with fan_module[].

Drop the now-unused NPCM7XX_FAN_INPUT() macro and fan_id parameter in
favor of indexing fan_module[module].dev[cmp] directly. No functional
change.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 81 +++++++++++++++++----------------
 1 file changed, 41 insertions(+), 40 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index 6fb701eb5f78..42bd4f9b43d8 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -164,9 +164,6 @@
 #define NPCM7XX_FAN_CMPA				0
 #define NPCM7XX_FAN_CMPB				1
=20
-/* Obtain the fan number */
-#define NPCM7XX_FAN_INPUT(fan, cmp)		(((fan) << 1) + (cmp))
-
 /* fan sample status */
 #define FAN_DISABLE				0xFF
 #define FAN_INIT				0x00
@@ -184,6 +181,12 @@ struct npcm7xx_fan_dev {
 	u32 fan_cnt_tmp;
 };
=20
+struct npcm7xx_fan_module {
+	/* serializes @dev and fan tach register updates */
+	spinlock_t lock;
+	struct npcm7xx_fan_dev dev[NPCM7XX_FAN_MAX_CHN_NUM_IN_A_MODULE];
+};
+
 struct npcm7xx_cooling_device {
 	char name[THERMAL_NAME_LENGTH];
 	struct npcm7xx_pwm_fan_data *data;
@@ -202,13 +205,12 @@ struct npcm7xx_pwm_fan_data {
 	struct clk *fan_clk;
 	/* serializes CMR/CR updates from hwmon and the cooling devices */
 	struct mutex pwm_lock[NPCM7XX_PWM_MAX_MODULES];
-	spinlock_t fan_lock[NPCM7XX_FAN_MAX_MODULE];
+	struct npcm7xx_fan_module fan_module[NPCM7XX_FAN_MAX_MODULE];
 	int fan_irq[NPCM7XX_FAN_MAX_MODULE];
 	bool pwm_present[NPCM7XX_PWM_MAX_CHN_NUM];
 	bool fan_present[NPCM7XX_FAN_MAX_CHN_NUM];
 	u32 input_clk_freq;
 	struct timer_list fan_timer;
-	struct npcm7xx_fan_dev fan_dev[NPCM7XX_FAN_MAX_CHN_NUM];
 	struct npcm7xx_cooling_device *cdev[NPCM7XX_PWM_MAX_CHN_NUM];
 	const struct npcm_hwmon_info *info;
 	u8 fan_select;
@@ -268,18 +270,17 @@ static int npcm7xx_pwm_config_set(struct npcm7xx_pw=
m_fan_data *data,
=20
 static inline void npcm7xx_fan_start_capture(struct npcm7xx_pwm_fan_data=
 *data,
 					     u8 fan, u8 cmp)
-	__must_hold(&data->fan_lock[fan])
+	__must_hold(&data->fan_module[fan].lock)
 {
-	u8 fan_id =3D NPCM7XX_FAN_INPUT(fan, cmp);
 	u8 reg_mode;
 	u8 reg_int;
=20
 	/* to check whether any fan tach is enable */
-	if (data->fan_dev[fan_id].fan_st_flg =3D=3D FAN_DISABLE)
+	if (data->fan_module[fan].dev[cmp].fan_st_flg =3D=3D FAN_DISABLE)
 		return;
=20
 	/* reset status */
-	data->fan_dev[fan_id].fan_st_flg =3D FAN_INIT;
+	data->fan_module[fan].dev[cmp].fan_st_flg =3D FAN_INIT;
 	reg_int =3D ioread8(NPCM7XX_FAN_REG_TIEN(data->fan_base, fan));
=20
 	/*
@@ -335,7 +336,7 @@ static void npcm7xx_fan_polling(struct timer_list *t)
 	 */
 	for (i =3D data->fan_select; i < NPCM7XX_FAN_MAX_MODULE;
 	      i =3D i + 4) {
-		scoped_guard(spinlock_irqsave, &data->fan_lock[i]) {
+		scoped_guard(spinlock_irqsave, &data->fan_module[i].lock) {
 			/* clear the flag and reset the counter (TCNT) */
 			iowrite8(NPCM7XX_FAN_TICLR_CLEAR_ALL,
 				 NPCM7XX_FAN_REG_TICLR(data->fan_base, i));
@@ -372,7 +373,7 @@ static void npcm7xx_fan_cleanup(void *timer)
 }
=20
 static inline void npcm7xx_fan_compute(struct npcm7xx_pwm_fan_data *data=
,
-				       u8 fan, u8 cmp, u8 fan_id, u8 flag_int,
+				       u8 fan, u8 cmp, u8 flag_int,
 				       u8 flag_mode, u8 flag_clear)
 {
 	u8  reg_int;
@@ -387,34 +388,36 @@ static inline void npcm7xx_fan_compute(struct npcm7=
xx_pwm_fan_data *data,
 	/* clear capature flag, H/W will auto reset the NPCM7XX_FAN_TCNTx */
 	iowrite8(flag_clear, NPCM7XX_FAN_REG_TICLR(data->fan_base, fan));
=20
-	if (data->fan_dev[fan_id].fan_st_flg =3D=3D FAN_INIT) {
+	if (data->fan_module[fan].dev[cmp].fan_st_flg =3D=3D FAN_INIT) {
 		/* First capture, drop it */
-		data->fan_dev[fan_id].fan_st_flg =3D
+		data->fan_module[fan].dev[cmp].fan_st_flg =3D
 			FAN_PREPARE_TO_GET_FIRST_CAPTURE;
=20
 		/* reset counter */
-		data->fan_dev[fan_id].fan_cnt_tmp =3D 0;
-	} else if (data->fan_dev[fan_id].fan_st_flg < FAN_ENOUGH_SAMPLE) {
+		data->fan_module[fan].dev[cmp].fan_cnt_tmp =3D 0;
+	} else if (data->fan_module[fan].dev[cmp].fan_st_flg <
+		   FAN_ENOUGH_SAMPLE) {
 		/*
 		 * collect the enough sample,
 		 * (ex: 2 pulse fan need to get 2 sample)
 		 */
-		data->fan_dev[fan_id].fan_cnt_tmp +=3D
+		data->fan_module[fan].dev[cmp].fan_cnt_tmp +=3D
 			(NPCM7XX_FAN_TCNT - fan_cap);
=20
-		data->fan_dev[fan_id].fan_st_flg++;
+		data->fan_module[fan].dev[cmp].fan_st_flg++;
 	} else {
 		/* get enough sample or fan disable */
-		if (data->fan_dev[fan_id].fan_st_flg =3D=3D FAN_ENOUGH_SAMPLE) {
-			data->fan_dev[fan_id].fan_cnt_tmp +=3D
+		if (data->fan_module[fan].dev[cmp].fan_st_flg =3D=3D
+		    FAN_ENOUGH_SAMPLE) {
+			data->fan_module[fan].dev[cmp].fan_cnt_tmp +=3D
 				(NPCM7XX_FAN_TCNT - fan_cap);
=20
 			/* compute finial average cnt per pulse */
-			data->fan_dev[fan_id].fan_cnt =3D
-				data->fan_dev[fan_id].fan_cnt_tmp /
+			data->fan_module[fan].dev[cmp].fan_cnt =3D
+				data->fan_module[fan].dev[cmp].fan_cnt_tmp /
 				FAN_ENOUGH_SAMPLE;
=20
-			data->fan_dev[fan_id].fan_st_flg =3D FAN_INIT;
+			data->fan_module[fan].dev[cmp].fan_st_flg =3D FAN_INIT;
 		}
=20
 		reg_int =3D  ioread8(NPCM7XX_FAN_REG_TIEN(data->fan_base, fan));
@@ -440,9 +443,6 @@ static inline void npcm7xx_check_cmp(struct npcm7xx_p=
wm_fan_data *data,
 	u8 flag_clear;
 	u8 flag_int;
 	u8 flag_mode;
-	u8 fan_id;
-
-	fan_id =3D NPCM7XX_FAN_INPUT(fan, cmp);
=20
 	if (cmp =3D=3D NPCM7XX_FAN_CMPA) {
 		flag_cap =3D NPCM7XX_FAN_TICTRL_TAPND;
@@ -480,11 +480,11 @@ static inline void npcm7xx_check_cmp(struct npcm7xx=
_pwm_fan_data *data,
 		 *  connect or speed is lower than 10.6Hz (320RPM/pulse2).
 		 *  In these situation, the RPM output should be zero.
 		 */
-		data->fan_dev[fan_id].fan_cnt =3D 0;
+		data->fan_module[fan].dev[cmp].fan_cnt =3D 0;
 	} else {
 	    /* input capture is occurred */
 		if (flag & flag_cap)
-			npcm7xx_fan_compute(data, fan, cmp, fan_id, flag_int,
+			npcm7xx_fan_compute(data, fan, cmp, flag_int,
 					    flag_mode, flag_clear);
 	}
 }
@@ -496,7 +496,7 @@ static irqreturn_t npcm7xx_fan_isr(int irq, void *dev=
_id)
 	u8 flag;
=20
 	module =3D irq - data->fan_irq[0];
-	guard(spinlock_irqsave)(&data->fan_lock[module]);
+	guard(spinlock_irqsave)(&data->fan_module[module].lock);
=20
 	flag =3D ioread8(NPCM7XX_FAN_REG_TICTRL(data->fan_base, module));
 	if (flag > 0) {
@@ -565,14 +565,15 @@ static int npcm7xx_read_fan(struct device *dev, u32=
 attr, int channel,
 {
 	struct npcm7xx_pwm_fan_data *data =3D dev_get_drvdata(dev);
 	u32 module =3D channel / NPCM7XX_FAN_MAX_CHN_NUM_IN_A_MODULE;
+	u32 cmp =3D channel % NPCM7XX_FAN_MAX_CHN_NUM_IN_A_MODULE;
 	u8 pls_per_rev;
 	u16 fan_cnt;
=20
 	switch (attr) {
 	case hwmon_fan_input:
-		scoped_guard(spinlock_irqsave, &data->fan_lock[module]) {
-			fan_cnt =3D data->fan_dev[channel].fan_cnt;
-			pls_per_rev =3D data->fan_dev[channel].fan_pls_per_rev;
+		scoped_guard(spinlock_irqsave, &data->fan_module[module].lock) {
+			fan_cnt =3D data->fan_module[module].dev[cmp].fan_cnt;
+			pls_per_rev =3D data->fan_module[module].dev[cmp].fan_pls_per_rev;
 		}
=20
 		/* Convert the raw reading to RPM */
@@ -734,7 +735,6 @@ static u32 npcm7xx_pwm_init(struct npcm7xx_pwm_fan_da=
ta *data)
 static void npcm7xx_fan_init(struct npcm7xx_pwm_fan_data *data)
 {
 	int md;
-	int ch;
 	int i;
 	u32 apb_clk_freq;
=20
@@ -782,11 +782,10 @@ static void npcm7xx_fan_init(struct npcm7xx_pwm_fan=
_data *data)
 			 NPCM7XX_FAN_REG_TINBSEL(data->fan_base, md));
=20
 		for (i =3D 0; i < NPCM7XX_FAN_MAX_CHN_NUM_IN_A_MODULE; i++) {
-			ch =3D md * NPCM7XX_FAN_MAX_CHN_NUM_IN_A_MODULE + i;
-			data->fan_dev[ch].fan_st_flg =3D FAN_DISABLE;
-			data->fan_dev[ch].fan_pls_per_rev =3D
+			data->fan_module[md].dev[i].fan_st_flg =3D FAN_DISABLE;
+			data->fan_module[md].dev[i].fan_pls_per_rev =3D
 				NPCM7XX_FAN_DEFAULT_PULSE_PER_REVOLUTION;
-			data->fan_dev[ch].fan_cnt =3D 0;
+			data->fan_module[md].dev[i].fan_cnt =3D 0;
 		}
 	}
=20
@@ -1014,12 +1013,14 @@ static int npcm7xx_en_pwm_fan(struct device *dev,
 	}
=20
 	for (ch =3D 0; ch < fan_cnt; ch++) {
-		u32 module;
+		u32 module, cmp;
+
 		index =3D fan_ch[ch];
 		module =3D index / NPCM7XX_FAN_MAX_CHN_NUM_IN_A_MODULE;
+		cmp =3D index % NPCM7XX_FAN_MAX_CHN_NUM_IN_A_MODULE;
 		data->fan_present[index] =3D true;
-		scoped_guard(spinlock_irqsave, &data->fan_lock[module])
-			data->fan_dev[index].fan_st_flg =3D FAN_INIT;
+		scoped_guard(spinlock_irqsave, &data->fan_module[module].lock)
+			data->fan_module[module].dev[cmp].fan_st_flg =3D FAN_INIT;
 	}
=20
 	return 0;
@@ -1094,7 +1095,7 @@ static int npcm7xx_pwm_fan_probe(struct platform_de=
vice *pdev)
 	for (i =3D 0; i < NPCM7XX_FAN_MAX_MODULE; i++) {
 		const char *name;
=20
-		spin_lock_init(&data->fan_lock[i]);
+		spin_lock_init(&data->fan_module[i].lock);
=20
 		data->fan_irq[i] =3D platform_get_irq(pdev, i);
 		if (data->fan_irq[i] < 0)
