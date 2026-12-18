Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607007;
	b=W0MQm+ykg8POuXHSOeSIlDz1CI6uJx1/buQufjSnSQ1WCal/WOlIet0vMVKZF/yfj+O+
	 M9LLg8XEXV6dbrht3RypSPFC/h2EsFxCt+OF7t3/EU8qPvSbwiukq73oBK2ZruCD7EP7p
	 RGE8aExkED/Q91gPtmAJ8nDzpcwA1CECCEYBNBWzPuq5bUUKBitqWpjXrMch5Ebfj7VVm
	 K6kjocaxItCzTy3AP7MKqaOQlv09E1Bz9TIpQVe+kFO0UFRoiu34pz98v0Jh0PxCXF6z4
	 eD3vK17byPQZ90HW3igEOjEHU2e3J6r2r2le8+n4TA7GWWm0VcXymhLOrSRy/9uXFfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607007;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=M5/0rgR4K8UYnzRhPdL04Gyts3YLygXuWoClKUDpOkQ=;
	b=z2BSXFKKI/O8SGAicDcFmDSACNAa5XSuJwn/K1oqqC37O19ZZBQ14Xy3Q+EIsGMCUpPa
	 +UGTyRJm274e1iHASz7bvABZmM13NQyf42RHr6EpshOAGRo17U80CQPTp9iaN+B8CEQ9M
	 M/0bTVjz7bgCwanxrG9fdebdTXe5f5tOZQUVa557oFl6VIzIrkiV2lw1ix+AV3Z84zV2y
	 7X2HxKVqn6dUvWJeVT3058tzvpoouSIUgV2nbebfz0i0VCwK2fNSn7HrIA/BFtfFGNIL7
	 xUF1Iftnwklpr657Ki1/DARZnmm9q19/Zlu3h/IPH6jG8GaFjmzvayv5Qgu8kewGCkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1vu701J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07AB7606A68A
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 15:16:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1vu701J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F1F01F000DD;
	Fri, 18 Dec 2026 15:16:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797607006;
	bh=M5/0rgR4K8UYnzRhPdL04Gyts3YLygXuWoClKUDpOkQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n1vu701JTUV5kmzn31yia9L62t6h6pcdq3snBk89D4uI442Ci2Gd0jHqO6sdQRSS8
	 PDFaVEmlKg15kYpFs4nGKyA1s2GI5ME7iqAAWdkxt7QKZCkZu4vH7S4WiCN8HGAm2l
	 UK2nHOQZesN3enWJbPstOAvpcE1BvZsDEI25lPbPtqUf/wVNqcu7ROtfX+fainKaMn
	 37g90EgwfvUfk8vzA09MRolcM8u8LAHIhScF2CGrWjxD34x3bHmWTxWGzQer5dpK8e
	 /dTCtTVicMvP1JtNoIgxTFQtx4eXSRe+yk0CCNL7KAggqMTT49qbyLXkr8CQ9o716H
	 H4Z4CpcPzHJYw==
Message-ID: <sashiko-outbox-277996@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] hwmon: Add consumer interface
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Kemnade" <andreas@kemnade.info>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261218-hwmon-readout-v1-1-8d4cdeb2c2d1@kemnade.info>
References: <20261218-hwmon-readout-v1-0-8d4cdeb2c2d1@kemnade.info>
 <20261218-hwmon-readout-v1-1-8d4cdeb2c2d1@kemnade.info>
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
Date: Fri, 18 Dec 2026 15:16:46 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] hwmon: use-after-free of hwdev in hwmon_device_unregister()
- [Medium] hwmon: misspelled HMWON_CONSUMER namespace on
  hwmon_get_attribute()
- [Medium] hwmon: fwnode reference leak in hwmon_get_attribute()
- [Medium] hwmon: missing read permission check in hwmon_get_attribute()
- [Medium] hwmon: hwmon_get_attribute() fails on non-OF platforms
  without hdev->fwnode
- [Medium] hwmon: unlocked chip/ops access in hwmon_get_attribute()
  races with unregister
- [Medium] hwmon: __hwmon_device_register() error paths leave dangling
  hwdev->chip
- [Low] hwmon: malformed kernel-doc and missing API docs for consumer
  interface
--

commit 9ece5368aebc94a061dd0202c0c14ffc2ed9d48f
Author: Andreas Kemnade <andreas@kemnade.info>

hwmon: Add consumer interface

This commit adds an in-kernel consumer interface for looking up and
reading hwmon sensor attributes via fwnode references, and clears
hwdev->chip during device unregistration.

> diff --git a/drivers/hwmon/hwmon.c b/drivers/hwmon/hwmon.c
> index 6cfcdb9f60b77..a687e778b313e 100644
> --- a/drivers/hwmon/hwmon.c
> +++ b/drivers/hwmon/hwmon.c

[ ... ]

