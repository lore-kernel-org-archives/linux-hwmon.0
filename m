Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846549;
	b=XgXdpJPjCXY8MTbCLTYqtuaVkG44UhtVC+FMBhezMaWT2CCZoXzDXSuNu5LD9a7Un+fV
	 dNrONW1Xk8sTrjXML52LyH9z+wWIrhQFisqmAMpXC4Ik8dqHOoh/qN7DgWqAh1P8ddP5Z
	 NuQgNdgt1Ju1OikhW0FQnzyRlrgCnHe1nIfm2zPsbzKfuEvrEl9vV//Ej+F3gA0dcjPA0
	 Zih5N0bsQ7Ap8rT6TB4O3pRAZajg4w+jgqteR1c+2JsnmKGJq/3avggOktlujTer+aqer
	 kKRZZxnYE5NRgf6+rWPL5WY7DqecE6crTaqyknJ7ZJa6qcltClutc0Aemwg7f6rl+Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846549;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=42kNe2seGrAZRnyH202bNu+9i0IZUrwUt+kPJDya/Ms=;
	b=Q7Bli8IrUxC3gRX9pgJQSch9Tgu1FixnWwWq08Z0ZYyj+VoKRBQiJJTrewqNuRsZ/oxM
	 +e9e7dKrII7WkuN3sxja+59aJ9gkcR5eZ2rIk2aodPAg01BrIYGw9aoOHDU+zU8C0KtLA
	 q9TQ1GMbAyFnzf3spKeyZHkHTusr4COAv0IrkprYvUzMS3rFIE4dptLVtyl3y5N9F0M31
	 DLDUxMV4oFhx0vNS9NL2VK3FHZLySKDlzkPZio+Qc7SxvpJnfOIz9kjsosJJOvb04ttlg
	 jyDSdiD4oxlbCn3+ZJG4f9TYa/FU2VybFPTeTUuN6+zlxMQyYXrRGP2QO+qIKq62u2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCxwAEH6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1810C606A31A
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 09:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCxwAEH6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D431E1F000DA;
	Mon, 21 Dec 2026 09:49:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797846548;
	bh=42kNe2seGrAZRnyH202bNu+9i0IZUrwUt+kPJDya/Ms=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XCxwAEH65GFIPpgxn/3nZ2yzFCRL0ZL36p8+valg6d2uK6jlbbiAVoxAzIqagzmrV
	 IvRv0O9RZ53sQTP5fwNDjZ5O5qC944jItSlD4JIvhN8MqwvfSioWh09ghiDTeWwiv/
	 BR/Uul/W7FKV2gsKIm778c+06PQNc31ByaQ56rSunb3cdT9DmC3qFr/htMxtIg1uuI
	 ns8yE1cQtZOFqHpAo63yMYC3y9TWlGyVWVq+IZRnBCNIZpBJYrLDZrgavxt+0G4cew
	 Nw0Th1Mi994kb+dJ28gMt8eeHhpNZvO/TFfn63FuBvBAx6uHYIJKzTHK+IIXj0+K4v
	 Sg6iuiIbbzz8g==
Message-ID: <sashiko-outbox-281370@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/9] hwmon: (it87) Take ACPI global lock on resource
 conflicts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brian Mak" <brian@bmak.me>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261221092829.1053733-7-brian@bmak.me>
References: <20261221092829.1053733-1-brian@bmak.me>
 <20261221092829.1053733-7-brian@bmak.me>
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
Date: Mon, 21 Dec 2026 09:49:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] hwmon: (it87): ACPI global lock skipped when
  acpi_enforce_resources is lax/no
- [Medium] hwmon: (it87): it87_acpi_lock() always fails on
  ACPI_REDUCED_HARDWARE_ONLY
--

commit b6b69a3f18519637412bb3f46e079ff79b876b48
Author: Brian Mak <brian@bmak.me>

hwmon: (it87) Take ACPI global lock on resource conflicts

This commit acquires the ACPI global lock around IT87 I/O port accesses
when ACPI claims those ports and ignore_resource_conflict is enabled.

> diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
> index 2593f86be6763..1defe216e7e2c 100644
> --- a/drivers/hwmon/it87.c
> +++ b/drivers/hwmon/it87.c

[ ... ]

> @@ -1005,9 +1011,62 @@ static int smbus_enable(struct it87_data *data)
>  	return 0;
>  }
> =20
> +#ifdef CONFIG_ACPI
> +static int it87_acpi_lock(struct it87_data *data)
> +{
> +	acpi_status status;
> +
> +	if (!data->acpi_lock)
> +		return 0;
> +
> +	status =3D acpi_acquire_global_lock(IT87_ACPI_LOCK_TIMEOUT_MS,
> +					  &data->acpi_lock_handle);
> +	return ACPI_FAILURE(status) ? -EBUSY : 0;
> +}

[Severity: Medium]
Does it87_acpi_lock() fail probe unconditionally when
CONFIG_ACPI_REDUCED_HARDWARE_ONLY is enabled?

With CONFIG_ACPI_REDUCED_HARDWARE_ONLY set, acpi_acquire_global_lock() is
stubbed in include/acpi/acpixf.h to return AE_NOT_CONFIGURED, while
acpi_check_resource_conflict() still returns -EBUSY on an overlap.

As a result, it87_device_add() sets sio_data->acpi_lock and logs that the
global lock is used, and it87_probe() then fails with -EBUSY in
it87_start_access(), breaking driver loading with
ignore_resource_conflict=3D1.

Guarding the global lock path (including sio_data->acpi_lock and the
pr_info() in it87_device_add()) on
!IS_ENABLED(CONFIG_ACPI_REDUCED_HARDWARE_ONLY), or treating
AE_NOT_CONFIGURED as non-fatal, would avoid this regression.

[ ... ]

> @@ -4133,6 +4193,10 @@ static int __init it87_device_add(int index, unsig=
ned short address,
>  	if (err) {
>  		if (!ignore_resource_conflict)
>  			return err;
> +		if (!mmio_address) {
> +			pr_info("Using ACPI global lock to access I/O ports\n");
> +			sio_data->acpi_lock =3D true;
> +		}
>  	}

[Severity: Medium]
Does this skip enabling sio_data->acpi_lock when the kernel is booted
with acpi_enforce_resources=3Dlax?

acpi_check_resource_conflict() in drivers/acpi/osl.c only returns -EBUSY
under ENFORCE_RESOURCES_STRICT; under ENFORCE_RESOURCES_LAX it logs a
conflict notice and returns 0.  Because err is 0, sio_data->acpi_lock
stays false even if ignore_resource_conflict=3D1 is also passed.

This leaves the index/data I/O port race with ACPI unmitigated and
contradicts Documentation/hwmon/it87.rst.  Checking for overlaps with
acpi_check_address_range() (with warn=3D0, under CONFIG_ACPI) would enable
the lock regardless of acpi_enforce_resources.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221092829.1053=
733-1-brian@bmak.me?part=3D6
