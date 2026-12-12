Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797088393;
	b=pClKVyPyAU03ji/QixAS4ARkp3UbTSyWbRtnh4BtntVax6/8FL+xJpzNXOIYEjDvr6BY
	 PDd1sXymVYEYE0lyZJF83Q92dq/BrYh0cRF1heqmOxpZJ3sSUb+VcQ9CzOTsUBvycw1yZ
	 oYHf1krX+mDyMVDUdSnfK2kBRy3qpJIXHxtK6qg3udZR0QCGvyXC7fjjiUR8laH8YtZfM
	 P0858+pXPLpqUr8E/+GZcrcorMzPmfACTiAJTRCC8yBFLr5kXOcQp7X91fs9O5qkCpglZ
	 xruXDy55ZsCRJckepK/jl6AJjXJDkxwtf7TlWjkaeZym7VF2Yea9R54efvqxjwc8O2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797088393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=8aKNY0q7n2PAtvYHE5idHeNmnHMQkltrhTBkw4h/LrU=;
	b=4sRRggFBiZ5j6IMHm4qIc+vRKbGjNmLdrTKj/v7GKvETgjP2Sj2Ks7mOsMkxIK3smWnO
	 jzzsC40zZS2kxA13uWqcY7gSGrYMkchX9bXo4lAESlX8HEuuJJAzE9YbQe9M+YP6KzJX+
	 hzjvSyT1PsUoSuzbV64MEzzO57PTdeIeRXfE8+qxTO0gMVa8qGlxpRGP56Z2nJ9Kgg6yR
	 W6c5qLTBGP38a573sW3phdqmVBR/iI937T7sm9/iA3aGVTD0MEEegu4EupHaOBM3rM3jr
	 ea6e0Ceo62F3DW+sZ2dOmiAkUpFwkstWSL3Wg3qDh3OezRmxt1mtXqd8LOKKq8kvObA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MIg+pp+X;
	arc=fail smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF4A9606A31A
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 15:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF4A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MIg+pp+X
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67db763cec7so1520109d50.1
        for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 07:13:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797088392; cv=none;
        d=google.com; s=arc-20260327;
        b=egOcF9NGWIYgJ0xAzVLn/+fRbr+gUC8W3UR05G8xCvx/kGhJZPPSl8nkjuosxx3xg7
         mS+LfTqF4EfrQR9Hm1QEQFc4xcQHjv0/sIWc5vLlOP6zUGQnvimPqhHJ85bKfqwn30OH
         V2S1MIEj14L5BVPjMWVsPsg41lLkg0pdsQquW2oeMHH0FSVwAQ7BPhqsjPQV6gWX8T2u
         WK8Dy+wDWJoFqiUhWLrQqAzJ0ek9YG/ZYo3iIPt8hOpkaK3aYP/eP6t7U3MVM9R1XQYR
         0xCzXCbCxf3pELbeTQcC+fa9/b2PCsl2uO8QsU+Kqv1zsy4eTcezLuSMIlw1R7NvR188
         GikQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8aKNY0q7n2PAtvYHE5idHeNmnHMQkltrhTBkw4h/LrU=;
        fh=HdzCinetPV+AFMd6lBhGjNiGZ2D+M6+vfU3hToVfHnI=;
        b=S6hkiyO3XftiK1TK5wc1JH7+DErEJ3wy+szGi1bL60QK9hgyIU+ECrB1mpDoab85Zd
         a8tmBuNQy+BgTtABGxNssT+XhdN2F6PYyeVIJnk7Y2eC5sGtv8GvZ+pUUYGQivpS+7GV
         b+FkpjVgpbIe3NUJxz0tS4PO5mtc4oS2UziIkgIagRLJPTutyhHBEO0iEKosAtYB6QHb
         bxIstYr2ivlWiaRdIhM2sP+uZoGGwX0ICGa2KmoVNmNvS2i5XDCjS+vht7H4QElnix2q
         U8ZtOcxMfPF2GShriY1DDFo3oItzdkHf8QvN/aNoBv+EPdnzHIMeqhN2+nvvc0WkYT2U
         XV0A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797088392; x=1797693192; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8aKNY0q7n2PAtvYHE5idHeNmnHMQkltrhTBkw4h/LrU=;
        b=MIg+pp+XibNYXrIVxCYRm/Zkof3q3rjIQx+oB0pJGe7ojyKqkJSHT2qP2XAkNftFT5
         hqlfR/vDFYA4Rf6iJCe6lxW+1MUbjC15HRQkTMdv8kGxZM2SQz9/Z80K/2nx01gni8XJ
         nvQgCi+z9YBtB+Lt9i04cS4NJs1asJpXkdw/W/eJfmyRrY6QvGEADCHEFwxE6PwgKuWK
         00H3Iww8SUCA7FXHIDsurozFDMrBVwUiAQIGpPWtz6Wr1RWzgGFxCAyeLovmpwRkO4OB
         /lr5xeYzdnbDG6YXn3vombK3DnegPcQYArl3FSmBJbEitSqw0MQhuLFLW6AtHPPJ3G00
         3upg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797088392; x=1797693192;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8aKNY0q7n2PAtvYHE5idHeNmnHMQkltrhTBkw4h/LrU=;
        b=sM5mX3bBpc9U5MQvq1jb0qYe3N3FAEaw5IGdMrZEIdU2PKTRz7+tMfAyNQnsidlvYg
         f9+qxnQex0KhV8C5pdvL/i3yqg2EHhl5xVyfj8BfnOJP6tblHDc5yAD3+q3bO9UDUXiv
         tCGA6RmZZtzMRIS0QxqJccxR45e3M0wTK4VLrTKp2DoqGEas4vpQGpflxTa78SPOGsC8
         cwqOnaHdiaYVCxDptObhLgmhXZg7fvJfCJBVLXCnvQvF96HdsfaNNyoIt5u6XijaHBog
         x1XvlhNFn+btPqGheHaY1+3o2vB3f9j4IJFkw6NxnUydK7m7+Y1/k4qESBq+tZPrre5B
         yazg==
