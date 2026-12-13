Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126843;
	b=3210+aN67WdeX4Aw+uDZdDJkua/XEaEi3XXoed2IQ4RhSvTCx9sLDWzbeUSclFGgQ1TR
	 bdUCaxxoDX3/7Eacj7XngqVX/wzboy6sUbfmPJdIr/VEV9pAk+BVDwLNd8EoGr7eozb+v
	 wQDZYgreBTuqPhJ2ma+spXnrpHDhKRayGZZ2glJzjgSGQI+1K0ju1xWKjeUCkXoqHbaNR
	 dgHrevdKaQAEEOjPfHetQ9tIkJ/djVvr+9JKuL3rfleGTFw5YRVNREcDT08OKvsfAPw7A
	 dWiedlJ2eGSX+PNG5KJJogbgN+csTdqADAnrnhfyg7zt0DYkx0dfzHGelc8M1zJriqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126843;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x5Oxma6HjFPQGC1PYUt39ded3f/OexpuVDN7fj3QzOE=;
	b=BM5K21lYAnnzfwFqXOiKFJ5K3NG6It64kF6YVvIMCGg4xoun6gb3NWNzxhHwqfS71C14
	 wO3lI/GWSKfS52n6VKalkAiDbV/Fd9GLkRwiY3EfRDHzgYH1PTsS8cYqxj41hUfsmR+Lm
	 s6JPLAZVNZhs3P/nsreOE3yYjoA+Iujp5Ricp9zi3402MLgDGmmd0ySabFSQiMo2Zg7gL
	 liNHYoyiQFdiTUBWCtpfELXy5sywGLm2oEsHE5iz2cLUFJDyt4mwx/0LR4Jqqh6sehK1P
	 jAs/rrTtxouUX5qvbcA26ynVX9+fqyBruDhkePGOR/rxalCwH4TmMoO9LleXHCOLzaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FG9ttO1l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18491606A31A
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 01:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FG9ttO1l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 929F61F00936;
	Sun, 13 Dec 2026 01:54:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797126842;
	bh=x5Oxma6HjFPQGC1PYUt39ded3f/OexpuVDN7fj3QzOE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FG9ttO1lKdE5r+AB51c6lH0hvA2FrnWXCXAPeFxjtgfr3/ie9P8STznHzzVlsoqLI
	 7tk5EjIBqD8PCM7cOZWbp+U2QEe3O8iNGLxcXIJHHsGKFpBWAiBIhA3Pe1VSPenlAW
	 N/SRzQEAfv6o0YdhX6jINyT1bsDrxccInRFE4TIMgmo2No/kTHdjNEEolcHG45DGRD
	 b/rnej4hp4BPI/HMRQOmSHHhk3JCzQlt1izOW2EjI/pl6erkoedvDnznNLkQxCYoau
	 efYRgYcB/1XTMAtZMalFs5oGEPLabn9Oz8hbtSGSjM9aM9HNbxab4Z5WdFjC5ZbaKk
	 I/iL3SlB+aqcg==
Message-ID: <sashiko-outbox-266187@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] platform/x86: bitland-ec: Add driver for Lenovo
 ThinkBook 16p Gen 2
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?THVpcyBGZWxpcGUgRG9tw61uZ3VleiBWZWdh?= <ldominguezvega@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261213014233.901273-1-ldominguezvega@gmail.com>
References: <20261213014233.901273-1-ldominguezvega@gmail.com>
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
Date: Sun, 13 Dec 2026 01:54:02 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] platform/x86: bitland-ec: call to nonexistent
  devm_battery_hook_register()
- [Medium] platform/x86: bitland-ec: incomplete EC mailbox status reset
  and readback
- [Medium] platform/x86: bitland-ec: bitland_ec_battery_set() uses
  unclamped end < 50
- [Medium] platform/x86: bitland-ec: spurious CLEAR_LIMIT and unverified
  clear
- [Low] platform/x86: bitland-ec: direct hwmon registration outside
  drivers/hwmon/
- [Low] platform/x86: bitland-ec: non-WMI driver placed under WMI
  drivers in Makefile
- [Low] platform/x86: bitland-ec: race between bitland_ec_shutdown() and
  hwmon write
--

commit 299618d4df485f09d6fd45e5135fadb9cb1878c0
Author: Luis Felipe Dom=C3=ADnguez Vega <ldominguezvega@gmail.com>

platform/x86: bitland-ec: Add driver for Lenovo ThinkBook 16p Gen 2

This commit adds the bitland-ec driver for the Lenovo ThinkBook 16p Gen 2
to expose fan speed, PWM duty, and full-speed override through hwmon, and
battery charge thresholds through an ACPI battery hook.

