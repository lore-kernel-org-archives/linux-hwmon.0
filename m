Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664577;
	b=ofYoT8qjySD6KvNzgSrcORzkLsL43MTPFvMdUsAgrTklJzgrVMqVmFAq/tJj/3ERqzLd
	 rr6ULfuKa6WIbT68SIdU34GleCjVWbK51f4Agbqrusd0OXR9K+T6/FC0u8rv1G581VE5Y
	 uzvt5eShTwIoHUoxFIPJFNB8jqiUQx0h4FfDK74i0VNUKGai0zEfQRBkkLUMTr5RJf+YS
	 sw/v5kx62UWuEb9E7a8gOr5f2/Gg0LpNFPzNJ7p4CELXh2qIwXprXjI77xzlJZpgd/KdS
	 cx9Y1FANVLXw7pjvaWMqSg23PDkmVRp2CdF4nPoBkcGlCO1mD3+J+6KrUg5cUq9xMPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664577;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/PDowBGZGvR+/O/cECtsRvwFA2stz4hCl1sN4l7VSEs=;
	b=WQWSZWqsB4cTpfBdAUkv1ydSw/cJySlYoyS2mKSbKFuxRQdphbTWzKou7hBNkQyHQ80P
	 GzUU0okjf/K3TJxAY4f9YiUtBDRf1ki1yIMCm61HnIjgPUGOmRLaNgwt0e1024EQFJBWl
	 i8/gXtdYzTCYPz9kOOzURb13h/iOL33nstOhTd95JqhL/kJjtapoyu8H032Ylyq9pHIaJ
	 mSzn/fCFI/NSk+3nw22hk2IXvAPng2r6U/1b1KtMQ4+V9q9usUEUISy5gP2PXv8D9pT5s
	 swhdPo+WomxaLvU2yl6lBu4CgSg6S5j6fyDz5lYnhjIpqZiJr8NRiFsf+pTJ63fuvqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J9JruUvc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A7D5606A31D
	for <linux-hwmon@vger.kernel.org>; Mon,  7 Dec 2026 17:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J9JruUvc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 150CF1F00936;
	Mon,  7 Dec 2026 17:29:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664577;
	bh=/PDowBGZGvR+/O/cECtsRvwFA2stz4hCl1sN4l7VSEs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J9JruUvc+IqScZhDCtCSARdv616w1BPlY2JH4d80LJb4wZ6izlbnn+of7MWVQb9TT
	 jHhQNoFCWwJ6tg5Lxsa81DN5IF1DohUaw6db6ysko/aZT9U44a9xN+mYfgHsvfuukr
	 GKTlFEi1nPpaatTE6us8+bL0+CmikBii8prVrPsHTorYJU7mnwL+Heig9fxowxTE0g
	 z44MqFqSm2AQd7MSLR4ybKWNGrg8qjgknsWvQP7htmPESQr1UUNoO8RutFyUs+p3xe
	 jOFY9oeaa6iJSFjCuqlMq+/8NCj7A9zhA6kOKprEJmmkHZPsDKROfdAsPJkeA+nasJ
	 gp0oRIUPVnXTg==
Message-ID: <sashiko-outbox-254612@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/8] power: supply: surface_battery: Add DPTF battery
 data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lars Schellhas van Kisfeld" <lars.schellhas-van-kisfeld@schellhasconsulting.de>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261207-surface-sb3-dptf-v1-7-491025abc4f8@schellhasconsulting.de>
References: <20261207-surface-sb3-dptf-v1-0-491025abc4f8@schellhasconsulting.de>
 <20261207-surface-sb3-dptf-v1-7-491025abc4f8@schellhasconsulting.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:29:36 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] power: supply: surface_battery: non-standard dptf/ sysfs ABI
  and placement
- [Low] power: supply: surface_battery: torn bat->dptf on short response
--

commit b80aeacb2ff0c06480d09a9e17191d835dc451c8
Author: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhascon=
sulting.de>

power: supply: surface_battery: Add DPTF battery data

