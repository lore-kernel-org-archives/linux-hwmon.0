Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914594;
	b=EiH0B9KQmOWtxl+PLZbMGJSvkOOUoUKCMKPW1BfmYfRtm2l8/lGcszZ3i9mRSl1/gAq6
	 vkwCo8t1Ku1m9p2E9RkUn1IjnEVNKUZXKowS17GIxKvoaNjRGE/lmj4aRUjB7Vh/TBN9t
	 RJyUbaa8IvzzzSmseFczXBOSrUP8/rP7z3l0SmwjTHp7wq6kKu6RsK/dRc3K0yzZCpGx4
	 lN4dXHrkpjWC4bIocVCwQyzmCXT/jaddGubtOpLegH4Qdqc21ypSddojv+1ZnfjDH1FNI
	 +hgL1v8JzrhOYlVK/34zyroSYolfLnih2ZGC5cDF6EoyJZBC7/UhQnTfLEHXoO2DJrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914594;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aGuif749RMY53NCJgoXqXjkJ34e8L8Jx/DHrCtPglAM=;
	b=eCveDmsQ5+YEwpSVLNOCqgf3jFRFc0DIhgIZTmwwoeiem0oDP4kq62LF7wxIEfuhgVfS
	 qKd7DbrmLM0+tnyLpAtqk9s6wlGpyFIzxVYTcI+MWeemK5KKdyA+X2aEPO97JXjJAHOuj
	 Ft68zDqHqVU95vF3D7j6q2w/ilMtt5pZWYGR/QLXoZGwGATYSxK+SEFrRcdk8xN1b3U+O
	 KIv/XGoN+ugjkDOm8JsxVH0eP0nFZWDyp3hqf7tO7lPmY0vD/WZ4ZDuSsI5IetBrGa85i
	 FF5+878l3+ZGfaxmWC3VKHKagcm9b6DKhF+zCPfal377yO+CvcIF02lIEQTbWQiowWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNr0Hsw+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C54BB606A31A;
	Thu, 10 Dec 2026 14:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNr0Hsw+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8ABD1F00A06;
	Thu, 10 Dec 2026 14:56:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914594;
	bh=aGuif749RMY53NCJgoXqXjkJ34e8L8Jx/DHrCtPglAM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cNr0Hsw+UDpocMhCM0BM1Y2MvGJa1Cy79oOjDWmuNXIostPoTdOhRjhEcFllDPazX
	 us+CZpQuCUEQbpjA9zmAikpXjHNVB4wUrTcrIHgxe5Z4WGlp2KPKL4nMajeagoQNQb
	 TEdmGsqDbvRQQnEUXxjKrb3Eo7KHVbTejIYdkkULEOCAXiY53eB0klbQEih2B0SoZ3
	 qMhw7blR5lECCZkdHWdcaarCP0qP+x2gBMfctzoOF2bRA5CRhEjv/+HsWLHPhlpxbv
	 bxYRgmlQXSqCrdz7OmoWrBtQF0AhZKJpJm0GDkrb4VSjPvBh7qqOzpEnbdGv94SUqA
	 O2msMmWtzkSsw==
Message-ID: <sashiko-outbox-261366@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 4/4] iio: adc: add support for PAC1711
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ariana Lazar" <ariana.lazar@microchip.com>
Cc: devicetree@vger.kernel.org, linux-hwmon@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-pac1711-v6-4-2be708c1376d@microchip.com>
References: <20261210-pac1711-v6-0-2be708c1376d@microchip.com>
 <20261210-pac1711-v6-4-2be708c1376d@microchip.com>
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
Date: Thu, 10 Dec 2026 14:56:33 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] iio: adc: pac1711: invalid latched sample_mode permanently
  wedges refreshes
- [Medium] iio: adc: pac1711: per-refresh vacc right shift causes drift
  and loss
- [Low] iio: adc: pac1711: missing val2 check for IIO_CHAN_INFO_ENABLE
- [Low] iio: adc: pac1711_chip_identify() overloads -ENODEV with I2C
  read errors
- [Low] iio: adc: pac1711: periodic refresh continues when accumulator
  is disabled
--

commit aaebab7aeb8ecf3a30c890f64bd3db79eb6081d2
Author: Ariana Lazar <ariana.lazar@microchip.com>

iio: adc: add support for PAC1711

This commit adds an IIO driver for the Microchip PAC1711, PAC1721,
PAC1811, and PAC1821 single-channel power monitors with 56-bit
energy/charge accumulators.

> diff --git a/drivers/iio/adc/pac1711.c b/drivers/iio/adc/pac1711.c
> new file mode 100644
> index 0000000000000..162432724ff4a
> --- /dev/null
> +++ b/drivers/iio/adc/pac1711.c

[ ... ]

