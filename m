Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797430466;
	b=AyFEC4uDBksj7S14GLXXaSKxlN/HAUQ4EExKdlFWv2LczGJtVg+O6qHyCL2XozX+fV48
	 WMgjRj1qnzS6NU8g5IrfbPuh+RtnAXWeOiJ3dYlWOUovB5Z8Xk1H9Ybj0xa4eWOYObH78
	 ZkdlC4zDsIMDaQFsbqmJlbErHJRnv9oANz3rq5lEFqQXmbq5ScFEVFgj4XPDYJJr6Y5pp
	 vAxUcfiBD9++oI/BoMtKeNtsUh/hF0I7O94P/XTXbRVbojQsRI/SlRx9De59RZMrr/lo3
	 +Ftermu2/uXjF8NwmapKvYSt3sqNMn8WtxcFl44xzS8LhntxXuGOCbNWtBGJ7ZWl5SA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GUzjXcKTaBpicQlBf76YquaXq4GzjmQbPNlQYLMHY0I=;
	b=yy4xg/SElYY5HHavjoCR2ZNKWomcG0bsYTt0S35sB1Dtxz2tdvsQSn+tk+9nQoqd3LY0
	 DVoxDBJ8EVnQ51iUfztFgGFOIw5L4uUk4FbkBsm78pH64aZ+BU7H6jhbKFwiSW39t64hO
	 imi2mZ0zB55YxxZxEgKe2hdQPUY29+7JVs1rMK6W4hqo844p0kP3MkrjX9L2lRimsZTD2
	 UsxgCczy3sSlsHqIwzvRovOCMh0YDRiT4LugpKdcn6HBViZVP5oA6UDzhYfVyM8ubbIP0
	 VLQ+9rqv3UDl0nEWSvKxMEUbXFoiT8BPvUdlZJgynxqIM94cwNB4FBkcev0VthAmPeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=on0gzoI3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B14606A320
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 14:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01B14606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=on0gzoI3
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5588e01920so13956766b.0
        for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 06:14:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797430464; cv=none;
        d=google.com; s=arc-20260327;
        b=QY/pkf3Lh1u1Skm/Vto1qVpdxX97Su8OPc1Tw7ELpqkn85JpPsHhKAB5VWLdqzBNAb
         Y9qdATnijSMrHXsPrzMp7qXi65tgJK1qwpQCXA+Kq0ibs+NUw/TJm0fg+Lc9B2NJm1M8
         Ou4oBXZRnd9BC1u6x0z/0kTOzU1XIrc/ZK9vS6QVkrvGzWxCahHN/1AmyhhP2tcnWY9J
         Dh+zk6+vr+NenTV8tp914RUFg5fpKDsjHVQdodiFCaLLjUUq1oqgWAVI81/u6ITzUeR/
         guJZCH+/L5bXrMabcGh2tYUaxc00EnFpsc+993w3rfK82Vl1enw+jq7YR0CQ0NhSDdd5
         iFGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GUzjXcKTaBpicQlBf76YquaXq4GzjmQbPNlQYLMHY0I=;
        fh=5KQPWMcr1KHLmMZrlvsU+XnQ67rgcHzYos324pH7P+Q=;
        b=YzsmDkw3AHFWKAFC1lZjUfc7B4EmC2Z0UIdzCNYy/UWApjaM9q4YhZJ7ICI3HvHdNH
         ljNkrFhP7PKCju85+xX+/Bcn6uH9LyoFcuurvqrspLo6vG3yaPTHGp5bn1jBLsnlINss
         RN4ZnO25JMMOxVTMEI3bO356NimgxNn77ryBBcMucMVhtcRXsMRlck/y5n5SoihRp89K
         USUsunZY/Ol46XTOmT2pAvfPc+4YFw1BT8G1nNTSOQ4/uphbRUIW5bN2HMAZBj0iDbfi
         1ZBPzBPQ/oQurbb7LmU9lWA49x7dGrOVMYXw7ztQwxvXgJaTtrMxUmjxcQsI9VSYhzil
         HoPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797430464; x=1798035264; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GUzjXcKTaBpicQlBf76YquaXq4GzjmQbPNlQYLMHY0I=;
        b=on0gzoI3BHclqtWXTfIOrjPgcZxZUAgEYg+G9msDKfWZSp0dzKyWvc01ycu/w9JVtV
         yERN0OwUixhk/p0jPOfEbhktcICykhMXkV6USSfGxIE88ETV43kX6SysvTF/cpHSr516
         VfrGkAhQ0KPc4dwzKgGuAJPITSmOT1ui9GbCRIdjm0WfqGhajqakuXyPnrfLXbKNJRJs
         VP5Q4tgEQWLZc9DfakQdRkBMrraqPq+o9pJPyx15OhaATQAvRrs+9KLh5ioEfFZiDMqY
         jiqs3m/Bv/U0oo5A9AdgElyvmnY+VDg1zdN7AABYxgjl/aCF1gjvO/sPkaucX1txBDVB
         MgXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430464; x=1798035264;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GUzjXcKTaBpicQlBf76YquaXq4GzjmQbPNlQYLMHY0I=;
        b=KcRyRMf4Ug99OXwyVor9bHSryzEPrbpbmimLPPMXD80tfcHltRws3Gr12FbgpKbowr
         RWO/IWRA+DTHWiOPw3buibu5oohi2xIr8l6MxVLgMPElFbPcJ+N4VyOAZ6BXEoxXq7v7
         gKfePZ3Fepkd27Ig1DjkD3+oTf1EV57pkPKk33app1W5Tgx74+g50ELiEHUf04rLaYcd
         YYpASxtv/jRX0AHHjaQ8b4EgHpZ0aMHVSKweyMfIWcP4x9ngBuhXmDSEvMnhtAcU8eO9
         5sU/NeBduEFBtbPVrHueB1lX7t+NxBg7GwjqYkMff8VHhy2EYmKIEqK3RoKw4XEJQiFD
         QQLw==
