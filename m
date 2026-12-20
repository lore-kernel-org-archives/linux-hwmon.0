Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786026;
	b=u4I1rttoIb4j3W36fz0ym9b+5W0YKmxSm/oKZNh0xhzQzXnI6f/eX9FyO1+/rCLWOG0F
	 vZb26T7Bkl/owLvd46/S3mMv0w8sIEnIPQnC/XGWujCSYkeNbd+ETvXXcIR2HOSwMejyB
	 byU9/vsLFsFtcqyZ6VabzD/ExBF1oSY4JU4zuwnQZAlvlPch4/2SbMeEmHt6E4E9/oDb4
	 KU9c0nmqeTnFALhOdwW6UjUSlOmJcaQVcuL2dTKe9LpU4MWzoHiFgB5FNONYXxf31xhhk
	 m86L2Rh9TgsqYRV1ogcjQX+1MBOKSnKKH4Js2BlS0e2sP9lSnxAQ5poQ8/EdeJpbVGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9gOV8LtGBmTOWRUX0DHFyYwilASKaHnmefjv9QW9bXg=;
	b=N6t7X15xa78up8vXf2dgCwZ88Mw9eyl9KpVPwynKFWTm4lB2lauP9M72OexV4pSSvnnl
	 56E13mtavc3yJrpuycwfpA3JFQ+jbo42FT/u+1vAbrtYZRhQyUu3z+QqSsSUx4Wnxdj5P
	 ebTpOSZxfALkGChytr1hnkDjPx5UwHtL3ORyg2W/4cQAYzE2IAARGviN4gLLKiBgn1Zu/
	 Ggo/cnzBHWkTEvvnXSX11P6dViG4JiD3LzgvGtZW7VTRZvaHA0QQmve03zRN2AAi4rrlg
	 51hyXQewZ7R19PgLamWrfpK9Jz0JlNagd8RpbIaV6ZGtmwIpRwxgiaueHwR4cPBKiEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YfngRQwj;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0CA6606A31A
	for <linux-hwmon@vger.kernel.org>; Sun, 20 Dec 2026 17:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0CA6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YfngRQwj
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-586294eefacso335940b6e.2
        for <linux-hwmon@vger.kernel.org>; Sun, 20 Dec 2026 09:00:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786025; x=1798390825; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9gOV8LtGBmTOWRUX0DHFyYwilASKaHnmefjv9QW9bXg=;
        b=YfngRQwjAnsLf6KIuCjAZ11wpKTOBJkomUr35CdPTL2JjOl76AtBNlHc/gzLbra0GE
         hcvYXmFwPIqFRPF2NJngLIKnsq0eNePrCgwZgdTwYuy5/BCbA1X+Szjejec0P7/A3ks5
         XvUeHF+nWYeNfN/EcK2rqNvWjcMlkdC7Vk4MFoQmDFxmjLnwrFhqHklbBv4Aco7A0F/o
         AhrfZPcDtlmHb/9QQdpP7WfpILAEAt98nxxUBjWqXZTmd7Xei8wdxmUUuadH5ISpY4Ty
         z9CSyRwzSlfp6SE6E4a13QsB1lOLEDmMEd1bg67U5i8G8qlCVeXrqCgpT7SxNpfv20lK
         alXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786025; x=1798390825;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9gOV8LtGBmTOWRUX0DHFyYwilASKaHnmefjv9QW9bXg=;
        b=waOxtB5B3kLvds2BcZL9FhmezqQ1HoUTtPLziVtLfj7l/IGz9YgArQWmoFY7AP0RQW
         weXpQt0Rr1wH1fO1pZg7j0TEFo+o6D9yKK9QSO8yT5rVVuVZCitWb0AEkg4QbJYG0YWa
         nHA8o65rGizIJlnVHVJdewx4CsRun1UZKB81hcsz9Wp4/3dPTC2PiG3WSFelqWunpQCd
         4+jDiR3TqeGwioBG3jigVUWx/ZjqyIBI3OxoO1B/pkqvGTvkMFfGzZUVZSGpUiRY414Q
         r8Y6uFbFhQvtUxW2H/ENVMznvTMEK0zdBr8lAjccjCaiG7ZFNpU3buxGj49OHSEv9v2H
         Yw4w==
X-Forwarded-Encrypted: i=1; AL+hErHKFfJEhpplqdYp5JC4hCDzBsEYYaA2UPs0Uu8trhxJRB6KHjd0pNesDWwmYB3jFTPp9+TWDUaVDNMqtA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHLxkXStKvaMOvnN4MC7APYIVGifelIkhVI05ziKFQUM2j9DgtQ
	3bbQZWsqEHBEbOSOME4036mdxkNmQuAgVDIgpJ1jCy2ULIBPMJLHRqOR
