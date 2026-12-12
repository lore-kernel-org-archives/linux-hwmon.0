Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097034;
	b=co3owDcorZQbf0NXg5TeS8BynQfiVIjOL40kT6bPbYKs7wCURd0dHAcOAwPb77yN2fxT
	 qlFZNiQoyEQm9R1BZUgTHONaa7aFuaMdvYKjeKnIKVVbtHLOoyh0KKD9RQIcQR5Zjjhxw
	 tfHn9WMbiBSGSbZkjAu8VfhHd+nimhN019baH20xxeyC9RkcQMittuEcNAvBzA31fnvpT
	 ITjnSJPwzyJvRO6b/Ksdq6ZAgZoY7eWkXjryMRT+KGVhDCgePz5sXM01jsYPXHl3QI8tJ
	 vvRCTyscmXg/UOW824TEf8LGw1BcC9qQt/DffyX5zvx7EIyUPJbxZwVXwOHN2RfJmOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097034;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Vy3/aQWS5EEzfewMZw4PyUMs8w3aTDjOJ/3lAVJ0BQE=;
	b=AeFfqg1uVq0OkpsHoujTRLkUWOTOR0Zu1OtZCbOzc96ci/ybeu8XczoyTQqJuod76IQd
	 Q1pNoHr7yG0XlLWOiDQeGwUpb0/JtWFC+v2Ahf5453tXfYUgsdOKgHNlCpVcnjxwJ+DI8
	 wq2qRSyKxliYWsO0aKxZZ6OP3Qhp0JjDmHwVikCrqgGoVh1jS9qpLf5yMG8etWj9lqGLo
	 W66fP9vEDlyBE99a0nKUhP+seHo3Mnq3tnGQDTs/kmyBpvMFNQutwP9sqJYrooaRpRk50
	 S/M9HdkVlpnYInvTCgs6BDbxEJ+0u6Dhr466EzGIJcOHiTgPL7BGzF2ZDUQ9dfvzeXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVFUQMUt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B163D606A31A
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 17:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVFUQMUt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BCFE1F00936;
	Sat, 12 Dec 2026 17:37:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797097034;
	bh=Vy3/aQWS5EEzfewMZw4PyUMs8w3aTDjOJ/3lAVJ0BQE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JVFUQMUt7qQnn+5WdrvATZYSDkJVfsTVl4OWsNsma/mXRwRPGslWBihU3VyjZoBmE
	 NBH1VuOIfOdDJi7HCXCqA6V8p9KroJlkzzMRYGO84Xg865Mk418vEiWS8ViWnWitO+
	 DvOEBzaJJiHrrk8GdyBhn+ibyrln9HtK5/RWWXVipUagpAsqFn7a8VThbdatPvlk9U
	 gDgNqM9bmLu71HzaPo4l5Py0VXchUPoTqRyEdE3INKwKi0X0q/d0JIF/JFwyFCav4Z
	 Q9zXty+VkBeEY0brEqLlhkpOw4iYGVac1aMeSaqhnCC02mCLbCvAwmZwFDPM49Phcv
	 N71lpGOc4viPQ==
Message-ID: <sashiko-outbox-265841@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/4] platform/x86: huawei-wmi: add keyboard backlight
 LED and timeout
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Yakovlev" <denis@mfthesun.ru>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261212170447.339840-3-denis@mfthesun.ru>
References: <20261212170447.339840-1-denis@mfthesun.ru>
 <20261212170447.339840-3-denis@mfthesun.ru>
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
Date: Sat, 12 Dec 2026 17:37:14 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] platform/x86: huawei-wmi: LED_OFF check corrupts
  kbd_saved_mode on resume
- [Medium] platform/x86: huawei-wmi: async led_classdev_resume() races
  with kbd_restore
- [Medium] platform/x86: huawei-wmi: huawei_wmi_suspend() snapshots
  stale EC mode
- [Medium] platform/x86: huawei-wmi: huawei_wmi_kbd_led_notify() races
  with PM and core
--

commit 96bdeba5f7bcf77e0a7e1ad33482d1c038cf522f
Author: Denis Yakovlev <mfthesun@vivaldi.net>

platform/x86: huawei-wmi: add keyboard backlight LED and timeout

