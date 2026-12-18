Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620260;
	b=sZEBaeEKCDV3XOdC0P0qbRrZxqYyeXCBiU7QlYnKFWOwMIZlaM7B/FNDtJHUkHDIl+nh
	 HfVsUxT0VU9QwbcE57ZBWIlmbXuttGhlmXT4sbo3mmr1PUeyyEb3UTvHMO8SAPbt7iyC1
	 5iPTmVjklK0OlLNmKSuS7C2vrj25c4FAz4pUYg10adq7rGOekk4yii6mkRrf1cLP3qIy2
	 wqpAyZohbz1osnmGx3nLZvCUiH7zxXj23hE2G8s2vUlJXTNS11kXgNCIFGXVLKDi3CjdM
	 kej6u4acDsPObHKLNy2/Fnp0f/fwJP+4ZLG7f+iXVHe81PAD0MIYamlyJ9vKZGO4DWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620260;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=T9xrr5kRcyLiRaNq+sL3tYtYNr702P6CcCdkt8UHqMc=;
	b=Hq25vc+G/pFMOtzyk6iEn9GZHvQQyyZ2c/GSZbEI2yNZrKDElI0JbE5EEtRmHneEfARs
	 gtZt0vc+wbjJlcI6KEvYt9iglrtumKNp2i27zK5mxD+A2TflKmMA0+gW221XRExXr9k6Y
	 c1FrSPfpdtE/wKyTp/Z6bO5A0Ul5VhZR1wQkTCyYSfwJPgwQ9aUcxcmXR1V1JPXVcq8Rq
	 WVyDlaHoC7l70Ha+2lbzmeXGGjES2s0z9J4ZlWO2KnDxx3qS8zGfh6RzbfyeSx1m8PqB9
	 ID3iMJCbmaJ2CSoCK8VwiJ0j81IEDmoeQbO8zQpfITZ2xZ28Y0KrGlfrhTYyvf1YFSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lpDmXrJT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39FD7606A32D
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 18:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lpDmXrJT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3C721F000D9;
	Fri, 18 Dec 2026 18:57:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797620259;
	bh=T9xrr5kRcyLiRaNq+sL3tYtYNr702P6CcCdkt8UHqMc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=lpDmXrJTS58q7Zc0WA9V4PZVELjODdV3Gsy7zq8zhjnpRHFO89WN8Qj/KmTn9Ck9O
	 3XjjmZZ+eRRCg1ASB6iKN0ZcEmDZTTTG+9OXFOn1IppA4ofz22FC2hsylLBLTb60cv
	 MY2HRenvhOSDZS/RMBKWh6aWcQEkeejpkouAtSQDdu+S5j3lSPSA8g5H11BXnGjP6z
	 ztODuwin4MT/mvRZBSxTKzOJEXQFlFWCqkeRdYBQ3l7yo8m8WgeKgwLk5eF3aQFbcx
	 NFXwzj3Lm2fJspxRflX+8e7wvFTvZgfrXMR8UXxcTylKaSlfJk+p5Bq91hc6WGZYQ6
	 n1qMxZrrYeKwQ==
Message-ID: <sashiko-outbox-278462@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC/RFT PATCH 1/3] hwmon: (core) Add hwmon_has_chip_config()
 and decouple HWMON_C_PEC from OF/read
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guenter Roeck" <linux@roeck-us.net>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261218184630.3957362-2-linux@roeck-us.net>
References: <20261218184630.3957362-1-linux@roeck-us.net>
 <20261218184630.3957362-2-linux@roeck-us.net>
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
Date: Fri, 18 Dec 2026 18:57:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] hwmon: __hwmon_device_register() breaks max31827 and non-OF
  lm90 when I2C=3Dm
- [Medium] hwmon: activating HWMON_C_PEC for max31827 breaks writes on
  I2C_FUNC_I2C
--

commit 7236cec364d1f48e19585fe6de84ef11ede55bb7
Author: Guenter Roeck <linux@roeck-us.net>

hwmon: (core) Add hwmon_has_chip_config() and decouple HWMON_C_PEC from OF/=
read

This commit adds hwmon_has_chip_config() to scan all hwmon_chip entries
for configuration flags and drops the hdev->of_node and chip->ops->read
checks before registering PEC support.

> diff --git a/drivers/hwmon/hwmon.c b/drivers/hwmon/hwmon.c
> index 8ada16c61c465..7131b96b4b7c0 100644
> --- a/drivers/hwmon/hwmon.c
> +++ b/drivers/hwmon/hwmon.c

[ ... ]

> @@ -1011,11 +1027,9 @@ __hwmon_device_register(struct device *dev, const =
char *name, void *drvdata,
> =20
>  	INIT_LIST_HEAD(&hwdev->tzdata);
> =20
> -	if (hdev->of_node && chip && chip->ops->read &&
> -	    chip->info[0]->type =3D=3D hwmon_chip) {
> -		u32 config =3D chip->info[0]->config[0];
> -
> -		if (config & HWMON_C_REGISTER_TZ) {
> +	if (chip) {
> +		if (hdev->of_node && chip->ops->read &&
> +		    hwmon_has_chip_config(chip, HWMON_C_REGISTER_TZ)) {
>  			err =3D hwmon_thermal_register_sensors(hdev);
>  			if (err) {
>  				device_unregister(hdev);
> @@ -1026,7 +1040,7 @@ __hwmon_device_register(struct device *dev, const c=
har *name, void *drvdata,
>  				goto ida_remove;
>  			}
>  		}
> -		if (config & HWMON_C_PEC) {
> +		if (hwmon_has_chip_config(chip, HWMON_C_PEC)) {
>  			err =3D hwmon_pec_register(hdev);
>  			if (err) {
>  				device_unregister(hdev);

[Severity: High]
Can this break probing for max31827 and non-OF lm90 devices when
CONFIG_HWMON=3Dy and CONFIG_I2C=3Dm?

With CONFIG_HWMON built-in and CONFIG_I2C modular,
IS_REACHABLE(CONFIG_I2C) is false, so hwmon_pec_register() uses the
fallback stub that unconditionally returns -EINVAL.

Previously, max31827 (which puts hwmon_chip at max31827_info[1]) and
non-OF lm90 devices (such as x86/ACPI systems where hdev->of_node is
NULL) skipped hwmon_pec_register().  Now __hwmon_device_register() calls
it, gets -EINVAL, and fails probe, leaving the sensors unavailable.

Returning 0 from the stub when IS_ENABLED(CONFIG_I2C) is true would omit
the optional pec attribute without failing registration.

[Severity: Medium]
Does exposing HWMON_C_PEC for max31827 break writes on adapters that
support I2C_FUNC_I2C?

Because max31827_info places hwmon_chip at index 1, this newly exposes
the pec sysfs attribute on adapters advertising I2C_FUNC_SMBUS_PEC.
However, max31827_probe() uses devm_regmap_init_i2c(), where
regmap_get_i2c_bus() prefers raw regmap_i2c on I2C_FUNC_I2C adapters.

Raw transfers via i2c_transfer_buffer_flags() ignore I2C_CLIENT_PEC and
never send PEC bytes.  Writing 1 to pec sets PEC_EN in the hardware
register via max31827_write(), so subsequent writes (including writing 0
to disable pec) are rejected by the chip until reset or power cycle.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218184630.3957=
362-1-linux@roeck-us.net?part=3D1
