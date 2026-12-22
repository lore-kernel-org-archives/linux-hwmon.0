Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797898271;
	b=D6z243c0mDQjhyKRGgFd+eVzAWHoXgKUco+egN4nwZXvsBK9nB5dX++9A4xhisV0nHCr
	 9Hp8kJMBkQxFJafbrSCkq9pjyMhs2iLYi7Hm3THQtXKvPgfDBkTapBTFe3F2sMvqF7RQq
	 XJhicojz6K2/0O6XvN5WsuWXiVHgf5i1ooSax65mqDUiUgxc0+lFdv/Ngpj6ydnWsSLmY
	 N3/IfEW6a3orVlvR3XRpL4lt9niN3JFb3SfWLwri8EWYA8baiKboyHRWjkV1k9YpNMoLS
	 x+Y/FiYG7gZFkz7PXA03G/kpL0D4q8dO/r2TbZYmkBo7LTe41bS1BlZ6QgdmeqVUi/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797898271;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YlnPjiXUitBESe1b+3rtAPjUMXCWEVO9lb682DiV5Hk=;
	b=XEyxlauazcCHmBWyVt+z/yJ7HKFNwJhu/ZNNp7M+MEhCHfhmaGbKhR2foSgRUeneLHMO
	 MclwXDSPyqw5Tr5hSZtagINTaMfF9Vk7G5SRTOYvCM/M9oEbl7o2khdY1yGp6k5oN2vun
	 hUouOCwabvqae3qULb1Yxh3Ks5qZgPvktuvoI2+5G2sdRf1jNSmGo8mDqKEFE0s1y8NR2
	 230RvqSFR4JOU3NBJ7Ba6eC2YyQvwHQ/NH+uUpVjgGY3tpFjI6PHq1eFoRUn3ZcZtFo8P
	 qHWhiLlSE1Yu5fWzkdwlullaF3InMd9BIx08onXO/8jZFsE2BrhdLQf7la6gSfBffzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXi1kqR2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A72A3606A31A
	for <linux-hwmon@vger.kernel.org>; Tue, 22 Dec 2026 00:11:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXi1kqR2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 705411F000D9;
	Tue, 22 Dec 2026 00:11:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797898271;
	bh=YlnPjiXUitBESe1b+3rtAPjUMXCWEVO9lb682DiV5Hk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iXi1kqR2+BVvTfpKMKml1xUa7uplsy+7S7dhl70CxilZGCiSCmyQTL6DsJM1C5TMF
	 TsnuSUdmtUqkmmfXRW4nak78FbXnBJOgSdeXBWmakvkydG2+nJC4QFkMO3VxPrrb2c
	 LvbhXbLjt6Kzm9mz1Y8Sf4cvcCw+XTa1QmkHnyuRWN32EsDaJFN/xD9V5+Ln0TPWw3
	 opZaQ4j4QFTwL7QOayE2Sn1MzeDHAWSCwSm2zC7fZqiKsYy/4eNwJgRXrr9AQKk7Ol
	 D2V2icyK4tl//Q5Iv5Fe1SM7ve1ze3uysefPzjTJXV0v/VKDpE/+DDxorl/ZAlyDLE
	 Fbjk/Z1Wzsh3w==
Message-ID: <sashiko-outbox-283528@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/1] i2c: piix4: Serialize with the AMD CPM SMBus code
 in ACPI
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UGlvdHIgQmXFm2th?= <piotr.beska.dev@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261221235545.25251-2-piotr.beska.dev@gmail.com>
References: <20261221235545.25251-1-piotr.beska.dev@gmail.com>
 <20261221235545.25251-2-piotr.beska.dev@gmail.com>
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
Date: Tue, 22 Dec 2026 00:11:11 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] i2c: piix4: ACPI GSB OpRegion self-deadlock and
  generated-name mutex matching
- [Low] i2c: piix4: piix4_is_acpi_method() evaluates AML via
  acpi_get_object_info()
- [Low] i2c: piix4: piix4_access_sb800() holds FCH_PM_BASE across
  piix4_cpm_lock()