X-Gm-Gg: AZFdTZdlUgmMuNgews/JsWShlYeAHlyAlR5NTNOTwIydjO4E4QTnGEXGvmXzgiwRQ4V
	2K0hPh/98ooyB+uE2ZJAw+lBnYmv6gyqyAIH5Ca1eM/o65rSQhR0UdmwSoOunkSJCV8ucgTAkHP
	zEmElkl3tRzHIBeWF10S0anixLchU/KFfS0zHGIVDMzmm+yXDlShhzwFtkqZeivK1ikswU6xLrs
	cJprKKC+G9pIYvYWUiHjW3dEsaImGxIo6+bUtGKqvCJ5IhkepWqZanNGm9d4rKIiezyZj0iWxCr
	/5ubqvfwQyvkfZ/X8YEc8uWbpcArtkad4m6hPUw5583FaCNe/etTUsYkw2C7/YtkIkaa+jJGcM8
	vGtw9FPKItfHcp4elJe0iB3aoguVasNTCbLI5jw67sj+I1/DfiYnIYQSYohNL/xzE/U6ysaJ6Tn
	S2stLgS6swrLDu7Bu4eF2yRKhMXxPfUN3Q3koSToNPEdA36JZnnuAl9DUUTAxzcZQs83LRUq4WQ
	Cs6HYJZLYkzhvyAN2Qwf0IkawlFRSagjLs7ybQzcN2CT7MVbSMKrAacF6yryPuLMkDEIHeQxc/e
	Z5XHD5sf4B6744AhKpV9RxShogmisDkdq2FU7gR/i9Zl6wNTkbheOMSTADnO5mOkWRR5VXDNMm8
	JDIq+7XBBObQCOTPrd9kTEYOiIDXthErwifcG4Bo=
X-Received: by 2002:a05:6808:1b0a:b0:573:5cd9:3111 with SMTP id 5614622812f47-5856877a1d1mr3595878b6e.9.1797786024523;
        Sun, 20 Dec 2026 09:00:24 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-513118217e4sm3897402fac.5.2026.12.20.09.00.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:00:24 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Mohammad Rafi Shaik <quic_mohs@quicinc.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Alexey Klimov <alexey.klimov@linaro.org>
Cc: linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: codecs: wsa883x: Disable vdd on all probe error paths
Date: Sun, 20 Dec 2026 17:00:19 +0000
Message-ID: <20261220170019.3834498-1-bailuyao1997@gmail.com>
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
adds another enable on top.

Jump to err on both paths, as the regmap and runtime PM failures
already do.

This was found with an experimental script that looks for error returns
in the middle of a function that skip the cleanup label used by earlier
failures. We wrote it for a research project that turns review feedback
on earlier kernel patches into search rules. The hit was then checked by
an AI code review agent, and I confirmed it by reading the code.

I have no WSA883x hardware, so the probe was run in a QEMU guest on
v7.4-rc7-58-gdb76e4b3b62c, on a SoundWire bus and a vdd regulator
registered by a test module, with allocation failures injected into the
probe one at a time (fail-nth). When the failure is in
devm_add_action_or_reset() or in devm_hwmon_device_register_with_info(),
probe fails, the use count of vdd stays raised, and the regulator core
warns when devres puts the supply:

  WARNING: drivers/regulator/core.c:2678 at _regulator_put+0x70/0x80

With this patch no probe that returns an error from wsa883x_probe()
leaves vdd enabled. Not tested on real hardware.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: cf6518224776 ("ASoC: codecs: wsa883x: Handle shared reset GPIO for WSA883x speakers")
Fixes: a02c42d41af7 ("ASoC: codecs: wsa883x: Implement temperature reading and hwmon")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 sound/soc/codecs/wsa883x.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

diff --git a/sound/soc/codecs/wsa883x.c b/sound/soc/codecs/wsa883x.c
index 64391d654a08..deb0acc7aa27 100644
--- a/sound/soc/codecs/wsa883x.c
+++ b/sound/soc/codecs/wsa883x.c
@@ -1644,7 +1644,7 @@ static int wsa883x_probe(struct sdw_slave *pdev,
 	wsa883x_reset_deassert(wsa883x);
 	ret = devm_add_action_or_reset(dev, wsa883x_reset_assert, wsa883x);
 	if (ret)
-		return ret;
+		goto err;
 
 	wsa883x->regmap = devm_regmap_init_sdw(pdev, &wsa883x_regmap_config);
 	if (IS_ERR(wsa883x->regmap)) {
@@ -1660,9 +1660,11 @@ static int wsa883x_probe(struct sdw_slave *pdev,
 							     wsa883x,
 							     &wsa883x_hwmon_chip_info,
 							     NULL);
-		if (IS_ERR(hwmon))
-			return dev_err_probe(dev, PTR_ERR(hwmon),
-					     "Failed to register hwmon sensor\n");
+		if (IS_ERR(hwmon)) {
+			ret = dev_err_probe(dev, PTR_ERR(hwmon),
+					    "Failed to register hwmon sensor\n");
+			goto err;
+		}
 	}
 
 	pm_runtime_set_autosuspend_delay(dev, 3000);

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