This commit requests DPTF battery data (SAM command 0x53) from the Surface
Aggregator Module EC on devices with the has_dptf property, updates it on
0x53 events, external power changes, and resume, and exposes six attributes
under a new dptf/ sysfs group.

Link: https://github.com/linux-surface/surface-aggregator-module/issues/29
Link: https://github.com/linux-surface/linux-surface/issues/2383

> diff --git a/drivers/power/supply/surface_battery.c b/drivers/power/suppl=
y/surface_battery.c
> index dac19932c8317..5a90bc0b69923 100644
> --- a/drivers/power/supply/surface_battery.c
> +++ b/drivers/power/supply/surface_battery.c

[ ... ]

> +static int spwr_battery_load_dptf_unlocked(struct spwr_battery_device *b=
at)
> +{
> +	int status;
> +
> +	lockdep_assert_held(&bat->lock);
> +
> +	status =3D ssam_retry(ssam_bat_get_dptf, bat->sdev, &bat->dptf);
> +	if (!status)
> +		spwr_battery_check_dptf_version(bat);
> +
> +	return status;
> +}
> +
> +/* Reload the DPTF data, which can go stale while the driver is not noti=
fied. */
> +static void spwr_battery_reload_dptf(struct spwr_battery_device *bat)
> +{
> +	int status;
> +
> +	if (!bat->has_dptf)
> +		return;
> +
> +	mutex_lock(&bat->lock);
> +	status =3D spwr_battery_load_dptf_unlocked(bat);
> +	mutex_unlock(&bat->lock);
> +
> +	if (status)
> +		dev_warn(&bat->sdev->dev, "failed to update DPTF data: %d\n", status);
> +}

[Severity: Low]
Can a short EC response leave bat->dptf partially overwritten?

ssam_request_sync_complete() copies payloads up to the buffer capacity into
bat->dptf before SSAM_DEFINE_SYNC_REQUEST_MD_R checks the length and returns
-EIO.  If spwr_battery_reload_dptf() fails on resume, the dptf attributes
stay active and expose truncated new bytes mixed with stale old bytes.

Receiving into a local struct spwr_dptf and assigning bat->dptf only when
ssam_retry() succeeds would avoid torn state.

[ ... ]

> +static struct attribute *spwr_dptf_attrs[] =3D {
> +	&dev_attr_max_platform_power_mw.attr,
> +	&dev_attr_max_steady_state_power_mw.attr,
> +	&dev_attr_high_freq_impedance_mohm.attr,
> +	&dev_attr_no_load_voltage_mv.attr,
> +	&dev_attr_available_input_power_mw.attr,
> +	&dev_attr_rest_of_platform_power_mw.attr,
> +	NULL,
> +};

[ ... ]

> +static const struct attribute_group spwr_dptf_group =3D {
> +	.name =3D "dptf",
> +	.attrs =3D spwr_dptf_attrs,
> +	.is_visible =3D SYSFS_GROUP_VISIBLE(spwr_dptf),
> +};

[Severity: Medium]
Should this driver create a private dptf/ sysfs subdirectory with milli-unit
attributes under /sys/class/power_supply/<supply_name>/?

The power_supply ABI uses micro-units and already provides
POWER_SUPPLY_PROP_VOLTAGE_OCV (in uV) and
POWER_SUPPLY_PROP_INTERNAL_RESISTANCE (in uOhm).  Adding no_load_voltage_mv
and high_freq_impedance_mohm duplicates those in incompatible units.

No other hardware driver in drivers/power/supply/ creates a driver-private
named subdirectory under a power_supply device.  Also,
rest_of_platform_power_mw belongs to the INT3407 platform power participant,
not the INT3532 battery participant.

Placing rest_of_platform_power_mw and available_input_power_mw on per-batte=
ry
devices duplicates platform-wide values on dual-battery systems like the
Surface Book 3.

Existing DPTF userspace expects the INT3407/INT3532 platform device ABI, so
once merged this custom hierarchy becomes permanent userspace ABI that
neither follows power_supply conventions nor interoperates with DPTF tools.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-surface-sb=
3-dptf-v1-0-491025abc4f8@schellhasconsulting.de?part=3D7
