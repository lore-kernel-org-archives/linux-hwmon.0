Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798385414;
	b=ryhfMgYhTL9ebeBhG2kZUQCMVww27KKcxviW57YCi4Y7rj4hoVIApghaL/hR1lgcwpso
	 gzPZ0EEdmv+lEEG8gkg5TCdF9lzaBY7LR5FcqurlvPY+M4F1ErXacA+KBUtho6GjRRR8f
	 JV6jz6ObHLqrzN86vryX6jNMjMce6+kzWXBjF2xxNYgUFrRsv2Vj+5UCTIC0F5lqEDAHq
	 RgLy82k/+ayNZ0fwH6o3k9bB0jFvts47Yv1EhytjXE07mj7J1Ouy6otaRihG4viC7KZw8
	 Mev4VBeCsKCosnaw+qGpHvF+vHrDkLEyZq1W/nZiO9cHrYqklw4xyhqlj8ijfelRvJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798385414;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GYzhV+o3dsFQ7FRcG/q9l7SpPBL6bpfp+w1VTBuG9Rc=;
	b=t7yPCMZmV5WDSgCks/tP2hIBJ5v+BRXlxo3rwojoXo2qxflhWgHfpEkDqyUYSxHAfBiO
	 sTfLCgbe8FGAHE7Wo3tt/gQ8TR8gPMQhpnEhRpfF8tzUhi4jFR7ppqvIfdOkXOUn/b36S
	 IafzfV9S7mCZt+SaFZCmCSn9ac9zcDjynkow0ZopUeCAoreJ1b0q8XVCPatSk3c5iWQxH
	 MJuuozeQbk6X3yqfbNwDi26SYvBGig4wg0CkzfoekOk1Oh2zlPVMkd+UHdhmH0bz3iRLq
	 sI2zSG2e5DaCMFy3ry/NbOTsKRPhHEvEaOtyairSGGWyE7e43KxNfoFttZZWJzVIcJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e0/YVktU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD73606A31A
	for <linux-hwmon@vger.kernel.org>; Sun, 27 Dec 2026 15:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0/YVktU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E9D91F000DA;
	Sun, 27 Dec 2026 15:30:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798385414;
	bh=GYzhV+o3dsFQ7FRcG/q9l7SpPBL6bpfp+w1VTBuG9Rc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e0/YVktU1nPq/yUZgihauI/A2CEQ3RzURDLvT4zgYdo8Aoxg3A7qP64XJaFcaqcZH
	 jCojKhokNLRBHDBBDlPtG4FJK1BMTQ07YiMZZa83Q699cbeo3h/c+6IUmK2NwMcFHE
	 6GT0rh7OpIai3GTjBNQgLD1qiVSj6l4quZTNfffYZ9TOHKxPt/rW5Iva/GoyBlNwY0
	 CH8jM4y7voKcbwfPirIAe0FVXluy570dOBMzALcPF4rIq1sy7UQjpMSy/4dzbiHeUV
	 d7Rnz6hGLUJQ2p9HJFu1TPCgj7xnTo+lZ+rLmzXC8bgHNNRaPVJ/pJBSBzK7cLNmsA
	 DbiKh/tE6gIsQ==
Message-ID: <sashiko-outbox-289644@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] platform/lenovo: ideapad-laptop: Support WMI
 keyboard backlight OSD events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peter Favrholdt" <linux@how.dk>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261227-lenovo-arm64-83sr-v1-6-8e873b6646fc@how.dk>
References: <20261227-lenovo-arm64-83sr-v1-0-8e873b6646fc@how.dk>
 <20261227-lenovo-arm64-83sr-v1-6-8e873b6646fc@how.dk>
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
Date: Sun, 27 Dec 2026 15:30:13 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] platform/lenovo: no-op kbd_bl writes and guessed Auto desync
  LED trigger
- [Medium] platform/lenovo: ungated WMI 0x40..0x43 handling in
  ideapad_wmi_notify()
- [Medium] platform/lenovo: unused WMI kbd_bl symbols break
  CONFIG_ACPI_WMI=3Dn build
- [Low] platform/lenovo: data race on last_hw_brightness in kbd_bl
  getter
--

commit 2a9f5bc7c0d74381fa5b823a3347e5c53eafd6f4
Author: Peter Favrholdt <linux@how.dk>

platform/lenovo: ideapad-laptop: Support WMI keyboard backlight OSD events

This commit registers a platform::kbd_backlight LED device on DMI-matched
models that report keyboard backlight transitions over WMI without ACPI
read/write methods, treating software writes as no-ops and forwarding WMI
events 0x40..0x43 as hardware brightness change notifications.

> diff --git a/drivers/platform/lenovo/ideapad-laptop.c b/drivers/platform/=
lenovo/ideapad-laptop.c
> index 89170c6b701b7..3546d602f676d 100644
> --- a/drivers/platform/lenovo/ideapad-laptop.c
> +++ b/drivers/platform/lenovo/ideapad-laptop.c

[ ... ]

