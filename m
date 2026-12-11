Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797030094;
	b=2Imqli69remw3yqNzJox0Uej2+l17xZfGlaNO256/m7rNhdQmoG4A6KGcxgO7YJdeqtY
	 +h5rGXbAS8c6fHvftjUyJodN4ee9W/zRYmrPY0wxWhcceOkISb8bm9JzdctxGVc4fZCa2
	 fUCplDOMYNBi+TERJPCHExEenM2hPG1MKc3ME0N6WeL4jZQp3r17mGzS/h8viVJvcbiBF
	 IgWL2RpUPxO54pazfushhtKrin0PXVUTCZASYg5FRb188SHqJA5Wy4+sAjI+KeuEUNz/E
	 EToG0Qk/PTTLYEta2vT/earo8pn0ozqkio6mV1vLlKfo7eLllnqwnD+Jif3zFclHFnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030094;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pqYcKphaBcm42LeoNwG7L6CR6+BOsRjdA8xVW6L0UQ4=;
	b=iR+7mPcEiiPlPDKwbUIrknW3xP+5rvJ3eu3ImzCyI82UdMTI9urRSAp12IlHzeusCVP+
	 aUAcWsrXmZTUDBUXQniaT+LerKqiABHV8lhvV+RO4+Ps40MmkGMB+UZbKjIvLHltoDKUl
	 6CMXg5jkAWSw/LVpCsGow+Pm6dLnbzOlf7ngcAmECR3fhce+5HfkS/Kd5cW/CAMbLoFMD
	 ebri4bFKOsrXQ2NvHY2eZxepbd4wQwFWh5hH5SDt13Y1Ni+qnGSbQD3woBhWelCR1NV3D
	 IwBYOmbLo4NxS6sFEjCqyfVEIbFGJH9GGTIWLPnbJVfav+KDQclYs1ZlSHXmB4kszMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UCnhWUnV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79267606A31A
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 23:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UCnhWUnV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 414D01F01562;
	Fri, 11 Dec 2026 23:01:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797030094;
	bh=pqYcKphaBcm42LeoNwG7L6CR6+BOsRjdA8xVW6L0UQ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UCnhWUnVjLBmDdHE4YXts6XW6KTO5ZA8+aBEazRpf7r49IYxoIHqSBXkgZcnEj7Lh
	 3AC6mNakrblJOIUFrvLEYDilsb8CeXe25yE056LQnOWorhAkL/nMPD7qK71Aak9jtg
	 14d4/cnIXra0mfWjHDM5D8/ZK57qc1XZAkF9VRvC5XbQOUZ9e3WjtKZ4M9B0FdM8Vt
	 GMn4FHshg8D8Wb/M2y0I8EyrpyPKNASz/p5kDn4oLI3NykYfVhIEb7C0g2+RikOb1m
	 kaJSlByzJQj89VpX50LburtM8VTF+OapEipilR1yLB9oxeKG99eWbDdOc7j3YWsFnx
	 e9q/6udxGspOg==
Message-ID: <sashiko-outbox-264715@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/4] platform/x86: huawei-wmi: add keyboard backlight
 LED and timeout
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Yakovlev" <mfthesun@vivaldi.net>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261211223404.113450-3-mfthesun@vivaldi.net>
References: <20261211201436.79072-1-mfthesun@vivaldi.net>
 <20261211223404.113450-1-mfthesun@vivaldi.net>
 <20261211223404.113450-3-mfthesun@vivaldi.net>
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
Date: Fri, 11 Dec 2026 23:01:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] platform/x86: huawei-wmi: private LED core mutation and PM
  suspend race
--

commit 6abf5fb3c8db5626dcbcbe6bb988b1e3987abe63
Author: Denis Yakovlev <mfthesun@vivaldi.net>

platform/x86: huawei-wmi: add keyboard backlight LED and timeout

This commit adds keyboard backlight LED class support with an optional
stop_timeout sysfs attribute and suspend/resume handling for HONOR
MagicBook laptops.

> diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/hua=
wei-wmi.c
> index 6671bdca1d0d3..8a58266289ebb 100644
> --- a/drivers/platform/x86/huawei-wmi.c
> +++ b/drivers/platform/x86/huawei-wmi.c

[ ... ]

> @@ -944,9 +1213,47 @@ static void huawei_wmi_remove(struct platform_devic=
e *pdev)
>  	}
>  }
> =20
> +static int huawei_wmi_suspend(struct device *dev)
> +{
> +	struct huawei_wmi *huawei =3D dev_get_drvdata(dev);
> +	int err;
> +
> +	if (!huawei->kbd_available)
> +		return 0;
> +
> +	huawei->kbd_cdev.flags |=3D LED_SUSPENDED;
> +	flush_work(&huawei->kbd_cdev.set_brightness_work);
> +
> +	err =3D huawei_wmi_kbd_mode_get(&huawei->kbd_saved_mode);
> +	if (!err)
> +		err =3D huawei_wmi_kbd_mode_set(HWMI_KBD_MODE_OFF);
> +	if (err)
> +		huawei->kbd_cdev.flags &=3D ~LED_SUSPENDED;
> +
> +	return err;
> +}
> +
> +static int huawei_wmi_resume(struct device *dev)
> +{
> +	struct huawei_wmi *huawei =3D dev_get_drvdata(dev);
> +	int err;
> +
> +	if (!huawei->kbd_available)
> +		return 0;
> +
> +	err =3D huawei_wmi_kbd_mode_set(huawei->kbd_saved_mode);
> +	huawei->kbd_cdev.flags &=3D ~LED_SUSPENDED;
> +
> +	return err;
> +}

[Severity: Medium]
Is it safe to manipulate LED_SUSPENDED in kbd_cdev.flags and flush
kbd_cdev.set_brightness_work directly here, and can concurrent brightness
updates still race with huawei_wmi_suspend()?

LED_SUSPENDED and set_brightness_work are internal LED core fields owned by
led_classdev_suspend() and led_classdev_resume().  Because leds_wq is not
freezable and led_set_brightness_nosleep() checks LED_SUSPENDED locklessly,
a kernel LED trigger can queue set_brightness_work after flush_work():

CPU0                               CPU1
                                   led_set_brightness_nosleep()
                                     flags & LED_SUSPENDED is false
huawei_wmi_suspend()
  flags |=3D LED_SUSPENDED
  flush_work(&set_brightness_work)
  huawei_wmi_kbd_mode_get(...)
  huawei_wmi_kbd_mode_set(OFF)
                                     led_set_brightness_nopm()
                                       queue_work(&set_brightness_work)
                                   set_brightness_delayed()
                                     huawei_wmi_kbd_led_set()
                                       <-- turns backlight back on

huawei_wmi_kbd_led_set() shares no lock or suspend flag with
huawei_wmi_suspend(), so the queued work can race with saving
kbd_saved_mode or turn the backlight back on after HWMI_KBD_MODE_OFF.  With
software blinking active, led_set_brightness() skips the check altogether.

Also, while LED_SUSPENDED is set, led_set_brightness_nosleep() updates
kbd_cdev.brightness expecting led_classdev_resume() to apply it on resume.
Restoring kbd_saved_mode unconditionally in huawei_wmi_resume() drops those
updates and leaves kbd_cdev.brightness out of sync with hardware.

Guarding keyboard backlight access and suspend state with a driver-owned
mutex and flag checked in huawei_wmi_kbd_led_set() (and reconciled on
resume), or using the LED core suspend/resume interfaces, would avoid
touching struct led_classdev internals and close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211223404.1134=
50-1-mfthesun@vivaldi.net?part=3D2
