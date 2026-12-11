Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797030042;
	b=04iErAIuKBLYhcXIg3GQ/1D5mRbYbwcFdeAip6arQTpen++jCW3d3fdnYsS3LurAF1He
	 7vGvhV6yu/FLBDH7RN35QrTShcjkrhdIR7xD05iFESQVET2zmuwq9QuOpQCk3KOHzWtl+
	 MQLor9+NhXhWdargOASG2lx2QGG2BEan5UMLQ7A2VLV27qSsm42jNASyyvvOQyFp17qdt
	 8C1C/RjZCq2w1n0mpJgq4c24UZHSqZYs32SvxEY32fSbC3MNg16ZRmlrjsOxMEo449aDh
	 351TCbEtqsiMjsfgjOQOTuoigbyacg5ow1n3TXlWJBJqLEEBGv7sjUqi6xaOuLCq6yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030042;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uqu+xFAGoIjc3K0FqJ7hP1TtPCr562KGfktOTtTzZMk=;
	b=0YkdTF6n5EdS5qEEhFjaDMBuBhw5bZZOlVx0FazIt31DOCdsz/W5Xy5RvsX4wUHJl5HA
	 +ES/C8IhYAJztAAPOvxi1RQp6STUO6jU7aBKP7bE5Ec92fzfQ/E514V8XyL3vzS0/uCWI
	 ZFogTB1jwlNJ9xgBOpna8yMJn52ftdbAz8b3wBsgYTuDf9YuVilwOSlrm0sThUMEYSy4k
	 wlmYuwXnGunboqPsuUdpb83sBiPdlDT/I0GlYqOA+SppHHx4gk9ipaZZlgh2xJ+/DgS7s
	 sZ8U/jZM1uFlJn9aemQZfpVD9v/u5GbPKXSzii55XSNy7NvxS6AEdyPdad8w1YZ6Mtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QqrMWXR/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87FC0606A31A
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 23:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QqrMWXR/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B5271F01562;
	Fri, 11 Dec 2026 23:00:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797030042;
	bh=uqu+xFAGoIjc3K0FqJ7hP1TtPCr562KGfktOTtTzZMk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QqrMWXR/nTNP+eSUXFW5Jf4Vw7hjUvdyJRqc5APoy6JBWXNVFkEA5FQOGstpTaO+C
	 qRL2AG2o1Q+mOm5NXHs/fHVWIb3c1xOS1NyNQUNgQ5b/8pDt20jkMJCbLcAjh8QcaX
	 gZCaXqhAGWJntPhDA0/YsaqZsxz1SI1n9OfeXWs8z5zU8k/I26p9Yf1U32gYVYZXSe
	 D8KlVD13BRFMDQI3+AyTaLNaJotdjfSgwHap/Vy/MX4q6TTuVhyNI3PDxQrQ2jkEtv
	 PMybIDKyWSbjVQQOIkxVqXb657d2qyBKl5MGCwvQZxq0mMRO5ohBGNYlPhfKXjwlGZ
	 6YNEAW8MSRSsw==
Message-ID: <sashiko-outbox-264714@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/4] platform/x86: huawei-wmi: add hwmon fan speed
 sensors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Yakovlev" <mfthesun@vivaldi.net>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261211223404.113450-5-mfthesun@vivaldi.net>
References: <20261211201436.79072-1-mfthesun@vivaldi.net>
 <20261211223404.113450-1-mfthesun@vivaldi.net>
 <20261211223404.113450-5-mfthesun@vivaldi.net>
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
Date: Fri, 11 Dec 2026 23:00:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] platform/x86: huawei-wmi: duplicate hwmon registration outside
  drivers/hwmon
--

commit 104981829fdd2cf23e49fda38315b4bbc8bf88b4
Author: Denis Yakovlev <mfthesun@vivaldi.net>

platform/x86: huawei-wmi: add hwmon fan speed sensors

This commit adds read-only hwmon fan speed reporting to huawei-wmi for
HONOR MagicBook Pro 16 (DRA-XX) laptops that expose the ACPI \GFNS
method.

> diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/hua=
wei-wmi.c
> index 79849c03d5699..2540735622508 100644
> --- a/drivers/platform/x86/huawei-wmi.c
> +++ b/drivers/platform/x86/huawei-wmi.c
> @@ -1136,6 +1150,108 @@ static void huawei_wmi_input_exit(struct device *=
dev, const char *guid)

[ ... ]

> +static void huawei_wmi_hwmon_setup(struct device *dev)
> +{
> +	struct device *hwmon;
> +	long val;
> +	int channel;
> +	int err;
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
> +		err =3D huawei_wmi_fan_read_rpm(channel, &val);
> +		if (!err || err =3D=3D -EAGAIN)
> +			huawei_wmi->fan_mask |=3D BIT(channel);
> +	}
> +
> +	if (!huawei_wmi->fan_mask)
> +		return;
> +
> +	hwmon =3D devm_hwmon_device_register_with_info(dev, "huawei_wmi",
> +						     huawei_wmi,
> +						     &huawei_wmi_hwmon_chip_info,
> +						     NULL);

[Severity: Low]
As reported by Eren =C3=96zen on v1 [1], should \GFNS fan monitoring live in
drivers/hwmon/ rather than registering a new hwmon device directly from
huawei-wmi?

New hwmon functionality for platform multi-function devices belongs in
drivers/hwmon/, either in an existing driver or as an auxiliary driver.

Mainline already has drivers/hwmon/honor-fmi.c from commit 9d5443e2cdaa
("hwmon: Add fan monitoring support for HONOR FMI-XX") for the same
two-channel \GFNS interface, so gating this on DRA-XX splits support
across two subsystems with separate DMI tables.

Exposing a "huawei_wmi" hwmon device under CONFIG_HUAWEI_WMI also creates
a user-visible chip name that cannot later be moved to honor-fmi or an
auxiliary driver without breaking userspace tools such as lm-sensors.
Settling placement in drivers/hwmon/ first avoids a temporary ABI.

[1] https://lore.kernel.org/r/Gu_DmyqhmfnERRuJ2SwNCaHUwZW03BUB62Gn1RizLNuCQ=
gYphLDCkvq82MSnOSpL1IZbPe3uRBqs7DxGE1IfRDO9INw6LbSw6h1vW94V9Fs=3D@protonmai=
l.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211223404.1134=
50-1-mfthesun@vivaldi.net?part=3D4