- [Low] i2c: piix4: piix4_cpm_mutex logged early and never cleared on
  error or remove
--

commit 43c592e1fa388db0fe454321e97ff8e7c2840065
Author: Piotr Be=C5=9Bka <piotr.beska.dev@gmail.com>

i2c: piix4: Serialize with the AMD CPM SMBus code in ACPI

This commit serializes AMD PIIX4 SMBus transactions with AMD CPM firmware
AML accesses by acquiring the ACPI mutex \M408 around each transfer when
\M408, \M409, and \M410 match the expected ACPI object types and argument
counts.

Link: https://lore.kernel.org/linux-hwmon/77e8caab-18b4-4953-8b66-887d5a7b3=
1b1@roeck-us.net/

> diff --git a/drivers/i2c/busses/i2c-piix4.c b/drivers/i2c/busses/i2c-piix=
4.c
> index 7b6a4e201be4a..092b380163b70 100644
> --- a/drivers/i2c/busses/i2c-piix4.c
> +++ b/drivers/i2c/busses/i2c-piix4.c

[ ... ]

> @@ -769,6 +784,93 @@ int piix4_sb800_port_sel(u8 port, struct sb800_mmio_=
cfg *mmio_cfg)
>  }
>  EXPORT_SYMBOL_NS_GPL(piix4_sb800_port_sel, "PIIX4_SMBUS");
> =20
> +static bool piix4_is_acpi_method(const char *path, u8 param_count)
> +{
> +	struct acpi_device_info *info;
> +	acpi_handle handle;
> +	bool match;
> +
> +	if (ACPI_FAILURE(acpi_get_handle(NULL, path, &handle)))
> +		return false;
> +
> +	if (ACPI_FAILURE(acpi_get_object_info(handle, &info)))
> +		return false;
> +
> +	match =3D info->type =3D=3D ACPI_TYPE_METHOD &&
> +		info->param_count =3D=3D param_count;
> +	kfree(info);
> +
> +	return match;
> +}

[Severity: Low]
Can piix4_is_acpi_method() evaluate unrelated AML methods during probe?

acpi_get_object_info() runs _HID, _UID, _CID, _CLS, _ADR, _SxW, and _SxD
methods whenever handle refers to an ACPI_TYPE_DEVICE or
ACPI_TYPE_PROCESSOR node, and allocates variable-length buffers for them.
If non-CPM firmware happens to define a Device or Processor object at \M409
or \M410, those methods will be executed unexpectedly.

Checking acpi_get_type(handle, &type) =3D=3D ACPI_TYPE_METHOD before calling
acpi_get_object_info(), as piix4_find_cpm_mutex() already does for \M408,
avoids this.

