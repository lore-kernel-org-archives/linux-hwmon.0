Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857936;
	b=299TNig5yu3nwXFjMSEBLAgkNbT5V9YjsoUfZvuDt0MX+ywpW+Isx93EDljgiljrTLRC
	 ZMG+Adz3kHHKtDyzDC3kTUaSnXPe/4GgFdVdxWlZ6OjKgwRBe+uyzCrSW0B4KYPWU9SAk
	 kfqpclTTruzuCl1NnKjOo7vIUtnBnLXxBediCinGbJzWsCb30ZGSAg6su18s9d/WuS1RN
	 4mz2CBdVyICk31PkcraKLs5h73jh0Y5svGWqIOW+zGlGKRuAAfFnzx007EHEGGDqDOPbe
	 XdALnRqSuqHiUfL0EnjKjlZrXT+xG1DA0Pk1i48c6Q/4py59WRQpiqwIgs9bQCBPgEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857936;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Y2dBJAueQMXXO6lSLqJGR/K+TiGy7OLq3Za1NFgJqJE=;
	b=LBqoPQHhN6u28V9phYUJKrkmMxFbq2Ie43Mn3Pis64Tk656/BigZstNVdSI78L/EV9lg
	 rhPfBpl21SUhICDagvCjtHjparjAC8SxEglc7ItvTh6HsNWYyuDDTV6/t+2GV5yg8r4pV
	 1HcjkD4qrlY31K7PCcc63Nilpplfq38hSOUXnU5Uwh5yYob6KYJI1tbTxH/KDzCnsph2I
	 lpRhm4TbtpkudETLOsMEpMED3tNFLTpmNAXWRfHCRxXstxlOMNvmeb1wdBLUcUigqtASA
	 vQupPD1bVXWQBbmaTDfV6R1uH0jSWvlIf46hnvoQ0R1e7x/NY1DX4fUHO0jCyatLxkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m+6P1XDw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75DCF606A31A
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 12:58:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m+6P1XDw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3D251F000D9;
	Mon, 21 Dec 2026 12:58:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797857936;
	bh=Y2dBJAueQMXXO6lSLqJGR/K+TiGy7OLq3Za1NFgJqJE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m+6P1XDwqcH7kuH2aYakYzzwnujNmnXQVhzBceWRYFdhpnX0igi4cLOL2w21bq8si
	 kFq3CFaz3BBopEWcyfOPvWdgNMmYiQ+lGBw8oe8W1L6tkuuFJd6q6nF3X3gXCUPSBf
	 +Uj930p8vzrzm/cpRqP/VE7lbhfM5sHMb22G/kVsLfFfZ4XjXYKSudxU+e8h7Jk1i0
	 1hh8296kzLWTGmEVlUiqDsdLfCgAeRn/soJodG8TIfGuGs0HespOzOBhQM3S1BFDQr
	 3HhlYMx51DgnV9O+ib5m2I5aiphG9pIVoTScXfvav9D9JbZIq+EiSLMfrlgf9+XFF9
	 NG6yueEMvGw5g==
Message-ID: <sashiko-outbox-281646@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] platform/x86/tuxedo: Implement TUXEDO TUXI ACPI TFAN
 via hwmon
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aaron Erhardt" <aer@tuxedocomputers.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261221-b4-tuxi-v5-1-ae4acc714825@tuxedocomputers.com>
References: <20261221-b4-tuxi-v5-1-ae4acc714825@tuxedocomputers.com>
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
Date: Mon, 21 Dec 2026 12:58:55 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] platform/x86/tuxedo: missing break after bailout in
  tuxi_sg_periodic_work()
- [Medium] platform/x86/tuxedo: broken PM error handling in
  tuxi_resume()/tuxi_suspend()
- [Medium] platform/x86/tuxedo: zeroed req_duty stops unwritten fans on
  manual mode
- [Medium] platform/x86/tuxedo: stale curr_duty cache after partial
  manual-mode failure
- [Medium] platform/x86/tuxedo: probe-time sysfs race before hwm_dev
  init and teardown
- [Low] hwmon: new tuxedo_nbxx_acpi_tuxi driver placed outside
  drivers/hwmon/
- [Low] platform/x86/tuxedo: temp overflow and 0 mC clamp in
  tuxi_hwm_read()
- [Low] platform/x86/tuxedo: unused includes, enum, and macro in
  acpi_tuxi.c
--

commit ea1389afd787c1c73bc0de7a304061892bf9a276
Author: Aaron Erhardt <aer@tuxedocomputers.com>

