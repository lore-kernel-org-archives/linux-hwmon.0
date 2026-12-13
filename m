Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174921;
	b=THYYJfb4VlzQReY2/pJ4PM60KRD7gSZR6Mc7unG6lggR2suc6d4mhzQbYM12hzldLo9r
	 XMNk4C1Kqwn2G58UWH/7dKjrSUf/9S1MVcj55YwUFWZRXUmL/tHQchb9O+yaDbkUOVal2
	 ZmerSG1ovNRhdmIRUI/CncpJytaBkbh7pYEArg2TlJ+JXnZlzDy/XkA7zSbzOKEnpCvxX
	 a7YY/wt519rcxl5mWHiQ/C/4yz/xCGHMAv75M3IGv0M6Rfgj+ZttGORUriUViIAnD+nND
	 EnaLDGzu6mqagyWou+iJgl1VkQay4b2v+sf0U+gBrkm/FabTqv/Bk/Ii0YdkjWggWMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174921;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GKmdDzTrYhKsUyQr3omeNMKhFJOP+GTw26Ns4QRsml8=;
	b=D833KH4B5I/AIz9lJWldPIJkDKcKuYuMRCHAKC/ofDz+iuVkckOGO1gAKRRnWx2TwjpB
	 EpKBWD6+VrGSaLRTFa6rkXCNSBhnBqF6QfsNko4eA4VSMkyajMkkIf8dRck/qaRYdxoU5
	 4RozPL/vRnLmWneEfnO3+SWEmgb6q8VEYvCbDmLxxVgEw8EvSJxU5dNVjtJcqy57YjQW/
	 bREcH35jSd08vHMYLtvdhO9kDmSRc/g0YIcmJPD0VQBS7VGKrSKMU1Jv/JNIxUxKfNZ1U
	 ADuGHfS0drC9d4HwR+6XZCP/kMRJct31XT6MM7364CIDyXfO2m+578BAidmZC9nBXJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oz+XrMJJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16FF2606A327
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 15:15:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oz+XrMJJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D49311F00936;
	Sun, 13 Dec 2026 15:15:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797174920;
	bh=GKmdDzTrYhKsUyQr3omeNMKhFJOP+GTw26Ns4QRsml8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Oz+XrMJJuRu4zxFmQp/vAQqsaBW/BuMlURxQLmNaA3Bmpoh1mOd/PwelkLvIDQnwN
	 tzbeQibn2DIdW5S9vtsC8Apv/4aMNj1F5JvQyo8bK6Mcks8bPBkDZjZz6pgYutB3xZ
	 qzGyzr+xahJOigtu4QWAceazxngA4LmVODNwWG/Jo6vgKXCmCULGWqonUatVzunX9n
	 26iO1a9zooTqRLSFcA/U+KvW2SPKg/18jLX75ZzQaHDUoL8BFgUQ6YePXgCVdd7iRJ
	 DYPZW4fvyvEsGOvBPxsNhJvGsSc8N01wR9pjYRdoOn4efbO45nGlhRou1ddp1FcZse
	 DFFwwNVHfcDbQ==
Message-ID: <sashiko-outbox-266883@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7] hwmon: Add Razer PWM PC Fan Controller driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Victor Chernyakin" <chernyakin.victor.j@outlook.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <SN1PR12MB25285BEAE784C35DE6B4CBBBA5512@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB25285BEAE784C35DE6B4CBBBA5512@SN1PR12MB2528.namprd12.prod.outlook.com>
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
Date: Sun, 13 Dec 2026 15:15:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hwmon: razer_pwm_driver hooks private driver.pm bypassing HID
  PM callbacks
--

commit 255786791ec9c61907c92ac4019a9e1f71ab8d1e
Author: Victor Chernyakin <chernyakin.victor.j@outlook.com>

hwmon: Add Razer PWM PC Fan Controller driver

This commit adds a USB HID hwmon driver for the Razer PWM PC Fan
Controller, exposing fan RPM readings, PWM duty cycle controls, and
debugfs attributes for firmware version and serial number.

> diff --git a/drivers/hwmon/razer_pwm_pc_fan_controller.c b/drivers/hwmon/=
razer_pwm_pc_fan_controller.c
> new file mode 100644
> index 0000000000000..502c3b9a3da84
> --- /dev/null
> +++ b/drivers/hwmon/razer_pwm_pc_fan_controller.c
> @@ -0,0 +1,560 @@

[ ... ]

> +static struct hid_driver razer_pwm_driver =3D {
> +	.name =3D "razer_pwm_pc_fan_controller",
> +	.id_table =3D razer_pwm_table,
> +	.probe =3D razer_pwm_probe,
> +	.remove =3D razer_pwm_remove,
> +	.driver =3D {
> +		.pm =3D pm_sleep_ptr(&razer_pwm_pm_ops),
> +	},
> +};

[Severity: Medium]
Should razer_pwm_driver use struct hid_driver's public .resume and
.reset_resume callbacks instead of hooking the private .driver.pm field?

In include/linux/hid.h, struct device_driver driver is marked private and
HID drivers are expected to use .suspend, .resume, and .reset_resume.
Bypassing them skips usbhid's resume and hid_post_reset() gating.

If the controller is disconnected while suspended, usb_resume() turns
-ENODEV into 0, so device_resume() still calls razer_pwm_resume().  It
then sends HID feature reports for each 4-wire channel to a disconnected
device and marks cached_pwm_might_be_stale on failure.

Hooking .driver.pm also relies on hid_bus_type.pm remaining NULL, since
device_resume() only falls back to dev->driver->pm when dev->bus->pm is
unset; adding bus-level PM ops would silently shadow razer_pwm_resume().

Using hid_driver's .resume and .reset_resume callbacks (wrapped with
pm_ptr()) avoids both issues, as long as razer_pwm_resume() guards
against d->hwmon_dev not being registered yet during probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/SN1PR12MB25285BEAE7=
84C35DE6B4CBBBA5512@SN1PR12MB2528.namprd12.prod.outlook.com?part=3D1
