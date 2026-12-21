Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846428;
	b=jHqxHquZTMDVd7C1sNxzOVuqQ6ZnMe5ZhxA/sHc8xDGDC9PtBN4h5lAZBniE3akau7xK
	 lpg8VRajnco45vAPTAvPsakDpo1sBfspg6D2HdcKA6QdcOfeGLHumkjuvQSAe1QiPr/LR
	 kv49UrgD0v+pp1zu+JAIwgJiVSsTQuw4WbTubAJCP4r/63Mjcz2cO5O2/ovn9rbP5XZWf
	 VW4zmK0Qrk2J6o3rjU5dHdtxH71x4kEXq4+h13SEARQFoodQIKMT4I2gsFbQfEKhdBYLZ
	 4lLrLeErGJQlMnwhoisqgo8CT1YkJ3NxoZRfmsHS8MTmF+Cmx5jGIvHbVc8K7qmRjIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846428;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SPWDuMFZKKF8ZhY8jR9Yw0kddQi/9truBTmDk38yWAM=;
	b=gygdrw9Qudi0gLgqQUOmhPraVJ59RaEtQXIVP/QW2xi6KrIBNdPD96CsdEi9GVWNgonS
	 GcVO5Efc5tb5Z4vMtX0kn0rkxsx429M4zfFPKJ1J/SY47W/A/HPH+RuZo1lbIgvrQ7Vvj
	 KTtaOh4yUa+1Wf0mdHykcyeNdNRr8y1ni5PWs9CpBhbfuntN/L1r8rC0tkSRGDzrJdXCO
	 5AGhdqGPakTXi26DvfgTmRwukiFaL+q5lpzAcGFlZUSEu6bHMMhBg+SgGv0y8kjBtoDsi
	 Vgt+5xaU2ibTt3asCSpxJhyHLOipu39e2WzXPSdiIcJ4PTMyUjAmtK0Kwtek/7YhHcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kiqXhO+6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F4F606A31A
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 09:47:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kiqXhO+6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AD571F000D9;
	Mon, 21 Dec 2026 09:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797846428;
	bh=SPWDuMFZKKF8ZhY8jR9Yw0kddQi/9truBTmDk38yWAM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kiqXhO+6YP8+C9+YvpFTgtvWjrFvYiz3bPyDyiYadZykJJQB0jfnTZF4EpdNK4Y7l
	 3+VQqU69SlJkZyXeL77pKtKPHVO2GnDL/xLBzzyabWKHOwePNCzbFUXdvjmeGxZ4Pd
	 tE3szPPfBtiOcR/KhoshHYxuuFaIEaH183pJ0raFx72Iy1CRmvm7omXOj5Gm0eumSp
	 p0pJI0sJijaLpct6OcpyLYABYZsXVZ8weEA8jSjGkaNCt/hXJK7pzRJRv06PoNZQ1Q
	 ndLSNWxmhJtwo0YOn4PBBu0XvZ28eM+ApCeRXhX0zNGGSKe20F/rGYjthHnTXVYKjH
	 OO52c02HgHzeg==
Message-ID: <sashiko-outbox-281367@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/9] hwmon: (it87) Add MMIO support for IT8696E
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brian Mak" <brian@bmak.me>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261221092829.1053733-6-brian@bmak.me>
References: <20261221092829.1053733-1-brian@bmak.me>
 <20261221092829.1053733-6-brian@bmak.me>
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
Date: Mon, 21 Dec 2026 09:47:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hwmon: (it87): it87_find_mmio() acpi_check_region() warns and
  breaks lax mode
--

commit 256da5e2df7804bf80b9e23c26d9a11327bcd957
Author: Brian Mak <brian@bmak.me>

hwmon: (it87) Add MMIO support for IT8696E

This commit adds MMIO register access support for the IT8696E Super-I/O
chip, controlled by a new mmio module parameter that defaults to using
MMIO when ACPI claims the I/O ports.

> diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
> index 0325eb5607d5c..2593f86be6763 100644
> --- a/drivers/hwmon/it87.c
> +++ b/drivers/hwmon/it87.c

[ ... ]

> @@ -2931,6 +2954,45 @@ static const struct attribute_group it87_group_aut=
o_pwm =3D {
>  	.is_visible =3D it87_auto_pwm_is_visible,
>  };
> =20
> +/*
> + * Return the MMIO address to use, or 0 to use the I/O ports.
> + *
> + * This does not apply to all chips. IT8790E, IT8792E, and IT87952E repo=
rtedly
> + * use a different interface and other address registers for MMIO. With
> + * mmio=3D1, FEAT_MMIO is not checked, and the user has to know that the=
 chip
> + * supports it.
> + */
> +static phys_addr_t __init it87_find_mmio(int sioaddr, unsigned short add=
ress,
> +					 const struct it87_devices *config)
> +{
> +	u8 reg;
> +
> +	if (mmio !=3D 1 && mmio !=3D -1)
> +		return 0;
> +	if (mmio =3D=3D -1 && !has_mmio(config))
> +		return 0;
> +
> +	/* Bit 5 is set if the BIOS enabled MMIO */
> +	reg =3D superio_inb(sioaddr, IT87_EC_HWM_MIO_REG);
> +	if (!(reg & BIT(5)))
> +		return 0;
> +
> +	/* With mmio=3D-1, only use MMIO if ACPI claims the I/O ports */
> +	if (mmio =3D=3D -1) {
> +		if (ignore_resource_conflict)
> +			return 0;
> +		if (!acpi_check_region(address + IT87_EC_OFFSET,
> +				       IT87_EC_EXTENT, DRVNAME))
> +			return 0;
> +	}

[Severity: Medium]
Can calling acpi_check_region() here emit spurious resource-conflict warnin=
gs
and disable MMIO auto-selection under acpi_enforce_resources=3Dlax or no?

acpi_check_region() delegates to acpi_check_resource_conflict(), which calls
acpi_check_address_range() with warn=3D1.  Under the default strict mode, t=
his
logs ACPI resource-conflict warnings on every probe even though the driver
switches to MMIO and never claims the I/O ports.

Under acpi_enforce_resources=3Dlax or no, acpi_check_resource_conflict()
returns 0 despite an overlapping OpRegion, so it87_find_mmio() declines MMI=
O.
In lax mode, it87_device_add() then checks the same ports a second time,
logging duplicate warnings and binding to the racy I/O ports instead.

Calling acpi_check_address_range(ACPI_ADR_SPACE_SYSTEM_IO,
address + IT87_EC_OFFSET, IT87_EC_EXTENT, 0) under CONFIG_ACPI would detect
ACPI I/O port claims quietly regardless of acpi_enforce_resources.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221092829.1053=
733-1-brian@bmak.me?part=3D5
