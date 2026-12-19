Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698254;
	b=vy2scQ4Uoo33tBI1gGC0olSW7atXSuC8g+0lhAy1fJjw8gsHeOYRdQ9aodvsvbF3FPHH
	 WuJt6TXNhve/mGGyPNMcX5NDe+bL55V6RgbYeW60Du9Ufw5enOP0rLhdv4JHZnNAQYKYk
	 KamXpcU365BncUVfY73p6RQB1vroisN5wQ8xbZGQPuTW0cBunB55xEHE5KjqsymK9FIWY
	 fDvx8d5L3AzXPgnErkJ4cS7Yoo7vL5qRyhXBGZIsc0L9IOc0viTSJxVX1fKyGi1sInnO7
	 Txvmiy5O35VOfjeIETJZv735ErcX+VHAj8nH/W4u7Or+y2jgUMvIjp4quVu1DGzQvWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698254;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uVJFebOJjlT4YdDliyRc9lR2PAQqYf7UNpfyugmMOa8=;
	b=4UzXEHZMx10KAQx7zv3RraMsqqTr4lRqZ7MWaqh2uZCdi4dBqHDQu79qch78lnroTFm2
	 kT6ZsQzvbCuU9c4DFJ/pz8II/0dpNSBPCb465HFwsTcC0kLc6OaS/OeVs9sp6ZYvBfwha
	 MkN7SXgMIM1Am4aVRc/71KqJ6yJoO9hcEZ3zx50ARsdFQiRD/Zlgjje6p0HcR8ObYqi/y
	 ZcDTZyjWFMaua4nKdQkOkEcf/IB4bgZcox2fiFmhcJ/njnhwuOxyjyqTrU8EUY1/CGlLi
	 ZKwRTpESBF0VJeD2pe0SoSzjfqpfiOT+qWNQJdPXiPW7/LfUC3qPmcrtEk8CdOpOSzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NGlokG6u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A57A3606A32F;
	Sat, 19 Dec 2026 16:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NGlokG6u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F6BE1F000DB;
	Sat, 19 Dec 2026 16:37:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797698254;
	bh=uVJFebOJjlT4YdDliyRc9lR2PAQqYf7UNpfyugmMOa8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NGlokG6u8ULVa/RUEW9HeHUTM2cHSyK+c8S00Zznz0Y+a5sodchBENeW9Dl8yuoS4
	 Lj4rwdsaw1oDPBphEwRrPJ4i3LE7ZIr1O6tKY+9Y3c7iYQg4Hl4OwP/iJGMadl/fDH
	 7HkTZjPeE68edgmCwoEEk5JyTIbNKojHrdrmQHkPRndpBB579QSUiXslAP2Bnklsnj
	 6ZQFffWDK36MsszmG9Rc79PBRW/mM3+b1MM2Q7F810BWPOHleXIQYDXBZ36jcoCIWa
	 eEFmzMlgAct4TrxzJmu/0KooqBtBs0nxLOqh8iwQndEHj3BBRC0yn+M0NJGoR29iwU
	 T0nV/kUrnY1cw==
Message-ID: <sashiko-outbox-279671@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/3] hwmon: register inputs as IIO channels
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pablo Mazzini" <pmazzini@gmail.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219162102.25791-3-pmazzini@gmail.com>
References: <20261219162102.25791-1-pmazzini@gmail.com>
 <20261219162102.25791-3-pmazzini@gmail.com>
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
Date: Sat, 19 Dec 2026 16:37:33 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] hwmon: incompatible IIO channel mapping for ti,ina2xx DT
  bindings
- [Medium] hwmon: use-after-free of channels array in
  hwmon_iio_register()
- [Medium] hwmon: unstable DT IIO channel numbering in
  hwmon_iio_register()
- [Medium] hwmon: lockdep recursive locking in hwmon_iio_read_raw()
- [Medium] hwmon: heap buffer overflow in hwmon_iio_register()
- [Medium] hwmon: ancestor of_node #io-channel-cells collision in
  hwmon_iio_register()
- [Low] hwmon: unchecked long to int truncation in hwmon_iio_read_raw()
- [Low] hwmon: undisclosed IIO userspace ABI and with_info limit in docs
- [Low] hwmon: missing OF dependency for CONFIG_HWMON_IIO in Kconfig
--