> @@ -837,6 +842,136 @@ void hwmon_unlock(struct device *dev)
>  }
>  EXPORT_SYMBOL_GPL(hwmon_unlock);
> =20
> +struct hwmon_device_attribute_ext *hwmon_get_attribute(struct device *de=
v, int index,
> +						       enum hwmon_sensor_types type,
> +						       u32 attr)
> +{

[ ... ]

> +	err =3D fwnode_property_get_reference_args(fwnode, "hwmon-sensors",
> +						 "#hwmon-sensor-cells", 0,
> +						 index, &hwmonspec);
> +	if (err)
> +		return ERR_PTR(err);
> +
> +	hdev =3D class_find_device_by_fwnode(&hwmon_class, hwmonspec.fwnode);
> +	if (!hdev) {
> +		fwnode_handle_put(hwmonspec.fwnode);
> +		return ERR_PTR(-EPROBE_DEFER);
> +	}

[Severity: Medium]
Does this leak the reference on hwmonspec.fwnode whenever
class_find_device_by_fwnode() finds a device?

fwnode_property_get_reference_args() acquires a reference on
hwmonspec.fwnode, and class_find_device_by_fwnode() does not consume it,
but fwnode_handle_put() is only called in the !hdev branch.  Calling
fwnode_handle_put(hwmonspec.fwnode) right after
class_find_device_by_fwnode() would release it on both the success and
err_put paths.

[Severity: Medium]
Can class_find_device_by_fwnode() ever match on non-OF platforms?

__hwmon_device_register() only propagates tdev->of_node onto
hdev->of_node and never sets hdev->fwnode.  On ACPI or software-node
systems (or when CONFIG_OF is disabled), dev_fwnode(hdev) is always NULL,
so hwmon_get_attribute() will permanently return -EPROBE_DEFER.

> +
> +	hwmon_dev =3D to_hwmon_device(hdev);
> +	if (!hwmon_dev->chip) {
> +		err =3D -EINVAL;
> +		goto err_put;
> +	}
> +
> +	index =3D 0;
> +
> +	if (hwmonspec.nargs)
> +		index =3D hwmonspec.args[0];
> +
> +	for (attrs =3D hwmon_dev->group.attrs_const; *attrs; attrs++) {
> +		const struct device_attribute *dattr =3D to_dev_attr(*attrs);
> +		const struct hwmon_device_attribute *hattr =3D to_hwmon_attr(dattr);
> +		struct hwmon_device_attribute_ext *ext;
> +
> +		if (hattr->type !=3D type)
> +			continue;
> +
> +		if (hattr->index !=3D index)
> +			continue;
> +
> +		if (hattr->attr !=3D attr)
> +			continue;
> +
> +		if (!hattr->ops)
> +			continue;
> +
> +		if (!hattr->ops->read)
> +			continue;

[Severity: Medium]
Can checking hwmon_dev->chip and dereferencing hattr->ops->read without
holding hwmon_dev->lock race with hwmon_device_unregister()?

Holding the hdev reference keeps hwmon_dev and its attributes alive, but
does not pin the provider's hwmon_ops or module:

CPU0                              CPU1
hwmon_get_attribute()
  if (!hwmon_dev->chip)  /* ok */
                                  hwmon_device_unregister()
                                    lock(&hwdev->lock)
                                    hwdev->chip =3D NULL
                                    unlock(&hwdev->lock)
                                  provider remove / module unload
                                    /* hwmon_ops freed or unmapped */
  if (!hattr->ops->read)  <-- use-after-free

Acquiring hwmon_dev->lock across the hwmon_dev->chip check and attribute
scan (and releasing it before put_device(hdev) on error paths) would
serialize this with unregistration.

[Severity: Medium]
Should this loop also check that dattr->attr.mode grants read permission
(for example, dattr->attr.mode & 0444)?

hwmon_genattr() sets hattr->ops on every attribute regardless of mode,
and ops->read is shared across the whole chip.  For a write-only
attribute such as hwmon_pwm_enable with mode 0200 in dell-smm-hwmon.c,
hwmon_get_attribute() will succeed and hwmon_read_attribute() will call
chip->ops->read() on an attribute the driver declared non-readable.

[ ... ]

> +err_put:
> +	put_device(hdev);
> +	return ERR_PTR(err);
> +}
> +EXPORT_SYMBOL_NS_GPL(hwmon_get_attribute, "HMWON_CONSUMER");

[Severity: Medium]
"HMWON_CONSUMER" is misspelled here and should be "HWMON_CONSUMER" to
match the other three exports.  Any modular consumer importing
HWMON_CONSUMER and calling hwmon_get_attribute() will fail modpost or
module loading.

[ ... ]

> +int hwmon_read_attribute(struct hwmon_device_attribute_ext *ext, long *v=
al)
> +{
> +	struct hwmon_device *hwdev =3D ext->hwdev;
> +	const struct hwmon_device_attribute *hattr =3D ext->hattr;
> +
> +	guard(mutex)(&hwdev->lock);
> +	if (!hwdev->chip)
> +		return -ENODEV;
> +
> +	return hwdev->chip->ops->read(&ext->hwdev->dev, hattr->type,
> +				      hattr->attr, hattr->index, val);
> +}

[Severity: Medium]
Can hwmon_read_attribute() call into a freed provider if
__hwmon_device_register() fails after device_register()?

__hwmon_device_register() publishes hdev on hwmon_class via
device_register() before calling hwmon_thermal_register_sensors() and
hwmon_pec_register().  If either fails, the error path calls
device_unregister(hdev) without clearing hwdev->chip under hwdev->lock:

CPU0                              CPU1
__hwmon_device_register()
  hwdev->chip =3D chip
  device_register(hdev)
                                  hwmon_get_attribute()
                                    class_find_device_by_fwnode()
                                    /* pins hdev */
  hwmon_thermal_register_sensors()
    /* fails */
  device_unregister(hdev)
    /* hwdev->chip still set */
  provider probe fails, frees ops
                                  hwmon_read_attribute()
                                    if (!hwdev->chip) /* false */
                                    hwdev->chip->ops->read(...)
                                      <-- use-after-free

Both post-device_register() error paths in __hwmon_device_register()
need to clear hwdev->chip under hwdev->lock before dropping the device
reference.

[ ... ]

> @@ -1147,6 +1282,7 @@ EXPORT_SYMBOL_GPL(hwmon_device_register);
>  void hwmon_device_unregister(struct device *dev)
>  {
>  	int id;
> +	struct hwmon_device *hwdev =3D to_hwmon_device(dev);
> =20
>  	if (likely(sscanf(dev_name(dev), HWMON_ID_FORMAT, &id) =3D=3D 1)) {
>  		device_unregister(dev);
> @@ -1154,6 +1290,14 @@ void hwmon_device_unregister(struct device *dev)
>  	} else
>  		dev_dbg(dev->parent,
>  			"hwmon_device_unregister() failed: bad class ID!\n");
> +
> +	/*
> +	 * Avoid any device attribute read via hwmon-sensors fwnode
> +	 * after removal of parent device. Thermal sensor can be expected
> +	 * to be teared down here, so no trouble there.
> +	 */
> +	guard(mutex)(&hwdev->lock);
> +	hwdev->chip =3D NULL;
>  }

[Severity: High]
Does locking hwdev->lock and clearing hwdev->chip after
device_unregister(dev) cause a use-after-free on hwdev?

device_unregister(dev) calls put_device(dev), which drops the last
reference whenever no consumer holds one and synchronously runs
hwmon_dev_release(): that destroys hwdev->lock, unregisters its lockdep
key, and frees hwdev before guard(mutex)(&hwdev->lock) runs.  Even when
a consumer holds a reference, hwmon_device_unregister() no longer pins
hwdev, so a concurrent hwmon_release_attribute() can free it before the
guard exits.

Also, if sscanf() fails in the else branch, execution now falls through
to lock and modify hwdev instead of returning without touching it.

Inside the valid class ID branch, calling device_del(dev), clearing
hwdev->chip inside a scoped_guard(mutex, &hwdev->lock), and only then
calling put_device(dev) and ida_free() keeps hwdev pinned until after
the unlock.

> diff --git a/include/linux/hwmon.h b/include/linux/hwmon.h
> index a3a7d27f3b5ff..e8aef5341de58 100644
> --- a/include/linux/hwmon.h
> +++ b/include/linux/hwmon.h

[ ... ]

> @@ -507,6 +508,33 @@ int hwmon_notify_event(struct device *dev, enum hwmo=
n_sensor_types type,
>  char *hwmon_sanitize_name(const char *name);
>  char *devm_hwmon_sanitize_name(struct device *dev, const char *name);
> =20
> +/**
> + * hwmon_get_attribute() - get an attribute for in kernel usage
> + * @dev: Pointer to consumer device
> + * @index: index in hwmon-sensors fwnode array
> + * @type: sensor type requested
> + * @attr: attribute to be read out, no string or u64 attributes supported
> + *
> + * Returns a handle to the requested attribute or error
> + */
> +struct hwmon_device_attribute_ext *
> +hwmon_get_attribute(struct device *dev, int index,
> +		    enum hwmon_sensor_types type,
> +		    u32 attr);
> +
> +/**
> + * devm_hwmon_get_attribute() - Resource managed version of
> + *				hwmon_get_attribute()
> + */
> +struct hwmon_device_attribute_ext *
> +devm_hwmon_get_attribute(struct device *dev, int index,
> +			 enum hwmon_sensor_types type,
> +			 u32 attr);
> +
> +void hwmon_release_attribute(struct hwmon_device_attribute_ext *ext);
> +
> +int hwmon_read_attribute(struct hwmon_device_attribute_ext *ext, long *v=
al);

[Severity: Low]
The kernel-doc block for devm_hwmon_get_attribute() wraps its brief
description across two lines and omits @dev, @index, @type, @attr, and
Return, which will trigger scripts/kernel-doc warnings under W=3D1 builds.

In addition, the new consumer APIs do not document ownership or calling
context: handles returned by hwmon_get_attribute() must be released with
hwmon_release_attribute(), and hwmon_read_attribute() takes a mutex and
calls ops->read() so it requires sleepable context and can return
-ENODEV after provider removal.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-hwmon-read=
out-v1-0-8d4cdeb2c2d1@kemnade.info?part=3D1
