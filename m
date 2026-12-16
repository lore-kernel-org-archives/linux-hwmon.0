Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458727;
	b=ln6wYK/rtOhm3hAhnq678Gtl0Gm4z7JQFas2WPZdW0V5sGi9bqmwv6RF5+nAyCvPtU9c
	 LWzbBUzQACo4Ez/N2wnjrA1AjOPppOZHO9S+8GUogw1vp/ukKjKhuXjJ9OPXEULDfTINy
	 l133fyZZQvL4GAEQ7DnoEIumcMMEZO3C05Eth1ioSCYgBvXgnpz7JVzLXVXaw5CPhONor
	 skMvFEeYdhFQRZpR32U6FqmQj+uhJxqizfE3iUiRMiUoMyzr6sIXKvPMQZUptyxobHxcs
	 AcRZvm+UJ0GFNzEWWAZQL0YcBnDIDn1o5B22ZRyxcT5N8UzZ1TfLLo72zbHqT/3kHaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458727;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SYZIhXRDY80DT1X55oWov6zMQwJulLQpdUfcnJKGzpE=;
	b=L3klkisTjM1e94f0vukO2K6wLQqI51GI3347e1+R6Th/bQN9MjBiShij4iXgKHiYo5w6
	 1g9hfqtBn6DzYYuCjYammRdyLs0EeOC+h3B32gkBekRgqFiolmmemwyjGkjTplNRDJFb3
	 FqCWsrflkJqDrugoLQ3VVUCvnl/yOrziOh9lweHvFZQwL1ieqeNMzmgdTy5f+dV38We/h
	 90G5rrPvCfHHuGp/YirlPeMenGmLYXjfmMktGfISGfcXVyEsI8df+UVdf3leS62z07nay
	 oHI3mmE/MRmpxOsQ3qNVS7KuInOEy0ZMxiAaKqFtBoJGo0gQynrgsoRRusxCWmRZ5YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TruYhzza;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720F6606A31D;
	Wed, 16 Dec 2026 22:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TruYhzza
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE8961F01562;
	Wed, 16 Dec 2026 22:05:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458727;
	bh=SYZIhXRDY80DT1X55oWov6zMQwJulLQpdUfcnJKGzpE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TruYhzzakvKYEsYLYchU2Fp7SFnyMK3L39J2fMJlH84+TOIWH7LBSQresKeZCdR/r
	 QfGYqU/i8uiur7sD0vvAR9w5+tVpQkU8DOENoCJ4JIXOEcKByFOBpw5aDgq34lr9Jf
	 kJB0PtKdyNLjzEZgX6yef9rvVzYsBdrPk9VhyACL8yD2NuaXlPrGi8/NDJ9LVwwLMd
	 3BdUD/zYrKoLkKRXi60GiOG44d3xRhkz6Qr6SPJIJGIrNLBzsVmta1yPKsmF58gWaS
	 cL9m6xO5eIsqfHiDi9iDCkK+TO7pChuQIN939LJdTeNqqgftfXBOJJ+dVQbPpTWwv0
	 cBtErU5qPsDFw==
Message-ID: <sashiko-outbox-274082@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] platform: arm64: Add HP OmniBook 5 16 embedded
 controller driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rahul Pon" <theflyingrahul@gmail.com>
Cc: devicetree@vger.kernel.org, linux-hwmon@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216215233.1962-3-theflyingrahul@gmail.com>
References: <20261216215233.1962-1-theflyingrahul@gmail.com>
 <20261216215233.1962-3-theflyingrahul@gmail.com>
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
Date: Wed, 16 Dec 2026 22:05:26 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] platform: arm64: uncleaned HPEC_EVENT can wedge edge IRQ on
  probe/resume
- [Medium] platform: arm64: missing SND_CTL_LED select in
  EC_HP_OMNIBOOK5
- [Medium] platform: arm64: kbd_backlight LED silently accepts
  brightness writes
- [Medium] platform: arm64: mute LED work on leds_wq races with
  hpec_suspend()
