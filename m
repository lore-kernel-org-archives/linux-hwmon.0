Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797430502;
	b=vuyUJHC+pxzaCR2jLs1zb6dYVeiyRZ0aDFjok7GV3Qq59xJouaV/0lW3IQu8gV/tbD5E
	 J4z95JGmMZBWaCxbbM4Ez0rD3XusYiNaeCebVusTR1LN5YF4XaNfrZYm2kIUpvzJ1+Gs/
	 b7JiWah/FGVQS3MiRc++BeTo3FcO0uHwlji65S9qmpKQwrLtSH5b/+MM5ijCnyo9mI4fk
	 Q89vHpNhka1YJXFdv9jx9g0fR+aT52RgBNsK4GI4pYkHUqSPeD7g71i7sSVRPgWV6N640
	 SuOm7Z8Y4b601+Z5Qk2npNNLc6q8ZHTxyKLYiZpP/7Qoq+giQ2Mg7bD4q56703SZDMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=bU4ivsflOllPKYsIsr1hRySAxGx999y2CMltS9pwEI0=;
	b=36wcytVtT+wke8n2tsaMWzP9y4477jfuR9WcZ2TFv4rZi2M/pRZJNcEF5/rXyTVDid0u
	 bwAlEX0KhPs+QHeeZuW+MggdFQBBBmFuaPJ0OLhXkRCTCUh2XaL5BA0lNuN6k9tDLAr//
	 l1hijCT00usUqqr04RyI0Rc3FkMTuReDxWxeWypb7vVBYFGwT76GgtHe4WSiY0NlGcQKE
	 xOGIj+JSnwHiE3paiKAFkq4qIOxGY+tbjnHFFm5T7MyDUfAhB2MmtaROzQTgzMr8N5z+z
	 37dYBcT/r4jMVHVTZVvZEq2uhzfyqMUKN2hQyCLq2u8pLj38lTbAN5qq7TSh1xoPzrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bQDdK2SR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76325606A31D
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 14:15:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76325606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bQDdK2SR
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c527383d51eso12482466b.0
        for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 06:15:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797430501; cv=none;
        d=google.com; s=arc-20260327;
        b=VUYX8/OpJBWRp24oLX4mmRYnPPXspIZCpdEeQ696Yyvd8eSqLpUY+tMh1L9kIyFXjn
         f8lj2C9UeylvEtu8wnfd1Qmxh6fw1sXohxLrLRmuCi1XTAkCcAYb/QkQSvE9oXqWvplP
         sxIfhdSvvny07xcTl6Vk4vBk5Me6Deydawp7UqhMXdXVVoLMmL3I3gt7SgblKEUqjMBu
         GRItQUYW9OjNpes6jOaBV8SOUhGrGyQHOENPAfV54eifp8JBuna7C6o/Eti36c1wFIDR
         vFXxa7zYXufdYC62X26EzcuLJY+iwIqig9OkjPLQqHL90kpukmcxohne4dAz83NtI8KY
         6Ppg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bU4ivsflOllPKYsIsr1hRySAxGx999y2CMltS9pwEI0=;
        fh=QHhdMWE1v1SjncZ8xfaVMfWhEwSt76onvaTmWUqJfxE=;
        b=kSgxRLwrAexyi+eaNoLnbw84Spls5PulCcFQFpMtZQbmBiSAZzRU0OQSeV+vgNCFPx
         YqU0tj7h3aoHY/oGbklhZilDOj2wu0ORXAxam4RvG2VY4zLejoTwJ5XQ0fLKvTEaKdFJ
         ef0jWXxztgKP3bX+bP7vl/CbMWkkNA136FOaOkOuRcSNdxIu6npY6iKvxo4laDshlEY+
         OTkoDmksJug9AkO1qf7Oa2i+tTqWIG+DN4z2heEUdi/Kmo1/ZJjZOowMnnY/7v9fCMWp
         JCGswV5lctsKFH8JdpP9SnPFMl/MqPNU3mxlL1+7SlhlMbgZdJQGdnRht3Ryfy5oKYse
         gj7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797430501; x=1798035301; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bU4ivsflOllPKYsIsr1hRySAxGx999y2CMltS9pwEI0=;
        b=bQDdK2SRqru9FGAPPKnHZaBdsW9e4eMakhDt5zNqdf6ALtss6rBoTB81tX4hxh/kaz
         PeBR1D0OoApN6bKiR3l3ecG0Qz/xZOsG+AzOLjtsjaactMI5BUXW2yyEixUY5Qtlcqb7
         ylsTE5xikN2Ab1SjTKo3TokPeisENUaG++2LmeSCLzkhijMR5OLG0OrUfv/l3YKJZTEz
         IEKbL3qJJZnXMJgex82Oicup7FkS01SauSxs4OPHsphlZJdKvfykCHak+jpMeusT5JVa
         ZCevowWAkx0pfpnxKT6XzFRfdJzrmETPsYyzaKzYczwuqS85WvDDFd4LhgA6qemcM2eM
         kqSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430501; x=1798035301;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bU4ivsflOllPKYsIsr1hRySAxGx999y2CMltS9pwEI0=;
        b=PGWnG/QOy3wbCf4H9bRbz+aViZIH2eKYxHwOAt4zJOCyO4PDOKwHH66XawTa+vZk8i
         qdtQ5xEtNiArHyctnme1d05EGTkvqef2FyK7N0pOB6IcTE+XiTAZR2dk9My2GdWblMvI
         OHCTbHC3jJw4muN9nV6RofzgxXTZqVZsY8CZRI1F8Lw+bBqC9MNGwxew6OvnuE/bdynN
         hHZhQOUUbBptBnaXRmry65GjHgWzDNYqgdwIxEox6lsaA/BnZasqzbD6ybL2S17ELI25
         pGyyPRsiztwdJc6eQdmEkI3DCoXAZ8RRR8RYVS6ohGDUyPLHpb7yJcpqFjI0amut83sD
         Wx/g==
