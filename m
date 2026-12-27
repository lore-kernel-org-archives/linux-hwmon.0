Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798409483;
	b=Cto6UWlOvZzMFdP2Jib5pgpTa/eBDvAPoOzuTOCyoqkR7iz7A9xtenbrJn2bQ9PzM7P1
	 D4PrIVEqyHv9EoXnX5L2oZx0P5dxN+bvT8KDITK+bH+/lIJ3NYfeLltjlSU9Dj93CvTm+
	 bLDfsfUAYCfDv+6of2jq0KOyUGd7+My79JtKj2v85yM9xrrpFzTeXZLcGkIXHkhNoD7Mm
	 Lk1tI9C36sLspnTkWO+xjA8e0z4Z9xVGwy+oad4m4LAVfQxy2p6SpqHOOWlVe7YUJzpWe
	 kRHecH97HMSf1UDQOvNG2CIs84DvAUSgYPcKf22kvtoe4Jk8e/xaq4K1fn2SZM868ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798409483;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TymZBNGc5H4gXTruXyqhlHhszEPHYRMuEKYN++pyt9U=;
	b=Hd/n10zLI8pvfbu+MjiYPckSk6WomtqzzAJxdpNRiABYTLUWT9srAdmksy658B/65Brx
	 NZe18pic9CIAG3aY6HQhJfBLB9RQNhEpjBUgX7/oKOZcPloxpOMAOtagP9hwJOJccQbqH
	 qzGuJEXtb25k2OrUd0XOPjqTebIAMlyIvFCwe8neevD3lNyrbFfCy7bEu9VACkX/Npxaa
	 QReLAL5OjmkwDYPAe0Sd6xhmWv4oBNmuw0dGbacZiSnxPJ4lyzo6cFNxHcmhvwogiERw3
	 k4bexm0KNLnqBbC5r8p3YAccTTcJJTAM+4mUQ7t9zY8EihCR8Fi4zvtiySuW3t9icyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aE4FSvsJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A904606A31F
	for <linux-hwmon@vger.kernel.org>; Sun, 27 Dec 2026 22:11:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aE4FSvsJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFB111F000D9;
	Sun, 27 Dec 2026 22:11:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798409483;
	bh=TymZBNGc5H4gXTruXyqhlHhszEPHYRMuEKYN++pyt9U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aE4FSvsJXvDTZ3AemufpunQogh4Q2b2dbMm6TQnQCmdg1oRVUPgsWW1o1Wu0XVwoT
	 +7G32WFGRhkUBzM2Jwz2NHUY8mMAqw/mgyN0Cf0M8UC+5Oy8i0i7YYsrJBfzOEFPaR
	 vqa2dIkEsw4oxTTZKbdZMUYUqOTlCs9nVX2Q8/HydkidQB44EkNyqhDSgukDwujZq2
	 8CuCT1iMZKiyVJ2FFaCaymKyw4bPBUTU7+eOLOvEm6g5b9c5ttzznWiSmjDvuBBhMA
	 PKnDVkrpOr/QBfcClJqN0zyQJ47nEkB8j3kC1GMaW/1z6vaRaLIgjWsuavJMUxBmiN
	 EYprNpSQkbOZA==
Message-ID: <sashiko-outbox-289823@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/9] hwmon: (ltc2945) Convert to
 hwmon_device_register_with_info()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Darren Horrocks" <killallthehumans@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261227220236.12980-8-killallthehumans@gmail.com>
References: <20261227220236.12980-1-killallthehumans@gmail.com>
 <20261227220236.12980-8-killallthehumans@gmail.com>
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
Date: Sun, 27 Dec 2026 22:11:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] hwmon: ltc2945 32-bit limit writes above LONG_MAX fail with
  -ERANGE
- [Medium] hwmon: ltc2945_val_to_reg() clamps 64-bit power limits to
  U32_MAX
--

commit 781d81d2b83c7de9182d1b0950f5c5d197709f2d
Author: Darren Horrocks <killallthehumans@gmail.com>

hwmon: (ltc2945) Convert to hwmon_device_register_with_info()

This commit converts the LTC2945 hwmon driver from custom sysfs
attributes to devm_hwmon_device_register_with_info().

> diff --git a/drivers/hwmon/ltc2945.c b/drivers/hwmon/ltc2945.c
> index 6ba07a34dd513..99e7b13275f2a 100644
> --- a/drivers/hwmon/ltc2945.c
> +++ b/drivers/hwmon/ltc2945.c

[ ... ]

> -static ssize_t ltc2945_value_store(struct device *dev,
> -				   struct device_attribute *da,
> -				   const char *buf, size_t count)
> +static int ltc2945_write_value(struct device *dev, u8 reg, long val)
>  {
> -	struct sensor_device_attribute *attr =3D to_sensor_dev_attr(da);
>  	struct ltc2945_data *data =3D dev_get_drvdata(dev);
>  	struct regmap *regmap =3D data->regmap;
> -	u8 reg =3D attr->index;
> -	unsigned int val;
>  	u8 regbuf[3];
>  	int num_regs;
>  	long long regval;
> -	int ret;
> =20
> -	ret =3D kstrtouint(buf, 10, &val);
> -	if (ret)
> -		return ret;
> +	if (val < 0)
> +		return -EINVAL;

[Severity: Medium]
Does switching from kstrtouint() to hwmon_attr_store()'s kstrtol() break
32-bit writes to power1_min and power1_max above LONG_MAX?

On 32-bit systems, hwmon_attr_store() now rejects values between LONG_MAX
and UINT_MAX with -ERANGE instead of accepting them.  With the default
1000 uOhm shunt resistor and CONTROL_MULT_SELECT set, that rejects valid
power thresholds between 2147.48 W and 4294.97 W.

The commit message also assumes LONG_MAX >=3D UINT_MAX when it says limits
above UINT_MAX are now clamped up to LONG_MAX, which does not hold on
32-bit systems.

> =20
>  	/* convert to register value, then clamp and write result */
>  	regval =3D ltc2945_val_to_reg(dev, reg, val);

[Severity: Medium]
Does ltc2945_val_to_reg() now silently clamp 64-bit power limits to
U32_MAX instead of the 24-bit register maximum?

Because kstrtouint() previously rejected writes above UINT_MAX, the
clamp_val(val, 0, U32_MAX) in ltc2945_val_to_reg() was unreachable.
Now that hwmon_attr_store() passes values up to LONG_MAX, 64-bit power
limit writes above U32_MAX are truncated before scaling.

At the default 1000 uOhm shunt (full scale ~10485.76 W), writing 5000 W
silently programs 0x68db8c (~4294.97 W).  That can trigger premature
over-power faults on power1_max and contradicts the commit message's
claim that limits above UINT_MAX are clamped to the register range.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227220236.1298=
0-1-killallthehumans@gmail.com?part=3D7
