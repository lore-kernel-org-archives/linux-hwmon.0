Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236771;
	b=lRlhNoviiSAk6LpjCW3QItlYQ57HKPka22T1k/fDc2PW2GGJdKF/XouhorcsiBy68u7z
	 RhrbaV/dVlM7krDEPpnIQTvMyQCdHwoAyktUwqPDobkVWzQwvTAzysVllrrbR5JmxM3r1
	 YJwqd2VDl3fb0B6aCuspyh8VKPfkC4nJqgABl46q5+aEmu2TNaNo8PQ37lCq9vIh+9lqx
	 6cIN7d3FACkteeX5GBMvca3XdmQNoJ1g4SZy538pFXQnKuaMSAdznXa2JogB8yQBm8ldF
	 /iWDiUNG0+5jZlDwgkis1MaYkADTWuYZyuNLGf479nHGKU4ZKmr6lQNWDvUKXWUZWyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236771;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YHweMV7AZ8S/WMQgSX4igpKyM2umk5VHqTjkOQgLDXk=;
	b=SZ+9xS6NAzI7bcqhc+ySqAzYlEK2JrDPz9TjGDISpjj2mePOh3RIlbp12BATwkLYwLY5
	 ur3D5nsslbir6st01MranwcQVnLi3qTeF5JlVmSJMogEC641lpmYaPtkwoUDffc/Qdeq3
	 +TSeJqf0n81SykRpNN/qBPsJBstYMfLdJVGwZGvmH86KMx1sxEsNxWc6afMWOo+zSf8pJ
	 1s2KMCi3R/NY9ijAaevrE14bBqjvtV5JDit1pAY29F8v/++/NrTYGFwgM6eIcLVNmCkcJ
	 Q3HqWMhCLqH2vtG9Vi7HI4JH4RigyHcr2J55prgpQE8/su+EGYQJhpQtzHiQB/fkNXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dFAA1mG/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A050606A327
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 08:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFAA1mG/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C20CE1F00936;
	Mon, 14 Dec 2026 08:26:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797236770;
	bh=YHweMV7AZ8S/WMQgSX4igpKyM2umk5VHqTjkOQgLDXk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dFAA1mG/XrgqLqNTAaZMpMPX6abgmNzrGV+6jY+JhN0WMZGxDmhXtC/J7Dh/qvX/u
	 rjKeFv2QyzdqMWlvFK/Wofi2tpTUmE5mIOLnpk0bmKliDkLcPtxZM6hcvlB9lzdXCY
	 Wn+k4LvdlFbEDD5piSxj5mgVKtK5eFbq7uN5FlX48EL/LpvNlS74mMGHzAfGLlWDM0
	 cg3eCdQR4+GH1xAnVLnY88YE6dRjmqX/1PCzC46cU5DFrXu4WXQLiaZfq3SE9OHL6a
	 vC0m2+aXZj+eSb7loOa+8yjzt5pUy6i1xtvHPSCf6bbWLAgBRCO8R5+onGwtR0gCAG
	 ogBMYWD+i2jFg==
Message-ID: <sashiko-outbox-268095@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 7/8] power: supply: surface_battery: Add DPTF battery
 data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lars Schellhas van Kisfeld" <lars.schellhas-van-kisfeld@schellhasconsulting.de>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261214-surface-sb3-dptf-v2-7-7d845d21032c@schellhasconsulting.de>
References: <20261214-surface-sb3-dptf-v2-0-7d845d21032c@schellhasconsulting.de>
 <20261214-surface-sb3-dptf-v2-7-7d845d21032c@schellhasconsulting.de>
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
Date: Mon, 14 Dec 2026 08:26:10 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] power: supply: surface_battery: non-standard dptf/ sysfs ABI
  and milli-units
- [Medium] power: supply: surface_battery: DPTF reload doubles timeouts
  and drops uevents
--

commit 8d91ec86179ca93f2178054fc03661785428cbf3
Author: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhascon=
sulting.de>

power: supply: surface_battery: Add DPTF battery data

