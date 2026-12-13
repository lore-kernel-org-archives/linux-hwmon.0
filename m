Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797141778;
	b=hCOldOQUaV9+9RSuQzUAgfqYprf6mjApl3QHlgRgV3gLUucfUsdPTzjCPnAWcGkUqD5T
	 ZxfumDBHpN2OHMGBy3PYu4DcFDQ+qIT0NksziV1TXoCOFX9bY4a/KLwGyFfWpMTz+HqVR
	 ikOBCrzc3Fx8T0gJItFnzXagRglmR9HOpzXQ3X35Um54EjUoL4JErUaf9QSDEuWmITBHu
	 TdyRen/mi851xBAgq6XqoDrQnDaRc43e3pnKNK2hUC8k+1i3CX8v1N5gVuibFEZqWMJFZ
	 4Ehln2dDpzdbhXhwj+UoNiHKs8E27KxPPYkKyhFORybvXryU+8PW2Xz44HzKANryWfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141778;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QtL48sJ0sohP7v2OmxFmDYcN9MWDCCVzEhH++P1z6w0=;
	b=AZtH33gclLogQuvtbXPE5HB4SPLQbpnqRg+OrW0tKyz2fU2Yqf5S4zMQQIcXIKcxV57K
	 b3WAM1VLUObzPlcYoAxSfKzV5bPUVf4yzyDdJXoHNbIlsC0uPGaL2q+g4KqDhQt5q75nJ
	 kDlinsSGDE/mTSkBgLRSJfdMEfD5N0NOXUdRlqQfZEGmWD/aVnOZCQ/QVFDp13BzabCbn
	 09BNFUZSZ9R1AU2Aeix/RV/DApXMuQ21K9Osl6JpiNln9NSQrztwRzFT+axOiqh3ZNOY1
	 5RgqL+ueDYzTUIRYqTVwPDMRV4rm8RSOdnU5uF5nIu1rVH43KF+Ra8yzebe23jBYnxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9Fl32N6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E53606A31D
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 06:02:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9Fl32N6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E07BC1F00936;
	Sun, 13 Dec 2026 06:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797141778;
	bh=QtL48sJ0sohP7v2OmxFmDYcN9MWDCCVzEhH++P1z6w0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W9Fl32N6E0tnapGOBEod/g9fPFWflvIUEKt/R40/ImfvD366zxySVIh8u7GsOhJUi
	 zap+s+Lp7A+ZIUzkmSdEznUuVrDwIxE06+Jz2doPg7iE6pEEeX8QIeOpYda8i/tdzu
	 te5hmZnsKKhC3R1pEdyGXqhmRRg1Dz/8ugY4cHCmoMrQ/Do6ESedTjOj8dq1xjgvih
	 9nr37sQ4LYdAGx3qObRJp+Gg6crwVusq5PeWD8Kpm3TaCXBbGY5mcjpzf/FfdMzVnQ
	 7aWz2efbPGDkQvCjJBwONyrlQWgTq6H7zabydfNyEecnbxWNrgRnJrJCn7axOrQ4jZ
	 TEoDH20nQibOA==
Message-ID: <sashiko-outbox-266333@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (surface_fan) Expose fan1_min when minimum-speed
 command is supported
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261213055423.2066831-1-emfox@debian.org>
References: <20261213055423.2066831-1-emfox@debian.org>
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
Date: Sun, 13 Dec 2026 06:02:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] hwmon: (surface_fan) cached min_rpm desyncs across PM and
  module reload
- [Low] hwmon: (surface_fan) Kconfig help text contradicts new fan1_min
  control
--

commit 93821cd5cf1f63ce2b288514bf07ab14ddffdb78
Author: Emfox Zhou <emfox@debian.org>

hwmon: (surface_fan) Expose fan1_min when minimum-speed command is supported

This commit exposes a writable fan1_min hwmon attribute using the SSAM
FAN 0x0b command when the device advertises the has_fan_min property, and
updates Documentation/hwmon/surface_fan.rst accordingly.

