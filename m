Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797896762;
	b=PUj/e9IPO6z2a282FW+S5yBQGe5gH9eDTiGjK5APwKxbM83MsiiHpQXT1+15usZcIotq
	 qWl68JDSl6w5FNECNBmgu/LJZzQmDkfE1QkYz6BniG5Ir0++BAOzxvi0URhQgJr7hYLAR
	 xRks4l+jFy7IH6zAXiXnjKVXLcUHQ52fha9GqINEFun6mamBfaDLhX7TD2bWLKEs1w5SW
	 4tK7ivyCidWH1tA7kK925L1QKML85Ji/CZP9zkZ8B5sojXih1qJf5PrBkd+xS8+JsPe3C
	 +1yVQzA1iF41yuHhllxYcKPTerLEKeh32tJt4N5WrCYk/s0dnN9AARJ+9m51mYl2i/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797896762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EalGivwdmda1p8nWBn3PeV4mkIwRJ/cqt5UBt79Wrg4=;
	b=ncF7qBnpioJa+NRYtFIBvNcJLwPezkjbsM9ACaDWrcaeJqgx2gI2PGdrhCrQbrcym+xl
	 zu7d6mqW2Ld+qp3Kr+aEBlGFq3UmE961ap5m1new3BbMBx1RQc4eJ4+VN1UPfO6o+nCNv
	 0MLoWjFROicRH4B1QMngjXYgtBntKcAFZLYSklfrAR5jbb/1RT1CDpY+N0gynW0ZrQjVO
	 M/0re5wtwUanK+TQ8id0MuRABK8AxkJ8mV0sd7dsKNQYcWOYv24nwo+C8hGUi+QRFeYQz
	 GhVvGubI7vvpST1pvsn4UwcHes0rBNzS1INo7Vgnh6OhcL2dMxWIzcq7X8nDAWnJdMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VoLgAI5O;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9821E606A33D
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 23:46:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9821E606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VoLgAI5O
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-4ab8cb2a6e4so128404b6e.0
        for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 15:46:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797896759; x=1798501559; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EalGivwdmda1p8nWBn3PeV4mkIwRJ/cqt5UBt79Wrg4=;
        b=VoLgAI5OhbN4CnXmjFM2GYxeIH8aIQk7EfFNsBIp5yIFbXxl8aMoPKan4dCan5z4Bl
         FxRSWT1mzZmH/idFlPDOGItKWRQnxIlF4wxSiIvjGI7SdFTD/OFh9K9JqhvIfd+qnMGz
         uzOHpRsgZyfji1d8GmW7juNetn9YKn6U3PE8ulFCTy4QB83BxBBAplVachlv0AoJjwhm
         ZW4fLJYvcWaa25Z5U4tNyJslDg6DSQXH4Zmaj5Wqefedz49T37AOorbO252jPoKwF5vs
         3jP3F8DvPjXJztGK7JDO83lMLlwwAd/YsH+v/jVntPXlU644at+/auP26tVnawIuLirF
         dCBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797896759; x=1798501559;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EalGivwdmda1p8nWBn3PeV4mkIwRJ/cqt5UBt79Wrg4=;
        b=znbrNjQmfcZbW7vqpd23TS7VwIuKEyYZdSq5HgxPlKc1D4XpNKt9NRdTxMGmi7/Y/f
         mGytHmcBLtw6k7UudXLKcUcd6Aphf8MirQhKliQT9dBRg5Cp9HzCKsLaCrvdGd+7IYHE
         2Hp8zvrilh16F3Q23CXsNG2Scf1h4Sz7b5QHFksHe32VHAyKm0TF35kTJfJBsbmmSf9u
         Bd+eY/Es6gKaSV04PRin7b8eyWxhmhS4vehaD8mXF7yPh/WOYTakLaX7a9lvh6tPOptO
         8qOb+e52DCeDnSV0PCPnhiUj4B68XeYqbeuJQUiOWXHiY/x7Bbry/DG48TUMq3TcSlzZ
         BobQ==
X-Forwarded-Encrypted: i=1; AL+hErGC/WnRyi0OMGfnz3IBbYD0REmYxdnUtcGp9l7eeuAUi34en1u3jINUCS1VLaqDamTyL21psuXatBfvLQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEAeRZ+feHbvRBfPfFrt+HXNF3lBY4q2/lFVvQ+4pdj916+XRzA
	sCBu2YCtpFWUmA3cywq2BPs8ECqQVFzVKYEMAKpgKyT2NxID+lxCMcl5
