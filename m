Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930060;
	b=4xBn02PIixM0i68ZHljt0juGygZKTETGU0n8HNtm02I3+sy93+Im7DP0ZpldL8fO+AXg
	 sMOmJHFlbEVoSBBz0Aqw9QqXKJqY6OuQh3NxkeGjBaMlU4DPpsPHJ1rWP4HDxHb7koznU
	 LVCIvi7ywplVzO2wx24ZJbAspqtPJG+vSi3ly5O2h16eNnn0nlP9wz46X2HqUQE9/ARQi
	 2Sqk4nxjeyXkSRXkA1RlAFxVMuQ3lCB1Atamx5jKa+l+91hevzlIxH7jdtTrt32SCzwDU
	 0EfiWi/UebUinfiM0PrdEBIFvJLMSZvv7cZMIrd0zgp44AOm21vmhkw/621mrLMv5eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930060;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pBYToo9FNHNGU0b23nH+LuaoPI0W3P6AWdEYdHOynEk=;
	b=pYkPNaCuOtAMf70mkXyXhPqxP2AZ7DuPw2H+tFrbrCgZXvKT2Wdt6XHm5X+TzmsPCKnz
	 Y3PSyiQcWSglwNVJxS/Ie3ZMljVf3avJLPfDQWrD0qL4KnsHMjaFJqE9rWW0RBjgmkxi7
	 JLDZpWtkAYn4OEsaNn38fUm5UyAQ3SeLggAtzUWfVxhQqWPhxr3ekcSW4klncO+rH9pz3
	 lpHwRTX2L0P1LO1aG03ih+ipMCVxOcSkYhw7MnJa27UBzpamZJHuGG++e4841gR2VBLmQ
	 W2VSMY816UuA6Dv76Keino+L65mO7uTEK5WLqVYv4Ag6ubTN5cpimhyoKiJQAEgOYHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kx0PQWfX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16137606A31D
	for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 19:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kx0PQWfX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFB711F0092B;
	Thu, 10 Dec 2026 19:14:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796930059;
	bh=pBYToo9FNHNGU0b23nH+LuaoPI0W3P6AWdEYdHOynEk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Kx0PQWfX+4n/Dj2gyrGzpV2Fei1DR7I9EQjUX/hAPnVDjl+cclBQZ3EtmrUPYc2lv
	 Gc/zNGBcJORtoBXywowJrVUlDGqhv6RZsXCR4y/DgZPbq2kaRf3rDY/OzX82lYLZiN
	 q41WJNhTkHV2KUuoXdsVpYiXlCHSRKiCJXXw5F7TiGbfItOogTlk7WTg+gNboECQae
	 2QM3NH7dOxlJbFG6GmNwwJ2cWjwybT+4ycagrYv2pcJ8JEnltQQh9z/3BtQbGflXu0
	 V1A3Magy2yuOoBchFcGkhECJyTXe91cG7EbuzzYmSd17k0iLp3IwPPRKthY3x726et
	 01Af74ffZRX7w==
Message-ID: <sashiko-outbox-261900@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] platform/x86: huawei-wmi: add platform_profile
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Yakovlev" <mfthesun@vivaldi.net>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261210185741.22939-3-mfthesun@vivaldi.net>
References: <20261210184549.20798-1-mfthesun@vivaldi.net>
 <20261210185741.22939-1-mfthesun@vivaldi.net>
 <20261210185741.22939-3-mfthesun@vivaldi.net>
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
Date: Thu, 10 Dec 2026 19:14:19 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] platform/x86: huawei-wmi: dangling pp_dev causes UAF on
  unbind and rebind
- [Medium] platform/x86: huawei-wmi: stale kbd_available causes UAF on
  unbind/rebind
- [Low] platform/x86: huawei-wmi: unsynchronized pp_dev access during
  probe
- [Low] platform/x86: huawei-wmi: duplicate query in
  huawei_wmi_pp_setup()
--

commit f3ff1341371a153f50d62c01619e69f5cf6ff50f
Author: Denis Yakovlev <mfthesun@vivaldi.net>

platform/x86: huawei-wmi: add platform_profile support

This commit adds platform_profile support for HONOR MagicBook laptops
exposing ACPI \STUB and HWMI commands 0x0E04/0x0F04, mapping Smart and
Performance/Hunter modes to balanced and performance profiles and notifying
on Fn+P EC events.

> diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/hua=
wei-wmi.c
> index 20a3b8d1e3340..cfd03e9b6b8c4 100644
> --- a/drivers/platform/x86/huawei-wmi.c
> +++ b/drivers/platform/x86/huawei-wmi.c

[ ... ]

> @@ -1035,6 +1042,8 @@ static void huawei_wmi_process_key(struct input_dev=
 *idev, int code)
