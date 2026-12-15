Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344884;
	b=w9NG39Uh+gN4tvux0ZL+LyEgXDxQm+JGyBt38rTdfcaG14m344M77ztkcdC2WMwwlTs1
	 dhW6sncjvY/q8m/4gTtfMwSbWTOGuGnHNM8svoXd6c06l30TlMLRDgypncG8Yu3QasV45
	 j4Qniv4QiloBQmHlmPmv1v2w+cBdsZONjPNMujrsvX31QEPmks0pqnHkp0YVZiRAyZ59K
	 RdWcx+YH1UGhfRvkG+ybXPQspoWWW7QHEHGpmL36ZR0c/b4D5ysOeP1LChqJDCSrJm5Q/
	 kQ87XQQ6k61SMh5v9qnlB3VkAQ7unCcKjdLhBcjNRaJSG8jaI9vzR4bWB5hnUndZb8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344884;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FX89Zfny+R1V8hXC+ZE+PBpVzCV3wDkf5fKtjMn0EI8=;
	b=RmR1i+J470+9zQE00tX7EYTx5QCGzrXWFuIfyaudWSmmPPsIMTAzkN++CIvSj7jyyKF9
	 s2FOG3mI2cv1MA8RxKJ11H8L+gYBdKXdF/5oRNjhaXPkGaydgqDp9kqs5BN3AzvGNAyvB
	 0GCS4l0K8lAyxvzwUljYLErWCZADhUe08LVzvSctkrSkSylIjcnmqQnhN4yrBUa2QAA+C
	 eoPPaKSBhvJOyz+JTJY5WOdeEM5J+gIXgGVEDfFcwV7pCsOU6rRhn73VCHDAlELYQqDTo
	 wVeXM2msjJ6Yn9PFvU2vQ82XYIQK2r2nN/hMX6IpckWoKuS7Qhq9FrZKeFbpvBymdGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="V/h07OTp";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6831B606A31D
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 14:28:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V/h07OTp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BF251F00936;
	Tue, 15 Dec 2026 14:28:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797344884;
	bh=FX89Zfny+R1V8hXC+ZE+PBpVzCV3wDkf5fKtjMn0EI8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V/h07OTp+p073V4i6AvWpeVEPheemNg5oHtB3wKsvHZudg1OMuCwDJQX6I82HRK0v
	 lC+TpAAsCsoQ9yoDPttSsdcjlx4Xd0e4kP2QtYrSMo2QXT4gcxwqnwgiGeg9r3Szgu
	 A5bkfUsYsS6g5i4Ortktiiiw2ZePSNyOVn1gqMgZ5Q1MLnFn8bYdmS5wvyDkfF+9gl
	 StuOD8FwcjT3oStVEk/2ul+5TOfH82Wt7eiuAHfyTTl38Ihxt0dE9SFr2sM8Zojs6E
	 9UKuNGmOZ+nvvwedS2tlfjkQwf2gRZ293c4YZ13s5NSqPmsAE4h+90NZiYuWkbvucX
	 qpKtL2oxg4u9A==
Message-ID: <sashiko-outbox-270811@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] platform/x86/tuxedo: Implement TUXEDO TUXI ACPI TFAN
 via hwmon
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aaron Erhardt" <aer@tuxedocomputers.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261215-b4-tuxi-v4-1-3d280240ef4c@tuxedocomputers.com>
References: <20261215-b4-tuxi-v4-1-3d280240ef4c@tuxedocomputers.com>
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
Date: Tue, 15 Dec 2026 14:28:03 +0000

Thank you for your contribution! Sashiko AI review found 14 potential
issues to consider:
- [Medium] platform/x86/tuxedo: tuxi_suspend() stops safeguard without
  auto fan mode
- [Medium] platform/x86/tuxedo: broken mode-switch error handling in
  tuxi_hwm_write()
- [Medium] platform/x86/tuxedo: tuxi_sg_periodic_work() continues after
  auto-mode bailout
- [Medium] platform/x86/tuxedo: stale curr_duty[] after tuxi_resume()
  write failure
- [Medium] platform/x86/tuxedo: negative GCNT return bypasses fan_count
  bound check
- [Medium] platform/x86/tuxedo: signed OOB read on 32-bit in
  tuxi_hwmon_init()
- [Medium] platform/x86/tuxedo: missing shutdown callback leaves EC in
  manual mode
- [Low] hwmon: new tuxedo_nbxx_acpi_tuxi driver placed outside
  drivers/hwmon/