platform/x86/tuxedo: Implement TUXEDO TUXI ACPI TFAN via hwmon

This commit adds the tuxedo_nbxx_acpi_tuxi driver to expose fan speed,
temperature, and PWM control for the ACPI TUXI TFAN interface through hwmon,
along with a periodic temperature safeguard worker.

> diff --git a/drivers/platform/x86/tuxedo/nbxx/Kconfig b/drivers/platform/=
x86/tuxedo/nbxx/Kconfig
> new file mode 100644
> index 0000000000000..4d0c4967674a9
> --- /dev/null
> +++ b/drivers/platform/x86/tuxedo/nbxx/Kconfig
> @@ -0,0 +1,15 @@
> +# SPDX-License-Identifier: GPL-2.0-or-later
> +#
> +# TUXEDO TUXI PLATFORM DRIVERS
> +#
> +
> +config TUXEDO_NBXX_ACPI_TUXI
> +	tristate "TUXEDO TUXI ACPI HWMON Driver"
> +	depends on ACPI
> +	depends on HWMON

[Severity: Low]
Should this driver live under drivers/hwmon/ rather than
drivers/platform/x86/?

Hardware monitoring and fan control is the driver's sole function (it only
registers an hwmon device via devm_hwmon_device_register_with_info()), and
MAINTAINERS routes its documentation solely through platform-driver-x86.  N=
ew
hwmon drivers belong in drivers/hwmon/ so they follow subsystem layering and
hwmon maintainer review; if non-hwmon functions are added later, the hwmon
part can be an auxiliary device driver in drivers/hwmon/.

> diff --git a/drivers/platform/x86/tuxedo/nbxx/acpi_tuxi.c b/drivers/platf=
orm/x86/tuxedo/nbxx/acpi_tuxi.c
> new file mode 100644
> index 0000000000000..8fed7425513ce
> --- /dev/null
> +++ b/drivers/platform/x86/tuxedo/nbxx/acpi_tuxi.c

[ ... ]

> +#include <linux/devm-helpers.h>
> +#include <linux/err.h>
> +#include <linux/hwmon.h>
> +#include <linux/init.h>
> +#include <linux/jiffies.h>
> +#include <linux/limits.h>
> +#include <linux/minmax.h>
> +#include <linux/module.h>
> +#include <linux/mutex.h>

[Severity: Low]
This file has several unused definitions that can be dropped: the includes
linux/devm-helpers.h, linux/init.h, and linux/mutex.h, enum
tuxi_tfan_fan_type, and TUXI_TFAN_METHOD_GET_FAN_MODE.

[ ... ]

> +static void tuxi_sg_periodic_work(struct work_struct *work)
> +{
> +	struct tuxi_drv_data *data =3D container_of(work, struct tuxi_drv_data,=
 sg_work.work);
> +	unsigned int i, k;
> +	int ret;
> +
> +	guard(hwmon_lock)(data->hwm_dev);

[ ... ]

> +	for (i =3D 0; i < data->fan_count; i++) {
> +		for (k =3D 0; k < 3; k++) {
> +			/* Reapply requested duty cycle with the new min_duty. */
> +			ret =3D tuxi_sg_write_duty(data, i, data->req_duty[i], false);
> +
> +			if (!ret)
> +				break;
> +
> +			dev_warn_ratelimited(data->dev,
> +					     "Failed to write pwm duty cycle from safeguard\n");
> +			msleep(20);
> +		}
> +
> +		/* Writing the new pwm duty failed. Let the EC take over for safety. */
> +		if (ret) {
> +			dev_crit(data->dev,
> +				 "Failed to write pwm duty cycle, falling back to auto mode\n");
> +
> +			/*
> +			 * Don't return here. If bailing worked, the next iteration
> +			 * will cancel the work. If not, keep the safeguard alive in
> +			 * the hope it will be able to write to the device eventually.
> +			 */
> +			tuxi_sg_bail_to_auto_mode(data);
> +		}
> +	}
> +
> +	schedule_delayed_work(&data->sg_work, msecs_to_jiffies(TUXI_SAFEGUARD_P=
ERIOD));
> +}

[Severity: Medium]
Should this break out of the fan loop after tuxi_sg_bail_to_auto_mode(data)?

