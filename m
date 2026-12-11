Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021909;
	b=HEtbIs4DJA0H24ap7u6eeAQK8fLvrcch+m6Vqsjq1xCtKPYV0nSw3TCSGfi8Cbx3TJFj
	 H2tGA3/co+HTPzW2+yhX1CSrQnFJKvULNWptM1lsHHiauYsQkWNEyOTy1haAQskpB0/TN
	 ObGaDn+Mo4Xzif5v8V4xGiYZY4733FJz9rN3AKBWhwb8WkuHhc6P4y/NbMbUYe/qEZ+/e
	 FbXVxJdIX56M6Kchqvvo2xCdnLW5k2f4DybipR70Tk7nfmUrqTf7CWtImF5mzihNl46Cw
	 2UTFQkjBRMsuJKzgXTtC2Ab2f1H7HPWcfcx8bGekhlrhmGy+ACpCkkuDvdmGVoEhIVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021909;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AGcVV2zhzvu7ordVFejLjiPPeOx169FbslEznZ/Voks=;
	b=M9oIQebGyA8OBK3jHxyYv0gMmbuasPmrimYVh3nJAfN5Z9n3RU8iCwqOC8/aLHZNJmhm
	 DlPrBVoz/qphNLzm8eRj8M0LfS37rXb2zyo8x+1Tn86LV4890RaR9j9/jD0y3ao0gwVTe
	 jXdm+rfIIdyX1D3x8nis3C5ugit5qSIFwYOJ4BJ79F++QehfhrZJPazEEpg9CjyUicvE0
	 /5YaTqFUt9255RcQINPMJIJLpQZ16PzUj54emaYKixJq0fu2cEWrTsc5WbqK1ffHVovil
	 He9ngvOPFYbdn6ifKCch7NEoyEfDj+G02dcypGxzPvTlxAkCsdeZgBztv5d0VEpwNsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I47pBrgW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5185E606A327
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 20:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I47pBrgW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12B761F01562;
	Fri, 11 Dec 2026 20:45:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021909;
	bh=AGcVV2zhzvu7ordVFejLjiPPeOx169FbslEznZ/Voks=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I47pBrgWA7+JOMyC2jeAVFOVdt2DAuZ7FhdniW79djRDE6U5+/0LdUrJP2TZyy9sD
	 DtqYkNZfufeHsyArWqCE7uJGy1vnYgHQZPR8Tt+d7hCK6/LZQU90BTt5zjN5ZPsBxP
	 KJMlmslR4tzthx7rvY0+zePnoZo6G+WDKmiocQeOYtDWzIoBBybj3oBtwf2E5kJAZZ
	 rvBpjTVf6oExHh9xFxpkglhoyEhUISFl6gRLOFaMzCacFoQKsWQX9WR7o/xaHU+a7P
	 3+Cf/4LnyIi34Y/75p03h4eCj83NJoypqYSnGQlpjef1OTWUHJEibRk/XJxKxGYd5T
	 bLpXirJeR+TdA==
Message-ID: <sashiko-outbox-264572@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/5] platform/x86: huawei-wmi: add keyboard backlight
 LED and timeout
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Yakovlev" <mfthesun@vivaldi.net>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261211201436.79072-3-mfthesun@vivaldi.net>
References: <20261210184549.20798-1-mfthesun@vivaldi.net>
 <20261211201436.79072-1-mfthesun@vivaldi.net>
 <20261211201436.79072-3-mfthesun@vivaldi.net>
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
Date: Fri, 11 Dec 2026 20:45:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] platform/x86: huawei-wmi: huawei_wmi_suspend() races with kbd
  LED work
--

commit fe9b01bd47acadb2b089c4ce3505535790dab904
Author: Denis Yakovlev <mfthesun@vivaldi.net>

platform/x86: huawei-wmi: add keyboard backlight LED and timeout

This commit registers a platform::kbd_backlight LED class device with an
optional stop_timeout sysfs attribute for HONOR MagicBook laptops, and
adds suspend/resume callbacks to preserve the raw EC backlight mode.

> diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/hua=
wei-wmi.c
> index 6671bdca1d0d3..809f03a98cd73 100644
> --- a/drivers/platform/x86/huawei-wmi.c
> +++ b/drivers/platform/x86/huawei-wmi.c

[ ... ]

> @@ -944,9 +1213,38 @@ static void huawei_wmi_remove(struct platform_devic=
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
> +	err =3D huawei_wmi_kbd_mode_get(&huawei->kbd_saved_mode);
> +	if (err)
> +		return err;
> +
> +	return huawei_wmi_kbd_mode_set(HWMI_KBD_MODE_OFF);
> +}
> +
> +static int huawei_wmi_resume(struct device *dev)
> +{
> +	struct huawei_wmi *huawei =3D dev_get_drvdata(dev);
> +
> +	if (!huawei->kbd_available)
> +		return 0;
> +
> +	return huawei_wmi_kbd_mode_set(huawei->kbd_saved_mode);
> +}

[Severity: Medium]
Can huawei_wmi_suspend() race with pending or newly queued
kbd_cdev.set_brightness_work?

Because huawei_wmi_kbd_led_setup() omits LED_CORE_SUSPENDRESUME,
led_suspend() does not set LED_SUSPENDED or flush set_brightness_work.
With brightness_set_blocking, updates run on leds_wq (which is not
WQ_FREEZABLE) and can still execute during suspend:

CPU0 (suspend)                    kworker (leds_wq)
huawei_wmi_suspend()
  huawei_wmi_kbd_mode_get()
  huawei_wmi_kbd_mode_set(HWMI_KBD_MODE_OFF)
                                  set_brightness_delayed()
                                    huawei_wmi_kbd_led_set()
                                      huawei_wmi_kbd_mode_set(...)
                                        <-- turns LED back on

If a brightness update is queued right before suspend or by an active
LED trigger during suspend, kbd_saved_mode can capture a stale EC mode,
the backlight can be turned back on while suspended, and
huawei_wmi_cmd() can run WMI/ACPI evaluations while the EC suspends.

Setting LED_SUSPENDED on kbd_cdev.flags and flushing
kbd_cdev.set_brightness_work before reading and turning off the mode in
huawei_wmi_suspend() (and clearing LED_SUSPENDED on error or after
restoring the mode in huawei_wmi_resume()) would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211201436.7907=
2-1-mfthesun@vivaldi.net?part=3D2