- [Low] hwmon: acpi_tuxi uses private safeguard_lock instead of
  hwmon_lock()
- [Low] hwmon: new tuxedo_nbxx_acpi_tuxi driver missing
  Documentation/hwmon/ doc
- [Low] platform/x86/tuxedo: wrong Kelvin offset in
  tuxi_sg_calc_min_duty()
- [Low] platform/x86/tuxedo: tuxi_hwm_write() updates req_duty[] before
  write succeeds
- [Low] platform/x86/tuxedo: tuxi_hwmon_init() masks devm allocation
  errors as -ENODEV
- [Low] platform/x86/tuxedo: integer overflow/truncation on ACPI values
--

commit 3c36f722382c87cf0d171c5e14b12b718c582e28
Author: Aaron Erhardt <aer@tuxedocomputers.com>

platform/x86/tuxedo: Implement TUXEDO TUXI ACPI TFAN via hwmon

This commit adds a new platform driver for the TUXEDO TUXI ACPI TFAN
interface, exposing fan speed, temperature, and PWM controls through the
hwmon subsystem with a periodic thermal safeguard worker.

> diff --git a/drivers/platform/x86/tuxedo/nbxx/Kconfig b/drivers/platform/=
x86/tuxedo/nbxx/Kconfig
> new file mode 100644
> index 0000000000000..4d0c4967674a9
> --- /dev/null
> +++ b/drivers/platform/x86/tuxedo/nbxx/Kconfig
> @@ -0,0 +1,15 @@

[ ... ]

> +config TUXEDO_NBXX_ACPI_TUXI
> +	tristate "TUXEDO TUXI ACPI HWMON Driver"
> +	depends on ACPI
> +	depends on HWMON

[Severity: Low]
Should this new hardware monitoring driver live under drivers/hwmon/ instead
of drivers/platform/x86/?

The driver's sole user-facing registration is
devm_hwmon_device_register_with_info().  Per hwmon subsystem policy, new
hwmon drivers belong in drivers/hwmon/ so they follow subsystem layering and
go through hwmon maintainer review.  If TUXI is expected to grow non-hwmon
subdevices later, the hwmon portion should be an auxiliary device driver
under drivers/hwmon/.

> diff --git a/drivers/platform/x86/tuxedo/nbxx/acpi_tuxi.c b/drivers/platf=
orm/x86/tuxedo/nbxx/acpi_tuxi.c
> new file mode 100644
> index 0000000000000..6a9a2edc9e11d
> --- /dev/null
> +++ b/drivers/platform/x86/tuxedo/nbxx/acpi_tuxi.c
> @@ -0,0 +1,743 @@

[ ... ]

