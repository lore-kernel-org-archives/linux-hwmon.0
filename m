Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260077;
	b=ECaZcTM8gOZrz4TMuY7SFL4+ZI4VO7cBuE1bfdnQnww1r7iwy04O6xBcrsNJbgAE81D5
	 C8Sa89VCdAGnMQcIOPxjXFQbCPqJMdnYSk7kDsbKWVVK1QyK69vk/CEbqRx8HzbZcCDlr
	 YLpietgKzCZggklCjGnJqOylM2xI9sriRJx83slPJeup8K1ACja+HLsB4H9xzUHWLXR8K
	 LGn21XTzDzBw19WDyr4r7ydYqJeD9woOdTlk3ajsojkEB1Rau6byx/ErMRvGKmGCsWIIf
	 /HMVdRPjFZ3/QE8JIwN9BUiuw3GgyAdJHI7cI3o6SlebBzg8vPYHUHXq9GN0fAp8+qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260077;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rQaRULVwz4xk5NKNH8H9ZGYUdq7yQZ5hs6ztVzeI58E=;
	b=N3K25ia1KFhpqW9XV89IFAtQZt1lEubM08R4eZvefI7VWMBMxDOxMogk5nxCTKsPrIDP
	 VfrMKXGOovGJVNEM+c+Txu9Jdp3xpeCmJFMLqO8/Y5YlcPhwiYWiYTNnievYXyfzTmvtB
	 /u9kLXHf06GvDzSJjjXt9NFnPiL57HZDjevWyqM7YRtJYD4FNk7QlC2uATVQtPFemgy7l
	 qlsYLWK9kzKdvf1sIOjfiHajYdncMRDzNADLzAHMku4PZpv8f+eoPN3Jj8A52R8T+0ga+
	 h5aAERnpg49Y6ENz61EUa0/msBHMvYfieiEU2yuvmD/85Nd9Xw8eYSra97U5O1rVN7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TXn0B6cS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1AE2606A6B9;
	Mon, 14 Dec 2026 14:54:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TXn0B6cS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4ACA21F01565;
	Mon, 14 Dec 2026 14:54:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260077;
	bh=rQaRULVwz4xk5NKNH8H9ZGYUdq7yQZ5hs6ztVzeI58E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TXn0B6cSz/5G16Eiz2+AVt3obg8kgezqKNbkIh2LvIm4AuV9VTOnIo5YhlMlMskT2
	 MUo1X8Y6VKD5ZxdxE+nxxcmIoFaEzskXVcAQqB5VKuYjDT1yWJ6/s4bPO4glLCgeeb
	 1N3i4zL6TrTShv6y8vI90I3/SNWntyYsLlICIPb+0MddHXidu7ats7vS53YEkdsvMD
	 BIp8SGjPfS5h7Km1HvuTr6bWWxZPsxDmRxeBXrw8iELZTqxVnv06g5jkEL1zu6EnDL
	 /nNeeU9o0ApIMCxr9uUFqIwGOronf3NNZn2TX0RfB1pXWq3tqdIJwxvpgY7HjTTV17
	 bJRgy2HMr9DFw==
Message-ID: <sashiko-outbox-268782@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/10] hwmon: (pmbus/lm25066) Add support for LM5066H1
 and LM5066H2
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SnVsaWVuIFBhbmlzIChUSSk=?= <jpanis@baylibre.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-lm5066h-support-v1-7-d8d49ec150d3@baylibre.com>
References: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
 <20261214-lm5066h-support-v1-7-d8d49ec150d3@baylibre.com>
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
Date: Mon, 14 Dec 2026 14:54:36 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] hwmon: (pmbus/lm25066) unscaled b offset in lm5066h_pin_coeff
  for 10/12.5 mV
- [Medium] hwmon: (pmbus/lm25066) 0xa0-0xa4 collision in
  lm5066h_read_word_data()
- [Medium] hwmon: (pmbus/lm25066) wrong write order in
  lm5066h_set_current_limit()
- [Low] hwmon: (pmbus/lm25066) lm5066h_setup() writes registers before
  DT validation
- [Low] hwmon: (pmbus/lm25066) missing Kconfig update for LM5066H1 and
  LM5066H2
--

commit bd790abae4761912cfb4201a1d9127d6061f41ed
Author: Julien Panis (TI) <jpanis@baylibre.com>

hwmon: (pmbus/lm25066) Add support for LM5066H1 and LM5066H2

This commit adds PMBus support for the TI LM5066H1 and LM5066H2 hot-swap
controllers to the lm25066 driver, including their conversion coefficients,
min/peak/average telemetry registers, and device tree properties for current
limit and ADC full-scale range.

> diff --git a/drivers/hwmon/pmbus/lm25066.c b/drivers/hwmon/pmbus/lm25066.c
> index e6617f47ca84e..8f0fba02fe469 100644
> --- a/drivers/hwmon/pmbus/lm25066.c
> +++ b/drivers/hwmon/pmbus/lm25066.c

[ ... ]

