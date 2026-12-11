Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022359;
	b=edahzjKyJhvVfIlBXD+N4U9MpgE2TRRh6j1YNKlsHHmuC59beAiZ1mEmpE0sGCwwc4Q6
	 qngdvMpVQAw1wn1oiG1goaOk7b5IY9FNm8h6kZszd16w42hFsyHq3xRPUCcd0t5ju/wDl
	 dIeJIr+gr577Gy7lAZlzt1Kq1BPza3HfRIpVh8b+Fcq5eoDbuW4zYNDFIdrUI/tXO82CR
	 QJwtLKgUCgR0X4s0dhcLljuKzCoWxCaeRi8IBUXA5jz5CmLqPBSanaZP9cSa+EkMKY5df
	 o5OvAN7oETN86M2pr61kIuCtwKU1WQdscKbbpl4aRK9ruYjQm61lT3gUZhJ8wepnj3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022359;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2Te2UUodH7KHlW1laCfFyWuZ4gFD7b/aT8yRbbkDPkk=;
	b=RsyGcF/QSkP5HqgFVmnicS/smL1NjXE5nt1iK0eveQ53ayg2N8sdg8syqnaNhYlalc9B
	 y+23664uU99BRKEQMKG7GlPK/DNULNI49izTVETne0D/hbIWxMQmJ/viYImCVKsvfD2uE
	 W+wfMr0QKQr4vO+R46GWy16AtnYLQTrIpq4S+XHARoOXwcldN4RCenrVhXh1ST3NT1lRH
	 AJR0If1Zag7280cCOW68GozoMvkILKCeGxH96SyZqV4GFImKILA0BDZ44gNs2SocRprJ3
	 neVivPZyXcq9D7havdzYcRjtsKS2hnoMh7LIDH5vl5Dj/h+pfFIL2hO9ZFaU6tDubNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KMa6LK1Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D59606A31D
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 20:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KMa6LK1Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8435F1F01563;
	Fri, 11 Dec 2026 20:52:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797022358;
	bh=2Te2UUodH7KHlW1laCfFyWuZ4gFD7b/aT8yRbbkDPkk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KMa6LK1Z4C+hQE9G9wfVPp3bdirfoJLrvx/dbwsx67xUARXS0BWI1RVPMS5U2AgLQ
	 7hMjw9gctKjUeWyjsCIMwbATY8c3LKDcFpLvTsA1bNRgbgAnCSioQkdSO+oJrWNU6j
	 eD19ApyGHpiR2jxp2zVzvLvK67BaUlXoLcTJNYBd/YEyefrhZpbCTAiRKJHZebiwyq
	 ZggVqAnNPOIYGVs70QV9324qjQJoVNKniBQaCiZVObdeHqtWRgy1et4h/vNuz/LGbk
	 kEIccM42eoVHg6YEO4X9lmysLdXztjTP8tpdQztAL7K33GAORqOl2hsLfEv/1Fkgre
	 FSaFUj7G0GsQA==
Message-ID: <sashiko-outbox-264585@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/5] platform/x86: huawei-wmi: add hwmon fan speed
 sensors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Yakovlev" <mfthesun@vivaldi.net>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261211201436.79072-5-mfthesun@vivaldi.net>
References: <20261210184549.20798-1-mfthesun@vivaldi.net>
 <20261211201436.79072-1-mfthesun@vivaldi.net>
 <20261211201436.79072-5-mfthesun@vivaldi.net>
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
Date: Fri, 11 Dec 2026 20:52:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] platform/x86: huawei-wmi: transient -EAGAIN in probe drops
  fan channels
- [Low] platform/x86: huawei-wmi: duplicate hwmon registration outside
  drivers/hwmon/
--

commit a4a55c1158dcb19b8ed36a0f25ca1e6500f6c571
Author: Denis Yakovlev <mfthesun@vivaldi.net>

platform/x86: huawei-wmi: add hwmon fan speed sensors

This commit adds read-only hwmon fan1_input and fan2_input sensors to
huawei-wmi for HONOR MagicBook Pro 16 (DRA-XX) laptops that expose the
\GFNS ACPI method, reading fan speeds via HWMI command 0x0802 with a
single retry on readings above 8000 RPM.

> diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/hua=
wei-wmi.c
> index fd96f5b06b3d8..02f2ecb0f0dc5 100644
> --- a/drivers/platform/x86/huawei-wmi.c
> +++ b/drivers/platform/x86/huawei-wmi.c

[ ... ]

> @@ -1136,6 +1150,106 @@ static void huawei_wmi_input_exit(struct device *=
dev, const char *guid)
>  	wmi_remove_notify_handler(guid);
>  }
> =20
> +/* hwmon fan sensors (\GFNS / 0x0802) */
> +
> +static int huawei_wmi_fan_read_rpm(int channel, long *val)
> +{
> +	u8 ret[0x100] =3D { 0 };
> +	u64 cmd =3D FAN_SPEED_GET | ((u64)channel << 16);
> +	int err, rpm;
> +
> +	err =3D huawei_wmi_cmd(cmd, ret, sizeof(ret));
> +	if (err)
> +		return err;
> +
> +	rpm =3D ret[1] | (ret[2] << 8);
> +	if (rpm > 8000) {
> +		fsleep(5000);
> +		err =3D huawei_wmi_cmd(cmd, ret, sizeof(ret));
> +		if (err)
> +			return err;
> +
> +		rpm =3D ret[1] | (ret[2] << 8);
> +		if (rpm > 8000)
> +			return -EAGAIN;
> +	}
> +
> +	*val =3D rpm;
> +	return 0;
> +}

[ ... ]

> +static void huawei_wmi_hwmon_setup(struct device *dev)
> +{
> +	struct device *hwmon;
> +	long val;
> +	int channel;
> +
> +	huawei_wmi->fan_mask =3D 0;
> +
> +	if (!IS_REACHABLE(CONFIG_HWMON))
> +		return;
> +
> +	if (!acpi_has_method(NULL, "\\GFNS"))
> +		return;
> +
> +	if (!dmi_check_system(huawei_wmi_hwmon_dmi_table))
> +		return;
> +
> +	for (channel =3D 0; channel < 2; channel++) {
> +		if (!huawei_wmi_fan_read_rpm(channel, &val))
> +			huawei_wmi->fan_mask |=3D BIT(channel);
> +	}
> +
> +	if (!huawei_wmi->fan_mask)
> +		return;

[Severity: Medium]
Can a transient -EAGAIN during probe permanently drop a fan channel from
huawei_wmi->fan_mask?

huawei_wmi_fan_read_rpm() returns -EAGAIN only after huawei_wmi_cmd()
succeeds with status 0 on both reads.  Because hwmon only queries
is_visible() once at registration, leaving the bit clear permanently
omits the channel (or skips the hwmon device if both fail).

Treating -EAGAIN as a present channel, or probing support directly with
huawei_wmi_cmd(), would avoid dropping working fans on a transient error.

> +	hwmon =3D devm_hwmon_device_register_with_info(dev, "huawei_wmi",
> +						     huawei_wmi,
> +						     &huawei_wmi_hwmon_chip_info,
> +						     NULL);
> +	if (IS_ERR(hwmon))
> +		dev_warn(dev, "Failed to register hwmon device: %ld\n",
> +			 PTR_ERR(hwmon));
> +}

[Severity: Low]
Should this hwmon device live in drivers/hwmon/ rather than being
registered directly from drivers/platform/x86/huawei-wmi.c?

New hardware monitoring support for multi-function platform devices
belongs in drivers/hwmon/.  drivers/hwmon/honor-fmi.c from commit
9d5443e2cdaa ("hwmon: Add fan monitoring support for HONOR FMI-XX")
already monitors two-channel fan RPM over the same \GFNS interface.

Registering "huawei_wmi" here also locks in a user-visible chip name and
Kconfig option, so moving DRA-XX to honor-fmi or an auxiliary driver
later would break userspace configs.  Extending honor-fmi, or adding an
auxiliary driver in drivers/hwmon/ up front, avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211201436.7907=
2-1-mfthesun@vivaldi.net?part=3D4