Without a break, the loop continues to the remaining fans and keeps sending
manual-mode SSPD writes even after the EC was switched to auto mode.  On
persistent ACPI errors, each remaining fan also repeats up to 120 ms of
msleep(20) retries while holding hwmon_lock, blocking hwmon sysfs operations
and stalling cancel_delayed_work_sync() during suspend or teardown.

In addition, schedule_delayed_work() runs unconditionally even when bailing
to auto mode succeeded and cleared data->fan_mode_is_manual; guarding it wi=
th
if (data->fan_mode_is_manual) avoids the extra wakeup.

[ ... ]

> +	case hwmon_temp:
> +		if (attr !=3D hwmon_temp_input)
> +			return -EOPNOTSUPP;
> +
> +		ret =3D tuxi_eval_get_1(data, TUXI_TFAN_METHOD_GET_FAN_TEMP,
> +				      channel, &retval);
> +
> +		/* TUXI uses 273=C2=B0C as constant for temperature conversions. */
> +		retval =3D deci_kelvin_to_millicelsius_with_offset(retval, 273000);
> +		break;

[ ... ]

> +	if (!ret)
> +		*val =3D clamp(retval, 0, LONG_MAX);

[Severity: Low]
Can clamp(retval, 0, LONG_MAX) corrupt valid negative temperatures?

hwmon tempN_input values are signed millidegrees Celsius, so clamping the
lower bound to 0 turns any sub-zero GTMP reading (below 2730 decikelvin) in=
to
0 mC instead of preserving negative values.

Unlike tuxi_sg_calc_min_duty(), this path also passes raw 64-bit retval to
deci_kelvin_to_millicelsius_with_offset(long, long) without checking ret or
bounding retval, risking 32-bit truncation and signed multiplication overfl=
ow
before the clamp runs.  Similarly, tuxi_eval_int() aliases unsigned long lo=
ng
from acpi_evaluate_integer() into signed long long data, turning values abo=
ve
LLONG_MAX negative so they clamp to 0 instead of LONG_MAX.

[ ... ]

> +			/* Write last requested duty cycle. */
> +			for (i =3D 0; i < data->fan_count; ++i) {
> +				ret =3D tuxi_sg_write_duty(data, i, data->req_duty[i], true);

[Severity: Medium]
Does enabling manual mode via pwm1_enable abruptly stop unwritten fans?

data->req_duty[] is zero-initialized by devm_kzalloc() and never populated
from GSPD during probe.  If userspace writes 1 to pwm1_enable before writing
every pwmN attribute, this loop writes 0 duty cycle to each unwritten fan a=
nd
turns off running fans whenever temperatures are below the 70 C safeguard
threshold.

> +				if (ret) {
> +					/* Try to reset fan mode. */
> +					if (!tuxi_eval_set_1(data, TUXI_TFAN_METHOD_SET_FAN_MODE,
> +							     TUXI_TFAN_FAN_MODE_AUTO))
> +						data->fan_mode_is_manual =3D false;
> +
> +					break;
> +				}
> +			}
> +
> +			/* The safeguard disables itself automatically in auto mode. */
> +			schedule_delayed_work(&data->sg_work,
> +					      msecs_to_jiffies(TUXI_SAFEGUARD_PERIOD));

[Severity: Medium]
Can data->curr_duty[] remain stale after a mid-loop SSPD failure and defeat
the safeguard for the remaining fans?

data->curr_duty[] is not invalidated when switching to auto mode or
suspending.  If tuxi_sg_write_duty() fails mid-loop here or in tuxi_resume()
and resetting the EC to auto mode also fails, the remaining fans are never
written to the EC, yet later tuxi_sg_periodic_work() runs call
tuxi_sg_write_duty() with force=3Dfalse and skip SSPD whenever new_duty mat=
ches
the stale data->curr_duty[i].

Invalidating curr_duty[] on auto-mode and suspend transitions (or tracking a
dirty mask cleared only after a successful SSPD write) would prevent this.
Also, schedule_delayed_work() above runs even when the auto-mode reset
succeeded and cleared data->fan_mode_is_manual.

[ ... ]

> +	INIT_DELAYED_WORK(&data->sg_work, tuxi_sg_periodic_work);
> +
> +	data->hwm_dev =3D devm_hwmon_device_register_with_info(&pdev->dev, "tux=
edo_nbxx_acpi_tuxi",
> +							     data, &tuxi_hwminfo, NULL);
> +
> +	if (IS_ERR(data->hwm_dev))
> +		return PTR_ERR(data->hwm_dev);
> +
> +	return devm_add_action_or_reset(&pdev->dev, tuxi_start_teardown, data);
> +}