- [Low] platform: arm64: spurious LED_OFF notify on read error in
  hpec_irq()
- [Low] platform: arm64: direct hwmon registration outside
  drivers/hwmon/
--

commit f84f08f12e3d4d84bb15638dfe4a2cc788eec854
Author: Rahul Pon <theflyingrahul@gmail.com>

platform: arm64: Add HP OmniBook 5 16 embedded controller driver

This commit adds an I2C embedded controller driver for the Snapdragon
X2-based HP OmniBook 5 16, exposing fan and thermistor hwmon sensors,
mute and keyboard backlight LEDs, hotkeys, and Fn-lock and backlight
timeout sysfs attributes.

> diff --git a/drivers/platform/arm64/Kconfig b/drivers/platform/arm64/Kcon=
fig
> index 0a7054c66705a..39c455711127c 100644
> --- a/drivers/platform/arm64/Kconfig
> +++ b/drivers/platform/arm64/Kconfig
> @@ -48,6 +48,23 @@ config EC_ASUS_GLYMUR
>  	  temperature sensors readout, fan monitoring, keyboard and EC event
>  	  reporting.
> =20
> +config EC_HP_OMNIBOOK5
> +	tristate "HP OmniBook 5 16 Embedded Controller driver"
> +	depends on ARCH_QCOM || COMPILE_TEST
> +	depends on I2C
> +	depends on HWMON
> +	depends on INPUT
> +	select INPUT_SPARSEKMAP
> +	select LEDS_CLASS
> +	select NEW_LEDS

[Severity: Medium]
Should EC_HP_OMNIBOOK5 also select SND_CTL_LED if SND?

hpec_leds[] uses the "audio-mute" and "audio-micmute" default triggers
from CONFIG_SND_CTL_LED, which is promptless (and selects LEDS_TRIGGERS).
Without selecting it here, builds without unrelated drivers leave those
triggers unbuilt and the mute LEDs do not track ALSA mute state.

> diff --git a/drivers/platform/arm64/hp-omnibook-5-ec.c b/drivers/platform=
/arm64/hp-omnibook-5-ec.c
> new file mode 100644
> index 0000000000000..33650266eca91
> --- /dev/null
> +++ b/drivers/platform/arm64/hp-omnibook-5-ec.c

[ ... ]

> +/* The backlight level is set only by the backlight key, inside the EC */
> +static enum led_brightness hpec_kbd_led_get(struct led_classdev *cdev)
> +{
> +	struct hpec *ec =3D container_of(cdev, struct hpec, kbd_led);
> +	u8 reply[HPEC_REPLY_LEN];
> +
> +	if (hpec_command(ec, HPEC_KBD, HPEC_KBD_LEVEL_GET, reply))
> +		return LED_OFF;
> +
> +	return min_t(u8, reply[0], cdev->max_brightness);
> +}

[ ... ]

> +	/* HP's ACPI reads both the level and the timeout on these events */
> +	if (event =3D=3D HPEC_EVENT_KBD || event =3D=3D HPEC_EVENT_KBD_KEY) {
> +		led_classdev_notify_brightness_hw_changed(&ec->kbd_led,
> +							  hpec_kbd_led_get(&ec->kbd_led));
> +		sysfs_notify(&dev->kobj, NULL, "kbd_backlight_timeout");
> +	}

[Severity: Low]
Can a transient I2C error here emit a bogus LED_OFF notification?

hpec_kbd_led_get() returns LED_OFF on hpec_command() failure, so a failed
read reports brightness 0 to userspace even when the backlight was turned
on.  Calling hpec_command() directly and skipping the notification on
error avoids reporting a false state.

[ ... ]

> +	hwmon =3D devm_hwmon_device_register_with_info(dev, "hp_omnibook_ec", e=
c,
> +						     &hpec_hwmon_chip, NULL);
> +	if (IS_ERR(hwmon))
> +		return PTR_ERR(hwmon);

