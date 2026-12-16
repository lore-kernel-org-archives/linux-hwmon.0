Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797430537;
	b=R558IrZZqGIxV0wKDvm+pN5bxKapKwUnzfxvehsfwhMX8OD0p5tYIQ/Yy6MD6X9zfRDj
	 WtIbEM0/d3nomhEZaS+fi5My6GiDVPPwa0qnN6yXilog3//iZL5TZavpxA/bRXbRxMwYn
	 SIDKKHF8vlQ2K58IomujWpgswxy3bhv0OfheoI8ljhyS77IiLWre1E3Ez0nwIswfhzPSE
	 zZK1xu4Sx3tj3gNg0YZIZLEc84jxI4T7beoskCa4+l+3O+cTe9RGffzAVFk2zhucPYg9/
	 fzvsjf5gOICychmYX6+8TtUhshy4bl0voqZXOReuTbDQjiHWpO2Q4HnvTCGpeRxh4BA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=05Y1/ZLaX5n9n6uXQraOqIXdlsdsW6hQl+RlG8Y5QKg=;
	b=w8RzZgKEgzpNdnbuZqj1gZ7hGqiIbYJ1qTMrpEQDePbral0cRL1+p+mFgIfWgqJ0L4yP
	 Ymi71Ino8/FU72mJkYibdkvPcr+iyou6Mg/pgfTTGoWRIy5hbWnDRjD288Z9ThNNWmNip
	 cCqAuPEJwYftF7jbfpQ9mA+uaIv1y3GtjjlHBZUYMnQcrCY46aStqVAzWXz5mSlxUVj0A
	 BLpBloOPMEOrtDTJrJ9Plt3+YFXOG12LdrMdRHEY3O7gdMQqJXtyt8EKI38JFYnzEzi7Y
	 iIdDqQ0I9aLosuwq0mg9u0Gt04XWA5Eg2zJc0FNDHm/s0+fzBhIAcjA9jIrVfK+AX6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dS7FLglE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1D3E606A334
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 14:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1D3E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dS7FLglE
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c566eb60272so189407066b.1
        for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 06:15:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797430535; cv=none;
        d=google.com; s=arc-20260327;
        b=medrGBus1iDvh/BnGeqWQ5cgl0YIE3vJeS+K0wTp0w5jjuAYU7Oaj7x97ygE1D5afT
         6u3wfybHJ5mV+TrMueSTfMEApMd6Qae/29oKgrpfMezQ92+mUWM+BVibOy4Z7LfPezrv
         Q6XzNyqRrraLtwOQjauWEW/BForBDe9YL/YV0OMPMlaYGH5+Syfci0jpZJMMLgnkiC3w
         veBfaYaids1huJIdBf2bE7BDRpze6Lg3gFE0Vl+gMth1tWVnL9BYSSp9ffLHA5qlOkGm
         Q+RCD6fSD7hnEql11L9j+HapqTDXC1CxyvdATeoKf9tdIuHUBGYnTK8grrxprN2RFXQl
         iDwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=05Y1/ZLaX5n9n6uXQraOqIXdlsdsW6hQl+RlG8Y5QKg=;
        fh=IVGtVypqYSUhluDgcoucg6xaD1zBfVmGNGvvTvKIExI=;
        b=lKFv5QFc+rF+TN5rljFDwgi4+ZOOlx+UnY2lYavC1z+g6LGkPvImyt6dqAr364Q6qa
         lmQCQx4CHf5aV/Apef32t5jkBMgTADOG/IlP5AQjYHo+dxBMpWBpDC/YFA4ropAzSKsG
         Euz8PtnCQkNYbPui2dkrDqWfxG9wr+f1VxomJ4sYLzSovM8apn8T4NVuiywhkJwAx0rL
         hOjyz7y+kBq6A5EXum2fXDtWIait9oH4NvsDdWz8CDk84J7+vwI6HgMe72vlYv+iihSo
         AcLoMB2j8gxcDV/xOnW7vXXxThG3nmM0wQ8gxA1NkoWnNgYkcIp5ag03OCVAPmQKugfz
         Q1Eg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797430535; x=1798035335; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=05Y1/ZLaX5n9n6uXQraOqIXdlsdsW6hQl+RlG8Y5QKg=;
        b=dS7FLglEaz3Gp4sMPZUgLXuuxJscQQ6JolpaFrwGLdiGssaiWV1D7nkFpjPJmSifXF
         ZYNCrgZ3awEzL6Tdfx4kYnVfHl9NsRdE1EVh6TV5NsqeFhcFknJ50QUrFeQQJbqMFuxA
         s8G6FHJ8/PfkFYZmTf2XxHR7895xVfUWbWmuKwj7Ze48gbtmDHgEtbRfFD5Q51pt8Nye
         1UF6SX5jRh4Sz9EuzsINyp2hx+JbECMdG8XwhdTPQdQ7yhppm0lOP7kKiMr6raUtSaFZ
         DQIcvYLf3ju/friFZEMQpqBea/9pqakEO0RmwSizRHWVCF1qsypxYoM15kXiHZN3w5Qk
         zItw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430535; x=1798035335;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=05Y1/ZLaX5n9n6uXQraOqIXdlsdsW6hQl+RlG8Y5QKg=;
        b=y0+fcoc8qoasgfwKPHJjqRX+Y5CY1cMh9ykgxMDzR/awtPF/pPO+3Q5Sp+G6O6g1lm
         +P67z+XOsuthk8Pe3yC0Z18fgW5SDd6WMr/zgDdiu2gi+VjbW9Mw2J2s9wg7u5c6eFKf
         bJH9A9Ug7V7tfa5hL8JPbDSTMIT0IDhZaUZzSzzw9MrWg5LxgAxDSpYZQZQqlMXYh2Bc
         JHuPmYcKVx6mm2Ye/nIt5VNQbyeWIUyJ1BAobm7otYkgv/TefU05M7EJczfGxkXXJ+e+
         DlseZLplBAfwCVTn20W3Voz+sAgNENkUogDq3xTVJXYMGQ5GaZw2gSW0wNk3DAg0F5dJ
         yxLQ==
