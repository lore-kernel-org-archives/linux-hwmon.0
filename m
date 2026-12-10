Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909148;
	b=gINiLpwzPzf3jsjkfvLqpE+RbPF0oG0dfOtDEQIvj+aEKhz0x3Y57AiO/IDY1hNEczSr
	 WkvTSXa6hrKA/BtpCBxN5Jrspvrv60gGfNETpA+Uq960l2N4are7y1Nbpn/gOuOb6zZd9
	 tzFoSdTXvi/bz9LTzdHAPPMINkEoGKF5K/a/C1h/IsNUQJseyXwfMRKzwgrB9PuQ0FU6Y
	 Prf7wbQNfewRboBZ6B1u8pzULjthdrZIYyH0R89Mmnv65VaFvOrPA8FgI73RpdHhP5ucB
	 A6sIY5XMTnEo25WdX8dp7ONHc+B7bycVQ0xN04f1aIbQ/h1a6PkAkem+V8sgAYuT5Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909148;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=13dCEQ/krVKNjvabeQ7cordPQJzLKGmTI6vZKp6vN6A=;
	b=u+rxSBSh5+kNdexcrtbE2vqywdXMbpGTEXnvuFwdz/MeqCDuAX+KWNCkGeQdNKM6H15X
	 jTIpgekLrJo6sxWS5pbEXS7F+p77OlV/XhmNWNDbPWKOo5xoPAHaCFwmutVHEQX0INeB1
	 AR4hxJ7WYBV0mYP7NSpeMD2Jbkzd9w6zhXPOI6QKbKoCjzEgUEE8S6+c48W5VJU4RaDI8
	 2ccQMdsiOymjQDamH7dA5xzgSL/Ipq+SuhLPgCoy+ma8Wv1vbYL88MzaZN7sTlY5FuRbr
	 P5moKVGWoOMKBSD3ymUuIIMg/uV+t6r9VnRvkV9cIdqUgcjdHQmmder/WE5HYrtuOoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eN4nYWL3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DFEC606A31A
	for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 13:25:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eN4nYWL3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF9331F00936;
	Thu, 10 Dec 2026 13:25:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796909147;
	bh=13dCEQ/krVKNjvabeQ7cordPQJzLKGmTI6vZKp6vN6A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eN4nYWL3+DRbJoBEE7EMgV3mPGuTloQI82nuiV2OH038eVC5P1+x5BqCMumMCEWi1
	 02VR0AZ03PaAb83SJb0UDMHOVnZukybbS1iiRSS+z3ZfzHTddXGukeRkpNtwRtgO42
	 iUJzlf11/ePdMtsE5/jmdrSnWy38h1pAkKrL6VWBx2WK2K46qm9OoE6g+L1ORQoKCr
	 jWKKDBNsvSMho1RwxQrg2iYcnP1GHytZs/6P900QCLrOlhugCDyHkKxXL2C1fgnkGy
	 3fJT2M807UU3t4g9oO8IrktDXILHtTpCsgr+lxw+U2C8sI1N29HlmEdhf59S8GJ4DG
	 /08ejHVq8LVmw==
Message-ID: <sashiko-outbox-261147@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/3] platform/x86: dasharo-acpi: Add EC fan curve
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RmlsaXAgR2/FgmHFmw==?= <filip.golas@3mdeb.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261210131035.1884261-4-filip.golas@3mdeb.com>
References: <20261210131035.1884261-1-filip.golas@3mdeb.com>
 <20261210131035.1884261-4-filip.golas@3mdeb.com>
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
Date: Thu, 10 Dec 2026 13:25:45 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] platform/x86: dasharo_curve_point_store() does not roll back
  staged point
- [Medium] platform/x86: dasharo-acpi: missing PM poweroff callback
  skips SFCS on S4
- [Low] platform/x86: dasharo-acpi: macro-generated static hwmon
  attribute groups
--

commit e0f26a7d08bee084b0bc5e9280e9296eb27353c7
Author: Filip Go=C5=82a=C5=9B <filip.golas@3mdeb.com>

platform/x86: dasharo-acpi: Add EC fan curve support

This commit exposes the EC's four-point fan curve via
pwmN_auto_pointM_temp and pwmN_auto_pointM_pwm hwmon attributes and
invokes the ACPI SFCS method on shutdown to persist the active curve.

> diff --git a/drivers/platform/x86/dasharo-acpi.c b/drivers/platform/x86/d=
asharo-acpi.c
> index 9ccbc2f62c668..8ba65a724bf69 100644
> --- a/drivers/platform/x86/dasharo-acpi.c
> +++ b/drivers/platform/x86/dasharo-acpi.c

[ ... ]