> =20
>  	if (code >=3D 0x2b1 && code <=3D 0x2b4)
>  		huawei_wmi_kbd_led_notify(code);

[Severity: Medium]
Can huawei_wmi_kbd_led_notify() trigger a use-after-free on kbd_cdev after
a driver unbind and rebind?

In commit "platform/x86: huawei-wmi: add keyboard backlight LED and timeout=
",
huawei_wmi_kbd_led_setup() sets kbd_available =3D true on the module-global
huawei_wmi singleton, and huawei_wmi_remove() never clears it.  On sysfs
unbind, devm_led_classdev_release() -> led_classdev_unregister() ->
led_remove_brightness_hw_changed() drops brightness_hw_changed_kn without
zeroing the pointer.

On rebind, huawei_wmi_probe() installs WMI event handlers in
huawei_wmi_input_setup() before huawei_wmi_leds_setup() runs, and
huawei_wmi_kbd_led_setup() also leaves kbd_available set if re-registration
fails.  An Fn+Space EC event (0x2b1..0x2b4) then calls
led_classdev_notify_brightness_hw_changed(), dereferencing the freed
kernfs_node in sysfs_notify_dirent().  Clearing huawei_wmi->kbd_available in
huawei_wmi_remove() after huawei_wmi_input_exit() would prevent this.

> +	if ((code =3D=3D 0x2a0 || code =3D=3D 0x2a1) && huawei_wmi->pp_dev)
> +		platform_profile_notify(huawei_wmi->pp_dev);

[Severity: Low]
Is there a data race on huawei_wmi->pp_dev during probe?

huawei_wmi_probe() enables WMI event delivery in huawei_wmi_input_setup()
before huawei_wmi_pp_setup() initializes huawei_wmi->pp_dev:

CPU0                            CPU1
huawei_wmi_probe()
  huawei_wmi_input_setup()
  ...                           huawei_wmi_input_notify()
  huawei_wmi_pp_setup()           huawei_wmi_process_key()
    huawei_wmi->pp_dev =3D pp;        if (... && huawei_wmi->pp_dev)
                                      <-- data race

Both sides access huawei_wmi->pp_dev with plain unlocked reads/writes.
Installing the WMI notify handlers after HWMI feature setup, or publishing
pp_dev with WRITE_ONCE()/READ_ONCE() into a local pointer, would avoid the
race.

[ ... ]

> +static void huawei_wmi_pp_setup(struct device *dev)
> +{
> +	u8 ret[0x100] =3D { 0 };
> +	struct device *pp;
> +	int err;
> +
> +	if (!acpi_has_method(NULL, "\\STUB"))
> +		return;
> +
> +	err =3D huawei_wmi_cmd(PERF_MODE_GET, ret, sizeof(ret));
> +	if (err || (ret[1] !=3D 0 && ret[1] !=3D 1 && ret[1] !=3D 3))
> +		return;

[Severity: Low]
Could this reuse huawei_wmi_pp_get() instead of duplicating the 256-byte
buffer, PERF_MODE_GET call, and valid-mode check?  Calling
huawei_wmi_pp_get(dev, &profile) matches huawei_wmi_battery_setup() and
huawei_wmi_fn_lock_setup() and keeps the recognized firmware modes in one
place.

> +
> +	pp =3D devm_platform_profile_register(dev, "huawei-wmi", huawei_wmi,
> +					    &huawei_wmi_pp_ops);
> +	if (IS_ERR(pp))
> +		dev_warn(dev, "Failed to register platform_profile: %ld\n",
> +			 PTR_ERR(pp));
> +	else
> +		huawei_wmi->pp_dev =3D pp;
> +}

[Severity: Medium]
Does storing the devm-managed pointer in the module-global huawei_wmi->pp_d=
ev
leave a dangling pointer across unbind and rebind?

huawei_wmi persists across sysfs unbind/rebind, and huawei_wmi_remove() does
not clear huawei_wmi->pp_dev before devres runs
devm_platform_profile_release() -> platform_profile_remove() ->
device_unregister() and frees the platform_profile_handler.

On rebind, huawei_wmi_probe() re-installs WMI event handlers before
huawei_wmi_pp_setup() runs, and pp_dev also stays stale if
huawei_wmi_pp_setup() returns early or fails to register.  An Fn+P EC event
(0x2a0 or 0x2a1) then passes the freed pp_dev to platform_profile_notify(),
causing a use-after-free on handler->dev.kobj in _notify_class_profile().
Clearing huawei_wmi->pp_dev =3D NULL in huawei_wmi_remove() after
huawei_wmi_input_exit() (or via a devres action) would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210184549.2079=
8-1-mfthesun@vivaldi.net?part=3D5