X-Forwarded-Encrypted: i=1; AL+hErHT5eq473tTLQqYhbvqA91YXXc8nKtIyVWo+5/kNAEv4qVpjC+g6l0tOZOqOSCHxVMYgA0oEglPJdMjqQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFcDrBOVXcYEBnO8QyXo1gO5TOuTIwFnOx/ZU+BRurMvDXPs153
	auGIz/USSHLlMHC/sbwoPOZgcKq4nANKmOe6J9OWvT0wEqL6vIuSbOsVWADDgJCpRoUENaR8LES
	JbwxCjwsJPmOj2nZX79UXXdavX/lV+rY=
X-Gm-Gg: AZFdTZfZzxsiBvu9IHoqajJFsPo83ptKPvGlI7JQ8dC7Nl2/qywy6iFOHYhC5oa/j8B
	TDJZYykt99wuTC9zAQMKgh7rMN7wEaiekBakqqdpWM1YIkC+XTYFq29HGaKgNbVLwG8jRN6lLHH
	D6i8it2hHPksAH649pFvQ6A5sAcBp/fk9sHdnCsc5Tn4nnhIdVH55ly6lEdOKk+zhXtqTy86P4I
	cr8wzqI+GSKjGZjwW6Wy1kKGYb/jS2obhdmziFSHYVPDWneLbL7AU/wrJRD8hueC75A67CIxt8+
	X43RGceid+uvWl6UlCLZNjP9minwX16ryepxbmtJgFQdhKTuFO0zPftvTW2KFKHJYEK5Jaintsk
	3lDuydLh3biZa7SgYUWGkAOrPMvLgkBtx1VeQpDaMGgKxpTQjP7Xd7Vc1Irs=
X-Received: by 2002:a17:907:1c89:b0:c52:5c9b:ffd5 with SMTP id
 a640c23a62f3a-c5675207196mr213117066b.46.1797430534721; Wed, 16 Dec 2026
 06:15:34 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797287344.git.bvanassche@acm.org> <f0d2efae5acbab57b58c8764ff81646bee7db56e.1797287344.git.bvanassche@acm.org>
In-Reply-To: <f0d2efae5acbab57b58c8764ff81646bee7db56e.1797287344.git.bvanassche@acm.org>
From: Tomer Maimon <tmaimon77@gmail.com>
Date: Wed, 16 Dec 2026 16:15:22 +0200
X-Gm-Features: Aa3M54o920E7fK14Jc7QGCEfXyvwtE8jYWj5MBascX92C1mnUFZ5IMzHmzYA-oY
Message-ID: <CAP6Zq1g1bWC3YwsGfGBXVWRqxTCQR23yva8D5T=B4Eiy=--VkQ@mail.gmail.com>
Subject: Re: [PATCH v2 03/23] hwmon: (npcm750-pwm-fan) Return early in npcm7xx_fan_start_capture()
To: Bart Van Assche <bvanassche@acm.org>
Cc: Guenter Roeck <linux@roeck-us.net>, linux-hwmon@vger.kernel.org, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Avi Fishman <avifishman70@gmail.com>, 
	Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
	Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, openbmc@lists.ozlabs.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 00:34, Bart Van Assche <bvanassche@acm.org> wrote:
>
> Invert the FAN_DISABLE check in npcm7xx_fan_start_capture() to return
> early and unindent the function body in preparation for moving the
> spinlock acquisition into npcm7xx_fan_polling().
>
> No functional change.
>
> Signed-off-by: Bart Van Assche <bvanassche@acm.org>
Reviewed-by: Tomer Maimon <tmaimon77@gmail.com>