This commit adds a platform::kbd_backlight LED class device and a
stop_timeout sysfs attribute to huawei-wmi for HONOR MagicBook laptops,
along with WMI hotkey notifications and suspend/resume support to
preserve raw EC modes.

> diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/hua=
wei-wmi.c
> index 6671bdca1d0d3..a135c0cddeb49 100644
> --- a/drivers/platform/x86/huawei-wmi.c
> +++ b/drivers/platform/x86/huawei-wmi.c

[ ... ]

> @@ -311,6 +326,259 @@ static int huawei_wmi_micmute_led_set(struct led_cl=
assdev *led_cdev,

[ ... ]

> +static int huawei_wmi_kbd_led_set(struct led_classdev *led_cdev,
> +				  enum led_brightness brightness)
> +{
> +	static const u8 modes[] =3D {
> +		HWMI_KBD_MODE_OFF, HWMI_KBD_MODE_LOW, HWMI_KBD_MODE_HIGH,
> +	};
> +	u8 mode;
> +	int err;
> +
> +	if (brightness >=3D ARRAY_SIZE(modes))
> +		return -EINVAL;
> +
> +	mutex_lock(&huawei_wmi->kbd_lock);
> +	if (brightness =3D=3D LED_OFF) {
> +		err =3D huawei_wmi_kbd_mode_get(&huawei_wmi->kbd_saved_mode);
> +		if (err)
> +			goto unlock;
> +	}
> +	if (huawei_wmi->kbd_restore) {
> +		mode =3D huawei_wmi->kbd_saved_mode;
> +		huawei_wmi->kbd_restore =3D false;
> +	} else {
> +		mode =3D modes[brightness];
> +	}
> +	err =3D huawei_wmi_kbd_mode_set(mode);
> +
> +unlock:
> +	mutex_unlock(&huawei_wmi->kbd_lock);
> +	return err;
> +}

[Severity: Medium]
Can checking brightness =3D=3D LED_OFF before kbd_restore corrupt
kbd_saved_mode on resume?

When the backlight is off before suspend, huawei_wmi_resume() still sets
kbd_restore =3D true and calls led_classdev_resume(), which invokes
huawei_wmi_kbd_led_set() with LED_OFF.  The LED_OFF branch reads the
post-resume EC mode into kbd_saved_mode, and the kbd_restore branch then
writes that mode back instead of HWMI_KBD_MODE_OFF, leaving the backlight
on if firmware enabled it during resume.

On that same path, a failed huawei_wmi_kbd_mode_get() jumps to unlock and
leaves kbd_restore stuck true, overriding the next unrelated brightness
write.  Outside suspend/resume, a KBDLIGHT_MODE_GET error also prevents a
normal LED_OFF write from turning off the backlight.  Saving the raw EC
mode directly in huawei_wmi_suspend() and restoring it synchronously in
huawei_wmi_resume() would avoid passing PM state through
brightness_set_blocking.

[ ... ]

> +static void huawei_wmi_kbd_led_notify(int code)
> +{
> +	static const u8 modes[] =3D {
> +		HWMI_KBD_MODE_OFF, HWMI_KBD_MODE_LOW,
> +		HWMI_KBD_MODE_HIGH, HWMI_KBD_MODE_AUTO,
> +	};
> +	int b;
> +
> +	if (!huawei_wmi || !huawei_wmi->kbd_available)
> +		return;
> +
> +	b =3D huawei_wmi_kbd_mode_to_brightness(modes[code - 0x2b1]);
> +	if (b < 0)
> +		return;
> +
> +	mutex_lock(&huawei_wmi->kbd_cdev.led_access);
> +	huawei_wmi->kbd_cdev.brightness =3D b;
> +	led_classdev_notify_brightness_hw_changed(&huawei_wmi->kbd_cdev, b);
> +	mutex_unlock(&huawei_wmi->kbd_cdev.led_access);
> +}

[Severity: Medium]
Can an EC WMI event during suspend overwrite kbd_cdev.brightness before
resume?

WMI notifications execute on the non-freezable kacpi_notify_wq, and
huawei_wmi_kbd_led_notify() updates kbd_cdev.brightness without checking
LED_SUSPENDED or holding kbd_lock:

CPU0 (PM)                         CPU1 (kacpi_notify_wq)
huawei_wmi_suspend()
  led_classdev_suspend()
    flags |=3D LED_SUSPENDED
    led_set_brightness_nopm(..., 0)
                                  huawei_wmi_kbd_led_notify(0x2b1)
                                    kbd_cdev.brightness =3D 0  <-- overwrit=
es
                                    led_classdev_notify_...()
huawei_wmi_resume()
  led_classdev_resume()
    led_set_brightness_nopm(..., 0)

If the EC emits a 0x2b1 event when suspend turns the backlight off,
kbd_cdev.brightness is overwritten with 0 and a spurious
brightness_hw_changed event is emitted, causing led_classdev_resume() to
restore 0 instead of the pre-suspend brightness.

Mutating kbd_cdev.brightness under led_access also creates a data race
with lockless LED core accesses in led_classdev_resume() and
led_set_brightness_nosleep().

[ ... ]

> @@ -944,9 +1236,39 @@ static void huawei_wmi_remove(struct platform_devic=
e *pdev)
>  	}
>  }
> =20
> +static int huawei_wmi_suspend(struct device *dev)
> +{
> +	struct huawei_wmi *huawei =3D dev_get_drvdata(dev);
> +
> +	if (!huawei->kbd_available)
> +		return 0;
> +
> +	led_classdev_suspend(&huawei->kbd_cdev);
> +	return 0;
> +}