X-Forwarded-Encrypted: i=1; AL+hErEhzdgh9Q2siIlcayedT4VwpNTZSrj3cq81rsjDW4KvrsG05U5pwe5AHIfIUncOntHZyJATSn7XJsaurQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFxxG0MWuam6Nlif5qi9OeKZJg+JOXiggq87QAApO0xb9xJE+Cf
	gXtradapv1Acf5ZkIwz3zImF9yddWNEyju8oo8iNO3QCdHNGwVR47UTnFGK0aYAhP9dwrUzXZZP
	BV/dPwBy3SngLiDb9YyLcyf/MiH5JTRg=
X-Gm-Gg: AZFdTZeP/tReIwtL5daBZ9k5rY29LHaN/0UWQKd1oTdzlE/+2PIsfpkGsdbVG+Fl2DT
	2mMjOaunUSJ6ddQrmOVPmmT8L+JPHzII/BtYO4KRP1+01Y7VtgT0yDXBYbtKfppQBoZyivTYQ9S
	ieY8XKYBGS1N+vGDG8mmv/HcQUQFZuUtJIKwNw8CvTe2+QIPeydXP0hfwwlmshMjrTeABNhDDPl
	7dGlnCUPIfRDBxTyvzjBQ8tu8kMX+C8bPPt9k85cTV6AgHSVTmwhjsj5AuBzL6gIf1PDAPrUkgB
	tAgj6IQ3OkKc9Ei1E8W8EHYft7AAsXIqQEC0BqsYUJmPNRVBjeszpaU4bdjUpgEdEJ7SZHXU8EZ
	K2tq0djZ/532I/w8xmEZtjLqU3RHPyCyssWd2wrCx3N3V79GWiRPopzVvQ14=
X-Received: by 2002:a17:907:1c81:b0:c2e:7fe7:2898 with SMTP id
 a640c23a62f3a-c569105c16cmr9693666b.12.1797430464046; Wed, 16 Dec 2026
 06:14:24 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797287344.git.bvanassche@acm.org> <9307d0c76cbe589db9a28c05e30162533dda9d28.1797287344.git.bvanassche@acm.org>
