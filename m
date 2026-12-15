Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318682;
	b=N6cE4OKySi8D6+paEuOaaa7mnoXJNClb9k7M117vLf3iX0s0gfzZ7JGgsAM8sdQ+rHw2
	 e/aa1Cx6WNIozPzDMpTXFjGh4tZD6MWXDSaJK978DIR1MQjdDS+KTG/EQfjqoWV7GWvFw
	 I7lieYISdHh23DWIMfJVfyCYCzjXQvLtvmBHSs9tcrRqdLH67zuFFmm84OzMvfN8FhGbB
	 HUnGQtJ4QgHpCjA541LBIChxDY2NQV5gXi/028xvmbxXhr6UojE9sWJwxhcCdNvL6GPva
	 wPkL10jAWzXSzyIU65NpfiPhQitEAYXMsiU94w4ACd9OmdtgeFw1D4Zvc5IK4toZ7GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318682;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l/ceW+6Ifm7UhCFXG49ZkCs4Gv9BTTYp+mShv/H6sek=;
	b=lH0+yPx7qHkIzLEKEvS9BQqFxTqpSQPqoJ2eEkK7OsDuVdGlo+fX8bIDQlSESH3tjYqJ
	 Vek48XprXa4JT5Cjae+UF02ZnNtXOwCg3RyMzSAXGpnmiP4dYu2s+XnA14Dm/LeU4Duft
	 tEJf3FRj9mvkxqcU3Zbd0FW5EOnZ/cfV6H1x0XR3udpJ4KavvqBlCWZUAgpk7x/h4pJ8B
	 BUYKcr8/xwQLJMb+2drEgtTamCxf4kGi04PBZX8ZY+BNDtjjNJs+wQTnqI+1kAwhDWhQE
	 1B/Ksp84xjpITTxuRKdFZpydR0QZHeGIi/2/RpJI/7NZoleoGZzFzhlSl0eNdiVxaXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UExpbYve;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E14C606A31D
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 07:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UExpbYve
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 340741F00936;
	Tue, 15 Dec 2026 07:11:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797318682;
	bh=l/ceW+6Ifm7UhCFXG49ZkCs4Gv9BTTYp+mShv/H6sek=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=UExpbYveuScYl0ry2MnLsy52P2+YsKug0gYOenHJ2nyTRgT6Zx5rJIuPDomTlyPmW
	 gTL8N4+QLyLH4hLo2XYxehnFJptMwqadH1Jjkf+8cwoB6PRJQdXKnvwQTCiU2MnY92
	 RIjwacIygqVfOqNrVMj0o2jq3E1m9Ly71JGDIHaxcxSgGVOk+ejYlgEy3in7cdPU23
	 /DR8e91p8d8JH3ckR1PGJAnx1oXd7EELI2tZOq/9ytnlNG7evPA5PxV1qmnN8XvVBN
	 g4GybqzCKKXmFSewPMo4orhy+Iw4cOnQI+Rc+uXhQvYkiCL8roJEMHW+ay17RHNfek
	 7hU+kKcT//q5A==
Message-ID: <sashiko-outbox-270114@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/2] hwmon: (lenovo-shm-sensors) Add support for the
 NCT6692D
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiqi Li" <lijq9@lenovo.com>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261215070019.32490-2-lijq9@lenovo.com>
References: <20261215070019.32490-1-lijq9@lenovo.com>
 <20261215070019.32490-2-lijq9@lenovo.com>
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
Date: Tue, 15 Dec 2026 07:11:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hwmon: stale single-layout comment and incomplete NCT6692D docs
--

commit e8e8fda0b9747a7689325f9927c242c4f4348337
Author: Jiqi Li <lijq9@lenovo.com>

hwmon: (lenovo-shm-sensors) Add support for the NCT6692D

This commit adds NCT6692D chip support, a sensor layout for the
ThinkStation P3 Tower Gen 1 (board 1064), and its DMI match entry to the
lenovo-shm-sensors driver.

> diff --git a/drivers/hwmon/lenovo-shm-sensors.c b/drivers/hwmon/lenovo-sh=
m-sensors.c
> index e5a2e365df917..a75d475f21798 100644
> --- a/drivers/hwmon/lenovo-shm-sensors.c
> +++ b/drivers/hwmon/lenovo-shm-sensors.c
> @@ -86,6 +86,7 @@ struct lenovo_shm_chip {
> =20
>  static const struct lenovo_shm_chip lenovo_shm_chips[] =3D {
>  	{ "NCT6801D", 0x0113 },
> +	{ "NCT6692D", 0x0111 },
>  };
> =20
>  struct lenovo_shm_temp_ch {

[ ... ]

> @@ -138,8 +140,31 @@ static const struct lenovo_shm_layout lenovo_shm_lay=
out_p3twr =3D {
>  	.fan_labels =3D lenovo_shm_fans_p3twr,
>  };
> =20
> +/*
> + * The 1064 board lays the window out at the same offsets. Its firmware
> + * describes three of the temperatures, so those are named after the
> + * fields: SYST at 0x26, CPUT at 0x30 and PCHT at 0x32. The remaining
> + * channels and the fan headers are not described anywhere, so they are
> + * exposed by number.
> + */
> +static const struct lenovo_shm_temp_ch lenovo_shm_temps_p3twr_g1[] =3D {
> +	LENOVO_SHM_TEMP_CH(0x24, NULL),
> +	LENOVO_SHM_TEMP_CH(0x26, "System"),	/* SYST */
> +	LENOVO_SHM_TEMP_CH(0x28, NULL),
> +	LENOVO_SHM_TEMP_CH(0x30, "CPU"),	/* CPUT */
> +	LENOVO_SHM_TEMP_CH(0x32, "PCH"),	/* PCHT */
> +};
> +
> +static const struct lenovo_shm_layout lenovo_shm_layout_p3twr_g1 =3D {
> +	.temps =3D lenovo_shm_temps_p3twr_g1,
> +	.ntemps =3D ARRAY_SIZE(lenovo_shm_temps_p3twr_g1),
> +	.fan_reg =3D 0x50,
> +	.nfans =3D LENOVO_SHM_MAX_FANS,
> +};

[Severity: Low]
Should the stale comments and driver documentation be updated for the new
NCT6692D layout?

The comment above lenovo_shm_temps_p3twr still states that it is the only
layout known to be correct today, which contradicts lenovo_shm_layout_p3twr=
_g1
added here.  The file header comment also still names only the NCT6801D
controller.

Even after commit "hwmon: (lenovo-shm-sensors) Document the NCT6692D",
Documentation/hwmon/lenovo-shm-sensors.rst still omits NCT6692D from the
Description section, and its Sysfs interface table lists temp[1-5]_label
unconditionally despite temp1 and temp3 being unlabeled on board 1064.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215070019.3249=
0-1-lijq9@lenovo.com?part=3D1
