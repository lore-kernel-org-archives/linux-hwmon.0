Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408826;
	b=FpcdtkqyEKt3T31/PTxTBdx9qOorsDbF109mFNTskk7FIhkvmPBV0mPDZ0O6DmenV9Pd
	 dqHC01P/TTHrROx38x0BAnmYMmaDsyQNTAKCEbNzweYga98es1DjgFILLAYsAI3YlDvTa
	 JguYmpUkscqV3WPCTOM3tvvZDyL7WKkTAqnOp9LEqk7SuTmxCrs9SR+cOVPVK8kdhQfcU
	 j8c3oGsWEHoHdrG3Av0SKEJ9m0EdJwjRVgdd5hgIe5EaSPkV6RXnbg9iCrlLVrhOFBdOW
	 O/KTJNNlZhtpPAsa3FpMQfZNlo9tb24duw2BzdIi/QRz6SwHFPfxa6ETHgbsjgm7/wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408826;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a3WjriJ71mLj7FuFyK1TRJcM6tzvbBVC8fY/sJM9K2k=;
	b=nu8v/zVcZ1UDfwZ1HkXKisNY7YyBGNtWW/j4m9t/YbBWLewhZKvk4mkMsluy8jSEiFBg
	 iAd0VdUpSAvkv5MJGPNpcBoaLap7yQH+JInpQEOJZaPxzSiu++mMgwhkG9jtzP63vT8pW
	 V92HL91dxCRwpQeu1AuREe8B/8zMpU42+9qYKu7e0LkwpONaHP9lU6n1rI9ugO+oKZsp6
	 VGy07bWWsDGpKh+D362LnlfK5jrYa+fucTjvwuh107s8fhtKPVOUVFwSI9ONoceNPZi2L
	 tuJLUKsBxkMNLzfIndnfvldvab8Z3LTHPaZXMWW/W0/UCT7ktEeIn8UkU5OcTH0N11w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ELiSERKt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB96606A31F;
	Wed, 16 Dec 2026 08:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ELiSERKt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D51711F01562;
	Wed, 16 Dec 2026 08:13:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797408826;
	bh=a3WjriJ71mLj7FuFyK1TRJcM6tzvbBVC8fY/sJM9K2k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ELiSERKtg4GbOBieYWJ0YIITEL1a9CwH5Onj1p4IrZHJrdDqO7gMIamiomDjs05Kc
	 IVn6OOLQ/lnXD2iuvKyamCJTXmbsVc3R+ca68cSWhaXaD92je+QHAraQtFsnfG/m+z
	 uKNORE/rJNZMZprkamZxm6+YWSIP3NQqogh42vMNvolqna1bmGx3MZCr6W6tLIeV9x
	 /qkQ+cM0Ss52LKQus5dj5MvSEAOdO5OisV/gQvrv66gH9j5j1q9gE43TPoCw1Zf44o
	 jimVnSoC6+5KI/7YI2banFRk0PvAZAfUbD4QxJ9+BcKQNBbfQ1c7rVsRsrqjSZoLkc
	 d6Nom73EGoPOQ==
Message-ID: <sashiko-outbox-272464@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] hwmon: (ds1621) add device tree support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miao Tianzhong" <3514767322@qq.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-ds1621-v1-v2-3-1d1a96cfb392@qq.com>
References: <20261216-ds1621-v1-v2-0-1d1a96cfb392@qq.com>
 <20261216-ds1621-v1-v2-3-1d1a96cfb392@qq.com>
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
Date: Wed, 16 Dec 2026 08:13:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] hwmon: (ds1621) zero OF match data and unchecked
  i2c_get_match_data()
- [Medium] hwmon: (ds1621) missing select REGMAP for SENSORS_DS1621 in
  Kconfig
--

commit a41fd52d23f40a0c2222df2f0f201c6b927bbfbc
Author: Miao Tianzhong <3514767322@qq.com>

hwmon: (ds1621) add device tree support

This commit adds an of_match_table for the DS1621 family and registers the
hwmon device using a name table indexed by chip type.

> diff --git a/drivers/hwmon/ds1621.c b/drivers/hwmon/ds1621.c
> index a13b3e0acff19..73298764e085e 100644
> --- a/drivers/hwmon/ds1621.c
> +++ b/drivers/hwmon/ds1621.c

[ ... ]

> @@ -527,7 +535,7 @@ static int ds1621_probe(struct i2c_client *client)
>  		return dev_err_probe(dev, err, "failed to initialize chip\n");
> =20
>  	return PTR_ERR_OR_ZERO(devm_hwmon_device_register_with_info(dev,
> -								   client->name,
> +								   ds1621_names[data->kind],
>  								   data,
>  								   &ds1621_chip_info,
>  								   NULL));

[Severity: Medium]
Does SENSORS_DS1621 in drivers/hwmon/Kconfig need "select REGMAP"?

Commit "hwmon: (ds1621) convert to hwmon info API and regmap" converted
this driver to use struct regmap_bus, struct regmap_config, and
devm_regmap_init(), which are only defined under CONFIG_REGMAP.

Building with CONFIG_SENSORS_DS1621 enabled and CONFIG_REGMAP disabled
fails to compile drivers/hwmon/ds1621.c.

> @@ -543,10 +551,21 @@ static const struct i2c_device_id ds1621_id[] =3D {
>  };
>  MODULE_DEVICE_TABLE(i2c, ds1621_id);
> =20
> +static const struct of_device_id ds1621_of_match[] =3D {
> +	{ .compatible =3D "dallas,ds1621", .data =3D (void *)ds1621 },
> +	{ .compatible =3D "dallas,ds1625", .data =3D (void *)ds1625 },
> +	{ .compatible =3D "dallas,ds1631", .data =3D (void *)ds1631 },
> +	{ .compatible =3D "dallas,ds1721", .data =3D (void *)ds1721 },
> +	{ .compatible =3D "dallas,ds1731", .data =3D (void *)ds1731 },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, ds1621_of_match);
> +
>  /* This is the driver that will be inserted */
>  static struct i2c_driver ds1621_driver =3D {
>  	.driver =3D {
>  		.name		=3D "ds1621",
> +		.of_match_table	=3D ds1621_of_match,
>  	},
>  	.probe		=3D ds1621_probe,
>  	.id_table	=3D ds1621_id,

[Severity: Medium]
Can storing (void *)ds1621 (0) in ds1621_of_match[].data and leaving
i2c_get_match_data() unchecked in ds1621_probe() misidentify chips?

i2c_get_match_data() treats a NULL return from device_get_match_data() as
no match and falls back to i2c_match_id(), returning NULL if that fails
too.  With of_match_table set, instantiating dallas,ds1631 via sysfs
new_device matches via i2c_of_match_device_sysfs(), but both lookups fail.

ds1621_probe() then casts NULL to ds1621, causing ds1621_init_client() to
send DS1621_COM_START (0xEE) instead of DS1721_COM_START (0x51) so
temperature conversions never start.

A device tree node using "dallas,ds1621" as a fallback compatible when the
primary compatible suffix matches another ds1621_id entry hits the same
fallback and selects the wrong chip.  Starting enum chips at 1 (or storing
a non-NULL pointer in .data) and checking for NULL fixes both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-ds1621-v1-=
v2-0-1d1a96cfb392@qq.com?part=3D3