[Severity: Medium]
Can a concurrent sysfs write to pwm1_enable race with probe and trigger a
use-after-free or NULL pointer dereference in tuxi_sg_periodic_work()?

devm_hwmon_device_register_with_info() exposes writable sysfs attributes in
device_add_attrs() before device_add() completes, before data->hwm_dev is
assigned, and before tuxi_start_teardown is registered.  Because
data->teardown_active starts as false, a userspace writer can schedule
data->sg_work during registration:

CPU0                                    CPU1
tuxi_hwmon_init()
  devm_hwmon_device_register_with_info()
    device_add()
      device_add_attrs()
                                        hwmon_attr_store() (pwm1_enable=3D1)
                                          tuxi_hwm_write()
                                            schedule_delayed_work(&sg_work)
      bus_add_device() -> fails
  return PTR_ERR(data->hwm_dev)
devres frees data
                                        tuxi_sg_periodic_work()
                                          hwmon_lock(data->hwm_dev)
                                            <-- use-after-free / ERR_PTR

Even when registration succeeds, tuxi_sg_periodic_work() reads data->hwm_dev
without synchronization, risking a NULL pointer dereference in hwmon_lock()
if it runs before probe stores data->hwm_dev.  Setting data->teardown_active
to true before registering the hwmon device and clearing it under
hwmon_lock(data->hwm_dev) after devm_add_action_or_reset() would close both
windows.

[ ... ]

> +static int tuxi_suspend(struct device *dev)
> +{
> +	struct tuxi_drv_data *data =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	cancel_delayed_work_sync(&data->sg_work);
> +	guard(hwmon_lock)(data->hwm_dev);
> +
> +	ret =3D tuxi_eval_set_1(data, TUXI_TFAN_METHOD_SET_FAN_MODE, TUXI_TFAN_=
FAN_MODE_AUTO);
> +	if (ret)
> +		tuxi_sg_bail_to_auto_mode(data);
> +
> +	return 0;
> +}
> +
> +static int tuxi_resume(struct device *dev)
> +{
> +	struct tuxi_drv_data *data;
> +	int ret, i;
> +
> +	data =3D dev_get_drvdata(dev);
> +	guard(hwmon_lock)(data->hwm_dev);
> +
> +	/* Restore state. */
> +	ret =3D tuxi_eval_set_1(data, TUXI_TFAN_METHOD_SET_FAN_MODE, data->fan_=
mode_is_manual);
> +
> +	if (ret)
> +		tuxi_sg_bail_to_auto_mode(data);
> +
> +	if (data->fan_mode_is_manual) {
> +		tuxi_sg_calc_min_duty(data);
> +		for (i =3D 0; i < data->fan_count; i++) {
> +			ret =3D tuxi_sg_write_duty(data, i, data->req_duty[i], true);
> +			if (ret) {
> +				dev_warn(data->dev, "Failed to restore pwm duty cycles\n");
> +				tuxi_sg_bail_to_auto_mode(data);
> +				break;
> +			}
> +		}
> +
> +		schedule_delayed_work(&data->sg_work, msecs_to_jiffies(TUXI_SAFEGUARD_=
PERIOD));
> +	}
> +
> +	return ret;
> +}

[Severity: Medium]
Can ACPI errors in tuxi_suspend() and tuxi_resume() desynchronize
data->fan_mode_is_manual from EC state or return a stale error?

In tuxi_resume(), if restoring SET_FAN_MODE to manual fails and
tuxi_sg_bail_to_auto_mode() also fails, data->fan_mode_is_manual stays true
and execution falls through into the manual duty-restore loop, sending SSPD
writes while the EC is still in auto mode.  If those writes succeed, ret is
overwritten with 0 and tuxi_resume() reports success with driver state out =
of
sync with hardware.

Conversely, if SET_FAN_MODE or tuxi_sg_write_duty() fails and
tuxi_sg_bail_to_auto_mode() succeeds, tuxi_resume() still returns the stale
-EIO to the PM core, and on duty-restore failure still schedules sg_work.

In tuxi_suspend(), if the first SET_FAN_MODE(AUTO) fails transiently and
tuxi_sg_bail_to_auto_mode() succeeds on retry, tuxi_sg_bail_to_auto_mode()
clears data->fan_mode_is_manual, silently discarding the saved manual mode
that tuxi_resume() is meant to restore.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-tuxi-v5=
-1-ae4acc714825@tuxedocomputers.com?part=3D1