commit b69faf77e3edfb57ad8c554df9877521f7a30bb4
Author: Pablo Mazzini <pmazzini@gmail.com>

hwmon: register inputs as IIO channels

This commit adds a CONFIG_HWMON_IIO option that registers voltage, current,
temperature, and humidity inputs from hwmon devices as processed IIO channe=
ls
when their devicetree node has an #io-channel-cells property.

> diff --git a/Documentation/hwmon/hwmon-kernel-api.rst b/Documentation/hwm=
on/hwmon-kernel-api.rst
> index c3eb433a78f61..cc84ed4707f60 100644
> --- a/Documentation/hwmon/hwmon-kernel-api.rst
> +++ b/Documentation/hwmon/hwmon-kernel-api.rst
> @@ -105,6 +105,13 @@ the sensor is attached to a thermal zone, it also no=
tifies the thermal
>  subsystem to update the thermal zone. hwmon_notify_event() returns 0 on
>  success or a negative error code on failure.
> =20
> +There is no API for other kernel drivers to read hardware monitoring
> +attributes directly. With CONFIG_HWMON_IIO, if the devicetree node of the
> +device has an ``#io-channel-cells`` property, its voltage, current,
> +temperature and humidity inputs are also registered as processed IIO
> +channels, in the order of the chip description, so that other drivers can
> +read them with the IIO consumer API through an ``io-channels`` property.

[Severity: Low]
Should this documentation and the commit message mention both the new
userspace IIO ABI and the register_with_info() requirement?

devm_iio_device_register() exposes a full userspace IIO device under
/sys/bus/iio/devices/iio:deviceX/ and /dev/iio:deviceX duplicating the
hwmon sensors, rather than only an in-kernel consumer interface.  Also,
__hwmon_device_register() gates hwmon_iio_register() on chip &&
chip->ops->read, which silently skips drivers using
[devm_]hwmon_device_register_with_groups() despite the commit message
saying a board can use any hwmon driver without changing it.

> diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
> index 247507a4ddde1..8a550f106aba3 100644
> --- a/drivers/hwmon/Kconfig
> +++ b/drivers/hwmon/Kconfig
> @@ -36,6 +36,15 @@ config HWMON_DEBUG_CHIP
>  	  a problem with I2C support and want to see more of what is going
>  	  on.
> =20
> +config HWMON_IIO
> +	bool "Register hardware monitoring inputs as IIO channels"
> +	depends on IIO=3Dy || IIO=3DHWMON
> +	help
> +	  Say Y here to register the voltage, current, temperature and
> +	  humidity inputs of a hardware monitoring device as IIO channels
> +	  when its devicetree node has an #io-channel-cells property, so
> +	  that other drivers can read them with the IIO consumer API.

[Severity: Low]
Should config HWMON_IIO also depend on OF?

hwmon_iio_register() is only called when
of_property_present(hdev->of_node, "#io-channel-cells") is true, which
always evaluates to false when CONFIG_OF is disabled, leaving this option
selectable as unreachable dead code on non-OF builds.

> diff --git a/drivers/hwmon/hwmon.c b/drivers/hwmon/hwmon.c
> index 73a818806d3d2..9fad19a7e52e1 100644
> --- a/drivers/hwmon/hwmon.c
> +++ b/drivers/hwmon/hwmon.c

[ ... ]

> @@ -311,6 +313,133 @@ static void hwmon_thermal_notify(struct device *dev=
, int index)
>  	}
>  }
> =20
> +/* IIO channel handling */

[ ... ]