> +static int dasharo_curve_point_store(struct dasharo_data *data, int chan=
nel, const char *method,
> +				     unsigned int point, u64 value)
> +{
> +	u64 args[2] =3D { point, value };
> +	u64 ret;
> +	int err;
> +
> +	// set of temp/duty
> +	err =3D dasharo_curve_point_call(data, channel, method, args, 2, &ret);
> +	if (err)
> +		return err;
> +	if (ret)
> +		return -EPERM;
> +
> +	// commit
> +	err =3D dasharo_curve_point_call(data, channel, "CFCV", NULL, 0, &ret);
> +	if (err)
> +		return err;
> +
> +	// The EC rejected the curve
> +	return ret ? -EINVAL : 0;
> +}

[Severity: Medium]
Does dasharo_curve_point_store() leave a rejected or uncommitted curve
point staged in firmware when CFCV fails?

SFPT/SFPD stages a single point and CFCV commits it in a separate ACPI
call.  When CFCV rejects an invalid curve (for example, raising point 1
above point 2 before updating point 2) or fails ACPI evaluation, this
function returns without restoring the previous point value.

If firmware does not discard its staging buffer on rejection, or if CFCV
fails before completing, a subsequent valid write to another point on the
same fan channel will fail with -EINVAL or silently commit the old point.

Reading the prior point via GFPT/GFPD before staging and restoring it on
CFCV failure would prevent stale staged state.

[ ... ]

> +#define DASHARO_POINT_ATTR(ch, pt) \
> +	static SENSOR_DEVICE_ATTR_2_RW(pwm##ch##_auto_point##pt##_temp, curve_p=
oint_temp, \
> +				       (ch) - 1, (pt) - 1); \
> +	static SENSOR_DEVICE_ATTR_2_RW(pwm##ch##_auto_point##pt##_pwm, curve_po=
int_pwm, \
> +				       (ch) - 1, (pt) - 1)
> +
> +#define DASHARO_POINT_ATTR_PTRS(ch, pt) \
> +	&sensor_dev_attr_pwm##ch##_auto_point##pt##_temp.dev_attr.attr, \
> +	&sensor_dev_attr_pwm##ch##_auto_point##pt##_pwm.dev_attr.attr
> +
> +#define DASHARO_POINT_ATTRS(ch) \
> +	DASHARO_POINT_ATTR(ch, 1); \
> +	DASHARO_POINT_ATTR(ch, 2); \
> +	DASHARO_POINT_ATTR(ch, 3); \
> +	DASHARO_POINT_ATTR(ch, 4)
> +
> +#define DASHARO_CHANNEL_PTRS(ch) \
> +	DASHARO_POINT_ATTR_PTRS(ch, 1), \
> +	DASHARO_POINT_ATTR_PTRS(ch, 2), \
> +	DASHARO_POINT_ATTR_PTRS(ch, 3), \
> +	DASHARO_POINT_ATTR_PTRS(ch, 4)

[Severity: Low]
Can these attribute-generating macros be replaced with dynamic allocation
in dasharo_probe()?

Documentation/hwmon/submitting-patches.rst advises avoiding macros to
generate groups of sensor attributes, as they confuse checkpatch and
complicate review.  Expanding these for all 24 MAX_CAPS_PER_FEAT slots
also defines 192 static attribute structs even when only a few fans exist.

Since dasharo_probe() already discovers the supported
DASHARO_FEATURE_FAN_POINTS channels before registering the hwmon device,
allocating attributes only for those channels with devm_kzalloc() and
sysfs_attr_init() would avoid both the macros and the unused tables.

[ ... ]

> +static void dasharo_shutdown(struct platform_device *pdev)
> +{
> +	struct dasharo_data *data =3D platform_get_drvdata(pdev);
> +	u64 ret;
> +
> +	if (!data->caps_found[DASHARO_FEATURE_FAN_POINTS])
> +		return;
> +
> +	guard(hwmon_lock)(data->hwmon);
> =20
> -	return PTR_ERR_OR_ZERO(hwmon);
> +	/* Let the firmware persist the fan curve the EC runs */
> +	acpi_evaluate_integer(ACPI_HANDLE(&pdev->dev), "SFCS", NULL, &ret);
>  }
> =20
>  static const struct acpi_device_id dasharo_device_ids[] =3D {
> @@ -463,6 +696,7 @@ static struct platform_driver dasharo_driver =3D {
>  		.acpi_match_table =3D dasharo_device_ids,
>  	},
>  	.probe =3D dasharo_probe,
> +	.shutdown =3D dasharo_shutdown,
>  };

[Severity: Medium]
Will SFCS be skipped during ACPI S4 hibernation because dasharo_driver
only hooks .shutdown and leaves .driver.pm NULL?

On S4-capable ACPI systems, hibernation defaults to HIBERNATION_PLATFORM,
so power_down() enters hibernation_platform_enter() instead of
device_shutdown().  That dispatches pm_generic_poweroff() via
acpi_subsys_poweroff(), which only invokes dev->driver->pm->poweroff.

User-configured EC fan curves will therefore not be persisted across S4
hibernation.  Providing a dev_pm_ops with a .poweroff callback that runs
the same SFCS helper would cover both S4 hibernation and S5 shutdown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210131035.1884=
261-1-filip.golas@3mdeb.com?part=3D3