This commit adds support for reading DPTF battery data from the Surface
Aggregator Module EC on devices with the "has_dptf" property and exposes
six attributes under a new "dptf" sysfs attribute group.

Link: https://github.com/linux-surface/surface-aggregator-module/issues/29
Link: https://github.com/linux-surface/linux-surface/issues/2383

> diff --git a/drivers/power/supply/surface_battery.c b/drivers/power/suppl=
y/surface_battery.c
> index dac19932c8317..3de02532bce9e 100644
> --- a/drivers/power/supply/surface_battery.c
> +++ b/drivers/power/supply/surface_battery.c

[ ... ]

> +SPWR_DPTF_SHOW(max_platform_power_mw, max_platform_power, get_unaligned_=
le32);
> +SPWR_DPTF_SHOW(max_steady_state_power_mw, max_steady_state_power, get_un=
aligned_le32);
> +SPWR_DPTF_SHOW(high_freq_impedance_mohm, high_freq_impedance, get_unalig=
ned_le16);
> +SPWR_DPTF_SHOW(no_load_voltage_mv, no_load_voltage, get_unaligned_le16);
> +SPWR_DPTF_SHOW(available_input_power_mw, available_input_power, get_unal=
igned_le32);
> +SPWR_DPTF_SHOW(rest_of_platform_power_mw, rest_of_platform_power, get_un=
aligned_le32);

[ ... ]

> +static const struct attribute_group spwr_dptf_group =3D {
> +	.name =3D "dptf",
> +	.attrs =3D spwr_dptf_attrs,
> +	.is_visible =3D SYSFS_GROUP_VISIBLE(spwr_dptf),
> +};

[Severity: Medium]
Should these values be exposed under a driver-private dptf/ subdirectory in
milli-units instead of using standard power_supply properties and micro-uni=
ts?

The power_supply class operates in micro-units (uV, uA, uAh, uWh, uOhm) and
already provides POWER_SUPPLY_PROP_VOLTAGE_OCV and
POWER_SUPPLY_PROP_INTERNAL_RESISTANCE, which no_load_voltage_mv and
high_freq_impedance_mohm duplicate in incompatible units.

No other battery or charger driver creates a private named subdirectory und=
er
/sys/class/power_supply/<supply_name>/, and existing DPTF userspace looks f=
or
INT3407 dptf_power and INT3532 dptf_battery platform devices instead.  Once
merged, this custom sysfs ABI cannot be changed without breaking userspace.

[ ... ]

> @@ -810,7 +979,12 @@ static int spwr_battery_register(struct spwr_battery=
_device *bat)
> =20
>  static int __maybe_unused surface_battery_resume(struct device *dev)
>  {
> -	return spwr_battery_recheck_full(dev_get_drvdata(dev));
> +	struct spwr_battery_device *bat =3D dev_get_drvdata(dev);
> +
> +	/* The power source can have changed while suspended. */
> +	spwr_battery_reload_dptf(bat);
> +
> +	return spwr_battery_recheck_full(bat);
>  }

[Severity: Medium]
Can calling spwr_battery_reload_dptf() before spwr_battery_recheck_full()
double the timeout stall on a detached base and drop userspace notification=
s?

When a Surface Book 3 base is detached during suspend, ssam_hub_resume()
removes BAT2 asynchronously, so PM core still runs surface_battery_resume()
on it.  Because spwr_battery_reload_dptf() ignores its error, both it and
spwr_battery_recheck_full() run full 9-second ssam_retry() timeout loops.

In addition, spwr_battery_reload_dptf() updates bat->dptf without calling
power_supply_changed().  If DPTF reload succeeds and
spwr_battery_recheck_full() then fails transiently, userspace is not notifi=
ed
of the new DPTF values.  spwr_battery_update_bst_workfn() has the same issu=
es.

Reloading DPTF data only after STA/BIX/BST succeeds, or folding it into tho=
se
paths before power_supply_changed(), would avoid both problems.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-surface-sb=
3-dptf-v2-0-7d845d21032c@schellhasconsulting.de?part=3D7