> +static int hwmon_iio_read_raw(struct iio_dev *indio_dev,
> +			      struct iio_chan_spec const *chan,
> +			      int *val, int *val2, long mask)
> +{
> +	struct device *hdev =3D iio_device_get_drvdata(indio_dev);
> +	struct hwmon_device *hwdev =3D to_hwmon_device(hdev);
> +	const struct hwmon_iio_type *t =3D &hwmon_iio_types[chan->address];
> +	long v;
> +	int ret;
> +
> +	if (mask !=3D IIO_CHAN_INFO_PROCESSED)
> +		return -EINVAL;
> +
> +	guard(mutex)(&hwdev->lock);

[Severity: Medium]
Can acquiring hwdev->lock here trigger a lockdep recursive locking splat
when one hwmon driver reads an IIO channel exposed by another?

__hwmon_device_register() initializes hwdev->lock with plain mutex_init(),
putting every hwmon_device mutex in a single static lockdep class.  An
IIO-consuming hwmon driver such as ntc_thermistor already holds its own
hwdev->lock while reading the provider's IIO channel:

hwmon_attr_show()
  mutex_lock(&consumer_hwdev->lock)
  ntc_read() -> ntc_adc_iio_read() -> iio_read_channel_processed_scale()
    ...
      hwmon_iio_read_raw()
        mutex_lock(&provider_hwdev->lock)  <-- lockdep recursive locking

If an ancestor of_node collision resolves a hwmon device to itself, this
also becomes a real self-deadlock.  Registering a per-device
lock_class_key with lockdep_register_key() and mutex_init_with_key() (as
the IIO core does) avoids the false-positive splat.

> +
> +	ret =3D hwdev->chip->ops->read(hdev, t->type, t->input, chan->channel, =
&v);
> +	if (ret < 0)
> +		return ret;
> +
> +	*val =3D v;
> +
> +	return IIO_VAL_INT;
> +}

[Severity: Low]
Can assigning long v to int *val silently truncate out-of-range readings
on 64-bit kernels?

Drivers such as macsmc_hwmon_read_key() in drivers/hwmon/macsmc-hwmon.c
can clamp overflowed readings to LONG_MAX or LONG_MIN, which silently
truncates to -1 or 0 here instead of returning -EOVERFLOW.

[ ... ]

> +static int hwmon_iio_register(struct device *hdev)
> +{
> +	struct hwmon_device *hwdev =3D to_hwmon_device(hdev);
> +	const struct hwmon_channel_info * const *info =3D hwdev->chip->info;
> +	const struct hwmon_ops *ops =3D hwdev->chip->ops;
> +	void *drvdata =3D dev_get_drvdata(hdev);
> +	struct iio_chan_spec *channels;
> +	struct iio_dev *indio_dev;
> +	int i, j, n =3D 0;
> +
> +	for (i =3D 0; info[i]; i++) {
> +		const struct hwmon_iio_type *t =3D hwmon_iio_find_type(info[i]->type);
> +
> +		for (j =3D 0; t && info[i]->config[j]; j++)
> +			if ((info[i]->config[j] & BIT(t->input)) &&
> +			    hwmon_is_visible(ops, drvdata, t->type, t->input, j))
> +				n++;
> +	}
> +
> +	if (!n)
> +		return 0;
> +
> +	channels =3D devm_kcalloc(hdev, n, sizeof(*channels), GFP_KERNEL);
> +	if (!channels)
> +		return -ENOMEM;
> +
> +	n =3D 0;
> +	for (i =3D 0; info[i]; i++) {
> +		const struct hwmon_iio_type *t =3D hwmon_iio_find_type(info[i]->type);
> +
> +		for (j =3D 0; t && info[i]->config[j]; j++) {
> +			if (!(info[i]->config[j] & BIT(t->input)) ||
> +			    !hwmon_is_visible(ops, drvdata, t->type, t->input, j))
> +				continue;
> +
> +			channels[n].type =3D t->iio_type;
> +			channels[n].indexed =3D 1;
> +			channels[n].channel =3D j;
> +			channels[n].address =3D t - hwmon_iio_types;
> +			channels[n].info_mask_separate =3D BIT(IIO_CHAN_INFO_PROCESSED);
> +			n++;
> +		}
> +	}

[Severity: High]
Does packing only hwmon_iio_types[] break existing ti,ina2xx devicetrees
that already carry #io-channel-cells =3D <1>?

Documentation/devicetree/bindings/hwmon/ti,ina2xx.yaml and in-tree board
files such as arch/arm64/boot/dts/xilinx/zynqmp-zcu102-revA.dts already
use #io-channel-cells =3D <1> with indices 0..3 matching
drivers/iio/adc/ina2xx-adc.c (0: shunt voltage, 1: bus voltage, 2: power,
3: current).  Because hwmon_iio_register() skips hwmon_power,
drivers/hwmon/ina2xx.c registers only three channels with current at
index 2 and nothing at index 3, so consumers silently read current instead
of power on index 2 and fail with -EINVAL on index 3 (and iio-hwmon
consumers wrap the hwmon device into a duplicate hwmon device).

[Severity: Medium]
Can the second hwmon_is_visible() pass overflow the channels[] buffer?

The first pass sizes channels[] from hwmon_is_visible(), then n is reset
to 0 without saving the allocated count and the second pass calls
hwmon_is_visible() again with no bounds check.  Drivers whose
ops->is_visible() does live bus I/O, such as smpro_is_visible() in
drivers/hwmon/smpro-hwmon.c, can return 0 in the first pass and 0444 in
the second, writing past the end of channels[].  Sizing the allocation
from chip->info[i]->config[j] and calling hwmon_is_visible() once (as
__hwmon_create_attrs() does) avoids this.

[Severity: Medium]
Does packing visible channels contiguously in chip->info[] order create an
unstable devicetree io-channels ABI?

Because hwmon_iio_info leaves fwnode_xlate NULL,
__fwnode_iio_simple_xlate() maps DT specifier args[0] directly to
channels[args[0]] and ignores extra cells.  Any change to chip->info[]
ordering, a new type added to hwmon_iio_types[], or dynamic visibility
based on DT properties (such as ltc2991_is_visible() in
drivers/hwmon/ltc2991.c) silently shifts all subsequent channel indices,
causing consumers to read the wrong sensor or fail with -EINVAL.

> +
> +	indio_dev =3D devm_iio_device_alloc(hdev, 0);
> +	if (!indio_dev)
> +		return -ENOMEM;
> +
> +	indio_dev->name =3D hwdev->name;
> +	indio_dev->info =3D &hwmon_iio_info;
> +	indio_dev->modes =3D INDIO_DIRECT_MODE;
> +	indio_dev->channels =3D channels;
> +	indio_dev->num_channels =3D n;
> +	iio_device_set_drvdata(indio_dev, hdev);
> +
> +	return devm_iio_device_register(hdev, indio_dev);
> +}