> @@ -1903,6 +1904,9 @@ static int ideapad_kbd_bl_brightness_parse(struct i=
deapad_private *priv, unsigne
> =20
>  static int ideapad_kbd_bl_hw_brightness_get(struct ideapad_private *priv)
>  {
> +	if (priv->features.kbd_bl_wmi_osd)
> +		return priv->kbd_bl.last_hw_brightness;
> +
>  	return ideapad_kbd_bl_kblc(priv, KBD_BL_OP_GET_BRIGHTNESS, 0);
>  }

[Severity: Low]
Can this unlocked read of priv->kbd_bl.last_hw_brightness cause a data race
with ideapad_kbd_bl_wmi_notify()?

When userspace reads brightness, brightness_show() reaches
ideapad_kbd_bl_hw_brightness_get() without holding priv->kbd_bl.mutex,
while a concurrent WMI notification updates last_hw_brightness under that
mutex:

CPU0                                CPU1
brightness_show()                   ideapad_wmi_notify()
  ...                                 ideapad_kbd_bl_wmi_notify()
  ideapad_kbd_bl_hw_brightness_get()    guard(mutex)(&priv->kbd_bl.mutex)
    return last_hw_brightness           last_hw_brightness =3D hw_brightness
      <-- data race

ideapad_kbd_bl_hw_brightness_get() cannot take priv->kbd_bl.mutex directly
because ideapad_kbd_bl_notify() calls it with the mutex already held.
Acquiring the mutex in ideapad_kbd_bl_brightness_get() or using
READ_ONCE()/WRITE_ONCE() would avoid the race.

> @@ -1928,6 +1932,9 @@ static int ideapad_kbd_bl_hw_brightness_set(struct =
ideapad_private *priv,
>  {
>  	int ret;
> =20
> +	if (priv->features.kbd_bl_wmi_osd)
> +		return 0;
> +
>  	guard(mutex)(&priv->kbd_bl.mutex);
> =20
>  	ret =3D ideapad_kbd_bl_kblc(priv, KBD_BL_OP_SET_BRIGHTNESS, hw_brightne=
ss);

[Severity: Medium]
Does returning 0 as a no-op here desynchronize the LED trigger state from
priv->kbd_bl.last_hw_brightness?

ideapad_check_features() assumes KBD_BL_AUTO_MODE_HW_BRIGHTNESS at probe
without hardware readback, attaching ideapad-auto as default_trigger.  When
systemd-backlight writes a brightness at boot, brightness_store() detaches
ideapad-auto before calling this no-op setter.

That leaves the trigger as none while last_hw_brightness stays at
KBD_BL_AUTO_MODE_HW_BRIGHTNESS.  Reads of brightness then return 0, and
pressing Fn+Space to enter Auto (0x43) is dropped by the
last_hw_brightness =3D=3D hw_brightness check in ideapad_kbd_bl_wmi_notify(=
).

If the EC boots in Off, Low, or High, the assumed ideapad-auto trigger also
makes brightness_show() return -ENODATA and drops the first Auto event.
Conversely, writing ideapad-auto to trigger in manual mode succeeds as a
no-op and leaves the trigger stuck across manual Fn+Space transitions.

[ ... ]

> +static void ideapad_kbd_bl_wmi_notify(struct ideapad_private *priv,
> +				      unsigned int hw_brightness)

[ ... ]

> +static const struct dmi_system_id kbd_bl_wmi_osd_dmi_table[] =3D {

[Severity: Medium]
Will ideapad_kbd_bl_wmi_notify() and kbd_bl_wmi_osd_dmi_table cause
unused-symbol warnings when CONFIG_ACPI_WMI=3Dn?

IDEAPAD_LAPTOP allows ACPI_WMI=3Dn in Kconfig, and both symbols are only
referenced inside #if IS_ENABLED(CONFIG_ACPI_WMI) blocks.  With
CONFIG_WERROR=3Dy this breaks the build unless they are guarded by the same
preprocessor check.

[ ... ]

> @@ -2814,6 +2862,12 @@ static void ideapad_wmi_notify(struct wmi_device *=
wdev, union acpi_object *data)
>  		if (data->integer.value =3D=3D 0x02 || data->integer.value =3D=3D 0x03)
>  			ideapad_fn_lock_led_notify(priv, data->integer.value =3D=3D 0x02);
> =20
> +		/* 0x40..0x43 keyboard backlight OSD (Off / Low / High / Auto) */
> +		if (data->integer.value >=3D 0x40 && data->integer.value <=3D 0x43) {
> +			ideapad_kbd_bl_wmi_notify(priv, data->integer.value - 0x40);
> +			break;
> +		}
> +
>  		ideapad_input_report(priv,
>  				     data->integer.value | IDEAPAD_WMI_KEY);

[Severity: Medium]
Should this check priv->features.kbd_bl_wmi_osd before consuming WMI events
0x40..0x43?

GUID 8FC0DE0C-B4E4-43FD-B0F3-8871711C1294 is shared by other IdeaPad, Yoga,
and Legion laptops.  On models that manage the keyboard backlight via ACPI
KBLC or HALS/SALS, this overwrites last_hw_brightness from the WMI payload,
can emit spurious unknown-value warnings, and can suppress later ACPI
backlight notifications.

On other models without kbd_bl_wmi_osd, the unconditional break also
prevents ideapad_input_report() from reporting those scancodes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-lenovo-arm=
64-83sr-v1-1-8e873b6646fc@how.dk?part=3D6