> +
> +/*
> + * The object names are generated, so check that the mutex comes togethe=
r with
> + * the SMBus byte read and write methods it protects before relying on i=
t.
> + */
> +static acpi_handle piix4_find_cpm_mutex(void)
> +{
> +	acpi_object_type type;
> +	acpi_handle handle;
> +
> +	if (ACPI_FAILURE(acpi_get_handle(NULL, PIIX4_CPM_MUTEX_PATH, &handle)))
> +		return NULL;
> +
> +	if (ACPI_FAILURE(acpi_get_type(handle, &type)) ||
> +	    type !=3D ACPI_TYPE_MUTEX)
> +		return NULL;
> +
> +	if (!piix4_is_acpi_method(PIIX4_CPM_READ_BYTE_PATH, 3) ||
> +	    !piix4_is_acpi_method(PIIX4_CPM_WRITE_BYTE_PATH, 4))
> +		return NULL;
> +
> +	return handle;
> +}
> +
> +static int piix4_cpm_lock(struct i2c_adapter *adap)
> +{
> +	acpi_status status;
> +
> +	if (!piix4_cpm_mutex)
> +		return 0;
> +
> +	status =3D acpi_acquire_mutex(piix4_cpm_mutex, NULL,
> +				    PIIX4_CPM_MUTEX_TIMEOUT_MS);

[Severity: Medium]
Can piix4_cpm_lock() self-deadlock if AML holds \M408 across a
GenericSerialBus OpRegion access?

piix4_add_adapter() sets the PCI device's ACPI companion on the adapter, so
i2c_add_adapter() registers i2c_acpi_space_handler() for GenericSerialBus
OpRegions.  When AML evaluates such an OpRegion while holding \M408, the
handler runs synchronously on the same thread:

AML method
  Acquire(\M408)
  GenericSerialBus OpRegion access
    acpi_ev_address_space_dispatch()
      i2c_acpi_space_handler()
        ...
          piix4_cpm_lock()
            acpi_acquire_mutex(\M408)  <-- self-deadlocks for 1000 ms

Unlike AML Acquire() in acpi_ex_acquire_mutex_object(), acpi_acquire_mutex()
does not check mutex.thread_id for recursive ownership and calls
acpi_os_acquire_mutex() directly, stalling the thread for 1000 ms and
failing the OpRegion transfer with -EBUSY.

In addition, piix4_find_cpm_mutex() binds to the generated root-scope names
\M408, \M409, and \M410 on every AMD system based only on mutex type and
argument counts, without board or firmware matching or an opt-out, which
risks colliding with unrelated AML mutexes on non-CPM firmware.

[ ... ]

> @@ -792,6 +894,11 @@ static s32 piix4_access_sb800(struct i2c_adapter *ad=
ap, u16 addr,
>  	if (retval)
>  		return retval;
> =20
> +	/* Keep the firmware's AML code off the SMBus */
> +	retval =3D piix4_cpm_lock(adap);
> +	if (retval)
> +		goto release;

[Severity: Low]
Should piix4_cpm_lock() be acquired before piix4_sb800_region_request()?

Right now piix4_access_sb800() holds the shared muxed FCH_PM_BASE (or 0xcd6)
region and its ioremap() mapping across the up-to-1000 ms wait in
piix4_cpm_lock(), even though adapdata->mmio_cfg is not used until
piix4_sb800_port_sel().

That blocks other callers sharing FCH_PM_BASE (such as i2c-amd-asf-plat and
sp5100_tco) in uninterruptible sleep while waiting on \M408, and wastes an
ioremap()/iounmap() cycle when piix4_cpm_lock() times out.  Taking the CPM
mutex outside the region request/release avoids both.

[ ... ]

> @@ -1037,6 +1146,14 @@ static int piix4_probe(struct pci_dev *dev, const =
struct pci_device_id *id)
>  		bool notify_imc =3D false;
>  		is_sb800 =3D true;
> =20
> +		/* Must be set before the adapters are used */
> +		if (dev->vendor =3D=3D PCI_VENDOR_ID_AMD)
> +			piix4_cpm_mutex =3D piix4_find_cpm_mutex();
> +		if (piix4_cpm_mutex)
> +			dev_info(&dev->dev,
> +				 "Sharing the SMBus with the firmware using ACPI mutex %s\n",
> +				 PIIX4_CPM_MUTEX_PATH);
> +

[Severity: Low]
Can piix4_cpm_mutex be left stale after a failed probe or device removal?

piix4_probe() sets the module-global piix4_cpm_mutex and logs sharing before
piix4_setup_sb800() or piix4_add_adapters_sb800() succeeds, and neither the
probe error paths nor piix4_remove() reset it to NULL.  The dev_info() check
also sits outside the PCI_VENDOR_ID_AMD guard.

A later probe of a non-AMD controller would inherit the leftover handle,
falsely log sharing, and acquire it on every SMBus transfer.  If a dynamic
SSDT defining \M408 was unloaded while unbound, acpi_ut_get_mutex_object()
would dereference the stale namespace node without validating the handle.

Moving the lookup and dev_info() inside the AMD check after
piix4_setup_sb800() succeeds and clearing piix4_cpm_mutex on error and in
piix4_remove() (or storing it in struct i2c_piix4_adapdata) avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221235545.2525=
1-1-piotr.beska.dev@gmail.com?part=3D1