X-Forwarded-Encrypted: i=1; AL+hErHLKaWejjbIzr7ic02lUHP5GpLg9/fw/E8VwCAIIburOtSHNzV/u0StXLuvdLW7Z+Fe6Jn9CQ7HxQFC/w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFJYo44uSxvBG5cdMG2U94MoOHw1sb0QzVIEMdO/+fuhNS5SXxm
	mzd7C5zR0As9Wq9PfbW+dN9bmsQidY6cUii/R/+TMO8JwyNZyK8CY95nLhNR3cyMnYxCihbe/oj
	jC93YswcctFES/EvcVve2+84aifn+F4IgC+b9
X-Gm-Gg: AZFdTZfOoy6c5e2rGHsiwyFUhXR6xVosYPhhl1mYvRIUFkQcfCX28vnkD/rPnPPCTBL
	A9Ey2EOWYEPZfEaVuxK7edW/FVphbhGLArDQxQxj2RztUTadgBqEjr/VdVmS57N9VNhXcPN/WWs
	PWa4Tt3btRnVz8qrOrWStRTqHiMfyFqoUd4Fsnzc9nXBNWjl7cS/yuteWxidVvLQWEVeSSD/QR1
	5yOgPvCKYWM2rZD6skw0gY0t055e1TiRa5qH4Pgbvt4nlzrPTjMeBORBfRQtMHfkKs4/aPk1gr0
	xnAIjYd1rk+jEW5wrg7aUy3vAuu1PAxX2jxCXJftRJOUb3cL0vdGMPm+PKVlbQF65GVZjcJDofK
	i6poiwdb0V6NHIfq3b+VYG3pR/MCMJ5pfdO0eD53m8TiCS47KWjJ6mpURExA2L/d75pV3/wNYPE
	nQg17lUleYVR5M7A==
X-Received: by 2002:a05:690e:144c:b0:67d:be72:877b with SMTP id
 956f58d0204a3-680644d761amr511531d50.109.1797088391762; Sat, 12 Dec 2026
 07:13:11 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-max17135-v2-0-83c7d4e04dba@gmail.com>
 <20261209-max17135-v2-2-83c7d4e04dba@gmail.com> <sashiko-outbox-259217@kernel.org>
In-Reply-To: <sashiko-outbox-259217@kernel.org>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Sat, 12 Dec 2026 16:13:00 +0100
X-Gm-Features: Aa3M54pLmclzr0JD830jbxTfXYaMRitdGY9dmjjkFl3ER-QsuNPAjL3gAHK7eyA
Message-ID: <CALcvxfEjxGX=oO_3jW5G9H9K5P7WHvwsH3aJyWowCFfe2-rF3Q@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] regulator: Add Maxim MAX17135 driver
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-hwmon@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, Mark Brown <broonie@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 9, 2026 at 6:01 PM <sashiko-bot@kernel.org> wrote:
> - [Medium] regulator: max17135: max17135_vcom_enable() returns -EINVAL
>   core sentinel

See below, and my reply to Mark Brown on this patch.

> - [Medium] regulator: max17135: race setting vcom_registered in
>   max17135_probe()
> - [Medium] regulator: max17135: constraint clamp overwrites DVR in
>   max17135_probe()
> - [Low] regulator: max17135_vcom_of_parse() treats 0 uV constraints as
>   programmed

All three come from the calibration check. I have proposed to Mark
Brown to remove it in v3: vcom_registered, vcom_programmed and
vcom_calibrated would go away, and the driver would only warn at probe
when DVR holds a default value.

> - [Medium] regulator: max17135: missing power-down wait in
>   max17135_probe()

v3 will no longer clear EN and CEN in probe and request the EN and CEN
GPIOs with GPIOD_ASIS, as Mark Brown asked.

> - [Medium] regulator: max17135: unsynchronized POK IRQ races with
>   reinit_completion()

v3 will call synchronize_irq() before reinit_completion() and wait again
for the remaining time while POK is low.

> - [Low] regulator: max17135_probe() ignores active-low polarity on POK
>   IRQ

v3 will pick the edge with gpiod_is_active_low().

> - [Low] regulator: max17135: max17135_probe() never clears
>   MAX17135_CONFIG_SHUTDOWN

v3 will clear it in probe.

Warm regards,

Michiel
