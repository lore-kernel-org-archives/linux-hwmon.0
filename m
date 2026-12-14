Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259834;
	b=CmAtRNVzR7d/413Td7Ekacw7CsUTNpw3zCdOGL1gt+OeYwci9Y1yMAQMWH4ZkYwJ6FKi
	 UGSWwzknCYoSyuashFTVXi9aq/igS5qh9jnr5VSHXhxVWLv9YEOgB5el/KL0OAkXCR6PZ
	 Yh49UGiN6CW12cbiq1ghlC0rWEqlvhc5Gl16w5zvpvY45hZoZSWCoOz6cJLYLSzeYs54g
	 fe+yQcfEWNNHm5RV4VKnbqKQl1a0NLzoNT5jF/uyFSbKw/jv9pyNn2togiWOFchfeBe87
	 ZrYsH7mLFl8r4oYjcNsWtDqWRGzYqnxH4O/H/BMWmB1fElKmLUx+EUwVAfbTBY6IW6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259834;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZOe34EoEGFenfhuHUehr0Yi1Fw99zzegBH65h7m3Dw4=;
	b=kROaaJmHncYKsfRvn14aZvcpMBO/bWjKUSiCoo5XIpD6gRJ3d2/J3MhhqlWYt2lklp+s
	 1HJb0jnpCpOH4x0YC7+o+bU1YG9yMH1XsMmPwe2BlabCeTBYSCoKi73ugcNyTMKFnIwtH
	 7aD8b6yRgD6vpxSNa4o77rs/AW3sQgaSqwSYKTDI/oMiwNYTiOGh8YV49rG1cj55kOscl
	 iI+StO+5ry/DKwivBKTkAAuzTecZmahn1Z+EVgBcjtuOUOPKm9Y7JU1ewJMN27Mniymbl
	 Z8GUy9kNIXjiU0qJD8nviNSqQoV4vAEfOiKhozNVqe7DxO2GhnzXPYykkfCPiqK8IWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gx+toy3T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C4E606A329;
	Mon, 14 Dec 2026 14:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gx+toy3T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 556591F01571;
	Mon, 14 Dec 2026 14:50:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259833;
	bh=ZOe34EoEGFenfhuHUehr0Yi1Fw99zzegBH65h7m3Dw4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gx+toy3ThMQuGU0RQKHWrXIUj2XQv4ZE6Lr67OEePsCijuu6RThzikKOKg5TYqavE
	 bIh0SePHZUkdPU3ZtQrVI/gjSaNHjh4Iiief6ie3DagdbQcyL7RQ1dQLvqhpjskXGA
	 liO6ofo5hRLXfQOdsaMB/jv0A8/VK684wXCr6tZJZZgVeefAMsu5trWq7M5+IRil7A
	 Vnt2cxQXA0arJB2p0MhJoRlu7XD+KI+qqOvzAF9YieDmvWFnJ137Admb0gnzYCkGY8
	 K6b8e/piSKczw0b8U32ZHhVB7Mti3WniNaUVL3IzDxaYSpv1zfQXKXl5ge56bKMbKD
	 DAfVvO7sks5PQ==
Message-ID: <sashiko-outbox-268774@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/10] hwmon: (pmbus/lm25066) Fix VAUX to VIN telemetry
 conversion
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SnVsaWVuIFBhbmlzIChUSSk=?= <jpanis@baylibre.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-lm5066h-support-v1-3-d8d49ec150d3@baylibre.com>
References: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
 <20261214-lm5066h-support-v1-3-d8d49ec150d3@baylibre.com>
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
Date: Mon, 14 Dec 2026 14:50:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hwmon: clamping num <=3D 0 in lm25066_vaux_to_vin() clips low
  VAUX readings
--

commit 9387ba14fa0e8da035acf7d56fe2ae765d41797b
Author: Julien Panis (TI) <jpanis@baylibre.com>

hwmon: (pmbus/lm25066) Fix VAUX to VIN telemetry conversion

This commit replaces the hard-coded VAUX-to-VIN scaling ratios with a table
of per-chip VAUX coefficients and conversion helpers used in both direction=
s.

> diff --git a/drivers/hwmon/pmbus/lm25066.c b/drivers/hwmon/pmbus/lm25066.c
> index 89c4b6e39e80f..90cc39773c618 100644
> --- a/drivers/hwmon/pmbus/lm25066.c
> +++ b/drivers/hwmon/pmbus/lm25066.c

[ ... ]

> @@ -242,6 +264,55 @@ struct lm25066_data {
> =20
>  #define to_lm25066_data(x)  container_of(x, struct lm25066_data, info)
> =20
> +/*
> + * The VAUX input is reported through the vmon channel, but the PMBus co=
re
> + * converts that channel with the VIN coefficients. Translate a raw VAUX
> + * value into the raw VIN value representing the same voltage:
> + *
> + *	voltage =3D (vaux * 10^-Rx - bx) / mx
> + *	vin     =3D (voltage * mi + bi) * 10^Ri
> + *
> + * with (mx, bx, Rx) the VAUX and (mi, bi, Ri) the VIN coefficients. Both
> + * exponents are negative or zero, and both results are unsigned, so a
> + * negative intermediate result simply saturates at zero.
> + */
> +static int lm25066_vaux_to_vin(const struct __coeff *coeff, int word)
> +{
> +	const struct __coeff *vaux =3D &coeff[PSC_VAUX];
> +	const struct __coeff *vin =3D &coeff[PSC_VOLTAGE_IN];
> +	s64 vaux_scale =3D int_pow(10, -vaux->R);
> +	s64 vin_scale =3D int_pow(10, -vin->R);
> +	s64 num, den;
> +
> +	num =3D (s64)vin->m * ((s64)word * vaux_scale - vaux->b) +
> +	      (s64)vin->b * vaux->m;
> +	den =3D (s64)vaux->m * vin_scale;
> +
> +	if (num <=3D 0)
> +		return 0;
> +
> +	return DIV_ROUND_CLOSEST_ULL(num, den);
> +}

[Severity: Medium]
Does clamping num <=3D 0 to 0 in lm25066_vaux_to_vin() clip low VAUX readin=
gs
to a positive voltage floor?

pmbus_reg2data_direct() sign-extends sensor->data as (s16) and subtracts
vin->b, so when vin->b is negative (as on LM25066, LM5064, LM5066, and
LM5066I), a raw VIN of 0 represents -vin->b / vin->m rather than 0 V.

On LM5066 (m =3D 4587, b =3D -1200), reading in2_input with VAUX grounded or
below 261 mV clamps num to 0 and reports a flat +261 mV.

Using signed rounded division and masking the result with 0xffff, as
ina233_read_word_data() does for PMBUS_VIRT_READ_VMON, would avoid
pmbus_show_sensor() treating negative values as errnos while letting
pmbus_reg2data_direct() decode low VAUX voltages accurately.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-lm5066h-su=
pport-v1-0-d8d49ec150d3@baylibre.com?part=3D3
