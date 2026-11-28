Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795893587;
	b=YQyr51DtfEONEgTBzakw4m4EZ/YEz9tyVW1Ojrd3wZofXL8NoA2QuLMpFoePKuAqM8kW
	 6/CASOzBhB76GdrZTvIhkLSJzAQf1DqUz7Pl/sFDTTK/DtVwM+XYHKJ6QIXP5N9wkTZ3j
	 p7YvBipKtcGFPcMuPu7oM72098J5NG3gzk4tMRwzAPUm9NSSI8Y1tR5+XgafKGRVl5G44
	 YTLSs9joOeRcqxNa9vKWN69y8YRglr5w27oc9Hh4H0yIyPnQK5VzwlVS2mdon0tY/y1vD
	 +h2fmzOiMW2l5tihae9RwsOaU90LYusd5UQejRJ20JUUxM2frSUnNFTwJ2X4s+githA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795893587;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=4K/CwQvpuirn7271XM4gwY/EHgS6awkLqbK/0JVbgh0=;
	b=LvAWudyOuyLlxcGPRTgqxiq5hL8VO/Aij8Z9AoFTgbOQxnjfsqEhtSnhIBfXHBR47hGT
	 JGepbawOGIzD9O5FOtMSDTjEleGJeZ2YdDUAuz/sXWZ0/OkdTJzNvDg8uwtBR666illQl
	 0jPRg4kka4+zj1H9EP27X4FXcsQMSJ3AxBfn7UkstOZkUWy2ibxqrKNc0xilAKXgLoAcf
	 ZM/zBWQ9Pa/2F8PXCk2WhRI2RBdtNUpGTK+w3MqTCwVJ0efcxT7HOVdBKdM+R8jhcpYcP
	 3W4QxsDFwWwUIXPT2wBS/aj8xL/MDfNGzJ1GDG/eMH8oOPLXD3ugnoh07Kb7xZdbeuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RxOs9xlx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE42606A327
	for <linux-hwmon@vger.kernel.org>; Sat, 28 Nov 2026 19:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RxOs9xlx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE3781F00893;
	Sat, 28 Nov 2026 19:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795893586;
	bh=4K/CwQvpuirn7271XM4gwY/EHgS6awkLqbK/0JVbgh0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=RxOs9xlxPBH0BLBQyq09JzI4fJAXHToEuzod6QvangfOjTZqwZyX3zsSH7xVnU/6T
	 dzCyj3VoeKTsqiaoRVFlbnEFCfDFbdFhMyzfzOtL5vmSBBRnGfFs/zDyW5FHHb/nzu
	 HB7SNcpp1gI0hn6dJFG0ffqAqY689fM2ITY0qMGcDykj94tD7qscaoLpFB5V1j+ZlD
	 1s0f4IbLDiHB5cELUKFJoFkZZrMqwSN3q2bd0l+Kh3PlUgmaoCx9G7n9ZAhYk5I0mV
	 nBQL/UBCr85vUKWXj/TjK6N6zR5RSL5j7BxRrXGUayOpSgp0f8I+Y11WJ6EiqKG/fs
	 vWZXOhMoaJ9QQ==
Message-ID: <sashiko-outbox-238991@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 2/3] hwmon: (asus-ec-sensors) add opt-in MAXIMUS
 XI HERO EXT fan RPM
Reply-To: sashiko-reviews@lists.linux.dev
To: "John den Heijer" <jdenheijer74@gmail.com>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261128191225.2990-3-jdenheijer74@gmail.com>
References: <20261128191225.2990-1-jdenheijer74@gmail.com>
 <20261128191225.2990-3-jdenheijer74@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 19:19:46 +0000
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
- [Medium] hwmon: (asus-ec-sensors) stale init flag in
  asus_ec_prepare_ext_fans()
- [Low] hwmon: (asus-ec-sensors) undocumented enable_ext_fan module
  parameter
- [Low] hwmon: (asus-ec-sensors) unexplained RPM threshold and param in
  changelog
--

commit e9b20b7038826b0be65d8cbba573ea701113d8d0
Author: John den Heijer <jdenheijer74@gmail.com>

hwmon: (asus-ec-sensors) add opt-in MAXIMUS XI HERO EXT fan RPM

This commit adds opt-in support for reading the three extension fan card
tachometer channels on the ROG MAXIMUS XI HERO motherboard via a new
enable_ext_fan module parameter.

