Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607165;
	b=fUMudNClvtnvOogs2Nw53QMqbC5xKMOzwpj3ubsMTMswEjqVZiHKbIEQZ9SqeERqAhul
	 6XshVhsY+HZKSS3tN2KpckkQzEahyXESOpucJVZPSpV0kvU+dShZAywBHm05eMM8waaxI
	 mss+ecggSjMRt03L8Bkc/5RPRsSf6qDXEVyrsD6gpnN/t8ZpU4is4i046ulrzwJeNcQ7f
	 yU2ULxCAxUNUpx457/ImSqHyhoPKPN1O+IMBit1hwFsHizS3/xLxKVWqMNRrM3LTRXEKb
	 QMbHemM00epF7FFbwHX9FVpFA4tr5l6sxn+FukaqILcjGQTCcQqFJoR8O2/XYUN3xdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607165;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1kbwJp0OHTIoc0QDOdaijZaC0/+GZl0wQPs7d4N6QnI=;
	b=xlFVrkx5d/WWRobdTZ+5ZKIGjmqGLMwJFrMKGiTZZf1NIUb/YxCJmqcZHByNpmjyEGNF
	 ryh3qOO6fhrUkZ0Us3pfQwLOKU4fgxQ54O7fMMFVSBSNNEASz63/fvtgTOy1OP5P99lCn
	 JWPds/Un7BlAT+01xb3SXTECplJEKilav+ywnzGeb3yv6+KQ9OfABbeCYxJCltTjXVrfH
	 HRHJKAbeaaUK6O8foNgDv1DgKJtN917XNAF9yqHD2yFtL+ospJYNCCU84B5ujad3Vd5sF
	 08QDs7AXRSvCK2VfUauv7yp5L0elhAGlZp9yzAX89zDuDozNwAA4tRVjqT4MMjCiz2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JwddiY+P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 766E0606A693
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 15:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JwddiY+P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0092F1F000DB;
	Fri, 18 Dec 2026 15:19:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797607165;
	bh=1kbwJp0OHTIoc0QDOdaijZaC0/+GZl0wQPs7d4N6QnI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JwddiY+PFaecSZopdW6G0eWFYBakRLGjKHH1HhGW7CdRbhHsOXsJbIVSMv3heOUlA
	 DFHZZ6lFqk2eFKRr4cDuutXzwuB5sKc2dhA1iQKWMnm5sHdkUF6C6mSt8RVuOXgzmU
	 jdHHfarNF+eS+O6RGPw15zs6EpYUjuebYLaWXI4cYrLH2o+DweZlGvg0He03wOJojw
	 y9skTUJV6AQaUo7DFW1QeHZ2kkczYGXWbIHl18SBh6hKfQcfQ2x/B/tmeB32c0tp6T
	 NdorUAV7Q/OWWixy0ZnuknF5+s5w0EQS/OEAI+5ZuT2r7k5wfsuw9n5sUiQXkazQj8
	 PXDXncr0GKtSw==
Message-ID: <sashiko-outbox-277999@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] hwmon: (democonsumer) example NOT TO MERGE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Kemnade" <andreas@kemnade.info>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261218-hwmon-readout-v1-2-8d4cdeb2c2d1@kemnade.info>
References: <20261218-hwmon-readout-v1-0-8d4cdeb2c2d1@kemnade.info>
 <20261218-hwmon-readout-v1-2-8d4cdeb2c2d1@kemnade.info>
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
Date: Fri, 18 Dec 2026 15:19:24 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] hwmon: use-after-free in hwmon_device_unregister() after
  device_unregister()
- [Medium] hwmon: uninitialized val logged in hwmonconsumer_worker() on
  read failure
- [Medium] hwmon: leaked fwnode reference in hwmon_get_attribute()
- [Medium] hwmon: misspelled HMWON_CONSUMER namespace in
  hwmon_get_attribute()
- [Medium] hwmon: __hwmon_device_register() error unwind fails to clear
  hwdev->chip
- [Medium] hwmon: unlocked read of hwmon_dev->chip in
  hwmon_get_attribute()
- [Low] hwmon: missing trailing newline in dev_err_probe() in
  hwmonconsumer_probe()
- [Low] hwmon: NOT TO MERGE demo consumer violates hwmon policy and
  guidelines
- [Low] hwmon: undocumented vendorless DT bindings and missing OF
  dependency
- [Low] hwmon: missing kernel-doc parameters for
  devm_hwmon_get_attribute()
--

commit 624995d200c302a909234595b45e4af80c085f60
Author: Andreas Kemnade <andreas@kemnade.info>