X-Gm-Gg: AZFdTZcX3sAi+6fNAddeVEIAjd1VzTSZVALPUqJ/VZk5gNzIoA+0IvzKG6JiRZs+gYw
	SMlN5S21Om7tJbjFSpmxfjPE9KRl8/AuVbBwLPhyfLKf8vZTe1yaSiCFUM87w/LzbuUZCGS5VRV
	CY3SNNbHQLS4diAkvVCuMjABSBZF6oLwUtbh/6qw6rYFc4vKvV5TWDeiL0xfB63fPLwS3tKNO2t
	2b1KmMpFM3/kWbhiDysm8voazPZD/LYtwADt1SU+TxuBCQimIYvdpGaZ+SdeiCCRT7NeKI9/jof
	vwH4koGcVGZ5514Y1CfqdP05ZtO569rTIusQNYISLed8zwvvHqlffXkzQ/bkHRE2hPQAIgzwvn5
	gtUg2QX2QqAojnDHTT8nsC5/VL62bVeibb/zCx2D+vHezrO9tYpGCeeZ4MTqVr1tB9qAjk+uQuB
	PonWwgaltx6zSiF4hRcpvFegcgMvDLTpw3ToFMvmZOnsDSEoeWNwDHSSAmFJ9lPqeCdwAtBI7jv
	octLeGk3AidexzOUeyMgk4G+FM5CqHNT2lWffEztU7+yIaYzPv9W/qvfF/ES5s5CYpf6HJsEKaG
	P9wevPntnlp6TNv8bJSOlVXmE22NFq7iFa3EGWJr1bXL90f8gn+/yyG3GHWi3Ss/joX3ik7JJua
	DeRAry4lFS8SJkTcmAK5Z2LAp/+u3xxz6UwCDdTM9+3nqIlrPDfMU9RCaqdSI
X-Received: by 2002:a05:6808:c137:b0:586:85aa:f250 with SMTP id 5614622812f47-5899cabccd6mr352997b6e.30.1797896759448;
        Mon, 21 Dec 2026 15:45:59 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58566e0f697sm5493868b6e.15.2026.12.21.15.45.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:45:59 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Mohammad Rafi Shaik <quic_mohs@quicinc.com>,
	Alexey Klimov <alexey.klimov@linaro.org>
Cc: linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] ASoC: codecs: wsa883x: Disable vdd on all probe error paths
Date: Mon, 21 Dec 2026 23:45:47 +0000
Message-ID: <20261221234547.1011969-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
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
Content-Transfer-Encoding: 8bit

wsa883x_probe() enables the vdd regulator with regulator_enable() and
undoes it only at the err label. The regulator itself comes from
devm_regulator_get(), which only puts it, and the driver has no remove
callback, so nothing else disables it.

Two error paths return directly instead of going through err: the
failure of devm_add_action_or_reset() for the reset action, and the
failure of devm_hwmon_device_register_with_info(). On either one, probe
fails with vdd still enabled and its enable count unbalanced, so the
supply can never be switched off again, and a later successful probe
adds another enable on top. vdd also stays enabled when the driver core
fails after wsa883x_probe() has returned 0, and when the driver is
unbound.

Get and enable the regulator with devm_regulator_get_enable(), as
wsa885x_probe() does, and return directly from every error path. vdd is
only used in the probe function, so the pointer in struct wsa883x_priv
goes away. devres now disables vdd on every probe failure and on unbind,
and does so after the reset line has been asserted again, the reverse
of the power-up order. The err label disabled vdd before that.

This was found with an experimental script that looks for error returns
in the middle of a function that skip the cleanup label used by earlier
failures. We wrote it for a research project that turns review feedback
on earlier kernel patches into search rules. The hit was then checked by
an AI code review agent, and I confirmed it by reading the code.

I have no WSA883x hardware, so the probe was run in a QEMU guest on
v7.4-rc7-58-gdb76e4b3b62c, on a SoundWire bus and a vdd regulator
registered by a test module, with allocation failures injected into the
probe one at a time (fail-nth). Without this patch 76 probes failed. 28
of them left vdd enabled after wsa883x_probe() had returned an error,
one with the failed allocation in devm_add_action_or_reset() and the
others in the hwmon registration. 17 more left it enabled after
wsa883x_probe() had returned 0, and so did removing a bound device.
Each time the regulator core warns when devres puts the supply:

  WARNING: drivers/regulator/core.c:2678 at _regulator_put+0x70/0x80