> +static int pac1711_update_acc(struct pac1711_chip_info *info, const u8 *=
p)
> +{
> +	struct device *dev =3D &info->client->dev;
> +	u16 sample_mode;
> +	s64 vacc, inc;
> +
> +	if (!info->enable_acc)
> +		return 0;
> +
> +	vacc =3D get_unaligned_be56(p);
> +	if (pac1711_is_bipolar(info))
> +		vacc =3D sign_extend64(vacc, 55);
> +
> +	sample_mode =3D FIELD_GET(PAC1711_CTRL_SAMPLE_MODE_MASK, info->chip_reg=
_data.ctrl_lat_reg);
> +	if (sample_mode > PAC1711_SAMP_8SPS) {
> +		dev_err(dev, "invalid sample mode %u in latched control register\n", s=
ample_mode);
> +		return -EINVAL;
> +	}

[Severity: Medium]
Can an invalid latched sample_mode permanently wedge all subsequent
refreshes?

When pac1711_update_acc() returns -EINVAL, pac1711_read_regs() returns
early without setting info->snapshot_is_read =3D true or updating
jiffies_tstamp.  Every later pac1711_send_refresh() sees
!info->snapshot_is_read and retries pac1711_read_regs() before issuing a
new refresh command, which keeps reading the same unchanged latched
control register forever.

Until accumulation is disabled or the driver is unbound, all channel
reads, sample-rate changes, and periodic refreshes fail with -EINVAL,
and repeated sysfs reads bypass the 50 ms throttle.  Discarding the bad
accumulator sample and marking snapshot_is_read =3D true would allow the
next refresh to recover.

> +
> +	inc =3D vacc >> pac1711_shift_map_tbl[sample_mode];
> +
> +	/* Handle 64-bit overflow by saturating at limits. */
> +	if (!check_add_overflow(info->chip_reg_data.acc_val, inc,
> +				&info->chip_reg_data.acc_val))

[Severity: Medium]
Does discarding the remainder on every refresh cause truncation loss and
negative drift in the accumulator?

Each snapshot spaced more than 50 ms apart sends
PAC1711_REFRESH_REG_ADDR, clearing the hardware VACC register, and then
drops up to 13 fractional bits here.  At 8192 SPS with 50 ms polling, a
small positive load with vacc < 8192 truncates to 0 on every refresh and
never accumulates.

In bipolar mode, signed right shift also rounds negative remainders
toward minus infinity, so values in [-(1 << shift) + 1, -1] become -1
while positive values in [1, (1 << shift) - 1] become 0.  Zero-mean
noise around zero therefore drifts acc_val monotonically negative.
Carrying the fractional remainder or accumulating in a common
fixed-point unit (such as 1/8192 s) avoids both problems.

[ ... ]

> +	case IIO_CHAN_INFO_ENABLE:
> +		return pac1711_set_acc_enable(info, val);

[Severity: Low]
Should this branch reject non-zero val2 as IIO_CHAN_INFO_SAMP_FREQ does?

Because pac1711_info does not implement write_raw_get_fmt, the IIO core
parses sysfs writes as fixed-point values into val and val2, so writing
fractional strings like 0.5 or 1.5 silently toggles or resets the
accumulator instead of returning -EINVAL.

[ ... ]

> +static void pac1711_work_periodic_refresh(struct work_struct *work)
> +{
> +	struct delayed_work *dwork =3D to_delayed_work(work);
> +	struct pac1711_chip_info *info =3D container_of(dwork, struct pac1711_c=
hip_info,
> +						      work_chip_refresh);
> +	struct device *dev =3D &info->client->dev;
> +	int ret;
> +
> +	dev_dbg(dev, "periodic refresh\n");
> +	scoped_guard(mutex, &info->lock)
> +		ret =3D pac1711_reg_snapshot(info, NULL);
> +
> +	if (ret < 0)
> +		dev_err(dev, "refresh failed: %d\n", ret);
> +
> +	schedule_delayed_work(&info->work_chip_refresh,
> +			      msecs_to_jiffies(PAC1711_MAX_RFSH_LIMIT_MS));
> +}

[Severity: Low]
Does the periodic refresh worker need to keep running when accumulation
is disabled?

When pac1711_set_acc_enable() clears info->enable_acc, work_chip_refresh
keeps firing every 60 seconds on system_percpu_wq (and
pac1711_retrieve_data() keeps re-arming it), holding info->lock across
up to 128 ms of fsleep() at 8 SPS and 25 bytes of I2C reads only for
pac1711_update_acc() to discard the result.  Stopping or skipping the
periodic refresh while info->enable_acc is false avoids those wakeups
and lock hold times.

[ ... ]

> +	ret =3D pac1711_chip_identify(info);
> +	if (ret =3D=3D -ENODEV)
> +		info->features =3D i2c_get_match_data(client);
> +	else if (ret < 0)
> +		return dev_err_probe(dev, ret, "failed to identify chip\n");

[Severity: Low]
Can this mistake an I2C transfer error for an unrecognized product ID?

pac1711_chip_identify() propagates negative errors from
i2c_smbus_read_byte_data() and also returns -ENODEV when the product ID
is unknown.  In-tree SMBus adapters such as i2c-stub, i2c-xgene-slimpro,
and i2c-taos-evm can return -ENODEV on transfer failure or NAK, which
causes probe to fall back to i2c_get_match_data() and proceed into
firmware parsing and register writes instead of failing immediately.
Handling the i2c_get_match_data() fallback inside
pac1711_chip_identify() when pac1711_get_features_from_id() returns NULL
avoids overloading -ENODEV.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-pac1711-v6=
-0-2be708c1376d@microchip.com?part=3D4