> diff --git a/drivers/platform/x86/Makefile b/drivers/platform/x86/Makefile
> index 405e487a458e2..d6453ce70af0f 100644
> --- a/drivers/platform/x86/Makefile
> +++ b/drivers/platform/x86/Makefile
> @@ -12,6 +12,7 @@ obj-$(CONFIG_XIAOMI_WMI)		+=3D xiaomi-wmi.o
>  obj-$(CONFIG_XIAOMI_WMI_KEYS)		+=3D xiaomi-wmi-keys.o
>  obj-$(CONFIG_GIGABYTE_WMI)		+=3D gigabyte-wmi.o
>  obj-$(CONFIG_BITLAND_MIFS_WMI)		+=3D bitland-mifs-wmi.o
> +obj-$(CONFIG_BITLAND_EC)		+=3D bitland-ec.o
> =20
>  # Acer
>  obj-$(CONFIG_ACERHDF)		+=3D acerhdf.o

[Severity: Low]
Should bitland-ec.o live outside the "# WMI drivers" section of this
Makefile?  This driver does not use ACPI_WMI; it relies on DMI matching
and direct ACPI EC transactions via ec_transaction(), so a vendor section
(similar to ayaneo-ec.o or msi-ec.o) fits better.

> diff --git a/drivers/platform/x86/bitland-ec.c b/drivers/platform/x86/bit=
land-ec.c
> new file mode 100644
> index 0000000000000..5120c08d1b6c3
> --- /dev/null
> +++ b/drivers/platform/x86/bitland-ec.c

[ ... ]

> +/* Run one EC mailbox command. Caller holds mb_lock. */
> +static int bitland_ec_mb_command(struct bitland_ec *ec, u8 sub, u8 arg0,=
 u8 arg1)
> +{
> +	int ret, err;
> +	u8 val;
> +
> +	lockdep_assert_held(&ec->mb_lock);
> +
> +	ret =3D bitland_ec_read(BITLAND_EC_MB_GROUP, &val);
> +	if (ret)
> +		return ret;
> +	if (val)
> +		return -EBUSY;
> +
> +	ret =3D bitland_ec_write(BITLAND_EC_MB_SUB, sub);
> +	if (ret)
> +		return ret;
> +	ret =3D bitland_ec_write(BITLAND_EC_MB_ARG0, arg0);
> +	if (ret)
> +		return ret;
> +	ret =3D bitland_ec_write(BITLAND_EC_MB_ARG1, arg1);
> +	if (ret)
> +		return ret;
> +	/* Written last: the EC acts on a non-zero group. */
> +	ret =3D bitland_ec_write(BITLAND_EC_MB_GROUP, BITLAND_EC_MB_GROUP_BATTE=
RY);
> +	if (ret)
> +		return ret;
> +
> +	err =3D read_poll_timeout(bitland_ec_read, ret, ret || !val,
> +				BITLAND_EC_MB_POLL_US, BITLAND_EC_MB_TIMEOUT_US,
> +				true, BITLAND_EC_MB_GROUP, &val);
> +	if (ret)
> +		return ret;
> +	if (err) {
> +		dev_warn(ec->dev, "EC mailbox command %#x timed out\n", sub);
> +		return err;
> +	}
> +
> +	ret =3D bitland_ec_read(BITLAND_EC_MB_STATUS, &val);
> +	if (ret)
> +		return ret;
> +
> +	return val =3D=3D BITLAND_EC_MB_STATUS_OK ? 0 : -EIO;
> +}

[ ... ]

> +/* Caller holds mb_lock and passes a validated pair. */
> +static int bitland_ec_set_charge_limit(struct bitland_ec *ec, int start,=
 int end)
> +{
> +	u8 stop, resume;
> +	int ret;
> +
> +	ret =3D bitland_ec_mb_command(ec, BITLAND_EC_MB_SUB_SET_LIMIT, end, sta=
rt);
> +	if (ret)
> +		return ret;
> +
> +	/* The status byte is not reset per command: confirm by reading back. */
> +	ret =3D bitland_ec_read(BITLAND_EC_LIMIT_STOP, &stop);
> +	if (ret)
> +		return ret;
> +	ret =3D bitland_ec_read(BITLAND_EC_LIMIT_START, &resume);
> +	if (ret)
> +		return ret;
> +
> +	return stop =3D=3D end && resume =3D=3D start ? 0 : -EIO;
> +}

[Severity: Medium]
Can a stale BITLAND_EC_MB_STATUS (0x55) mask a failed mailbox command?

bitland_ec_mb_command() never clears BITLAND_EC_MB_STATUS before triggering
the command, so after any earlier command succeeds, a later command that
fails without updating 0x8152 still reads 0x55 and returns 0.

In bitland_ec_set_charge_limit(), reading back only BITLAND_EC_LIMIT_STOP
and BITLAND_EC_LIMIT_START does not close that gap: because
BITLAND_EC_MB_SUB_CLEAR_LIMIT clears only the flags in
BITLAND_EC_LIMIT_FLAGS, re-applying the previously stored thresholds can
match stale stop/start bytes even if the EC did not re-enable the limit
flags.  Clearing BITLAND_EC_MB_STATUS beforehand or also verifying
BITLAND_EC_LIMIT_FLAGS on readback would catch this.

[ ... ]

