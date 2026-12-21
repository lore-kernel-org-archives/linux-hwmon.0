Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797876026;
	b=LEr8WKGtoJbgk+wgSLOcs/aC3gAVPw3p4/XGNFViKGgShInnXKYL+3FmmYkYLLK9kZS6
	 OUMadHn8aZNXx0oSUvGQbzM0VcFcjA50kWyUnlfhg6dp6433vis/8IOfnipz8/LXmHs28
	 3Bgo4H0bUMQZXTweCtTk4kLVkF5UFxfagtuGJFXyPhFz6VyfL+gaBuB5rJTdpUsL3GIjE
	 FuJh8um5yayXfNOSOO3BMqWcEkFUXVdfDcvdcsFQgYDnhNAv1Q+039vaErw8+TElzu5Mm
	 9tYXExDLKeJxl5rsq72AWe79ZFqzvzA8LQEX3VF/x+liJCMFNv+GJ9dlCBBqgEW9leA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TxC2+fFbmLMzDvDBN6twyfsKwgvlrB1o4khg8s14aeY=;
	b=WzvO63uF55KrQ+CilRGT1PbEH0sbfAvsTcIkwh3eHb6D4RQkXbotPYxNbR5qPWVCp1lO
	 v2viWh5HU9H29YxRWqw532bnTbiRQLnDL76lpn5tKl1qk3pxfYi9b1NTeAxKegt9En2+v
	 Bj1oyesjpULepgWuLzq+FsPDKr/5Raberuvon4isbG0hPHeGQULd03xZpkbo8s9yMFZcw
	 rqs3IMnGcAlDkt3nsBjp6i2Os0WVsvXYpHQcc+Bxs6tgzArDVtstCcLrhLLpnZDjgRWb8
	 a3LtmWs7ml5nKvXBB7X8SGSeJGn9xKnkJmFAkRMp/kpeGia0rSUEk5ChrWyvF5Tkctg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MwPWa3FH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3FDF606CBB6
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 18:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3FDF606CBB6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MwPWa3FH
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c566cf8359cso11340366b.0
        for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 10:00:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797876024; cv=none;
        d=google.com; s=arc-20260327;
        b=UOEbVOnjNqBpulzL4rz3eB2fquPIbQf6WAJhJFAYGZcdmujMk3hCtrVhtar59IvemC
         NQfudGFaM2+nb1p56dEPx/qNFb1kiuHzM/VKjCQnjcJfDbaW2CrzHjZvQZu0Z6ojcADY
         W9AZYkvReuaOJMVis66d1mM0BzpPNNQDEU4iEhuf5DeL8smBIiSsrEBwhsp74Ob6K3c1
         oXInG67cXSWVuDv26w/5MacjsDX04jPbt7Qm7MSTUIFOVvaZjVBw+vYtqFuHeODgQx9a
         0D4EXfLPdHZGxcsr9oDVwxKpyRx9XQVvMXezN00KuNGfI7Sl2SpZt5hhwwn3c62dUxJL
         xF4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TxC2+fFbmLMzDvDBN6twyfsKwgvlrB1o4khg8s14aeY=;
        fh=T/B132Fioly9wqgPHodfdgb4baFNvyiO+SKXQgu4MCk=;
        b=gkz9TIBT3keSVjLui7NEtCe2GuF2bFAAx6JHISnwotovmUhDKJfxZzu6B+mx9MG0w+
         Qj49VvAunKjovwG/VNx+WrkOdnTdvokUZ+WM9I+jw1ZR+u+7anEgQsy5rh9xIwo6SJrs
         Z/WXmZOazIi7/oVXincaO070aAKlzHiPUx6HevhkO3C3QvCtq+c8Derx22WSlzP/Ba+6
         pddTJIYsCCh6W8gJp0xt/hP8k/QshrEGC9BdNfanZ5QjVcMepBWIeJYe4yHQvRvwWN+G
         FQGrsDL4K7PmKa1VbTXDlge7elLYzw5d2LZ3uU2LKmgCdNDwz6lXonnC8dhCVArl79yY
         9IJA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797876024; x=1798480824; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TxC2+fFbmLMzDvDBN6twyfsKwgvlrB1o4khg8s14aeY=;
        b=MwPWa3FHkCin24YIXH2p1vAORn6wVPd3WTjqekMmfHf6Pu3syGKPUNdqLKnUF0b2YB
         MLcIgOVwGmriOUC6hrETcDodRhHy/3pIGTE2nNYEXyu2I0S5iM+QV9HBenC1wV7k8li4
         VzDz68n87/+vzEMC67+PkG13Ld1xz2mP2bNvX0c7UPnjGOoF7HQfyRlVfTmg3gl0PGLb
         BB+1imtv1n/CtzF0e3Wq6pB0PHbALYhCf/NTc5gu8f7Nbl7G3dlaKF7ZTrBY+bRZ0N0x
         QtIVZL7GjsiFOosjde/Wt2FTsew7t2C0sXLgmKT40ptv8cZv8ZMLDEk9yBpGgLF4zZrj
         OykQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876024; x=1798480824;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TxC2+fFbmLMzDvDBN6twyfsKwgvlrB1o4khg8s14aeY=;
        b=yeGiu0ZBvIQnHclJ3mUvIRBX2t6WprBsSf7M9XpRQ0/VVvLcQ8Kv/Nx6VUSgZV8YM+
         /sP7RFHHvVrqtOOYLOyb2rSUmWgZUkT5NAhQD2s3BlSj0jdyLJFYL7tg982cmCsjzL1q
         Z/zcx6ZAMn7DlG9ctf75cBvxwTOAbXkDKFP+glw2kHeLKsZMLINeK9tYS0NTI20mMu38
         fu0tTWgHE9m/44K2dlElbz6bNH8xL0Org4iZ1y8RtfQIu4aoz1Rfph/dgLi++hcoJvCk
         OFJVqzivs7WpoCUBYnY2Z+Ugc0s9DFloqX2MoVqkPMTX8HoL0VFL0pTHHX4BX/SkxPJS
         QQig==
