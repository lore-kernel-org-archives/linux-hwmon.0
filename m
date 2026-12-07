Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627088;
	b=gyC85t9KDcYZRp2x78uT6nDEkFVLwq2WU1vWFt5iM8Io0VpMUpJ9uwfK/Qe6uW35LdxG
	 RROf50b6fY3Q6lavZHSAiq114eKBx5l/pYWAZLWVPCt6LfMn6FOfow08oMNliF2DhlC04
	 UqRvBkquuVwnA3RQ9q8C/kTClp5KsQP15/NOrYigY8YQV1ojvFF94oNHk3tTd1jKxfFQR
	 Gvx0TxfbwcSI6JxFDfH/TfV62a27XXiE1Edcx1wxy2+Oeo370B3kHzfXulcpKlo0Yf5xc
	 B4o7/3RbIiXclvl8V/pUrEYa54rIaqxEt3XcY5EQSHW350MvpPUSM2Wsc1MHzPRISRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627088;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=EQ2N/VTQJrv8qbtz38c+/aQws2osjNg6saEtJFn5i94=;
	b=fQA/UtAC5Sar/GHze8qR2XEMpSMmacc9/iVhK6PsTvZUB935EXQNoU2+eP4RrmUW/2Op
	 MuPlw3erL6CQrLH8ijrUtdsItRC6yvv7raWz0gK/sp2z0irgY45P8+zlxCbLNJ2MFFm7+
	 rqEf4iksbY6548GgfJJZg+RyHpTLR09OXV6UCrzbNUwGs0xerB7gNadYII/O1M1C47cwP
	 5cEyF9xwn5Tpvyf1y/ka32eY+hl3zMqgDM2UXQ2y4LFb5XDWpDTXWjqQmAD/AhhEGc3kh
	 GZsheotcS1FVr/nHdrKr1P0Yl4DVJ0RJnyUw1cFlB0A11xlHl4P+Gh1fHHBb3SuscZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lrunppg5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D275606A31D
	for <linux-hwmon@vger.kernel.org>; Mon,  7 Dec 2026 07:04:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lrunppg5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 803701F00936;
	Mon,  7 Dec 2026 07:04:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796627087;
	bh=EQ2N/VTQJrv8qbtz38c+/aQws2osjNg6saEtJFn5i94=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Lrunppg5ApHLMPLSp81lhQRQNBUCPEtqnkey19l6Q4YQeHJMNHoeKYt2teRH+aDBh
	 K6ebYHYr5p9TNF16MOYPlj8UK1CY7iC+neDwDEhWpRSHskawCUvk5EXH46pqvYUFyX
	 0Q+ZI6Ve0mP4uKiM0m45c4qCxz8u+mQNtqjUXJdfhc0t2C5ZR/VklxVL505TD6Q8tH
	 /yVCd8/Jcv3AVl72GjvGxtLLv99gq6BWjw/Hm5BpjZ8ztQnDtVVv3Obo2nWT0BfN5X
	 nj+BmxFJekabqIdJoZtbW5v4GiWwfFV8nehXPnNnVCnn9pqK5vUYO+Mu1TIHIJ4RQh
	 HRS42fSTx08AQ==
Message-ID: <sashiko-outbox-253442@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/3] platform/x86: dasharo-acpi: Add EC fan curve
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RmlsaXAgR2/FgmHFmw==?= <filip.golas@3mdeb.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261207064819.1981211-4-filip.golas@3mdeb.com>
References: <20261207064819.1981211-1-filip.golas@3mdeb.com>
 <20261207064819.1981211-4-filip.golas@3mdeb.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 07:04:47 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] platform/x86: dasharo-acpi: missing hwmon_lock in
  dasharo_shutdown()
- [Medium] platform/x86: dasharo_curve_point_store() does not roll back
  staged point
- [Low] platform/x86: dasharo-acpi: curve monotonicity validation
  unaddressed
--

commit 05a89933e5644d9c5477fb730f9d60e92a6430aa
Author: Filip Go=C5=82a=C5=9B <filip.golas@3mdeb.com>

platform/x86: dasharo-acpi: Add EC fan curve support

This commit exposes the four-point EC fan curve through hwmon
pwmN_auto_pointM_temp and pwmN_auto_pointM_pwm sysfs attributes for
supported fans, and adds a shutdown callback to persist the active curve
in firmware.

> diff --git a/drivers/platform/x86/dasharo-acpi.c b/drivers/platform/x86/d=
asharo-acpi.c
> index 9ccbc2f62c668..a6a60d8480ddd 100644
> --- a/drivers/platform/x86/dasharo-acpi.c
> +++ b/drivers/platform/x86/dasharo-acpi.c

[ ... ]