> +/* Input and output power, indexed by ADC full scale range and current l=
imit */
> +static const struct __coeff lm5066h_pin_coeff[2][LM5066H_CL_COUNT] =3D {
> +	/* ADC full scale range =3D 1 x VCL */
> +	{
> +		[LM5066H_CL_10MV]  =3D { .m =3D  4256, .b =3D 6690, .R =3D -3 },
> +		[LM5066H_CL_12MV5] =3D { .m =3D  3404, .b =3D 8003, .R =3D -3 },
> +		[LM5066H_CL_15MV]  =3D { .m =3D 28370, .b =3D 4699, .R =3D -4 },

[Severity: Medium]
Should b be scaled down by 10 (669 and 800) for these two R =3D -3 entries?

pmbus_reg2data_direct() computes (Y * 10^-R - b) / m, so changing R from -4
to -3 requires dividing both m and b by 10.  Compare the 2x FSR entries at
R =3D -4, where b is 6692 and 7998.  Leaving b unscaled inflates the offset=
 by
10x, shifting power readings down by about 1.4 W (10 mV) or 2.1 W (12.5 mV)
on a 1 mOhm shunt and shifting written power limits up by 6 to 7 counts.

[ ... ]

> +	case PMBUS_VIRT_RESET_VIN_HISTORY:
> +	case PMBUS_VIRT_RESET_VOUT_HISTORY:
> +	case PMBUS_VIRT_RESET_IIN_HISTORY:
> +	case PMBUS_VIRT_RESET_TEMP_HISTORY:
> +		ret =3D 0;
> +		break;
> +	default:
> +		ret =3D lm25066_read_word_data(client, page, phase, reg);
> +		break;
> +	}
> +	return ret;
> +}

[Severity: Medium]
Should lm5066h_read_word_data() return -ENXIO for PMBUS_MFR_VIN_MIN through
PMBUS_MFR_VOUT_MIN (0xa0..0xa4)?

Those command codes collide with LM5066H_READ_VIN_MIN through
LM5066H_READ_VOUT_MIN.  Falling through to -ENODATA lets pmbus_do_probe() ->
pmbus_add_limit_attrs() read 0xa0..0xa4 directly and succeed, creating five
bogus *_rated_{min,max} sysfs attributes that cache a one-time snapshot of
live min/peak telemetry.

With CONFIG_SENSORS_LM25066_REGULATOR enabled,
pmbus_regulator_get_low_margin() also reads 0xa4 and caches the historical
minimum VOUT as the regulator low-voltage margin.

[ ... ]

> @@ -510,6 +790,8 @@ static const struct i2c_device_id lm25066_id[] =3D {
>  	{ .name =3D "lm5064", .driver_data =3D lm5064 },
>  	{ .name =3D "lm5066", .driver_data =3D lm5066 },
>  	{ .name =3D "lm5066i", .driver_data =3D lm5066i },
> +	{ .name =3D "lm5066h1", .driver_data =3D lm5066h },
> +	{ .name =3D "lm5066h2", .driver_data =3D lm5066h },
>  	{ }
>  };

[Severity: Low]
Should drivers/hwmon/pmbus/Kconfig (SENSORS_LM25066 and
SENSORS_LM25066_REGULATOR) also be updated to list LM5066H1 and LM5066H2?
Documentation/hwmon/submitting-patches.rst asks for Kconfig help text to be
kept up to date when adding new chips to an existing driver.

[ ... ]

> +	if (new2 !=3D *setup2) {
> +		ret =3D i2c_smbus_write_byte_data(client, LM5066H_DEVICE_SETUP2,
> +						new2);
> +		if (ret < 0)
> +			return ret;
> +		*setup2 =3D new2;
> +	}
> +
> +	if (new1 !=3D *setup1) {
> +		ret =3D i2c_smbus_write_byte_data(client, LM5066H_DEVICE_SETUP1,
> +						new1);
> +		if (ret < 0)
> +			return ret;
> +		*setup1 =3D new1;
> +	}

[Severity: Medium]
Can writing DEVICE_SETUP2 before DEVICE_SETUP1 transiently activate a stale
current limit on a live rail?

When LM25066_DEV_SETUP_CL_CFG is already set with a 10..22.5 mV threshold in
DEVICE_SETUP2 and probe reconfigures to 25 mV or 50 mV, clearing
LM5066H_DEV_SETUP2_CL first immediately exposes the old LM25066_DEV_SETUP_CL
bit until DEVICE_SETUP1 is written (or permanently if that second write
fails).  For example, switching to 50 mV with a stale 25 mV bit can trip
overcurrent protection on a live rail.

When *setup1 has LM25066_DEV_SETUP_CL_CFG set and new2 clears
LM5066H_DEV_SETUP2_CL, writing DEVICE_SETUP1 first while DEVICE_SETUP2 still
overrides it avoids the intermediate state.

[ ... ]

> +		ret =3D lm5066h_set_current_limit(client, cl, &setup1, &setup2);
> +		if (ret < 0)
> +			return ret;
> +	} else {
> +		cl =3D lm5066h_get_current_limit(setup1, setup2);
> +	}
> +
> +	if (!of_property_read_u32(client->dev.of_node,
> +				  "ti,adc-full-scale-ratio", &val)) {
> +		int new2 =3D adc2;
> +
> +		if (val =3D=3D 2)
> +			new2 |=3D LM5066H_ADC_CONFIG_2_FSR_2X;
> +		else if (val =3D=3D 1)
> +			new2 &=3D ~LM5066H_ADC_CONFIG_2_FSR_2X;
> +		else
> +			return dev_err_probe(&client->dev, -EINVAL,
> +					     "invalid ADC full scale ratio: %u\n",
> +					     val);

[Severity: Low]
Should both DT properties be parsed and validated before writing hardware
registers?

If ti,current-limit-microvolt is valid and ti,adc-full-scale-ratio is not,
lm5066h_setup() returns -EINVAL after lm5066h_set_current_limit() has alrea=
dy
modified DEVICE_SETUP1 and DEVICE_SETUP2 without rolling them back.
Similarly, if the second write in lm5066h_set_current_limit() fails, the fi=
rst
register write is left modified on the device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-lm5066h-su=
pport-v1-0-d8d49ec150d3@baylibre.com?part=3D7