> +	switch (psp) {
> +	case POWER_SUPPLY_PROP_CHARGE_CONTROL_START_THRESHOLD:
> +		start =3D val->intval;
> +		break;
> +	case POWER_SUPPLY_PROP_CHARGE_CONTROL_END_THRESHOLD:
> +		end =3D val->intval;
> +		if (start > end - BITLAND_EC_CHARGE_HYSTERESIS || !start)
> +			start =3D end - BITLAND_EC_CHARGE_HYSTERESIS;
> +		break;
> +	default:
> +		return -EINVAL;
> +	}
> +
> +	if (end =3D=3D 100)
> +		return bitland_ec_mb_command(ec, BITLAND_EC_MB_SUB_CLEAR_LIMIT, 0, 0);

[Severity: Medium]
When no charge limit is active (end =3D=3D 100), does writing
charge_control_start_threshold fall through here and issue a
BITLAND_EC_MB_SUB_CLEAR_LIMIT mailbox command?

Documentation/admin-guide/laptops/bitland-ec.rst states that writing only
the start threshold without an active limit changes nothing, yet this path
polls the EC mailbox and can fail with -EBUSY, -ETIMEDOUT, or -EIO instead
of returning 0 immediately.

In addition, when clearing an active limit (end =3D=3D 100), this path retu=
rns
without reading back BITLAND_EC_LIMIT_FLAGS to confirm the clear took
effect, contradicting the commit message and leaving a failed clear
unnoticed if BITLAND_EC_MB_STATUS still holds 0x55.

> +
> +	end =3D max(end, BITLAND_EC_CHARGE_END_MIN);
> +	start =3D clamp(start, BITLAND_EC_CHARGE_START_MIN,
> +		      end - BITLAND_EC_CHARGE_HYSTERESIS);

[Severity: Medium]
Does computing start against end - BITLAND_EC_CHARGE_HYSTERESIS before
clamping end to BITLAND_EC_CHARGE_END_MIN program the wrong start
threshold whenever end < 50?

With no active limit (start =3D 0, end =3D 100), writing end =3D 49 sets st=
art
to 44 before clamping end up to 50, programming 44/50 instead of 45/50.
Similarly, an existing start of 45 gets lowered to 40 when writing
end =3D 45, contradicting the documented behavior of keeping start when it
already leaves a 5 point gap below the clamped end.  Clamping end to
BITLAND_EC_CHARGE_END_MIN before adjusting start fixes both cases.

[ ... ]

> +	hwmon =3D devm_hwmon_device_register_with_info(dev, "bitland_ec", ec,
> +						     &bitland_ec_chip_info, NULL);
> +	if (IS_ERR(hwmon))
> +		return PTR_ERR(hwmon);

[Severity: Low]
Should the hwmon registration live in drivers/hwmon/ rather than directly
in drivers/platform/x86/?

Per hwmon subsystem policy, new drivers should not register hwmon devices
directly from outside drivers/hwmon/.  For a multi-function platform
driver, the hwmon part should be split out as an auxiliary device driver
in drivers/hwmon/ (or the core driver should live in drivers/hwmon/ with
secondary functions exposed as auxiliary devices).

> +
> +	ec->hook.name =3D "bitland_ec";
> +	ec->hook.add_battery =3D bitland_ec_battery_add;
> +	ec->hook.remove_battery =3D bitland_ec_battery_remove;
> +
> +	return devm_battery_hook_register(dev, &ec->hook);

[Severity: High]
Does devm_battery_hook_register() exist in the kernel tree?

include/acpi/battery.h declares this helper as
devm_acpi_battery_hook_register(), so building with CONFIG_BITLAND_EC
enabled fails with an undeclared function error (which also contradicts
the commit message claim that the patch was built with W=3D1 and checked
with sparse).

[ ... ]

> +static void bitland_ec_shutdown(struct platform_device *pdev)
> +{
> +	bitland_ec_fans_auto(&pdev->dev);
> +}

[Severity: Low]
Can bitland_ec_shutdown() race with a concurrent userspace write to
pwm[1-2]_enable and leave a fan stuck at full speed across a warm reboot?

kernel_restart_prepare() calls device_shutdown() without freezing
userspace, and devres does not unregister the hwmon device on shutdown.
device_shutdown() holds device_lock(&pdev->dev), while hwmon_attr_store()
serializes writes under hwdev->lock on the hwmon child device:

CPU0                              CPU1
device_shutdown()
  bitland_ec_shutdown()
    bitland_ec_fans_auto()
      bitland_ec_write(addr, 0)
                                  hwmon_attr_store()
                                    bitland_ec_hwmon_write()
                                      bitland_ec_write(addr, 0xFF)
      bitland_ec_read(addr, &back)  <-- reads 0xFF, returns -EIO

A userspace write arriving right after bitland_ec_shutdown() returns can
also re-write 0xFF before machine_restart() completes.  Storing the hwmon
device pointer and serializing a shutdown flag with bitland_ec_fans_auto()
under hwmon_lock()/hwmon_unlock() would close both windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213014233.9012=
73-1-ldominguezvega@gmail.com?part=3D1