> ---
>  drivers/hwmon/npcm750-pwm-fan.c | 85 ++++++++++++++++-----------------
>  1 file changed, 42 insertions(+), 43 deletions(-)
>
> diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-fan.c
> index 6e7a38a875fe..bda67520ef36 100644
> --- a/drivers/hwmon/npcm750-pwm-fan.c
> +++ b/drivers/hwmon/npcm750-pwm-fan.c
> @@ -268,58 +268,57 @@ static int npcm7xx_pwm_config_set(struct npcm7xx_pwm_fan_data *data,
>  static inline void npcm7xx_fan_start_capture(struct npcm7xx_pwm_fan_data *data,
>                                              u8 fan, u8 cmp)
>  {
> -       u8 fan_id;
> +       u8 fan_id = NPCM7XX_FAN_INPUT(fan, cmp);
>         u8 reg_mode;
>         u8 reg_int;
>         unsigned long flags;
>
> -       fan_id = NPCM7XX_FAN_INPUT(fan, cmp);
> -
>         /* to check whether any fan tach is enable */
> -       if (data->fan_dev[fan_id].fan_st_flg != FAN_DISABLE) {
> -               /* reset status */
> -               spin_lock_irqsave(&data->fan_lock[fan], flags);
> +       if (data->fan_dev[fan_id].fan_st_flg == FAN_DISABLE)
> +               return;
>
> -               data->fan_dev[fan_id].fan_st_flg = FAN_INIT;
> -               reg_int = ioread8(NPCM7XX_FAN_REG_TIEN(data->fan_base, fan));
> +       /* reset status */
> +       spin_lock_irqsave(&data->fan_lock[fan], flags);
>
> -               /*
> -                * the interrupt enable bits do not need to be cleared before
> -                * it sets, the interrupt enable bits are cleared only on reset.
> -                * the clock unit control register is behaving in the same
> -                * manner that the interrupt enable register behave.
> -                */
> -               if (cmp == NPCM7XX_FAN_CMPA) {
> -                       /* enable interrupt */
> -                       iowrite8(reg_int | (NPCM7XX_FAN_TIEN_TAIEN |
> -                                           NPCM7XX_FAN_TIEN_TEIEN),
> -                                NPCM7XX_FAN_REG_TIEN(data->fan_base, fan));
> -
> -                       reg_mode = NPCM7XX_FAN_TCKC_CLK1_APB
> -                               | ioread8(NPCM7XX_FAN_REG_TCKC(data->fan_base,
> -                                                              fan));
> -
> -                       /* start to Capture */
> -                       iowrite8(reg_mode, NPCM7XX_FAN_REG_TCKC(data->fan_base,
> -                                                               fan));
> -               } else {
> -                       /* enable interrupt */
> -                       iowrite8(reg_int | (NPCM7XX_FAN_TIEN_TBIEN |
> -                                           NPCM7XX_FAN_TIEN_TFIEN),
> -                                NPCM7XX_FAN_REG_TIEN(data->fan_base, fan));
> -
> -                       reg_mode =
> -                               NPCM7XX_FAN_TCKC_CLK2_APB
> -                               | ioread8(NPCM7XX_FAN_REG_TCKC(data->fan_base,
> -                                                              fan));
> -
> -                       /* start to Capture */
> -                       iowrite8(reg_mode,
> -                                NPCM7XX_FAN_REG_TCKC(data->fan_base, fan));
> -               }
> +       data->fan_dev[fan_id].fan_st_flg = FAN_INIT;
> +       reg_int = ioread8(NPCM7XX_FAN_REG_TIEN(data->fan_base, fan));
> +
> +       /*
> +        * the interrupt enable bits do not need to be cleared before
> +        * it sets, the interrupt enable bits are cleared only on reset.
> +        * the clock unit control register is behaving in the same
> +        * manner that the interrupt enable register behave.
> +        */
> +       if (cmp == NPCM7XX_FAN_CMPA) {
> +               /* enable interrupt */
> +               iowrite8(reg_int | (NPCM7XX_FAN_TIEN_TAIEN |
> +                                   NPCM7XX_FAN_TIEN_TEIEN),
> +                        NPCM7XX_FAN_REG_TIEN(data->fan_base, fan));
> +
> +               reg_mode = NPCM7XX_FAN_TCKC_CLK1_APB
> +                       | ioread8(NPCM7XX_FAN_REG_TCKC(data->fan_base,
> +                                                      fan));
>
> -               spin_unlock_irqrestore(&data->fan_lock[fan], flags);
> +               /* start to Capture */
> +               iowrite8(reg_mode, NPCM7XX_FAN_REG_TCKC(data->fan_base,
> +                                                       fan));
> +       } else {
> +               /* enable interrupt */
> +               iowrite8(reg_int | (NPCM7XX_FAN_TIEN_TBIEN |
> +                                   NPCM7XX_FAN_TIEN_TFIEN),
> +                        NPCM7XX_FAN_REG_TIEN(data->fan_base, fan));
> +
> +               reg_mode =
> +                       NPCM7XX_FAN_TCKC_CLK2_APB
> +                       | ioread8(NPCM7XX_FAN_REG_TCKC(data->fan_base,
> +                                                      fan));
> +
> +               /* start to Capture */
> +               iowrite8(reg_mode,
> +                        NPCM7XX_FAN_REG_TCKC(data->fan_base, fan));
>         }
> +
> +       spin_unlock_irqrestore(&data->fan_lock[fan], flags);
>  }
>
>  /*

Thanks,

Tomer
