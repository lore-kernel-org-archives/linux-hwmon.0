Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798385539;
	b=WNaxgmep2GfZyv5XztVXIA1UNjECMkus9z8TgsmQNn2l2PfHMX92MPzYNFO6SWyXP4ig
	 sFWX+jXgh0TpZn2lZiRdZERMhgu6PqH9GMaCyjwMcS15b2/LlLFajaC6Ol7/r5AOx6qj2
	 qK5rMpMKSiVPUFlx/SytViLKFGBAWipH9HuVFx3qDAB57q1V4qFKwXgT4xeF+5pZLvbf7
	 7I86oySuHrLL7PdigHNvO9J7AMJJXulSi1o1spmN3dqF+/wAp/k4IeI05E5X7JfFat9Vz
	 8tYYC2Kx7KkXuuey6ehn527BbUj2MZQeH+fVUz5ZWUypSaCmNkSExFQXoeQTPs8c5xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798385539;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tWd/Ga6Aw2xMyFMVI9kdy90Dh3PaXTx/R6ApzprX3sI=;
	b=xXQiFzMgtkb2uK4CfX2Fbp0XEzLdRYFqWaVhm+QNRxZsfi+tKVZtghLgntW9Equsx4Uo
	 buALrbjEtHFyBWHZsG9+SFFk055IqPg32BmKV10N1UOVaLAe8cjrtxCV3EApO8eL70PF4
	 oT/CAhGn418Iat1SaUZWdIbwvN7LvOLP4YnuYPm5FnrAHaA+Ap8lfERJngtqmDp6BDqlR
	 Q2FepsELabQOpfm7dqXJ/9WkiV6H9pNy6ixFoOUQcI3ymvOnX9kFwoe2e4F+KL5l2M1cz
	 XKgsCnEmOHQyoYvHyKt9bxmHd9cArL9FKl2xjKdij8DjfCzk4TWY0HgFSQEQo48A4NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bHnB7yVi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B321606A320
	for <linux-hwmon@vger.kernel.org>; Sun, 27 Dec 2026 15:32:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bHnB7yVi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C6531F000D9;
	Sun, 27 Dec 2026 15:32:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798385539;
	bh=tWd/Ga6Aw2xMyFMVI9kdy90Dh3PaXTx/R6ApzprX3sI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bHnB7yVisfouV3HWOvulpOdpx/L98Yn5priphoo6JHUSPX6VQ4DKnDjTiPCsBoVPj
	 kaaEcpHsjsnMBXnBeEI7/Oju/t6t3y9c3uTRwopEfkXZSTSZt39ngB1Em3tayjaBr7
	 u1ygZ+GMJYiFitZDhio6+ZyabxdN21kH7NGp4P8ft2s2BbEiNcqHgcVR1QBSWTqM2y
	 rv+XoSXsFTpkNoCcamnYV2hMjNakLeyXYdgCC2+9HY7gumkNfVQ4qw1PM6iF9NBT0p
	 cMjTztxi+NzN7tUB0G4CZ4fvsk3PZiTJFifCSqllgFoUmhvbTC8icPIXmD1QlCY9iI
	 IBozF//SqE8fA==
Message-ID: <sashiko-outbox-289646@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/6] platform/lenovo: ideapad-laptop: Add support for
 IDEA4003 ACPI VPC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peter Favrholdt" <linux@how.dk>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261227-lenovo-arm64-83sr-v1-2-8e873b6646fc@how.dk>
References: <20261227-lenovo-arm64-83sr-v1-0-8e873b6646fc@how.dk>
 <20261227-lenovo-arm64-83sr-v1-2-8e873b6646fc@how.dk>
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
Date: Sun, 27 Dec 2026 15:32:18 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] platform/lenovo: obsolete SERIO_I8042 dependency blocks arm64
  build
- [Low] platform/lenovo: debugfs_status_show() and cfg ignore has_vpc_ec
  and _CFG
- [Low] platform/lenovo: VPC EC features and sysfs paths not gated on
  has_vpc_ec
--

commit c9fc8021556047f86bdca59c9de840591bb453eb
Author: Peter Favrholdt <linux@how.dk>

platform/lenovo: ideapad-laptop: Add support for IDEA4003 ACPI VPC

