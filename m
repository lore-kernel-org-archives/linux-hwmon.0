Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930395;
	b=gTHiwgzRwHLUoCnAXy5Xf5YdOXWq4eqrzqT1SBABK5PLzvaTmBVSeRbag6vl98bjsp3t
	 vNqmsWvO2QTeYIUvv36kExBGbz0k9bXfo88WVMZuPzwRSkZGUCFyqHCiIscb7CwICFRsZ
	 OTubBwYPLAQVmb3VwgJ4W00UNzonA9+xrRxe7zQPBefPutay+E253iRXsonfgY9I5wbeL
	 gvsbKvAICUrXWPmQQVRzNcVy5it77zD5Z+6jzon7tQ3OJn/6BPooDxzocXdlVC/ZI0YXC
	 0rHhR2H2nPdXujuX2QLY/5l+3lV4a4EhXLjMzw/uzFCaBlVE4JXjZhhBR81SuBbs7LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930395;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y2O7d7OMsmCPY6WkeK6h+qqBjY0GsDlovUHOJyvWbr4=;
	b=V/1xl4Adqb/0WxcNI2ccDt0NoXjG+270heqjFF3o+YONM7fI8KsuA3UxvP+p1gSrSQjm
	 UnfEuMs4FJns/nyVuTC1bvJj0rVsH16DBaWZRGsTmo+EbcXxZ24NWJvdsRTeFhZQsawgy
	 YZNbs43hx+v/4CK2i2sOlJG3sEVrfC38GqdHojUMA1RaRONsSStiJHU8l+1IPkflEYSMW
	 OIuqiIeS2N46KO0lz6TTfi7JFTIeaCPYv31ZxtRQtacxHDDtADy7CiVurvD9o9mumxlpW
	 xmEE+/m6tgNR1NdAqVPXGdYH2WqhYz1wtH4UdN3YXzDTRRPvp9GcuqoTeR6HSbFbpwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVSgUaSz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B14606A31A
	for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 19:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVSgUaSz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 098211F0092B;
	Thu, 10 Dec 2026 19:19:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796930395;
	bh=y2O7d7OMsmCPY6WkeK6h+qqBjY0GsDlovUHOJyvWbr4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OVSgUaSzpnosHs5vZ+wabdofBto3gvMqQvzIc2ASFAK6DlM6IOtsuCdKwpfLIUWvO
	 pOjJafQfbbbnE/JDaGCBINQsKp4zLBV4nYi64dQwz/rVL0YeFRVtQBnrdk26I7SId3
	 B8SO3FbV/dEoBAQ+r24f8YeNWk8IJOoxGHNrAFbYzMfjLAFn+HuquJUne8U8rO5lQ8
	 ICz/cVuOhEyGF55+ZED1yriMa0Xk8SRystwWgP+bOb8FisGIcwp2YCp6UKxFeMWTWC
	 F7jvxxedDv52CiZYny6cRLiwIE7qC4HSPcC6ao6lk1mLtcAiZtNKYOO+joULL/az+j
	 k3CEPuzhrh5kw==
Message-ID: <sashiko-outbox-261908@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] platform/x86: huawei-wmi: add keyboard backlight
 LED and timeout
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Yakovlev" <mfthesun@vivaldi.net>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261210184708.21734-1-mfthesun@vivaldi.net>
References: <20261210184549.20798-1-mfthesun@vivaldi.net>
 <20261210184708.21734-1-mfthesun@vivaldi.net>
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
Date: Thu, 10 Dec 2026 19:19:54 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] platform/x86: huawei-wmi: UAF on kbd_cdev after driver
  unbind/rebind
- [Medium] platform/x86: huawei-wmi: LED_CORE_SUSPENDRESUME clobbers
  AUTO backlight mode
- [Medium] platform/x86: huawei-wmi: incompatible stop_timeout ABI and
  base-0 parsing
- [Low] platform/x86: huawei-wmi: unlocked write to kbd_cdev.brightness
- [Low] platform/x86: huawei-wmi: huawei_wmi_kbd_led_setup() writes
  kbd_cdev.dev