hwmon: (democonsumer) example NOT TO MERGE

This commit adds a demo platform driver that reads a temperature attribute
from an hwmon sensor every 10 seconds via the new hwmon consumer interface.

> diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
> index 37d8611932f1c..b24d366c9a207 100644
> --- a/drivers/hwmon/Kconfig
> +++ b/drivers/hwmon/Kconfig
> @@ -36,6 +36,12 @@ config HWMON_DEBUG_CHIP
>  	  a problem with I2C support and want to see more of what is going
>  	  on.
> =20
> +
> +config HWMON_DEMOCONSUMER
> +	tristate  "Hardware Monitoring demo consumer"
> +	help
> +	  Demo consumer
> +
>  comment "Native drivers"

[Severity: Low]
This demo consumer is marked "NOT TO MERGE", yet exposes an unconstrained
HWMON_DEMOCONSUMER tristate under drivers/hwmon/ that allyesconfig and
allmodconfig builds will compile.  It also violates several rules in
Documentation/hwmon/submitting-patches.rst: hwmonconsumer_worker() logs two
dev_info() messages every 10 seconds, democonsumer.c includes headers out of
alphabetical order with an unused linux/slab.h, Kconfig and Makefile entries
are not alphabetically ordered with no Documentation/hwmon/ entry, and there
are checkpatch --strict issues (extra blank line, double space after trista=
te,
two-word help text, and a trailing blank line at end of file).

[ ... ]

> diff --git a/drivers/hwmon/democonsumer.c b/drivers/hwmon/democonsumer.c
> new file mode 100644
> index 0000000000000..573ed3a3ba847
> --- /dev/null
> +++ b/drivers/hwmon/democonsumer.c
> @@ -0,0 +1,91 @@

[ ... ]

> +static void hwmonconsumer_worker(struct work_struct *work)
> +{
> +	struct hwmonconsumer_drvdata *drvdata =3D container_of(work,
> +							     struct hwmonconsumer_drvdata,
> +							     work.work);
> +	long val;
> +	int err;
> +	/*
> +	 * this could be drm_pipe_update handler preparing for an
> +	 * EPD display update
> +	 */
> +	dev_info(drvdata->dev, "scheduling read\n");
> +	/*
> +	 * power_on_epd(); some sensors work only if EPD PMIC also enables power
> +	 * read_temperature();
> +	 */
> +	err =3D hwmon_read_attribute(drvdata->hwmon, &val);
> +	if (err)
> +		dev_err(drvdata->dev, "get temperature failed: %d\n", err);
> +
> +	dev_info(drvdata->dev, "temperature %ld\n", val);
> +	/*
> +	 * tune_update_to_temperature(val);
> +	 * do_update();
> +	 * power_off_epd();
> +	 */
> +	schedule_delayed_work(&drvdata->work, secs_to_jiffies(10));
> +}

[Severity: Medium]
Does hwmonconsumer_worker() log uninitialized stack memory in val when
hwmon_read_attribute() fails?

When the backing hwmon device is unregistered, hwmon_read_attribute() retur=
ns
-ENODEV without writing *val, and execution falls through to dev_info()
instead of taking an else branch.  schedule_delayed_work() also reschedules
the worker every 10 seconds even after a permanent -ENODEV, repeating the
error and uninitialized-value log output until unbound.

[Severity: High]
In commit "hwmon: Add consumer interface", does hwmon_device_unregister()
trigger a use-after-free on hwdev after device_unregister()?

drivers/hwmon/hwmon.c:hwmon_device_unregister() {
    ...
	if (likely(sscanf(dev_name(dev), HWMON_ID_FORMAT, &id) =3D=3D 1)) {
		device_unregister(dev);
		ida_free(&hwmon_ida, id);
	} else
		dev_dbg(dev->parent,
			"hwmon_device_unregister() failed: bad class ID!\n");
    ...
	guard(mutex)(&hwdev->lock);
	hwdev->chip =3D NULL;
}

device_unregister(dev) calls put_device(dev), which synchronously invokes
hwmon_dev_release() (calling mutex_destroy(&hwdev->lock) and kfree(hwdev))
when no consumer holds a reference, before hwmon_device_unregister() locks
hwdev->lock and clears hwdev->chip.  Even when a consumer holds a reference,
a concurrent hwmon_release_attribute() can drop the last reference before
hwdev->lock is acquired.  Calling device_del(dev), clearing hwdev->chip und=
er
hwdev->lock, and then calling put_device(dev) avoids this.

[Severity: Medium]
In commit "hwmon: Add consumer interface", can a failing
__hwmon_device_register() leave a racing consumer calling ops->read() on
freed provider state?