[Severity: Low]
Should the hwmon part be split into an auxiliary device driver under
drivers/hwmon/?

hwmon policy is for new hardware monitoring drivers to live in
drivers/hwmon/, using an auxiliary device when a multi-function platform
driver's primary role is not hardware monitoring.

[ ... ]

> +	ec->kbd_led.name =3D "platform::kbd_backlight";
> +	ec->kbd_led.max_brightness =3D 2;
> +	ec->kbd_led.flags =3D LED_BRIGHT_HW_CHANGED;
> +	ec->kbd_led.brightness_get =3D hpec_kbd_led_get;
> +
> +	ret =3D devm_led_classdev_register(dev, &ec->kbd_led);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Does registering platform::kbd_backlight without a brightness setter
actually expose it as read-only?

The LED class always creates brightness as 0644, and brightness_store()
returns success while set_brightness_delayed_set_brightness() silently
ignores -ENOTSUPP.  Userspace consumers like UPower or brightnessctl will
see a writable keyboard backlight control that silently does nothing.

> +	if (client->irq > 0) {
> +		ret =3D devm_request_threaded_irq(dev, client->irq, NULL, hpec_irq,
> +						IRQF_ONESHOT, "hp-omnibook-5-ec", ec);
> +		if (ret)
> +			return dev_err_probe(dev, ret, "cannot request the EC interrupt\n");
> +	}
> +
> +	return 0;

[Severity: High]
Can an already-pending HPEC_EVENT wedge the edge-triggered EC interrupt?

Because the EC holds its line asserted until HPEC_EVENT is cleared by
writing 0 and the binding configures IRQ_TYPE_EDGE_FALLING, any event
latched before probe leaves the line stuck low with no falling edge for
future hotkeys or notifications.

hpec_resume() has the same issue when re-enabling the IRQ after suspend,
and hpec_irq() returns without trying to clear HPEC_EVENT when reading it
fails.  Clearing HPEC_EVENT after requesting the IRQ and on resume (as
lenovo-yoga-slim7x-gen11-ec.c does) ensures the line starts deasserted.

[ ... ]

> +/* Suspend as HP's _DSM: display off, then standby entry */
> +static int hpec_suspend(struct device *dev)
> +{
> +	struct hpec *ec =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	/* No event reads while the I2C controller suspends */
> +	if (ec->client->irq > 0)
> +		disable_irq(ec->client->irq);
> +
> +	ret =3D hpec_command(ec, HPEC_OS_FLAG,
> +			   HPEC_OS_FLAG_SET | HPEC_OS_FLAG_DISPLAY_OFF, NULL);
> +	if (!ret)
> +		ret =3D hpec_standby(ec, true);
> +	if (!ret)
> +		ret =3D hpec_command(ec, HPEC_OS_FLAG,
> +				   HPEC_OS_FLAG_SET | HPEC_OS_FLAG_STANDBY, NULL);

[Severity: Medium]
Can mute LED updates on leds_wq race with hpec_suspend() and I2C adapter
suspend?

ec->leds[] are registered in hpec_probe() without LED_CORE_SUSPENDRESUME,
so led_suspend() does not set LED_SUSPENDED or flush set_brightness_work.
Because leds_wq is not WQ_FREEZABLE and hpec_suspend() drops ec->lock
between commands, a mute trigger during suspend can interleave with it:

CPU0                            kworker (leds_wq)
hpec_suspend()
  hpec_command(...DISPLAY_OFF)
  hpec_standby(ec, true)
                                set_brightness_delayed()
                                  hpec_led_set()
                                    hpec_command(HPEC_LED, ...)
                                      <-- EC already in standby
  hpec_command(...STANDBY)

hpec_led_set() can also run after the parent I2C adapter suspends, causing
I2C transfer failures or corrupted EC standby state.  Setting
LED_CORE_SUSPENDRESUME on ec->leds[i].cdev.flags flushes and suspends the
LED devices before hpec_suspend() runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216215233.1962=
-1-theflyingrahul@gmail.com?part=3D2