This commit adds ACPI HID IDEA4003 support to ideapad-laptop so arm64
Lenovo laptops can probe without _CFG and gate legacy VPCR/VPCW
operations on method availability.

> diff --git a/drivers/platform/lenovo/ideapad-laptop.c b/drivers/platform/=
lenovo/ideapad-laptop.c
> index 882d0e83dd6c4..89170c6b701b7 100644
> --- a/drivers/platform/lenovo/ideapad-laptop.c
> +++ b/drivers/platform/lenovo/ideapad-laptop.c

[ ... ]

> @@ -2669,7 +2670,11 @@ static int ideapad_check_features(struct ideapad_p=
rivate *priv)
>  	priv->features.ymc_ec_trigger =3D
>  		ymc_ec_trigger || dmi_check_system(ymc_ec_trigger_quirk_dmi_table);
> =20
> -	if (!read_ec_data(handle, VPCCMD_R_FAN, &val))
> +	priv->features.has_vpc_ec =3D acpi_has_method(handle, "VPCR") &&
> +				    acpi_has_method(handle, "VPCW");
> +
> +	if (priv->features.has_vpc_ec &&
> +	    !read_ec_data(handle, VPCCMD_R_FAN, &val))
>  		priv->features.fan_mode =3D true;

[Severity: Low]
Should the other VPC EC-dependent feature flags also be gated on
priv->features.has_vpc_ec?

In ideapad_check_features(), ctrl_ps2_aux_port, touchpad_ctrl_via_ec,
and ymc_ec_trigger are set without checking has_vpc_ec.  With
ctrl_ps2_aux_port enabled and ideapad_sync_touchpad_state() skipped,
tp_switch.active stays false and ideapad_tpswitch_filter() drops events.

Similarly, touchpad_ctrl_via_ec exposes a broken touchpad sysfs
attribute, ymc_ec_trigger makes ideapad_laptop_trigger_ec() call missing
VPCW methods, and ideapad_is_visible() exposes dev_attr_camera_power
without checking has_vpc_ec.

[ ... ]

> @@ -2868,9 +2873,15 @@ static int ideapad_acpi_add(struct platform_device=
 *pdev)
>  	unsigned long cfg;
>  	int err, i;
> =20
> -	if (!adev || eval_int(adev->handle, "_CFG", &cfg))
> +	if (!adev)
>  		return -ENODEV;
> =20
> +	if (eval_int(adev->handle, "_CFG", &cfg)) {
> +		if (!acpi_dev_hid_uid_match(adev, "IDEA4003", NULL))
> +			return -ENODEV;
> +		cfg =3D 0;
> +	}

[Severity: Low]
Should ideapad_debugfs_init() and debugfs_status_show() also handle
missing _CFG and has_vpc_ec?

On IDEA4003 devices where _CFG is absent, ideapad_debugfs_init() still
creates the cfg debugfs file and reports a synthetic zero value.

In addition, debugfs_status_show() runs nine read_ec_data() calls
without checking priv->features.has_vpc_ec, repeatedly evaluating the
nonexistent VPCW method on every read.

[ ... ]

> @@ -3034,6 +3054,7 @@ static SIMPLE_DEV_PM_OPS(ideapad_pm, NULL, ideapad_=
acpi_resume);
> =20
>  static const struct acpi_device_id ideapad_device_ids[] =3D {
>  	{"VPC2004", 0},
> +	{"IDEA4003", 0},
>  	{"", 0},
>  };

[Severity: High]
Can CONFIG_IDEAPAD_LAPTOP actually be selected on arm64 while it still
depends on SERIO_I8042?

In drivers/platform/lenovo/Kconfig, IDEAPAD_LAPTOP still has "depends on
SERIO_I8042", which requires ARCH_MIGHT_HAVE_PC_SERIO.  Since arch/arm64
never selects ARCH_MIGHT_HAVE_PC_SERIO, CONFIG_IDEAPAD_LAPTOP cannot be
built on arm64, making IDEA4003 support unreachable there.

ideapad-laptop.c calls no i8042 or serio APIs and only retains an unused
include of linux/i8042.h.  Dropping that include and the SERIO_I8042
Kconfig dependency would allow building on arm64.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-lenovo-arm=
64-83sr-v1-1-8e873b6646fc@how.dk?part=3D2