Between device_register(hdev) and the error unwinds for
hwmon_thermal_register_sensors() or hwmon_pec_register(), a consumer can lo=
ok
up hdev via class_find_device_by_fwnode() and take a reference:

CPU0                                CPU1
__hwmon_device_register()
  hwdev->chip =3D chip
  device_register(hdev)
                                    hwmon_get_attribute()
                                      class_find_device_by_fwnode()
  hwmon_thermal_register_sensors()
    -> fails
  device_unregister(hdev)
  /* hwdev->chip stays non-NULL */
  provider probe unwinds drvdata
                                    hwmon_read_attribute()
                                      hwdev->chip->ops->read()
                                        <-- use-after-free

Those error paths call device_unregister(hdev) without clearing
hwdev->chip =3D NULL under hwdev->lock, so the consumer's reference keeps h=
wdev
alive with a non-NULL chip and later hwmon_read_attribute() calls invoke
ops->read() after provider probe unwind.

[ ... ]

> +	drvdata->dev =3D &pdev->dev;
> +	drvdata->hwmon =3D devm_hwmon_get_attribute(&pdev->dev, 0, hwmon_temp, =
hwmon_temp_input);

[Severity: Medium]
In commit "hwmon: Add consumer interface", does hwmon_get_attribute() leak
the hwmonspec.fwnode reference on every successful device lookup?

fwnode_property_get_reference_args() requires the caller to call
fwnode_handle_put(hwmonspec.fwnode), but hwmon_get_attribute() only calls it
in the if (!hdev) branch, leaking the reference on both the success return
and all err_put paths.

[Severity: Medium]
In commit "hwmon: Add consumer interface", does hwmon_get_attribute() have a
data race on hwmon_dev->chip?

hwmon_device_unregister() clears hwdev->chip under hwdev->lock and
hwmon_read_attribute() checks it under hwdev->lock, but hwmon_get_attribute=
()
reads hwmon_dev->chip and dereferences hattr->ops->read without taking
hwmon_dev->lock:

CPU0                                CPU1
hwmon_get_attribute()               hwmon_device_unregister()
  class_find_device_by_fwnode()
  if (!hwmon_dev->chip)
                                      guard(mutex)(&hwdev->lock)
                                      hwdev->chip =3D NULL
  if (!hattr->ops->read)  <-- data race

Holding hwmon_dev->lock across the hwmon_dev->chip check and attribute look=
up
serializes hwmon_get_attribute() with hwmon_device_unregister().

[Severity: Low]
In commit "hwmon: Add consumer interface", the kernel-doc comment for
devm_hwmon_get_attribute() in include/linux/hwmon.h omits @dev, @index,
@type, and @attr, causing W=3D1 and scripts/kernel-doc warnings.

> +	if (IS_ERR(drvdata->hwmon))
> +		return dev_err_probe(&pdev->dev, PTR_ERR(drvdata->hwmon),
> +				     "failed to get hwmon attribute");

[Severity: Low]
Should this dev_err_probe() format string end with \n?

__dev_probe_failed() passes the format string verbatim to
device_set_deferred_probe_reason(), and deferred_devs_show() relies on a
trailing newline when printing /sys/kernel/debug/devices_deferred, so
omitting it concatenates the next deferred device onto the same line.

[ ... ]

> +static const struct of_device_id hwmonconsumer_dt_ids[] =3D {
> +	{
> +		.compatible =3D "hwmondemoconsumer",
> +	}, {
> +		/* sentinel */
> +	}
> +};

[Severity: Low]
Is "hwmondemoconsumer" missing a vendor prefix and Devicetree binding
documentation?

Neither this compatible string nor the hwmon-sensors and #hwmon-sensor-cells
properties are documented under Documentation/devicetree/bindings/.  In
addition, hwmonconsumer_driver only provides an of_match_table, yet
HWMON_DEMOCONSUMER in drivers/hwmon/Kconfig has no depends on OF (or
OF || COMPILE_TEST).

[ ... ]

> +MODULE_IMPORT_NS("HWMON_CONSUMER");

[Severity: Medium]
In commit "hwmon: Add consumer interface", hwmon_get_attribute() in
drivers/hwmon/hwmon.c is exported as
EXPORT_SYMBOL_NS_GPL(hwmon_get_attribute, "HMWON_CONSUMER") with M and W
transposed.  Any loadable module importing "HWMON_CONSUMER" and calling
hwmon_get_attribute() directly will fail modpost namespace checks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-hwmon-read=
out-v1-0-8d4cdeb2c2d1@kemnade.info?part=3D2
