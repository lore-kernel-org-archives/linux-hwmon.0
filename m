Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797652411;
	b=O8yalc/FAJWe9S6i022vYaN6UKQ1Mg41NVubCroPlAFPz6V3JZ1DS9rf7ebyLENfxd2z
	 Sac28wcXkvahJ1gveDyH5OtcFrLrlaYHA6fQM7Tsr48uwHiO2XI3NgZtqyc2rSxEwBq2U
	 8RBaJjZ5zOEhWTACHCfBVR+e/FD2Rcy86MJUVtg/dMD3MLb8wxNkqSpsM+vUh5NIuxyKU
	 lXP1UGleDL9EMuyt0ESKY1OasgZojgRNtXBLI4d9CXO/VZsS1K5xLFKRVraM1hQ3J7M9A
	 THCojUe0GeRXWWMhOXMbWkWo7TpxjQDLAR3HV/QhJ5BhLujgxg2TcUOyr+zaR7htO1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797652411;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ipz1Miseyuqr4yyWsHEpef5VU3BAgD82U+a3si89Zgk=;
	b=TogGAzUS4owfJT7NZChI4a+hAjR2AOcU6yoIzWDGx4+g6/MwURQuP91kJNJrjIACCVHp
	 9mrRbhdoLn3qPteY6i4xccYhSRD70huhpBfJoyveApLPz0NMe1TpJ335guAh+0o8auTEC
	 kCPYZizgQq71Yg0JKAiirQqUGUv5t0waY0ND1y1LYYCol+MAGmzuOVRFGK7tzu6c9QYk9
	 a2WkJ3t9x7op8DdOML/T+fyTRr51lTzTTSrUxZA9tFaN6b9gKpKL5SJwjjRytA9kon2I6
	 gKmLmbETg8tkCVtJMTcs5QWESeVASDEO0Cof1lXC6ldNJE4OX1/9/liOEj8CAdV0twA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bxuRkPZC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 906C3606A32D
	for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 03:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bxuRkPZC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03DA41F000D9;
	Sat, 19 Dec 2026 03:53:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797652411;
	bh=ipz1Miseyuqr4yyWsHEpef5VU3BAgD82U+a3si89Zgk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=bxuRkPZCoo2Wvk7lVhRYeSiLnOPSrAuVgVGzSGRgnY8+UptfjsXadq9XSw5/cBgie
	 mqNrDZAAvk2ssoU2GGn/n7E7DRpNWDzj9V6V8rbFEQ1/UVjV+vNvvNcjc3sQeRNN4Z
	 ikozhrQHC9hJ1xY+rPu+cRpPHj4ItdrA9L21hWeh5NZkMvUOwA43nTMst8O02qUBDN
	 orztBQMNJH9pxN6li2mLWNzafnVl/RDaVo0nySKChAFDIdYENBdHym/JzIKPnI7OP4
	 weOhFBuEFiu13POukl9rcUznc6dZUUAg3qLhoY5PCMXqRhXH9bUchWwQj5n0zAsf7z
	 72lwy0X9X6MJw==
Message-ID: <sashiko-outbox-278964@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] hwmon: (max31827) Use SMBus word transfers for
 regmap to support PEC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guenter Roeck" <linux@roeck-us.net>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261219033939.4045643-2-linux@roeck-us.net>
References: <20261219033939.4045643-1-linux@roeck-us.net>
 <20261219033939.4045643-2-linux@roeck-us.net>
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
Date: Sat, 19 Dec 2026 03:53:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hwmon: max31827: PEC desync on warm reboot or failed unbind
  disable
--

commit 969f047ce82c63d3fcf852752efbfc48493b4111
Author: Guenter Roeck <linux@roeck-us.net>

hwmon: (max31827) Use SMBus word transfers for regmap to support PEC

This commit switches max31827 to custom SMBus word regmap callbacks so
register transfers honor I2C_CLIENT_PEC, preserves PEC_EN during probe if
already set on the client, and adds a devm action to disable PEC on unbind.

> diff --git a/drivers/hwmon/max31827.c b/drivers/hwmon/max31827.c
> index 5abf6d9229c65..05de449636372 100644
> --- a/drivers/hwmon/max31827.c
> +++ b/drivers/hwmon/max31827.c

[ ... ]

> @@ -579,6 +604,19 @@ static const struct hwmon_chip_info max31827_chip_in=
fo =3D {
>  	.info =3D max31827_info,
>  };
> =20
> +static void max31827_disable_pec(void *data)
> +{
> +	struct max31827_state *st =3D data;
> +	struct i2c_client *client =3D to_i2c_client(regmap_get_device(st->regma=
p));
> +
> +	if (!(client->flags & I2C_CLIENT_PEC))
> +		return;
> +
> +	regmap_update_bits(st->regmap, MAX31827_CONFIGURATION_REG,
> +			   MAX31827_CONFIGURATION_PEC_EN_MASK, 0);
> +	client->flags &=3D ~I2C_CLIENT_PEC;
> +}

[Severity: Medium]
Can PEC_EN in the chip and I2C_CLIENT_PEC on the host still end up out of
sync on boards with an always-on vref rail?

max31827_disable_pec() is only a devm unbind action and max31827_driver has
no .shutdown callback, so i2c_device_shutdown() skips it on warm reboot or
kexec.  The chip then keeps PEC_EN set while the new kernel probes with
I2C_CLIENT_PEC cleared, breaking max31827_init_client() until power cycle.

On unbind, max31827_disable_pec() also ignores errors from
regmap_update_bits() and clears I2C_CLIENT_PEC unconditionally, so a
transient I2C error leaves the chip expecting PEC with no recovery path in
max31827_init_client() on rebind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219033939.4045=
643-1-linux@roeck-us.net?part=3D1
