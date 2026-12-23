Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798058646;
	b=LliXuPzvjSwjdEaKtJqK2S32QVg5/MwUsTnZv8KoNCk65Fj4c3ZmTjHfhPLEmslL5qEe
	 z8KCKXNA5RGfuzGKEnf+5pm0X1l2Pd2TLGsvZOJrg2ACwYfZQ1ZUpZ1hOltLJ0JBYKuJ1
	 lZjLx7yrTvwKvs0AE4kLfl/R7RsjlBn2YpFofO7DoDYeXHoJCLks3K3P5TY6XPyiaDumU
	 Za5fDwpH06lVZhfEdeuwEBabpSG4J4JB/+QuNCgvRvGFwZy6xaG5+f9V+ryUZlm5jb+NM
	 fRzRaD6+MSMYwFMOlC3cHdViYROCVvDsNyC33q69TeA7n8P96BzVY4C/y+Sz/SOkfeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798058646;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EokTphVJ9toHEd6zSdNGiFgsrHsfpIuftopnXMdieys=;
	b=pK7UrsulRN1Ihs0g6R1Fn7gEjDD4cOEqIhquiLO66HtcG/uRkcD7K96uKSDaswNGXnb1
	 aKjD/5mNcMKFP5b1lculODq57QGDz1s38rZhDtvilZ5OZXg/wFEpqy75/mjP8N66XU5LJ
	 R1pzRIziNshTePZLri9LwC3PiMY+ZwuqevSYq/8BA8lAUCP9BF4QTi/60zq4HrRK/nPd9
	 hpuTd96wHJHH2Ni2zborKNVT/+droFKc3ghf0JU9tLqNhHh8r8quywFnyLyXC8hV2d/tW
	 2LTd2CkgP33NJ3Py8z7fDQZNNALk8wDqDsPMEGR74+shClQwQL3L8Sp649jYwQKx75A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8Qe4Bgx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DFEE606A31A
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 20:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8Qe4Bgx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9DE31F000D9;
	Wed, 23 Dec 2026 20:44:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798058646;
	bh=EokTphVJ9toHEd6zSdNGiFgsrHsfpIuftopnXMdieys=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M8Qe4Bgxf9FPhZ40oO+Xh/u7xl4BJU8b/2OM+u1S9cu54MKZP9uxKZHDJz4hOhkAI
	 RQLCGy8UJ+TTOLETLbiSBx30hj4LLcIEHDFAMKqKJ6939w5ttEyPLKN1xcoBxjCHWd
	 OBPjREnTn1Mr9LnrO/jFQPIx96cRMw6jng3QKL/PnNUsfLZ5SmYh49+YANX3sB27AV
	 MBIvp2s4dHbglivWXB2d1Josz706U67Dr5bpM5Ds6h0D1kc484PWAcBBNCBHSPPhGr
	 ZrlH3O9qGpkM72xU/jz9K9WUtFxDFDdK42S60VV4NgLIk9U6jIvwQN4YPzSsxlh1J5
	 9kk2+lOwTme7g==
Message-ID: <sashiko-outbox-286585@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/9] hwmon: (it87) Fix in5 and in6 limits on IT8696E
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brian Mak" <brian@bmak.me>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261223202922.1968227-5-brian@bmak.me>
References: <20261223202922.1968227-1-brian@bmak.me>
 <20261223202922.1968227-5-brian@bmak.me>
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
Date: Wed, 23 Dec 2026 20:44:05 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] hwmon: (it87) it87_update_device() reads unknown IT8696E in5/in6
  min regs
- [Low] hwmon: (it87) it87_check_limit_regs() reads VIN_MAX when
  high_max is 0xff
--

commit c35079b65e1cf6c61d14549ffe2abe02a8d2f721
Author: Brian Mak <brian@bmak.me>

hwmon: (it87) Fix in5 and in6 limits on IT8696E

This commit caps the in5 and in6 high voltage limits to 0x7f (1.524 V) and
hides their low-limit attributes on the IT8696E to avoid spurious alarms.

> diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
> index 8201241ebbe3a..2f570fda3be94 100644
> --- a/drivers/hwmon/it87.c
> +++ b/drivers/hwmon/it87.c
> @@ -787,6 +787,27 @@ static u8 in_to_reg(const struct it87_data *data, in=
t nr, unsigned long val)
>  	return DIV_ROUND_CLOSEST(val * 10, lsb);
>  }

[ ... ]

> +/*
> + * On IT8696E, the low limits of in5 and in6 have no effect, and it is n=
ot known
> + * what the registers are used for.
> + */
> +static bool in_has_low_limit(const struct it87_data *data, int nr)
> +{
> +	return !(data->type =3D=3D it8696 && (nr =3D=3D 5 || nr =3D=3D 6));
> +}

[Severity: Low]
Should it87_update_device() also guard its read of IT87_REG_VIN_MIN(i)
with in_has_low_limit()?

On IT8696E, it87_update_device() still reads registers 0x3b and 0x3d into
unused data->in[5][1] and data->in[6][1] slots on every refresh cycle.
Since the purpose of those registers is unknown, polling them wastes port
I/O and risks unintended hardware side effects.

[ ... ]

> @@ -3548,18 +3577,27 @@ static int __init it87_find(int sioaddr, unsigned=
 short *address,

[ ... ]

>  static void it87_check_limit_regs(struct it87_data *data)
>  {
> -	int i, reg;
> +	int i, reg, high_max;
> =20
>  	for (i =3D 0; i < NUM_VIN_LIMIT; i++) {
> -		reg =3D it87_read_value(data, IT87_REG_VIN_MIN(i));
> -		if (reg =3D=3D 0xff)
> -			it87_write_value(data, IT87_REG_VIN_MIN(i), 0);
> +		if (in_has_low_limit(data, i)) {
> +			reg =3D it87_read_value(data, IT87_REG_VIN_MIN(i));
> +			if (reg =3D=3D 0xff)
> +				it87_write_value(data, IT87_REG_VIN_MIN(i), 0);
> +		}
> +
> +		high_max =3D in_high_limit_max(data, i);
> +		reg =3D it87_read_value(data, IT87_REG_VIN_MAX(i));
> +		if (reg > high_max)
> +			it87_write_value(data, IT87_REG_VIN_MAX(i), high_max);
>  	}

[Severity: Low]
Should this skip reading IT87_REG_VIN_MAX(i) when high_max is 0xff?

it87_read_value() returns an 8-bit value, so reg > 0xff is never true.
Every other chip now does 8 extra port I/O reads on probe and resume,
including on unpopulated channels on chips like IT8603E, only to discard
the result.  Guarding the read with if (high_max < 0xff) avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223202922.1968=
227-1-brian@bmak.me?part=3D4