X-Forwarded-Encrypted: i=1; AL+hErGQRuJRyK8/+YCeRgBCGrXdWJY8WDJKXGR83eQ2Mf9M2Q9w3KD20PrZ1yV3U0YgyrFVZx1Z2UDyCv3y6w==@vger.kernel.org
X-Gm-Message-State: AB4q+uE+Ov4w4oql7LGjOi65SFRdOc9h4r3uIwL4mXIn/2w7ZcT47ImU
	gjI+olW+dbRQ4ZlSXr4I9AupL/M/YGfw4lxf+i/vA6TRr2NDVxYrmNWRZ5+OBSMLaGk7Cslolug
	D/zSNDKNajSynOeJRhIcBWISLeJ5eFZs=
X-Gm-Gg: AZFdTZfiMQz7e1Zt+umfDVgayoZRaSH/4wgGQPDLXfk13fVdm4/O+IBv6oxiz2Jvnmr
	HkGev00/t9lV+hwbfzYzJXnFPW3SeZTORLRajjbwRrF3igRaOMky24gStrB01Tei+iumf53b/+U
	k8NY7AhAldfKerL6K7JTD4OtJ+kkBokDc3ms6g3xfxQr27dHyBCmfpyyL7kIjM1Frahkh3H9coL
	a4GkkYZdkGK9PpJedreIPjz0TN73CC+TvrG+lGQ4FjwAAiPgvb/85m7hYKmPNor0OjpQMd9k1/G
	hhq/Nh372g0l8J87++u/Xb4f69Bj1NiAQWiQmIBJCL2QH3A9491NQLqRm4fjEnvVO6mmddWMFyO
	lx7FBfDyaBnKlZlmdE+Ivfk7HkR5tQc4y7Q3+jnLE2dFbzEAObi6Dar5ItX4HR4zBFtcRYFrBxD
	In/YfvkNPgYpo85c13HuBAXgSiiQrzCPY5XwaD
X-Received: by 2002:a17:907:f815:b0:c52:56c8:5245 with SMTP id
 a640c23a62f3a-c599c70c196mr460628366b.34.1797876023623; Mon, 21 Dec 2026
 10:00:23 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797606280.git.u.kleine-koenig@baylibre.com> <764917b01705fbc4ae8814068c06a598bcd13fb9.1797606280.git.u.kleine-koenig@baylibre.com>
In-Reply-To: <764917b01705fbc4ae8814068c06a598bcd13fb9.1797606280.git.u.kleine-koenig@baylibre.com>
From: Sander Speetjens <sander.speetjens@gmail.com>
Date: Mon, 21 Dec 2026 19:00:12 +0100
X-Gm-Features: Aa3M54oPNIvx7CDTUNS5V3qF0T_P3lybP0CLadT_7_9kHgkrOpwuEI6fzpJilbU
Message-ID: <CAAOJLPES3SFxjUHSU47NjPE333BGyECFW2eqpgn4_YNRk188gg@mail.gmail.com>
Subject: Re: [PATCH 16/20] hwmon: (raspberrypi-pmic) Use designated
 initializer for platform_device_id array
To: =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Guenter Roeck <linux@roeck-us.net>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 18 Dec 2026 at 16:29, Uwe Kleine-K=C3=B6nig
<u.kleine-koenig@baylibre.com> wrote:
>
> Named initializers are easier to read and more robust to changes of the
> struct definition.
>
> Signed-off-by: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>

 Reviewed-by: Sander Speetjens <sander.speetjens@gmail.com>

> ---
>  drivers/hwmon/raspberrypi-pmic-hwmon.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/hwmon/raspberrypi-pmic-hwmon.c b/drivers/hwmon/raspb=
errypi-pmic-hwmon.c
> index dd9ab7a7e74e..d0304d6fbcb0 100644
> --- a/drivers/hwmon/raspberrypi-pmic-hwmon.c
> +++ b/drivers/hwmon/raspberrypi-pmic-hwmon.c
> @@ -279,7 +279,7 @@ static int rpi_pmic_probe(struct platform_device *pde=
v)
>  }
>
>  static const struct platform_device_id rpi_pmic_id[] =3D {
> -       { "raspberrypi-pmic-hwmon", },
> +       { .name =3D "raspberrypi-pmic-hwmon" },
>         { }
>  };
>  MODULE_DEVICE_TABLE(platform, rpi_pmic_id);
> --
> 2.53.0