> +struct tuxi_drv_data {
> +	struct device *dev;
> +	acpi_handle tfan_handle;
> +	struct mutex safeguard_lock;		/* Serialize races of the safeguard with =
hwmon */
> +	struct delayed_work sg_work;		/* Safeguard work */

[Severity: Low]
Can this driver use hwmon_lock() and hwmon_unlock() instead of the private
safeguard_lock mutex?

The hwmon core already holds hwdev->lock around ops->read() and ops->write()
in hwmon_attr_show() and hwmon_attr_store(), so tuxi_hwm_read() and
tuxi_hwm_write() currently nest safeguard_lock inside hwdev->lock.  Storing
the registered hwmon device pointer and using guard(hwmon_lock) in
tuxi_sg_periodic_work() and tuxi_resume() follows hwmon locking conventions,
provided sg_work is cancelled before hwmon_device_unregister() frees hwdev.

[ ... ]

> +static void tuxi_sg_calc_min_duty(struct tuxi_drv_data *data)
> +{
> +	u8 new_duty, hold_duty;
> +	int i, ret;
> +	long temp;
> +	long long retval;
> +
> +	for (i =3D 0; i < data->fan_count; i++) {
> +		ret =3D tuxi_eval_get_1(data, TUXI_TFAN_METHOD_GET_FAN_TEMP, i, &retva=
l);
> +		/*
> +		 * If reading the temperature fails, or an invalid value
> +		 * is reported (< 200K), default to a high value (100=C2=B0C)
> +		 * to be on the safe side.
> +		 */
> +		if (ret || retval < 2000)
> +			temp =3D 100000;
> +		else
> +			temp =3D deci_kelvin_to_millicelsius(retval);

[Severity: Low]
Should this call deci_kelvin_to_millicelsius_with_offset(retval, 273000)
like tuxi_hwm_read() does?

deci_kelvin_to_millicelsius() uses a 273150 mK offset, so it evaluates
temperatures 0.15 C lower than the TUXI 273 C convention used for
tempN_input.  As a result, an exact 70 C firmware reading (3430 dK) computes
as 69850 mC and misses the 70000 mC safeguard threshold.

> +		/* Apply a histeresis of 2=C2=B0C. */
> +		new_duty =3D tuxi_sg_temp_to_duty(temp);
> +		hold_duty =3D tuxi_sg_temp_to_duty(temp + 2000);
> +		data->min_duty[i] =3D clamp(data->min_duty[i], new_duty, hold_duty);
> +	}
> +}

[Severity: Low]
Can out-of-range 64-bit ACPI values from GTMP overflow or truncate here?

retval has no upper-bound check before narrowing to long in
deci_kelvin_to_millicelsius(long t).  On 32-bit x86, a 32-bit Ones sentinel
(0xFFFFFFFF) passes retval >=3D 2000 and truncates to -1L, yielding a negat=
ive
temperature and min_duty =3D 0 instead of the 100 C fail-safe.  On both 32-=
bit
and 64-bit x86, retval > LONG_MAX / 100 overflows the multiplication, and
temp > LONG_MAX - 2000 overflows temp + 2000 so hold_duty becomes 0 while
new_duty is 0xff, violating clamp()'s lo <=3D hi invariant.

tuxi_hwm_read() has the same narrowing issue when calling
deci_kelvin_to_millicelsius_with_offset(retval, 273000), and its final
min(retval, LONG_MAX) clamp does not guard against values below LONG_MIN on
32-bit x86.

[ ... ]

> +static void tuxi_sg_periodic_work(struct work_struct *work)
> +{
> +	struct tuxi_drv_data *data =3D container_of(work, struct tuxi_drv_data,=
 sg_work.work);
> +	unsigned int i, k;
> +	int ret;
> +
> +	guard(mutex)(&data->safeguard_lock);
> +
> +	/* Stop background work if not in manual mode. */
> +	if (!data->fan_mode_is_manual)
> +		return;
> +
> +	tuxi_sg_calc_min_duty(data);
> +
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
> +			tuxi_sg_bail_to_auto_mode(data);
> +		}
> +	}
> +
> +	schedule_delayed_work(&data->sg_work, msecs_to_jiffies(TUXI_SAFEGUARD_P=
ERIOD));
> +}

[Severity: Medium]
Should this loop return immediately after tuxi_sg_bail_to_auto_mode()?

Without a return or break, the loop keeps sending manual-mode SSPD writes to
the remaining fans after the EC has already been switched to auto mode.  On
persistent ACPI errors, that repeats up to 120 ms of msleep(20) retries per
fan while holding safeguard_lock (stalling hwmon sysfs access and
tuxi_suspend()), and then unconditionally reschedules sg_work even though
fan_mode_is_manual was cleared.

[ ... ]

> +	case hwmon_pwm_input:
> +		if (!in_range(val, 0, U8_MAX + 1))
> +			return -EINVAL;
> +
> +		data->req_duty[channel] =3D val;
> +
> +		if (data->fan_mode_is_manual)
> +			return tuxi_sg_write_duty(data, channel, val, false);
> +
> +		return 0;

[Severity: Low]
Should data->req_duty[channel] only be updated after tuxi_sg_write_duty()
succeeds?

If the ACPI SSPD write fails in manual mode, userspace receives an error
while data->req_duty[channel] already holds the rejected value, which later
pwmN reads will report and the next sg_work tick will attempt to apply.