- [Low] platform/x86: huawei-wmi: data race on kbd_available during
  probe
--

commit 2c35f2d6f42a673c0f76e80b767542c15148c269
Author: Denis Yakovlev <mfthesun@vivaldi.net>

platform/x86: huawei-wmi: add keyboard backlight LED and timeout

This commit adds a platform::kbd_backlight LED class device with an
optional stop_timeout sysfs attribute and handles Fn+Space WMI hotkey
events for keyboard backlight mode changes on HONOR MagicBook laptops.

> diff --git a/Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi =
b/Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi
> new file mode 100644
> index 0000000000000..bfc6f7a397019
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi
> @@ -0,0 +1,8 @@
> +What:		/sys/class/leds/platform::kbd_backlight/stop_timeout
> +Date:		December 2026
> +KernelVersion:	7.5
> +Contact:	platform-driver-x86@vger.kernel.org
> +Description:
> +		Read/write keyboard backlight auto-off timeout in seconds
> +		(0..65535). Writing 0 disables automatic turn-off. Exposed
> +		only when the ACPI \GKBT and \SKBT methods are present.

[Severity: Medium]
Does this stop_timeout ABI conflict with the existing keyboard backlight
stop_timeout attribute in sysfs-platform-dell-laptop?

/sys/class/leds/dell::kbd_backlight/stop_timeout formats reads with unit
suffixes (s, m, h, d) and accepts them on write, whereas stop_timeout_show()
outputs a bare integer and stop_timeout_store() rejects unit suffixes with
-EINVAL.  Userspace handling /sys/class/leds/*::kbd_backlight/stop_timeout
would see incompatible formats across drivers.

In addition, platform::kbd_backlight is a generic LED name shared by other
drivers (such as ideapad-laptop and wilco_ec), so documenting a
driver-specific attribute directly under that path risks ABI collisions.

Also, stop_timeout_store() parses input with kstrtou16(buf, 0, &seconds),
so leading-zero decimal values like 010 are silently parsed as octal
(8 seconds) instead of base 10.

> diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/hua=
wei-wmi.c
> index 6671bdca1d0d3..059d808e2ed66 100644
> --- a/drivers/platform/x86/huawei-wmi.c
> +++ b/drivers/platform/x86/huawei-wmi.c

[ ... ]

> +	huawei->kbd_cdev.name =3D "platform::kbd_backlight";
> +	huawei->kbd_cdev.max_brightness =3D 2;
> +	huawei->kbd_cdev.brightness_set_blocking =3D huawei_wmi_kbd_led_set;
> +	huawei->kbd_cdev.brightness_get =3D huawei_wmi_kbd_led_get;
> +	huawei->kbd_cdev.flags =3D LED_BRIGHT_HW_CHANGED | LED_CORE_SUSPENDRESU=
ME;

[Severity: Medium]
Will LED_CORE_SUSPENDRESUME overwrite HWMI_KBD_MODE_AUTO with manual low
mode on every suspend/resume cycle?

huawei_wmi_kbd_mode_to_brightness() maps both HWMI_KBD_MODE_LOW and
HWMI_KBD_MODE_AUTO to brightness 1, while huawei_wmi_kbd_led_set() always
programs HWMI_KBD_MODE_LOW for brightness 1.  On suspend,
led_classdev_suspend() sets brightness 0 (HWMI_KBD_MODE_OFF), and on
resume led_classdev_resume() replays the cached brightness 1, permanently
switching the EC out of auto mode into low mode.

Dropping LED_CORE_SUSPENDRESUME if the EC manages suspend state itself, or
saving and restoring the raw mode across suspend/resume, would preserve
auto mode.

> +	huawei->kbd_cdev.groups =3D huawei_wmi_kbd_groups;
> +	huawei->kbd_cdev.dev =3D dev;

[Severity: Low]
Is this assignment to huawei->kbd_cdev.dev needed?

led_cdev->dev is populated by led_classdev_register_ext() with the newly
created leds_class device, not the parent device (which is already passed
as the first argument to devm_led_classdev_register()).  If registration
fails early, kbd_cdev.dev is left pointing to the parent platform device
instead of NULL.

> +
> +	if (!devm_led_classdev_register(dev, &huawei->kbd_cdev))
> +		huawei->kbd_available =3D true;
> +}

[Severity: Medium]
Can an unbind and rebind of huawei-wmi trigger a use-after-free on
kbd_cdev.brightness_hw_changed_kn?

The module-global struct huawei_wmi persists across platform driver unbind
and rebind, and huawei_wmi_remove() never clears huawei->kbd_available.
When devres unregisters kbd_cdev on unbind,
led_remove_brightness_hw_changed() drops the reference on
kbd_cdev.brightness_hw_changed_kn without clearing the pointer to NULL.

On rebind, huawei_wmi_probe() reinstalls the WMI notify handlers via
huawei_wmi_input_setup() before huawei_wmi_leds_setup() runs, and
huawei_wmi_kbd_led_setup() does not clear kbd_available on entry or
failure.  A 0x2b1..0x2b4 hotkey event arriving during that window (or
after a failed rebind) passes the kbd_available check in
huawei_wmi_kbd_led_notify() and passes the freed kernfs_node pointer to
led_classdev_notify_brightness_hw_changed() -> sysfs_notify_dirent().

Clearing huawei->kbd_available in huawei_wmi_remove() after removing the
WMI notify handlers (or via a devm action) would prevent notifying an
unregistered kbd_cdev.

> +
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

[Severity: Low]
Can this read of huawei_wmi->kbd_available race with
huawei_wmi_kbd_led_setup() during probe?

huawei_wmi_probe() installs the WMI notify handlers before calling
huawei_wmi_leds_setup(), so a hotkey event on kacpi_notify_wq can read
kbd_available concurrently with the plain write in
huawei_wmi_kbd_led_setup():

CPU0                              CPU1 (kacpi_notify_wq)
huawei_wmi_probe()
  huawei_wmi_input_setup()
    wmi_install_notify_handler()
  huawei_wmi_leds_setup()
    huawei_wmi_kbd_led_setup()
      devm_led_classdev_register()
      huawei->kbd_available =3D true
                                  wmi_notify_device()
                                    huawei_wmi_kbd_led_notify()
                                      if (!huawei_wmi->kbd_available)
                                        <-- data race

This is an unmarked data race under KCSAN.  Ordering
huawei_wmi_leds_setup() before huawei_wmi_input_setup() or using
smp_store_release()/smp_load_acquire() would close it.

> +
> +	b =3D huawei_wmi_kbd_mode_to_brightness(modes[code - 0x2b1]);
> +	if (b < 0)
> +		return;
> +
> +	huawei_wmi->kbd_cdev.brightness =3D b;
> +	led_classdev_notify_brightness_hw_changed(&huawei_wmi->kbd_cdev, b);
> +}

[Severity: Low]
Can this unlocked write to huawei_wmi->kbd_cdev.brightness race with
sysfs brightness updates?

huawei_wmi_kbd_led_notify() runs on kacpi_notify_wq without holding
kbd_cdev.led_access.  In brightness_store(), led_set_brightness_nosleep()
writes led_cdev->brightness and then re-reads it to schedule the hardware
update:

CPU0 (brightness_store)           CPU1 (kacpi_notify_wq)
mutex_lock(&led_cdev->led_access)
led_set_brightness_nosleep()
  led_cdev->brightness =3D value
                                  huawei_wmi_kbd_led_notify()
                                    kbd_cdev.brightness =3D b  <-- data race
  led_set_brightness_nopm(...,
    led_cdev->brightness)

If the notification overwrites brightness in that window,
led_set_brightness_nopm() programs the wrong level to hardware (and can
drop a sysfs LED_OFF request or turn an EC auto event into manual low
mode).  It also races with brightness_show(), which reads brightness
under led_access.

Acquiring kbd_cdev.led_access around the update (or letting
brightness_get() refresh it via led_update_brightness() under led_access)
would serialize it with sysfs access.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210184549.2079=
8-1-mfthesun@vivaldi.net?part=3D2