> diff --git a/drivers/hwmon/asus-ec-sensors.c b/drivers/hwmon/asus-ec-sens=
ors.c
> index 6e06256a5e2d6..45beba10fd5c5 100644
> --- a/drivers/hwmon/asus-ec-sensors.c
> +++ b/drivers/hwmon/asus-ec-sensors.c

[ ... ]

> @@ -1306,6 +1330,30 @@ static int asus_ec_bank_switch(u8 bank, u8 *old)
>  	return ec_write(ASUS_EC_BANK_REGISTER, bank);
>  }
> =20
> +static int asus_ec_prepare_ext_fans(struct ec_sensors_data *ec)
> +{
> +	u8 enabled, channels;
> +	int status;
> +
> +	status =3D ec_read(ASUS_EC_EXT_FAN_ENABLE_REGISTER, &enabled);
> +	if (status)
> +		return status;
> +	if (ec->ext_fan_initialized && (enabled & BIT(7)))
> +		return 0;
> +
> +	status =3D ec_write(ASUS_EC_EXT_FAN_ENABLE_REGISTER, enabled | BIT(7));
> +	if (status)
> +		return status;
> +	status =3D ec_read(ASUS_EC_EXT_FAN_CHANNEL_REGISTER, &channels);
> +	if (status)
> +		return status;
> +	status =3D ec_write(ASUS_EC_EXT_FAN_CHANNEL_REGISTER,
> +			  channels | GENMASK(2, 0));
> +	if (!status)
> +		ec->ext_fan_initialized =3D true;
> +	return status;
> +}

[Severity: Medium]
Can a transient failure when accessing ASUS_EC_EXT_FAN_CHANNEL_REGISTER
after a lost latch leave the extension fan channels unconfigured on all
later polls?

Once the first poll sets ec->ext_fan_initialized =3D true, a later lost lat=
ch
clears BIT(7) in ASUS_EC_EXT_FAN_ENABLE_REGISTER without clearing
ec->ext_fan_initialized.  If re-enabling BIT(7) in
ASUS_EC_EXT_FAN_ENABLE_REGISTER succeeds on recovery, but reading or
writing ASUS_EC_EXT_FAN_CHANNEL_REGISTER fails, both
ec->ext_fan_initialized and BIT(7) remain set.  Subsequent calls to
asus_ec_prepare_ext_fans() will then take the early return and skip
restoring GENMASK(2, 0) in ASUS_EC_EXT_FAN_CHANNEL_REGISTER.

Clearing ec->ext_fan_initialized =3D false before writing
ASUS_EC_EXT_FAN_ENABLE_REGISTER would ensure recovery retries the full
sequence.

[ ... ]

> @@ -1503,8 +1557,11 @@ static int asus_ec_hwmon_read(struct device *dev, =
enum hwmon_sensor_types type,
>  		return ret;
> =20
>  	sensor_info =3D get_sensor_info(state, sidx);
> +	ec_sensor =3D get_ec_sensor_type(state, sidx);
> +	if (state->ext_fan_enabled && ec_sensor >=3D ec_sensor_fan_ext_1 &&
> +	    ec_sensor <=3D ec_sensor_fan_ext_3 && value < ASUS_EC_EXT_FAN_RPM_M=
IN)
> +		value =3D 0;

[Severity: Low]
This isn't a bug, but neither the commit message nor a comment explains why
extension fan readings below ASUS_EC_EXT_FAN_RPM_MIN (0xa5) are clamped to
0, and the commit message does not mention the enable_ext_fan module
parameter used to opt in.

[ ... ]

> @@ -1745,6 +1808,9 @@ module_exit(asus_ec_exit);
>  module_param_named(mutex_path, mutex_path_override, charp, 0);
>  MODULE_PARM_DESC(mutex_path,
>  		 "Override ACPI mutex path used to guard access to hardware");
> +module_param(enable_ext_fan, bool, 0);
> +MODULE_PARM_DESC(enable_ext_fan,
> +		 "Enable Fan Extension Card sensors on ROG MAXIMUS XI HERO");

[Severity: Low]
Should the new enable_ext_fan module parameter also be documented under the
Module Parameters section in Documentation/hwmon/asus_ec_sensors.rst?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128191225.2990=
-1-jdenheijer74@gmail.com?part=3D2