> +	case hwmon_pwm_enable:
> +		switch (val) {
> +		case 1:
> +			param =3D TUXI_TFAN_FAN_MODE_MANUAL;
> +			break;
> +		case 2:
> +			param =3D TUXI_TFAN_FAN_MODE_AUTO;
> +			break;
> +		default:
> +			return -EINVAL;
> +		}
> +
> +		/* Don't do anything if the value hasn't changed. */
> +		if (data->fan_mode_is_manual =3D=3D param)
> +			return 0;
> +
> +		ret =3D tuxi_eval_set_1(data, TUXI_TFAN_METHOD_SET_FAN_MODE, param);
> +		if (ret)
> +			return ret;
> +
> +		data->fan_mode_is_manual =3D param;
> +
> +		if (param =3D=3D TUXI_TFAN_FAN_MODE_MANUAL) {
> +			tuxi_sg_calc_min_duty(data);
> +
> +			/* Write last requested duty cycle. */
> +			for (i =3D 0; i < data->fan_count; ++i) {
> +				ret =3D tuxi_sg_write_duty(data, i, data->req_duty[i], true);
> +				if (ret) {
> +					/* Try reset fan mode. */
> +					if (tuxi_eval_set_1(data, TUXI_TFAN_METHOD_SET_FAN_MODE,
> +							    TUXI_TFAN_FAN_MODE_AUTO))
> +						return -EIO;
> +
> +					data->fan_mode_is_manual =3D TUXI_TFAN_FAN_MODE_AUTO;
> +					break;
> +				}
> +			}
> +
> +			schedule_delayed_work(&data->sg_work,
> +					      msecs_to_jiffies(TUXI_SAFEGUARD_PERIOD));
> +		}
> +
> +		return 0;

[Severity: Medium]
Can the error-recovery paths in hwmon_pwm_enable return success on failure
or leave manual mode running without the thermal safeguard?

When tuxi_sg_write_duty() fails and reverting SMOD to auto succeeds, break
falls through to schedule_delayed_work(&data->sg_work, ...) and returns 0,
hiding the error from userspace and needlessly arming sg_work in auto mode.

When reverting SMOD to auto also fails, returning -EIO skips
schedule_delayed_work(&data->sg_work, ...), leaving both the EC and
data->fan_mode_is_manual in manual mode with no safeguard running; a later
retry of writing 1 to pwm1_enable then exits early on
data->fan_mode_is_manual =3D=3D param without starting sg_work.

Also, switching from manual to auto does not call
cancel_delayed_work(&data->sg_work), leaving the 1-second timer armed for a
spurious wakeup.

[ ... ]

> +	/* Check fan count. Quit if no or too many fans exist. */
> +	ret =3D tuxi_eval_get(data, TUXI_TFAN_METHOD_GET_FAN_COUNT, &retval);
> +	if (ret || !retval || retval > TUXI_MAX_FAN_COUNT)
> +		return -ENODEV;
> +
> +	data->fan_count =3D retval;

[Severity: Medium]
Can a negative GCNT return value bypass the fan_count bounds check and
overflow data->fan_types[]?

tuxi_eval_int() stores an unsigned 64-bit ACPI integer into signed long long
and only rejects data =3D=3D -1, so any other value with bit 63 set returns=
 as a
negative long long.  The signed check retval > TUXI_MAX_FAN_COUNT is false
for negative values, and data->fan_count =3D retval truncates it to u8.

For example, retval =3D=3D -2 truncates to fan_count =3D 254, causing a heap
out-of-bounds write past data->fan_types[] in the loop below, while
retval =3D=3D -256 truncates to fan_count =3D 0, causing
max_array(data->min_duty, data->fan_count) in tuxi_sg_write_duty() to
underflow u8 __len to 255 and read out of bounds.  Using u64 in
tuxi_eval_int() (checking data =3D=3D U64_MAX) or rejecting retval < 0 prev=
ents
this.

[ ... ]

> +	for (i =3D 0; i < data->fan_count; ++i) {
> +		ret =3D tuxi_eval_get_1(data, TUXI_TFAN_METHOD_GET_FAN_TYPE, i, &retva=
l);
> +		if (ret)
> +			return ret;
> +		if (retval >=3D ARRAY_SIZE(tuxi_fan_type_labels))
> +			return -ENODEV;
> +		data->fan_types[i] =3D tuxi_fan_type_labels[retval];
> +	}

[Severity: Medium]
Can a negative GTYP return value read out of bounds before
tuxi_fan_type_labels[] on 32-bit x86?

TUXEDO_NBXX_ACPI_TUXI has no 64BIT dependency (X86_PLATFORM_DEVICES depends
only on X86), so it builds on CONFIG_X86_32.  There,
ARRAY_SIZE(tuxi_fan_type_labels) is 32-bit size_t and promotes to 64-bit
signed long long in the comparison, so a negative retval (other than -1)
passes the check and stores a corrupted pointer in data->fan_types[i], which
tuxi_hwm_read_string() later dereferences on world-readable label reads.

> +	/* Make sure the device is reset to automatic mode after the driver is =
removed. */
> +	ret =3D devm_add_action_or_reset(&pdev->dev, tuxi_set_auto_mode, data);
> +	if (ret)
> +		return -ENODEV;
> +
> +	ret =3D devm_delayed_work_autocancel(&pdev->dev, &data->sg_work, tuxi_s=
g_periodic_work);
> +	if (ret)
> +		return -ENODEV;