In-Reply-To: <9307d0c76cbe589db9a28c05e30162533dda9d28.1797287344.git.bvanassche@acm.org>
From: Tomer Maimon <tmaimon77@gmail.com>
Date: Wed, 16 Dec 2026 16:14:12 +0200
X-Gm-Features: Aa3M54o424VmYzSu47P757VBBxW61AidN_UEmkYZyS50saJ_w91qYsVDgtyccJc
Message-ID: <CAP6Zq1g44enfmWf4H68j10ir3DnUepyBNM0OJFoUzH44w8STKg@mail.gmail.com>
Subject: Re: [PATCH v2 01/23] hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names
To: Bart Van Assche <bvanassche@acm.org>
Cc: Guenter Roeck <linux@roeck-us.net>, linux-hwmon@vger.kernel.org, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Avi Fishman <avifishman70@gmail.com>, 
	Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
	Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, openbmc@lists.ozlabs.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 00:34, Bart Van Assche <bvanassche@acm.org> wrote:
>
> npcm7xx_pwm_fan_probe() declares a single stack buffer `char name[20]`,
> formats `"NPCM7XX-FAN-MD%d"` into it on every iteration of the fan
> module loop, and passes that pointer to devm_request_irq(). Because
> request_irq() stores the `devname` pointer directly in `irqaction->name`
> without copying the string, every loop iteration overwrites the buffer
> and returning from npcm7xx_pwm_fan_probe() leaves all eight
> `irqaction->name` pointers dangling on reused stack memory.
>
> Reading /proc/interrupts or /sys/kernel/irq/<irq>/actions later
> dereferences those dangling stack pointers and exposes corrupted stack
> bytes instead of `"NPCM7XX-FAN-MD0"`..`"NPCM7XX-FAN-MD7"`.
>
> Remove the stack buffer and allocate a persistent per-IRQ string with
> devm_kasprintf() inside the loop, returning -ENOMEM on allocation
> failure. Because devres releases resources in reverse registration
> order, devm_request_irq() frees each IRQ before devres frees the
> corresponding devm_kasprintf() string on probe failure or device detach.
>
> Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bart Van Assche <bvanassche@acm.org>
Reviewed-by: Tomer Maimon <tmaimon77@gmail.com>

> ---
>  drivers/hwmon/npcm750-pwm-fan.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-fan.c
> index f41fe7587f81..c8686bbd10f2 100644
> --- a/drivers/hwmon/npcm750-pwm-fan.c
> +++ b/drivers/hwmon/npcm750-pwm-fan.c
> @@ -937,7 +937,6 @@ static int npcm7xx_pwm_fan_probe(struct platform_device *pdev)
>         struct npcm7xx_pwm_fan_data *data;
>         struct resource *res;
>         struct device *hwmon;
> -       char name[20];
>         u32 output_freq;
>         int ret;
>         u32 i;
> @@ -998,13 +997,18 @@ static int npcm7xx_pwm_fan_probe(struct platform_device *pdev)
>         }
>
>         for (i = 0; i < NPCM7XX_FAN_MAX_MODULE; i++) {
> +               const char *name;
> +
>                 spin_lock_init(&data->fan_lock[i]);
>
>                 data->fan_irq[i] = platform_get_irq(pdev, i);
>                 if (data->fan_irq[i] < 0)
>                         return data->fan_irq[i];
>
> -               sprintf(name, "NPCM7XX-FAN-MD%d", i);
> +               name = devm_kasprintf(dev, GFP_KERNEL, "NPCM7XX-FAN-MD%d", i);
> +               if (!name)
> +                       return -ENOMEM;
> +
>                 ret = devm_request_irq(dev, data->fan_irq[i], npcm7xx_fan_isr,
>                                        0, name, (void *)data);
>                 if (ret)

Thanks,

Tomer