[Severity: Medium]
Can channels be freed while an in-kernel IIO consumer still holds a
reference to indio_dev, causing a use-after-free?

__fwnode_iio_channel_get() takes a reference on indio_dev->dev (not hdev)
and stores chan->channel =3D &indio_dev->channels[index], while channels is
bound to hdev's devres list:

CPU0                          CPU1
                              devm_iio_channel_get()
                                chan->channel =3D &channels[idx]
hwmon_device_unregister(hdev)
  device_del(hdev)
    devres_release_all(hdev)
      iio_device_unregister()
      put_device(&indio_dev->dev)
      kfree(channels)
                              iio_get_channel_ext_info_count(chan)
                                chan->channel->ext_info
                                  <-- use-after-free

Helpers like iio_get_channel_ext_info_count() and iio_lookup_ext_info()
dereference chan->channel->ext_info without checking indio_dev->info.
Allocating channels inside indio_dev's private data via
devm_iio_device_alloc(hdev, array_size(n, sizeof(*channels))) ties its
lifetime to indio_dev.

[ ... ]

> @@ -1028,6 +1157,15 @@ __hwmon_device_register(struct device *dev, const =
char *name, void *drvdata,
>  		}
>  	}
> =20
> +	if (chip && chip->ops->read &&
> +	    of_property_present(hdev->of_node, "#io-channel-cells")) {
> +		err =3D hwmon_iio_register(hdev);
> +		if (err) {
> +			device_unregister(hdev);
> +			goto ida_remove;
> +		}
> +	}

[Severity: Medium]
Can inheriting an ancestor of_node cause hwmon_iio_register() to collide
with a real IIO provider on the same devicetree node?

Earlier in __hwmon_device_register(), hdev->of_node walks up tdev->parent
when dev->of_node is NULL.  PMIC bindings such as marvell,88pm886-a1 place
#io-channel-cells =3D <1> on the parent PMIC node and attach the real GPADC
iio_dev to dev->parent's fwnode, so any hwmon or power_supply child
without its own of_node inherits that property and registers a competing
iio_dev on the same fwnode (and a single node registering multiple hwmon
devices collides the same way).  Because bus_find_device_by_fwnode() in
__fwnode_iio_channel_get() returns only the first matching iio_dev, probe
order can hijack io-channels lookups away from the real ADC.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219162102.2579=
1-1-pmazzini@gmail.com?part=3D2