> @@ -406,6 +411,218 @@ static const struct hwmon_chip_info dasharo_hwmon_c=
hip_info =3D {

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
Does dasharo_curve_point_store() leave a rejected or uncommitted point
staged in firmware when CFCV fails?

If CFCV fails ACPI evaluation or rejects the curve (for example, when
updating points sequentially and temporarily raising point 1 above point
2), this returns without rolling back the value staged by SFPT or SFPD.
Unless firmware automatically discards its staging buffer on CFCV error,
later valid writes to other points will either fail with -EINVAL or
commit the previously rejected point.

Reading the previous point value with GFPT or GFPD before staging and
restoring it on CFCV failure (or documenting a firmware guarantee that
CFCV discards staged changes on error) would avoid stale staged state.

[ ... ]

> +static ssize_t curve_point_temp_store(struct device *dev, struct device_=
attribute *attr,
> +				      const char *buf, size_t count)
> +{
> +	struct sensor_device_attribute_2 *sattr =3D to_sensor_dev_attr_2(attr);
> +	struct dasharo_data *data =3D dev_get_drvdata(dev);
> +	long val;
> +	int err;
> +
> +	err =3D kstrtol(buf, 10, &val);
> +	if (err)
> +		return err;
> +
> +	if (val < 0 || val > U8_MAX * MILLIDEGREE_PER_DEGREE)
> +		return -EINVAL;
> +
> +	val =3D DIV_ROUND_CLOSEST(val, MILLIDEGREE_PER_DEGREE);
> +
> +	guard(hwmon_lock)(dev);
> +
> +	err =3D dasharo_curve_point_store(data, sattr->nr, "SFPT", sattr->index=
, val);
> +	return err ?: count;
> +}

[Severity: Low]
As reported by Ilpo J=C3=A4rvinen on v4 [1], is it legal to have a
non-monotonic fan curve, or should the driver enforce monotonicity?

curve_point_temp_store() and curve_point_pwm_store() only range-check
individual points and rely on CFCV for cross-point validation.  If the EC
requires monotonic curves without enforcing that in CFCV, out-of-order
writes can install an invalid curve; if CFCV already rejects
non-monotonic curves, documenting that contract in the commit message or
a comment would make the expectation clear.

[ ... ]

> @@ -441,16 +658,27 @@ static int dasharo_probe(struct platform_device *pd=
ev)
>  	if (!data)
>  		return -ENOMEM;
>  	data->pdev =3D pdev;
> +	platform_set_drvdata(pdev, data);
> =20
>  	for (unsigned int i =3D 0; i < DASHARO_FEATURE_MAX; ++i)
>  		dasharo_fill_feature_caps(data, i);
> =20
>  	hwmon =3D devm_hwmon_device_register_with_info(&pdev->dev, "dasharo_acp=
i", data,
> -						     &dasharo_hwmon_chip_info, NULL);
> +						     &dasharo_hwmon_chip_info, dasharo_groups);
> =20
>  	return PTR_ERR_OR_ZERO(hwmon);
>  }
> =20
> +static void dasharo_shutdown(struct platform_device *pdev)
> +{
> +	struct dasharo_data *data =3D platform_get_drvdata(pdev);
> +	u64 ret;
> +
> +	/* Let the firmware persist the fan curve the EC runs */
> +	if (data->caps_found[DASHARO_FEATURE_FAN_POINTS])
> +		acpi_evaluate_integer(ACPI_HANDLE(&pdev->dev), "SFCS", NULL, &ret);
> +}

[Severity: Medium]
Can dasharo_shutdown() race with a concurrent sysfs fan-curve update
because it calls SFCS without holding hwmon_lock?

During reboot or poweroff, kernel_shutdown_prepare() calls
device_shutdown() while userspace and secondary CPUs are still active.
device_shutdown() holds device_lock(&pdev->dev) but does not unregister
the child hwmon device or acquire hwdev->lock, so SFCS can interleave
between SFPT/SFPD and CFCV:

CPU0                            CPU1
----                            ----
curve_point_temp_store()
  guard(hwmon_lock)(dev)
  dasharo_curve_point_store()
    SFPT (stage new point)
                                kernel_shutdown_prepare()
                                  device_shutdown()
                                    dasharo_shutdown()
                                      SFCS  <-- persists mid-update
    CFCV (commit curve)

This can race with the EC fan-curve state machine and persist a stale or
incomplete curve.  Storing the hwmon device pointer returned by
devm_hwmon_device_register_with_info() in struct dasharo_data and taking
guard(hwmon_lock)(data->hwmon) in dasharo_shutdown() would serialize
SFCS with the sysfs callbacks.

[1] https://lore.kernel.org/r/e3261eef-08d7-c3aa-601e-647decbfcf08@linux.in=
tel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207064819.1981=
211-1-filip.golas@3mdeb.com?part=3D3