[Severity: Medium]
Can a queued brightness update right before suspend be lost and replaced
with a stale EC mode on resume?

Because kbd_cdev only sets brightness_set_blocking, a sysfs write queues
set_brightness_work asynchronously.  If huawei_wmi_suspend() runs before
the worker executes, led_classdev_suspend() calls
led_set_brightness_nopm(led_cdev, 0) before flush_work(), cancelling the
pending update:

CPU0 (sysfs write)              CPU1 (suspend)
brightness_store(new_val)
  led_set_brightness_nopm(...)
    kbd_cdev.brightness =3D new
    set_bit(LED_SET_BRIGHTNESS)
    queue_work(...)
                                huawei_wmi_suspend()
                                  led_classdev_suspend()
                                    led_set_brightness_nopm(0)
                                      clear_bit(LED_SET_BRIGHTNESS)
                                      set_bit(LED_SET_BRIGHTNESS_OFF)
                                    flush_work(set_brightness_work)
                                      huawei_wmi_kbd_led_set(LED_OFF)
                                        kbd_saved_mode =3D EC <-- stale

Because the EC never received the queued change, kbd_saved_mode records
the old hardware state.  On resume, huawei_wmi_kbd_led_set() ignores the
updated kbd_cdev.brightness while kbd_restore is true and replays the
stale mode, leaving hardware out of sync with sysfs.

> +static int huawei_wmi_resume(struct device *dev)
> +{
> +	struct huawei_wmi *huawei =3D dev_get_drvdata(dev);
> +
> +	if (!huawei->kbd_available)
> +		return 0;
> +
> +	mutex_lock(&huawei->kbd_lock);
> +	huawei->kbd_restore =3D true;
> +	mutex_unlock(&huawei->kbd_lock);
> +
> +	led_classdev_resume(&huawei->kbd_cdev);
> +	return 0;
> +}

[Severity: Medium]
Can brightness updates around resume be overridden by kbd_saved_mode
because led_classdev_resume() runs asynchronously?

led_classdev_resume() queues set_brightness_work via
led_set_brightness_nopm() and clears LED_SUSPENDED without flushing the
workqueue, so huawei_wmi_resume() returns while kbd_restore is still true:

CPU0 (resume)                     CPU1 (sysfs / trigger)
huawei_wmi_resume()
  kbd_restore =3D true
  led_classdev_resume()
    led_set_brightness_nopm(old)
      queue_work(set_brightness_work)
    flags &=3D ~LED_SUSPENDED
                                  led_set_brightness(new)
                                    delayed_set_value =3D new
                                    queue_work(...)  (coalesced)
kworker:
  huawei_wmi_kbd_led_set(new)
    if (kbd_restore)              <-- ignores new, writes kbd_saved_mode

Any brightness write that coalesces into the pending work item before the
worker runs is silently discarded in favor of kbd_saved_mode, leaving the
hardware out of sync with kbd_cdev.brightness.  The same happens without a
race if a trigger updates brightness while LED_SUSPENDED is set, since
kbd_restore unconditionally overrides the updated value on resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212170447.3398=
40-1-denis@mfthesun.ru?part=3D2