[Severity: Low]
Should these error paths return ret instead of masking it as -ENODEV?

devm_add_action_or_reset() and devm_delayed_work_autocancel() return -ENOMEM
on allocation failure, and converting that to -ENODEV makes the driver core
treat the failure as a benign non-match and suppress probe diagnostics.

> +	hwmdev =3D devm_hwmon_device_register_with_info(&pdev->dev, "tuxedo_nbx=
x_acpi_tuxi",
> +						      data, &tuxi_hwminfo, NULL);

[Severity: Low]
Should this patch also add a Documentation/hwmon/tuxedo_nbxx_acpi_tuxi.rst
file?

Documentation/hwmon/submitting-patches.rst requires documenting every new
hwmon driver under Documentation/hwmon/.  This driver has several
non-obvious sysfs behaviors currently only described in source comments,
including global pwm1_enable with read-only pwm2..N_enable, requested rather
than clamped pwmN reads in manual mode, the ~25% minimum non-zero duty, and
the 70/80/90 C safeguard thresholds.

[ ... ]

> +static int tuxi_suspend(struct device *dev)
> +{
> +	struct tuxi_drv_data *data;
> +
> +	data =3D dev_get_drvdata(dev);
> +	cancel_delayed_work_sync(&data->sg_work);
> +
> +	return 0;
> +}

[Severity: Medium]
Does tuxi_suspend() leave the EC in manual fan mode while the thermal
safeguard worker is stopped?

DEFINE_SIMPLE_DEV_PM_OPS() wires tuxi_suspend() into .suspend, .freeze, and
.poweroff.  During s2idle (where the EC retains manual fan mode) or
hibernation .freeze (where the CPUs stay active compressing and writing the
image), fans can remain pinned at 0% or low duty without sg_work running.
Switching the EC to TUXI_TFAN_FAN_MODE_AUTO here while keeping
data->fan_mode_is_manual unchanged preserves thermal safety, since
tuxi_resume() already restores the saved mode and duty cycles.

[ ... ]

> +	if (data->fan_mode_is_manual) {
> +		tuxi_sg_calc_min_duty(data);
> +		for (i =3D 0; i < data->fan_count; i++) {
> +			ret =3D tuxi_sg_write_duty(data, i, data->req_duty[i], true);
> +			if (ret)
> +				dev_warn(data->dev, "Failed to restore pwm duty cycles\n");
> +		}
> +
> +		schedule_delayed_work(&data->sg_work, msecs_to_jiffies(TUXI_SAFEGUARD_=
PERIOD));
> +	}

[Severity: Medium]
Can a failed write in tuxi_resume() leave data->curr_duty[] stale so
tuxi_sg_periodic_work() permanently skips updating that fan?

When tuxi_sg_write_duty(..., true) fails on resume, data->curr_duty[i] still
holds the pre-suspend value.  Subsequent safeguard ticks call
tuxi_sg_write_duty(..., false), which skips SSPD whenever
new_duty =3D=3D data->curr_duty[i].  If the EC reset fan control across sus=
pend,
the fan can stay at its post-resume state (potentially stopped even at
>=3D 90 C) until the computed target duty changes.  Invalidating curr_duty[=
i]
or bailing to auto mode on error would avoid this.

[ ... ]

> +static struct platform_driver tuxi_platform_driver =3D {
> +	.driver =3D {
> +		.name =3D "tuxedo_nbxx_acpi_tuxi",
> +		.acpi_match_table =3D tuxi_acpi_device_ids,
> +		.pm =3D pm_sleep_ptr(&tuxi_pm_ops),
> +	},
> +	.probe =3D tuxi_platform_probe,
> +};

[Severity: Medium]
Should tuxi_platform_driver implement a .shutdown callback to return the EC
to automatic fan mode on reboot, poweroff, or kexec?

device_shutdown() invokes ->shutdown() callbacks and does not unbind drivers
or run devm_add_action_or_reset() actions such as tuxi_set_auto_mode().  If
manual fan control with a low or 0% duty cycle is active at shutdown, the EC
stays in manual mode without the thermal safeguard during warm reboot into
UEFI, another OS, or a kexec kernel that does not load this driver.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-tuxi-v4=
-1-3d280240ef4c@tuxedocomputers.com?part=3D1
