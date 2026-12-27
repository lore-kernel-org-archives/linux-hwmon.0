Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798409461;
	b=TRIsjS9o4DsFsFt20AhWwA7a4SxHPIO6KnulvmbThsUH5FLTqid1nkavhaV3x4it9KeU
	 5XavjPG0WFQ7EFC1IOV6964Ugz6ENBndAG39HQgnzqZMThimrkuP9XMZOvl4k6hCxkBUT
	 q+g42KsgJyKvE0V/Te0rIzvMQLZ673rGwzAhe4LFpITnOALx77upSzDfOsA1nw9yS4nJf
	 PR6wvDtdapOmLHtAOVEyiR4rlX1oveGEHbDahraU8YFOmr2bbbD7dYO8djakIb16il07x
	 x4c1Ce0cMWGt61iTAQy75668pAAhqlGRYp1ra+0VNgkPZEtznDWFCeWKN8gAmI8itEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798409461;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P1bMfYNKPTDC5KW4482MmH1FvASMuiURj7HjdNbP3VI=;
	b=gQykNaezAVm7ZQy28Dh7XsW85G4Hc+6ywP4daSiX0xkWWAYnLkKSIChSHKoQ35riPw8E
	 MsjBnS1ZDqYilLyXFhhLidM2jucRiiE4sRzOrjtG0rfw9eRMYDkYp3x5BeuUczmiD5MaL
	 zcUc5lNnxZhYtS9eAJJqnGH/c38+0r/BV/vNxZ/CxRd4DRKeHNRBtYI4KWMo9FEDlMg5r
	 Gw/lVp+rvSm5eMGuV6W+9NuWkzYUx02oTPc9RPKcwaBlaUIskszPLRoH+DCakDt9QxYs/
	 95Ty4TkFaok42XY8O/WpCuPHE69kNy5mEoABKKaQjvUiYZB8FFgpr9pGuWYonyWyWYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ig30a4is;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD2E606A31F
	for <linux-hwmon@vger.kernel.org>; Sun, 27 Dec 2026 22:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ig30a4is
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4455D1F000DA;
	Sun, 27 Dec 2026 22:11:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798409461;
	bh=P1bMfYNKPTDC5KW4482MmH1FvASMuiURj7HjdNbP3VI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ig30a4isjfRHB4HnqF1WXOwmHfwOmSzkKKmQ49lyR1un3u65hcipa/2w8cGSf2it3
	 sZqKM9OnDbGWF+0Kvwm7DFRMbV/B4Q+M/7hG2Pz5r6n5rwNYtrr4b47/V9eBV+v5EG
	 BtcJEG9rwjJ3l8dD7fofaeCkqeYpMsVGLXve5uYZMFd1U7k/n1gVDhvNnDDJ/vTGDV
	 pl56FiW27MvkL3RPFeQ767x5a1zV+2hDy8NeES8+YAAMeFu1T1aY0OG0+kfUVb84py
	 FOHmDdkoBg2PJHWwtgtA5B1x6L0BCeOZhi+3TdhOPccY0CXNCagyRfOYiz1no253RF
	 vyWlaLx7WnETg==
Message-ID: <sashiko-outbox-289822@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/9] hwmon: (thmc50) Convert to
 hwmon_device_register_with_info()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Darren Horrocks" <killallthehumans@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261227220236.12980-6-killallthehumans@gmail.com>
References: <20261227220236.12980-1-killallthehumans@gmail.com>
 <20261227220236.12980-6-killallthehumans@gmail.com>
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
Date: Sun, 27 Dec 2026 22:11:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] hwmon: (thmc50) thmc50_read() refreshes I2C and clears alarms
  on pwm1_mode
- [Medium] hwmon: (thmc50) failed SMBus writes poison cached limits and
  pwm1
--

commit 962b42ef32451d06bbdb35953928619bd6177dd0
Author: Darren Horrocks <killallthehumans@gmail.com>

hwmon: (thmc50) Convert to hwmon_device_register_with_info()

This commit converts the thmc50 driver to register its sysfs attributes
with devm_hwmon_device_register_with_info(), drops the driver-private
update_lock in favor of hwmon core serialization, and propagates SMBus
write errors to userspace.

> diff --git a/drivers/hwmon/thmc50.c b/drivers/hwmon/thmc50.c
> index 7abedc30edc0c..d4806e6273640 100644
> --- a/drivers/hwmon/thmc50.c
> +++ b/drivers/hwmon/thmc50.c

[ ... ]

> @@ -73,235 +68,206 @@ struct thmc50_data {

[ ... ]

> +static int thmc50_read(struct device *dev, enum hwmon_sensor_types type,
> +		       u32 attr, int channel, long *val)
> +{
> +	struct thmc50_data *data =3D dev_get_drvdata(dev);

[ ... ]

> +	thmc50_update_device(data);
> +
> +	switch (type) {

[ ... ]

> +	case hwmon_pwm:
> +		switch (attr) {
> +		case hwmon_pwm_input:
> +			*val =3D data->analog_out;
> +			return 0;
> +		case hwmon_pwm_mode:
> +			/* There is only one PWM mode =3D DC */
> +			*val =3D 0;
> +			return 0;
> +		default:
> +			return -EOPNOTSUPP;
>  		}

[Severity: Medium]
Does calling thmc50_update_device() unconditionally here regress pwm1_mode
reads by triggering SMBus I/O and clearing latched alarms?

Previously pwm_mode_show() returned 0 without touching the chip.  Now
reading pwm1_mode when the cache is stale refreshes all registers under
hwdev->lock, including clear-on-read THMC50_REG_INTR, which can clear
latched alarms before any temp*_alarm attribute is read.

Handling hwmon_pwm_mode before calling thmc50_update_device() would
preserve the previous behavior.

[ ... ]

> +static int thmc50_write_pwm(struct thmc50_data *data, long val)
>  {

[ ... ]

> +	data->analog_out =3D clamp_val(val, 0, 255);
> +	ret =3D i2c_smbus_write_byte_data(client, THMC50_REG_ANALOG_OUT,
> +					data->analog_out);
> +	if (ret < 0)
> +		return ret;

[ ... ]

> +static int thmc50_write(struct device *dev, enum hwmon_sensor_types type,
> +			u32 attr, int channel, long val)
>  {

[ ... ]

> +	case hwmon_temp:
> +		val =3D clamp_val(val / 1000, -128, 127);
> +		switch (attr) {
> +		case hwmon_temp_min:
> +			data->temp_min[channel] =3D val;
> +			return i2c_smbus_write_byte_data(client,
> +							 THMC50_REG_TEMP_MIN[channel],
> +							 data->temp_min[channel]);
> +		case hwmon_temp_max:
> +			data->temp_max[channel] =3D val;
> +			return i2c_smbus_write_byte_data(client,
> +							 THMC50_REG_TEMP_MAX[channel],
> +							 data->temp_max[channel]);

[Severity: Medium]
Can a failed SMBus write leave unwritten values cached in
data->analog_out, data->temp_min[], or data->temp_max[]?

Each write path overwrites the cached field before checking whether
i2c_smbus_write_byte_data() succeeded, while leaving data->valid set.
When a write fails, userspace receives the error, but subsequent reads
within the cache timeout report the rejected value as if it took effect.

Updating the cached field only after the SMBus write succeeds (or
clearing data->valid on error) would keep the cache consistent with the
chip.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227220236.1298=
0-1-killallthehumans@gmail.com?part=3D5