With this patch 73 probes failed and none of them left vdd enabled, the
use count of vdd is 0 after a bound device has been removed, and the
warning does not appear. Not tested on real hardware.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: cf6518224776 ("ASoC: codecs: wsa883x: Handle shared reset GPIO for WSA883x speakers")
Fixes: a02c42d41af7 ("ASoC: codecs: wsa883x: Implement temperature reading and hwmon")
Suggested-by: Alvin Šipraga <alvin.sipraga@analog.com>
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 sound/soc/codecs/wsa883x.c | 30 ++++++++----------------------
 1 file changed, 8 insertions(+), 22 deletions(-)

Changes in v2:
- Use devm_regulator_get_enable() and return directly, instead of
  adding two more gotos (Alvin Šipraga). The Sashiko review of v1
  raised the same point about the teardown order.
- vdd is therefore also disabled on unbind and when the driver core
  fails after the probe; commit message and test results updated.

v1: https://lore.kernel.org/r/20261220170019.3834498-1-bailuyao1997@gmail.com

This removes the vdd member of struct wsa883x_priv, which is a context
line of "ASoC: codecs: wsa883x: add VI sense capture DAI" (v6 08/25).
The two changes merge without conflict in a three-way merge (git am -3).

The allocation of the reset action is reached in only a few runs of
the test, because the number of allocations before the probe varies by
one from run to run. The numbers above are from a run that reached it;
in the other runs every leak of the first kind is in the hwmon
registration.

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

diff --git a/sound/soc/codecs/wsa883x.c b/sound/soc/codecs/wsa883x.c
index 64391d654a08..f9a7b7baec2b 100644
--- a/sound/soc/codecs/wsa883x.c
+++ b/sound/soc/codecs/wsa883x.c
@@ -465,7 +465,6 @@
 struct wsa883x_priv {
 	struct regmap *regmap;
 	struct device *dev;
-	struct regulator *vdd;
 	struct sdw_slave *slave;
 	struct sdw_stream_config sconfig;
 	struct sdw_stream_runtime *sruntime;
@@ -1606,18 +1605,13 @@ static int wsa883x_probe(struct sdw_slave *pdev,
 	if (!wsa883x)
 		return -ENOMEM;
 
-	wsa883x->vdd = devm_regulator_get(dev, "vdd");
-	if (IS_ERR(wsa883x->vdd))
-		return dev_err_probe(dev, PTR_ERR(wsa883x->vdd),
-				     "No vdd regulator found\n");
-
-	ret = regulator_enable(wsa883x->vdd);
+	ret = devm_regulator_get_enable(dev, "vdd");
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to enable vdd regulator\n");
 
 	ret = wsa883x_get_reset(dev, wsa883x);
 	if (ret)
-		goto err;
+		return ret;
 
 	dev_set_drvdata(dev, wsa883x);
 	wsa883x->slave = pdev;
@@ -1647,11 +1641,9 @@ static int wsa883x_probe(struct sdw_slave *pdev,
 		return ret;
 
 	wsa883x->regmap = devm_regmap_init_sdw(pdev, &wsa883x_regmap_config);
-	if (IS_ERR(wsa883x->regmap)) {
-		ret = dev_err_probe(dev, PTR_ERR(wsa883x->regmap),
-				    "regmap_init failed\n");
-		goto err;
-	}
+	if (IS_ERR(wsa883x->regmap))
+		return dev_err_probe(dev, PTR_ERR(wsa883x->regmap),
+				     "regmap_init failed\n");
 
 	if (IS_REACHABLE(CONFIG_HWMON)) {
 		struct device *hwmon;
@@ -1671,18 +1663,12 @@ static int wsa883x_probe(struct sdw_slave *pdev,
 	pm_runtime_set_active(dev);
 	ret = devm_pm_runtime_enable(dev);
 	if (ret)
-		goto err;
+		return ret;
 
-	ret = devm_snd_soc_register_component(dev,
-					      &wsa883x_component_drv,
+	return devm_snd_soc_register_component(dev,
+					       &wsa883x_component_drv,
 					       wsa883x_dais,
 					       ARRAY_SIZE(wsa883x_dais));
-err:
-	if (ret)
-		regulator_disable(wsa883x->vdd);
-
-	return ret;
-
 }
 
 static int wsa883x_runtime_suspend(struct device *dev)

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

