Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452141;
	b=pSt7RhQVhOAcAwU4KUF2yRjNHNJ4MV5dGHRWU9OCdj4TCRvg7ut+DRJ50Mxw5DXO1e6q
	 hRfO5LqK3M3DSxKY6ZEs9dv98/D4Z4sPmccMim/yVFfLZwcsJ1gqC7G7HTd/4RMSJn7PU
	 AWahH99bj6xfdsbX/XMc64J/sQL3nn8iDELtmvcHY6eyeCeu0qw/5TmoTGq2JneTDKhy6
	 7EadxrgQ/N9Ji5bV4dkeam3wpH3UkN3ferBgdmN0xXFoRwxpEQMkCaNOFAhNgxtolZia/
	 QqQp1q8d6wpD8uCzqPD/XyBKhHeHy9oWakWhitMD2HQax1jghTtQcQPnPI87v+CZdjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452141;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AuNSQHa5VAhyr2xxpCrrBe43Gr+jm2wPPzkH0UREfpA=;
	b=uh2Wzo1iPxc7jzJZ8C+mwD36fYAN/h55kF8CH4LBNatD3gNyIdo98jr7kF7UP6A+mD1K
	 A3+PpkM+zhzrYHYv1QuyKT10zb1JFl65qRafrW/JWaqDpFHgVKouMfOyuN3jkh1quhUsN
	 stsAjjhasCPEdDQfVN9BT0YFKuSNdzwPF1yeiv5yPYBNTHzkza3jZf0JDGkr0wJXdYlF1
	 h3qV9oY8e5Z73k+HRF+Gma9YZqOeQQlKQqguJS9HcYN4XVfvoB+ukhqQbTn/DKIv3sgD9
	 xcVuf7Hynv19Huk52FvsfFc5DqiskILTiXm8dviLoaNu23J//ffsoN2rg22dbyVnSDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UvIJifXh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D70606A680
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 20:15:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UvIJifXh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFD7D1F00936;
	Wed, 16 Dec 2026 20:15:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797452141;
	bh=AuNSQHa5VAhyr2xxpCrrBe43Gr+jm2wPPzkH0UREfpA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UvIJifXhgk1038OpdVa2qdRXe6/UBe5+agrRjMsKW+HOSEnZ+8enLGKa05y0uL9WS
	 YP4E+hTbxJ8E/XqGuYXpDyWCB3MqGRW9s1YcSELf8w/L0z6b7YoWtpWuWim8eGcLLV
	 eWcxxRNYeb/S6hadB6TqICYxVtjd3PJONsbJ0CDhj9mZuTn0rplS1QJ9lP8ihMvjWQ
	 dOoxbhex4LEWDtCtahIbkGf6V5BWdfrHAKhx59kbi6eEy+keI49SDTQpMFEpDf59LF
	 ZnSJab2ALm/aMUOEIz/y24+XImJpS/VpF4xxaJKPH9e4XXMY9UaG6SVZX9EIoPr80S
	 aIM+2C+JFfwMw==
Message-ID: <sashiko-outbox-273811@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] platform/x86: lenovo-wmi-other: Expose fan full speed
 via pwm1_enable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladyslav Karpenko" <karpenkovladyslav227@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261216-feat-lenovo-wmi-other-fullspeed-v1-1-2eaf4edbcd16@gmail.com>
References: <20261216-feat-lenovo-wmi-other-fullspeed-v1-1-2eaf4edbcd16@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 20:15:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] platform/x86: lwmi_om_hwmon_add() skips fullspeed probe when
  valid =3D=3D 0
--

commit 19c4f8262e064a01ea162b57fadaf781774f38bb
Author: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>

platform/x86: lenovo-wmi-other: Expose fan full speed via pwm1_enable

This commit exposes the global Fan Full Speed switch via pwm1_enable when no
per-channel fan tuning is available and LENOVO_CAPABILITY_DATA_00 advertises
the switch with get and set support.

> diff --git a/drivers/platform/x86/lenovo/wmi-other.c b/drivers/platform/x=
86/lenovo/wmi-other.c
> index c8e6a46fc2676..d959113f8b0b4 100644
> --- a/drivers/platform/x86/lenovo/wmi-other.c
> +++ b/drivers/platform/x86/lenovo/wmi-other.c

[ ... ]

> @@ -689,6 +796,17 @@ static void lwmi_om_hwmon_add(struct lwmi_om_priv *p=
riv)
>  		return;
>  	}
> =20
> +	if (priv->fan_flags.fullspeed_supported && !has_tunable) {
> +		bool fullspeed;
> +		int err;
> +
> +		err =3D lwmi_om_fan_fullspeed_get(priv, &fullspeed);
> +		if (err)
> +			dev_dbg(&priv->wdev->dev, "failed to probe fan full speed: %d\n", err=
);
> +		else
> +			priv->fan_flags.fullspeed_exposed =3D true;
> +	}

[Severity: Medium]
Should the fullspeed_supported probe run before the early return on
valid =3D=3D 0?

Right above this block, lwmi_om_hwmon_add() returns early when valid =3D=3D=
 0.
If firmware advertises LWMI_ATTR_ID_FAN_FULLSPEED with no valid per-fan RPM
channels, this exits before lwmi_om_fan_fullspeed_get() and skips hwmon
registration, leaving pwm1_enable unexposed.

Probing fullspeed_supported first and returning early only when
valid =3D=3D 0 && !priv->fan_flags.fullspeed_exposed would expose pwm1_enab=
le
whenever no fan channel is tunable, matching the documentation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-feat-lenov=
o-wmi-other-fullspeed-v1-1-2eaf4edbcd16@gmail.com?part=3D1