X-Forwarded-Encrypted: i=1; AL+hErHZ5OWhFitlzlu9jtRPB8r3BYwiVgwkCLhMaNclimZDkmJWPWrzQI5LowxxshN/QaDnR0FVBdxYjY200Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGYjtXlfW3cUUeetk0Wj0s0H7nVTS1lU18ZGGpqOCRGh14yvnRc
	4Sk6NruveWiTuXHXpPUSqaFM7q8hFxJWwI9p+y46INly6L+RDOrqrw4b8kEzzBuy6R9gmM24zjE
	T/g0P2dlWk/KYE+kTuu7NWmZCMj7isYo=
X-Gm-Gg: AZFdTZf7vzwJ02K9JQTqF5kWBYc40zo46VrU/m2O9lH4nBXmQ1sRq33Fqrfr2ASMaCe
	qcI/JTeRwNFx379bTFNA9NHNICxpkW0U1uiUrkVlYbpo0KnpCHeaxTe/pJTzyI0nIaiOqJDN/DE
	g6WvSq0585fm2e1FAi+19Wfk4rEqxD3TMEs0gOROZNesaYnyprF3yM11Rvl6UdOzs7WRwdFw8EC
	ZaQ8rIezz1nES2o9oDqK2/sKmsYnxojjYoE+ZqB1vhDqKtedkks2vYYgh7j4q9FXKBXitvZ8aWb
	N+jy6JZLE2jHatUoPK0XZQTPefu66kqb8QhUFkNbDHmcfaA0zoW7TpWFOwoD7QsXNCqrleXubHK
	IN7OUahEH94BvxauIYsiPyy/q9vMgHCfKcjrgQlRrhsTlLKgnv/mOUT9qA28=
X-Received: by 2002:a17:907:e294:b0:c55:854a:55aa with SMTP id
 a640c23a62f3a-c56915cdf30mr6215866b.8.1797430500512; Wed, 16 Dec 2026
 06:15:00 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797287344.git.bvanassche@acm.org> <e09e2a9fc96eef1ede7e02c0f97de91291108385.1797287344.git.bvanassche@acm.org>
