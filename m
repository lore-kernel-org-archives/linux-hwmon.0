Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083240;
	b=WnwleOopxEScTk9fkz9QY5IN5p55qIOwNK9HLN9rPGdVGP5Dpl8G9mavxJATdENZPhXk
	 f7zIn5j3J41UtxIfXyBVm+kj9O2+/FlA9GgkWFgApnh9rGX5KShey8f4n2sxz6RIzYTLY
	 BfY3SX66rX4uCmKXIihTkuI5Jnki9wn+iIy3AkjYi7WB6Xxap0oxhc+TQZHszzuWJqO64
	 2mlrPy4gtl2Vg65ibUBjxKDy7FGCE4/1KqjUWD24JabMTHMol6EKDLPYRjxPp05XE+x0C
	 0XzKrlCcoQtnHc6CdBEOuFJmx3nF1c+feCqft6KY0MDgsMPqLhw6g8VBUb4jXDvKuqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083240;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=258zR+ym4FsqZs++ruYbL+bhMfJfqLU1vYniT1bebuc=;
	b=FnWCajWXCd4uynMN+It0RgPimnH77JoWjyI2SyyrGpCq1m2mAVre7jW1aYdpNViBBE5h
	 dpnMArxFpLyoR19+vZmzxqh2TP98wj+ebnML2PMoeRmnxdLrls76LoT4htPognySF/OF6
	 U4BB31b0ntiZIxMV1t9Pw0KXfoOxciZ9jNLuOjWNaXZ2QWiBpD8K33bhVpvFyTIchF82n
	 sdWN9pk6tNF45nAdJsWzFvivUvu+Maq/sdpVHsYEAs0EZKxFiQTndlKLivn5qyGgOhqKT
	 TbzSnCmsWXuJJDG8zcIQekbMdvc+S/3Ks+fAh4Qo2cc6Q0kNuUwiNRjWg98/ChOhWdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SCnTY1vy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9750606A31A;
	Thu, 24 Dec 2026 03:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SCnTY1vy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3BEC1F000D9;
	Thu, 24 Dec 2026 03:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798083240;
	bh=258zR+ym4FsqZs++ruYbL+bhMfJfqLU1vYniT1bebuc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SCnTY1vySCITYpzn52bC9plOJPH+zpbsO1uVxgIz4ro1J5fmXWvIKy8pN8HbVqvgT
	 XcMtSl/xWE44F7M4i4a2S69PV6GnfuXKlO0ugFUpATidpWZnX9xv72XDQkMmy+JZ96
	 wn9lQWBG4eGZMBrcGZIlR5cZ0yWXhpUNVgMmtAcNmQmyh/jq3HHwgBJI8AQb3X44LZ
	 Dff7p6npFQGgCR2JEpf+4/8/8llCaThGz2+iYd4zlRByyCbScr08B3h/opDsc01HrY
	 zIbPDpFf2UjkZuOzGCG/ZwlyVa8txbdFs2ffrzncNBTSQy13jleZVtUCL0XDhDKpG2
	 NjR3ToeiI0mMg==
Message-ID: <sashiko-outbox-286813@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/3] hwmon: (pmbus/mpq8785) Add support for MPQ8746
Reply-To: sashiko-reviews@lists.linux.dev
To: wenswang@yeah.net
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224032651.1906296-3-wenswang@yeah.net>
References: <20261224032542.1906112-1-wenswang@yeah.net>
 <20261224032651.1906296-1-wenswang@yeah.net>
 <20261224032651.1906296-3-wenswang@yeah.net>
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
Date: Thu, 24 Dec 2026 03:33:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hwmon: mpq8785: missing Kconfig and doc description updates for
  MPQ8746
--

commit 46a888802bc04ce35acb768ff39c8dd7179ac6c5
Author: Wensheng Wang <wenswang@yeah.net>

hwmon: (pmbus/mpq8785) Add support for MPQ8746

This patch adds support for the MPS MPQ8746 chip to the mpq8785 PMBus
driver and lists it under supported chips in the driver documentation.

> diff --git a/drivers/hwmon/pmbus/mpq8785.c b/drivers/hwmon/pmbus/mpq8785.c
> index 002df320a3710..241e28947fb52 100644
> --- a/drivers/hwmon/pmbus/mpq8785.c
> +++ b/drivers/hwmon/pmbus/mpq8785.c

[ ... ]

> @@ -212,6 +213,7 @@ static const struct i2c_device_id mpq8785_id[] =3D {
>  	{ .name =3D "mpm3695", .driver_data =3D mpm3695 },
>  	{ .name =3D "mpm3695-25", .driver_data =3D mpm3695_25 },
>  	{ .name =3D "mpm82504", .driver_data =3D mpm82504 },
> +	{ .name =3D "mpq8746", .driver_data =3D mpq8746 },
>  	{ .name =3D "mpq8785", .driver_data =3D mpq8785 },
>  	{ }
>  };

[Severity: Low]
Should this also update SENSORS_MPQ8785 in drivers/hwmon/pmbus/Kconfig and
the Description section in Documentation/hwmon/mpq8785.rst for MPQ8746?

SENSORS_MPQ8785 currently only mentions MPQ8785, so users searching Kconfig
for MPQ8746 will not find this driver, and the Description section omits
MPQ8746 unlike the other chips.  Documentation/hwmon/submitting-patches.rst
asks that both Kconfig and driver docs be updated when adding a device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224032542.1906=
112-1-wenswang@yeah.net?part=3D3