> diff --git a/drivers/hwmon/surface_fan.c b/drivers/hwmon/surface_fan.c
> index aafb4ac92e6c6..82fbbdc9e37dc 100644
> --- a/drivers/hwmon/surface_fan.c
> +++ b/drivers/hwmon/surface_fan.c
> @@ -18,15 +18,40 @@ SSAM_DEFINE_SYNC_REQUEST_CL_R(__ssam_fan_rpm_get, __l=
e16, {
>  	.command_id      =3D 0x01,
>  });
> =20
> +SSAM_DEFINE_SYNC_REQUEST_CL_W(__ssam_fan_min_rpm_set, __le16, {
> +	.target_category =3D SSAM_SSH_TC_FAN,
> +	.command_id      =3D 0x0b,
> +});
> +
> +struct surface_fan {
> +	struct ssam_device *sdev;
> +	u16 min_rpm;
> +	bool has_fan_min;
> +};
> +
>  static int surface_fan_hwmon_read(struct device *dev,
>  				  enum hwmon_sensor_types type, u32 attr,
>  				  int channel, long *val)
>  {
> -	struct ssam_device *sdev =3D dev_get_drvdata(dev);
> +	struct surface_fan *fan =3D dev_get_drvdata(dev);
>  	int ret;
>  	__le16 value;
> =20
> -	ret =3D __ssam_fan_rpm_get(sdev, &value);
> +	if (type !=3D hwmon_fan)
> +		return -EOPNOTSUPP;
> +
> +	if (channel !=3D 0)
> +		return -EOPNOTSUPP;
> +
> +	if (attr !=3D hwmon_fan_input && attr !=3D hwmon_fan_min)
> +		return -EOPNOTSUPP;
> +
> +	if (attr =3D=3D hwmon_fan_min) {
> +		*val =3D fan->min_rpm;
> +		return 0;
> +	}

[Severity: Medium]
Can fan->min_rpm fall out of sync with the EC across hibernation or
driver reload?

surface_fan_hwmon_read() always returns the cached fan->min_rpm, which
surface_fan_probe() zero-initializes, and surface_fan registers neither
.driver.pm nor .remove callbacks.

Across hibernation, the Surface EC loses volatile runtime configuration
(as noted in ssam_serial_hub_pm_poweroff()), so after restore fan1_min
still reports the old floor while the EC has reset to default.  Reloading
surface_fan instead leaves the old EC floor active while fan1_min reads 0.

Saving drvdata on sdev and adding .driver.pm callbacks to restore
fan->min_rpm (synchronized with hwmon_lock()) plus a .remove callback or
devm action to reset the EC floor to 0 on unbind would keep them in sync.

[ ... ]

> +static int surface_fan_hwmon_write(struct device *dev,
> +				   enum hwmon_sensor_types type, u32 attr,
> +				   int channel, long val)
> +{
> +	struct surface_fan *fan =3D dev_get_drvdata(dev);
> +	__le16 value;
> +	int ret;
> +
> +	if (type !=3D hwmon_fan || channel !=3D 0 || attr !=3D hwmon_fan_min)
> +		return -EOPNOTSUPP;
> +
> +	if (!fan->has_fan_min)
> +		return -EOPNOTSUPP;
> +
> +	if (val < 0 || val > U16_MAX)
> +		return -EINVAL;
> +
> +	value =3D cpu_to_le16((u16)val);
> +	ret =3D __ssam_fan_min_rpm_set(fan->sdev, &value);
> +	if (!ret)
> +		fan->min_rpm =3D val;
> +	return ret;
> +}

[Severity: Low]
Should the SENSORS_SURFACE_FAN help text in drivers/hwmon/Kconfig also be
updated?

It currently states that the driver does not provide control over the fan
and merely provides monitoring, which contradicts the new fan1_min
control attribute and Documentation/hwmon/submitting-patches.rst asks for
Kconfig to be kept up to date when adding functionality.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213055423.2066=
831-1-emfox@debian.org?part=3D1
