Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798059295;
	b=N6z2kawTwT/ETypwRI9ABgAqLIufrMNcy/zAFle0KfT/GpfmHyMToHMjtMDXu89apzcT
	 zH8LBKfrRH02rIh2Pi3JvbHJkOJfYUoRvQQdRMeMJkfatqSu3oaQPtzoXuWSj7EjZGyMb
	 Tls/pvHDmBR75Sm+mswfKAkjyKdMQY8OpV67tp4pIBxDGL5DmAlt3DSja56e0Ixc0jaxm
	 vKtI7vF/gzESxZWIg3C/fRYeQ2MJ8Rqz7N+xqYShhJuVsneUUPbQeQFq/OhSuuUnWZAnE
	 H1J4Uvl+U/XXQGKOim+7/lCosD3wqmfkVnBPkrZxeZJp29r+Svb4cwmoXhEPyjtZAvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798059295;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zAu4rxRH6xLT8JBLcwZKDCdc7Jm59F9c67ZuYI3LYUk=;
	b=r/Nsrw5gnxmAdrjVe6Aj9E64/xgiXdIJaMRHafQ3mEMJO2v/fiQTtIWrgBwDqvqLHfQ2
	 ujJS9qfiOSEln2wj3w5jUrw/HSYgwGFG38EtvWqWYSXk++5lzQeBaeO6rczaq9OzlTNMd
	 cTiibNPMNcubaxLXQRIpwl1du/2lWsmSv0bdXFWTmdhRl4vUnlqjsWudhu857LB24YL8q
	 QSm72qfDBhObHtWAEQwAsaNW8V0jdZMloVifz9o0qlkqlu+JI+Jm8sIYo9VEtxQCCr4FN
	 WxPKRNHc35MxIZS5+eB52V/MQ78V9u03clml6ENLHnaF9Ne1sfci/07LndYvS1gwB7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nx1HB8EH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C4CE606A31A
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 20:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nx1HB8EH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB4E01F000D9;
	Wed, 23 Dec 2026 20:54:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798059294;
	bh=zAu4rxRH6xLT8JBLcwZKDCdc7Jm59F9c67ZuYI3LYUk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nx1HB8EHWTnAhjf3DZe7tSVlj8rcEj36oBHFxHPldhdH/jEGQJmNC9kcwzA3lOr88
	 4X253UE3rRq9AZUFxtt0IoaFIJz5Kh21/6mAlccwprTeciQXu6ALi2+/4iFuk7Pwo2
	 cNNBt5r8e8PJp1k2/w+fIiSLCHldJghKXA4I/cEZzkK+B/Kzzz0fB73uDGFC1F0w38
	 d/UD+tQBTp+dWEwRa1x2CFpJKdq0n4/STziWQrdpjjNJTw5QA+0cAuZWOEzqlRtkFn
	 V6p/2gsLKjWQoujRwzdw2RRZfl8AOqqOMb5gLiGirDnpK3fE4U0a5sBizXDzH1NGDC
	 52s2T7cYillSw==
Message-ID: <sashiko-outbox-286590@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 9/9] hwmon: (it87) Restore limits and settings after
 resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brian Mak" <brian@bmak.me>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261223202922.1968227-10-brian@bmak.me>
References: <20261223202922.1968227-1-brian@bmak.me>
 <20261223202922.1968227-10-brian@bmak.me>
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
Date: Wed, 23 Dec 2026 20:54:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hwmon: (it87) temp beep enabled before restoring temp limits and
  offsets
--

commit bb80d14fc2f7ea28035f69a477f21e9d95caf5f4
Author: Brian Mak <brian@bmak.me>

hwmon: (it87) Restore limits and settings after resume

This commit refreshes cached sensor settings before suspend and restores
voltage, fan, and temperature limits, temperature offsets, fan clock
dividers, and beep settings on resume.

> diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
> index 382f10e29a45c..0ee06fd95519d 100644
> --- a/drivers/hwmon/it87.c
> +++ b/drivers/hwmon/it87.c

[ ... ]

> @@ -4279,6 +4283,65 @@ static void it87_resume_sio(struct platform_device=
 *pdev)
>  	superio_exit(data->sioaddr, has_noconf(data));
>  }
> =20
> +/*
> + * The chip can be reset during suspend. Restore the limits, temperature
> + * offsets, and beep settings from before. Do not restore the fan control
> + * settings, since the BIOS can set its own values before the driver res=
umes.
> + */
> +static void it87_restore_settings(struct it87_data *data)
> +{

[ ... ]

> +	/* Bit 7 enables writing the temperature offsets */
> +	reg =3D it87_read_value(data, IT87_REG_BEEP_ENABLE) & ~0x87;
> +	it87_write_value(data, IT87_REG_BEEP_ENABLE,
> +			 reg | (data->beeps & 0x87));
> +
> +	for (i =3D 0; i < data->num_temp_limit; i++) {
> +		if (!(data->has_temp & BIT(i)))
> +			continue;
> +		if (temp_has_low_limit(data, i))
> +			it87_write_value(data, IT87_REG_TEMP_LOW[i],
> +					 data->temp[i][1]);
> +		it87_write_value(data, IT87_REG_TEMP_HIGH[i], data->temp[i][2]);
> +		if (has_temp_offset(data) && (data->beeps & 0x80))
> +			it87_write_value(data, IT87_REG_TEMP_OFFSET[i],
> +					 data->temp[i][3]);
> +	}
> +}

[Severity: Low]
Can writing IT87_REG_BEEP_ENABLE here trigger a spurious temperature alarm
beep on resume?

Bit 2 of IT87_REG_BEEP_ENABLE enables temperature alarm beeping, while the
temperature limits and offsets are restored in the loop below.  If monitori=
ng
is already active on resume (for example after firmware reinitializes the
chip), enabling bit 2 before restoring those limits can briefly trip the be=
ep.

Setting bit 7 before the temperature loop and restoring the beep enable bits
(0x07) afterward would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223202922.1968=
227-1-brian@bmak.me?part=3D9
