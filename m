Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797714261;
	b=uhtoDcduU4xMVXbcb0mP5nEsmO63lDCXQ6YYlatkeaR2AOsi1EbnourZr6xcZviXXvbv
	 OmniP+GzYtdIpyVb4Njy6jznd6m2NETweu6cP7rH1Q0kLMZtl/wQHP5yuGOf75OCvg9V2
	 4emY5xWdMKC2zWMGzRxtcQMDwKnbw4Y71uZX9L02iwHr4mtxEe1Rn+wMN11wRdp1tMsiY
	 piPTVIqq1TUag7oRKxwJ3qYYzhEB41E2/MWNn4My96X6v5BO/qyDpUu7Hatsr6eYDwvhs
	 JWw9vpOnT3e/ckbhhwS2rSg/cfdyX1V8a7BNnJAZsA2sR3CYQVQEXjF6wlL5HYVoYbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797714261;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qnWBPwJ3kEtMJj5AFN+C3SKFLFxFveovGU9hKTSLc9A=;
	b=3dZcCNwUBLN7FKp/0Mzzmxbm7oP2EtDxsAHmpnQwfSSXTonO3KrNiWFjz41yhBwXMpLq
	 UwyOujPafzHfWHtjXNSh+b5GF8aHrV/YQ5D+3PEfB0eoQ1e2CRF/zMpqcFf99L0+FDMA5
	 5wWdQTQbiHW/vUYdnIa6ZJB5Ypgf40MDpuLzIOnCrdx6FXbyOGYCQHI9EpNFcYb3T490L
	 jV0X1r5Ajc9h7F3mlwfi8p3+IGFI6mdE0WR32PVkVV58P4cdyyn2UakPvEfjJW2lFjS45
	 dcwPttG5T34RE9Ud8zxYmeLSbEfw4Inr5PQ6v4iFElbEoNWyk5UbM3NUkL/WiqhOd9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cg6h0tBJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F30606A32F
	for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 21:04:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cg6h0tBJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 417A71F000D9;
	Sat, 19 Dec 2026 21:04:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797714261;
	bh=qnWBPwJ3kEtMJj5AFN+C3SKFLFxFveovGU9hKTSLc9A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Cg6h0tBJMOLkJDvXXlOYgkUfnXg/AVzlk+f6Wp6+mQHgtI3D32qt4jl1qDnhCxkUY
	 Kz26Jn6Hky+RZozKNtiMkPUIPFUI8oekYcbyjG5rbfsMoKmMUuXMjomjkzgrr7ymia
	 UY+Ahz6yP7xWlSUkv639sGO4Gdgb4EsfRW9WCPyrbj4CK3vUBxfHaJ/VHzx1I+EPGW
	 qed2sj8blYG+5/bPyDxjDYIv4z8wj/oh1BI/va55LyDX2Nx8KzJs1p2843fwMnSTgp
	 RdnFLVFGRvSxC07vHgWOu82F6xAiwce7kfN9IdV24LGDiUVvSJaBQ5l7OPT0XtpN7R
	 rrlMO8gCuei/w==
Message-ID: <sashiko-outbox-279827@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] hwmon: it5570_ami_ec: add support for ite it5570
 sensors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Kerkmann" <s.kerkmann@pengutronix.de>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261219-v7-4-topic-it5570-v1-2-0a70e8a9b234@pengutronix.de>
References: <20261219-v7-4-topic-it5570-v1-0-0a70e8a9b234@pengutronix.de>
 <20261219-v7-4-topic-it5570-v1-2-0a70e8a9b234@pengutronix.de>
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
Date: Sat, 19 Dec 2026 21:04:20 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] hwmon: it5570_ami_ec: non-standard pwmN_auto_slope sysfs
  attribute
- [Low] hwmon: it5570_ami_ec: it5570_ami_curve_show() clamps readbacks
  to info->max
- [Low] hwmon: it5570_ami_ec: unclamped duty_ctrl bits and full-speed
  mode mismatch
--

commit 8672895bf48390ba96b0a6900eac88d10fb42020
Author: Stefan Kerkmann <s.kerkmann@pengutronix.de>

hwmon: it5570_ami_ec: add support for ite it5570 sensors

This commit adds a hwmon driver for the ITE IT5570 embedded controller on
DMI-matched boards using an AMI BIOS, exposing temperature, fan speed, PWM
control, and optional fan curve sysfs attributes through the ACPI EC
interface.