In-Reply-To: <e09e2a9fc96eef1ede7e02c0f97de91291108385.1797287344.git.bvanassche@acm.org>
From: Tomer Maimon <tmaimon77@gmail.com>
Date: Wed, 16 Dec 2026 16:14:48 +0200
X-Gm-Features: Aa3M54r8xGFc7OMP9mStduDkXDgGOT_ehoCDLK6H4CX6LGPh9mKz7vm7cwpqSz8
Message-ID: <CAP6Zq1hCjT+X4pN1nCtQhsyyk67pujVQ6fi=kPDahZG9eX3DNA@mail.gmail.com>
Subject: Re: [PATCH v2 02/23] hwmon: (npcm750-pwm-fan) Serialize fan_cnt reads
 in npcm7xx_read_fan
To: Bart Van Assche <bvanassche@acm.org>
Cc: Guenter Roeck <linux@roeck-us.net>, linux-hwmon@vger.kernel.org, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Avi Fishman <avifishman70@gmail.com>, 
	Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
	Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, openbmc@lists.ozlabs.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 00:34, Bart Van Assche <bvanassche@acm.org> wrote:
>
> npcm7xx_read_fan() reads data->fan_dev[channel].fan_cnt multiple times
> without holding fan_lock. Because npcm7xx_fan_isr() updates or zeroes
> fan_cnt under fan_lock[module], a concurrent fan timeout can zero fan_cnt
> between the > 0 check and the division in npcm7xx_read_fan(), causing a
> division by zero. Similarly, a concurrent update from zero to non-zero
> between the <= 0 check and return can cause npcm7xx_read_fan() to
> return a positive value instead of 0.
>
> Read fan_cnt and fan_pls_per_rev once under fan_lock[module] in
> npcm7xx_read_fan() and compute the RPM using a single assignment.
>
> The race was found by code inspection and has not been reproduced.
>
> Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
> Signed-off-by: Bart Van Assche <bvanassche@acm.org>
Reviewed-by: Tomer Maimon <tmaimon77@gmail.com>

> ---
>  drivers/hwmon/npcm750-pwm-fan.c | 19 +++++++++++--------
>  1 file changed, 11 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-fan.c
> index c8686bbd10f2..6e7a38a875fe 100644
> --- a/drivers/hwmon/npcm750-pwm-fan.c
> +++ b/drivers/hwmon/npcm750-pwm-fan.c
> @@ -1,6 +1,7 @@
>  // SPDX-License-Identifier: GPL-2.0
>  // Copyright (c) 2014-2018 Nuvoton Technology corporation.
>
> +#include <linux/cleanup.h>
>  #include <linux/clk.h>
>  #include <linux/device.h>
>  #include <linux/hwmon.h>
> @@ -565,19 +566,21 @@ static int npcm7xx_read_fan(struct device *dev, u32 attr, int channel,
>                             long *val)
>  {
>         struct npcm7xx_pwm_fan_data *data = dev_get_drvdata(dev);
> +       u32 module = channel / NPCM7XX_FAN_MAX_CHN_NUM_IN_A_MODULE;
> +       u8 pls_per_rev;
> +       u16 fan_cnt;
>
>         switch (attr) {
>         case hwmon_fan_input:
> -               *val = 0;
> -               if (data->fan_dev[channel].fan_cnt <= 0)
> -                       return data->fan_dev[channel].fan_cnt;
> +               scoped_guard(spinlock_irqsave, &data->fan_lock[module]) {
> +                       fan_cnt = data->fan_dev[channel].fan_cnt;
> +                       pls_per_rev = data->fan_dev[channel].fan_pls_per_rev;
> +               }
>
>                 /* Convert the raw reading to RPM */
> -               if (data->fan_dev[channel].fan_cnt > 0 &&
> -                   data->fan_dev[channel].fan_pls_per_rev > 0)
> -                       *val = ((data->input_clk_freq * 60) /
> -                               (data->fan_dev[channel].fan_cnt *
> -                                data->fan_dev[channel].fan_pls_per_rev));
> +               *val = fan_cnt && pls_per_rev ?
> +                       (data->input_clk_freq * 60) / (fan_cnt * pls_per_rev) :
> +                       0;
>                 return 0;
>         default:
>                 return -EOPNOTSUPP;

Thanks,

Tomer
