Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180032;
	b=ybjtwoNozfbaVEQUBRZAObJnZx5SOuUvkM4M9gAbnNB2SI6PvRqUizmYePzmZBXqhXBR
	 6RsRU4zfR+LvnZuqP4HWVGaJjsJ99GC/p5r2OSAJS4zXik0r4KOFf+J8tDQoTD0p4PP7o
	 PPV8WH7arKN7NMlu4oJyAetTmErxQoD1IdGDZxGDoTV3DOKMvE15Z7QVZv3F4SebIhC46
	 nzUZE3wuhRTwa44p+GcptiuoQsbZOFRt4EsDSfgOwk7TQn4vC/GuH+iZBVWo7tOOTFynW
	 Cl3W6I4LOy24oJRubHTJhxqEbHLEBWEthZxWn2eTU3TgNlpnC0wqC3YiLfxdRIDIgXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180032;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+EUAybUOokbsQuZJhaTt+3dW0tNoQDBE1C0EXpoqu98=;
	b=sFMdi5FiBy0TBvk0dGSVJrM+TWtOLvPH1e8j2V6VdU3PV1QNz/62K0XsDRVehB17OHHH
	 U4S/NBy87F9xzYAC9yaRao9DGka9XLCXwtVlVtQslQjfjt9f4MfSlaGBPk8pts+khaAHl
	 tVZI55uT69rez2Sy7TR0SWvFXW92lmCb5RWCXoMr5XxSX3freqsxIgfoMBmwU4aKe0kjW
	 lV0jYdS75Y9iW5bd3WwKq2aPR/B8ap7iuks+xmbNR/0GZOb0ofVxCz19zfxLWSPMHY/EA
	 XvVnWD0D0KfcFk2siNWJO5YwhznpStgS2M6dCXldrMkSurNCd948YNfMgWITcABUZyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nf9fIrnW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC9A606A31D
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 16:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nf9fIrnW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C65151F01562;
	Sun, 13 Dec 2026 16:40:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180031;
	bh=+EUAybUOokbsQuZJhaTt+3dW0tNoQDBE1C0EXpoqu98=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Nf9fIrnWQ3we8V3c1ATfhVXEIHsCt+qRfe2oatcJc/OJPzphf1leQiCTUouRN8e6g
	 HjvveacFLAW/ch6fGdMQ/PRSOScJJxsfmMFWjT+rzgCUZmExs4JE9dlyBFlAbSVPiw
	 vcClLqCVn8I8TanelA99CaAy8xsxmVWRCgoU9nhwfV8fKXeNskPjxOFdQ5wEzziLMU
	 1E21XEtSaQ9fuYcHY3WOP6Bm9BEZpHsaZtXR9Mh5mFrWRDo2gp+Gx1AFr9q/MulLVt
	 TI0hvl1iA8SRAYLbAM+LGIhwE1ZSfTjj0KTQISU8GVmr8KQ5OfDycaOlKTO2twGVZb
	 r6HjEm2jq+bCw==
Message-ID: <sashiko-outbox-266975@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] hwmon: (surface_fan) Expose fan1_min when
 minimum-speed command is supported
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261213163100.1193405-1-emfox@debian.org>
References: <20261213163100.1193405-1-emfox@debian.org>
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
Date: Sun, 13 Dec 2026 16:40:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hwmon: surface_fan_hwmon_write() skips attr and has_fan_min
  validation
--

commit bb9a6cef8814e5853ce99fdbbe0c4837eab23129
Author: Emfox Zhou <emfox@debian.org>

hwmon: (surface_fan) Expose fan1_min when minimum-speed command is supported

This commit exposes a fan1_min sysfs attribute on supported Surface devices
to request a minimum fan speed via the EC FAN 0x0b command, clearing it on
driver unbind and restoring it on resume.

Link: https://lore.kernel.org/all/20261213155048.306862-1-emfox@debian.org/

> diff --git a/drivers/hwmon/surface_fan.c b/drivers/hwmon/surface_fan.c
> index aafb4ac92e6c6..863536cfc2c94 100644
> --- a/drivers/hwmon/surface_fan.c
> +++ b/drivers/hwmon/surface_fan.c

[ ... ]

> @@ -35,14 +53,46 @@ static int surface_fan_hwmon_read(struct device *dev,
>  	return 0;
>  }
> =20
> +static int surface_fan_hwmon_write(struct device *dev,
> +				   enum hwmon_sensor_types type, u32 attr,
> +				   int channel, long val)
> +{
> +	struct surface_fan *fan =3D dev_get_drvdata(dev);
> +	__le16 value;
> +	int ret;
> +
> +	val =3D clamp_val(val, 0, U16_MAX);
> +	value =3D cpu_to_le16((u16)val);
> +	ret =3D __ssam_fan_min_rpm_set(fan->sdev, &value);
> +	if (!ret)
> +		fan->min_rpm =3D (u16)val;
> +	return ret;
> +}

[Severity: Low]
Should surface_fan_hwmon_write() validate type, attr, channel, and
fan->has_fan_min before calling __ssam_fan_min_rpm_set()?

hwmon_genattr() attaches hwmon_attr_store() even to 0444 attributes like
fan1_input, and hwmon_attr_store() calls ops->write without re-checking
permissions.  If root runs chmod u+w on fan1_input and writes to it, this
issues FAN 0x0b and sets fan->min_rpm instead of returning -EOPNOTSUPP.

On devices where fan->has_fan_min is false, a non-zero fan->min_rpm also
causes surface_fan_resume() and surface_fan_clear_floor() to keep sending
FAN 0x0b on resume and unbind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213163100.1193=
405-1-emfox@debian.org?part=3D1