> diff --git a/drivers/hwmon/it5570_ami_ec.c b/drivers/hwmon/it5570_ami_ec.c
> new file mode 100644
> index 0000000000000..d972e5d8cbdd5
> --- /dev/null
> +++ b/drivers/hwmon/it5570_ami_ec.c

[ ... ]

> +static int it5570_ami_read_pwm_enable(const struct it5570_ami_pwm_regs *=
pwm,
> +				      long *val)
> +{

[ ... ]

> +	if (reg =3D=3D (IT5570_AMI_DUTY_MANUAL_MODE | IT5570_AMI_FAN_DUTY_MAX))=
 {
> +		*val =3D PWM_MODE_FULL_SPEED;
> +		return 0;
> +	}

[ ... ]

> +static int it5570_ami_write_pwm_enable(const struct it5570_ami_pwm_regs =
*pwm,
> +				       enum it5570_ami_pwm_mode mode)
> +{

[ ... ]

> +	ret =3D ec_read(pwm->duty_ctrl, &reg);
> +	if (ret)
> +		return ret;
> +
> +	reg &=3D ~IT5570_AMI_DUTY_MANUAL_MODE;

[ ... ]

> +	if (mode =3D=3D PWM_MODE_MANUAL)
> +		reg |=3D IT5570_AMI_DUTY_MANUAL_MODE;
> +
> +	return ec_write(pwm->duty_ctrl, reg);
> +}

[Severity: Low]
Should it5570_ami_write_pwm_enable() clamp the duty bits in reg to
IT5570_AMI_FAN_DUTY_MAX before writing them back?

it5570_ami_read_pwm() clamps bits 6:0 of duty_ctrl to
IT5570_AMI_FAN_DUTY_MAX, which implies the EC can leave a value above 100
there.  If that happens before switching to PWM_MODE_MANUAL,
it5570_ami_write_pwm_enable() writes an out-of-range duty with bit 7 set
back to the EC.

In addition, it5570_ami_read_pwm_enable() checks exact equality against
IT5570_AMI_FAN_DUTY_MAX, so a manual duty above 100 reports PWM_MODE_MANUAL
while pwmN reports 255, contradicting the documented mapping.  Checking
whether the duty bits are >=3D IT5570_AMI_FAN_DUTY_MAX when bit 7 is set
would keep both consistent.

[ ... ]

> +static const struct it5570_ami_curve_attr_info it5570_ami_curve_attrs[] =
=3D {

[ ... ]

> +	{
> +		.name =3D "auto_slope",
> +		.field =3D IT5570_AMI_CURVE_SLOPE,
> +		.max =3D 5,
> +		.mul =3D 1,
> +		.div =3D 1,
> +		.writable =3D true,
> +	},
> +};

[Severity: Low]
Should pwmN_auto_slope be dropped or justified as a non-standard hwmon
attribute?

pwm[1-*]_auto_slope is not part of the standard ABI in
Documentation/hwmon/sysfs-interface.rst, and
Documentation/hwmon/it5570_ami_ec.rst notes that this exposes a raw 0..5 EC
register with undocumented semantics.  The only existing in-tree user
(drivers/hwmon/it87.c) uses that name for a 0..127 field with different
semantics.

Documentation/hwmon/submitting-patches.rst asks new drivers not to add
non-standard attributes without discussing and justifying them on the
mailing list first.  Dropping auto_slope until its behavior is known avoids
locking in an undocumented userspace ABI.

[ ... ]

> +static ssize_t it5570_ami_curve_show(struct device *dev,
> +				     struct device_attribute *attr, char *buf)
> +{

[ ... ]

> +	val =3D DIV_ROUND_CLOSEST(reg * info->mul, info->div);
> +	if (val > info->max)
> +		val =3D info->max;
> +
> +	return sysfs_emit(buf, "%u\n", val);
> +}

[Severity: Low]
Should it5570_ami_curve_show() avoid clamping temperature and slope
readbacks to info->max?

info->max holds the write-validation limits (60000 mC, 65000 mC, 110000 mC,
and 5), not just the 0..255 PWM range for auto_point2_pwm.  If a board has
uninitialized EC RAM (such as 0xff) or a BIOS default above info->max,
clamping makes the trip points read back as a normal 60 / 65 / 110 C curve
and hides the actual register values before userspace enables
pwmN_enable =3D 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-v7-4-topic=
-it5570-v1-0-0a70e8a9b234@pengutronix.de?part=3D2
