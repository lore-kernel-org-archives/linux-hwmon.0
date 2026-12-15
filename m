Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304965;
	b=xqI6lx4E89WoZ+Acz1OaB5BGBtto5Ko2mg7hXmhxL2rm9KgUUl8XtHgAqGTG824vxngc
	 RbpWF+n021+vmahGwbgGZ0NUNaQ6IFmA+/S5DvozqPWjOY1RHUdg/ZqJJ/fQqpRQmhcSt
	 WG0IEHumA0w6/8th6FgrKlRD3Smr0eWPkqtyE9Uu4y6Qo8L9Zf56gBKoO64PHUgUZ5T/f
	 oKotCLjzc2NQ0CgnL8hjqFrfZfiuKXXxkFgzYv1Bdx70cAATM2Pa4FTGhvr+3p6L5xzzd
	 8RjTpVtzwJbnMgBc/4xnSRpDgZJ+6iz9SgSh8OJu5GP3hi16oNACI2hDA00DL0NXifg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304965;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VCDYHLhOr0GhxDMpdq8M9swKUjQ03r+zXcFEfkyfQxk=;
	b=Cm738Jrn3IyZoy7EJ//gvTo24j+XKBKldhx7F2vPUjmZf3HquOoqk5yYZIQdTNWqPfh/
	 0FNWT6Kxm7Q6juX+2C8AVvX/vzTqW1sNBSVGUCMGmx0iilLOxf0IdCOUQWMNGhPy1FvYb
	 37nHhxxKjentWofrv7OIRv2v0LMIaeAISGVarm98r4igDMVczbIixET2OW+t6TPYp8JdR
	 Vq/cZus006hGRBQbCzJlXaM2xNBHZ3SSxvMBCVExPie9xJnD8mOBX8GWCH8Dm/zS+Qavm
	 fHEGglb3BU4cPC27YU7f+5oDZm1wLERPEa4choGhiXIMHLBUtGgFjmK5KGYt86vSaew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LtgVjelV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5691D606A31D;
	Tue, 15 Dec 2026 03:22:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LtgVjelV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0E371F00936;
	Tue, 15 Dec 2026 03:22:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797304965;
	bh=VCDYHLhOr0GhxDMpdq8M9swKUjQ03r+zXcFEfkyfQxk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LtgVjelVNZGqXkdDL3Ri0wsQw+i8Z6Cc7Nd7qkzMqa/fxjvVoUyYhSG7yzrcbffPx
	 7oC09qaRrChOlSO+uI9MLYRxYyGRhxNAwqbUbTL4+0D0HtqfbwfGz1n2hOM0EPRvVI
	 WksybhRDbcp2UTIzYqD0vasSYTGHv5ZcTzFFpWjjUhZaLYFDfTwSCIwAPXDAunSUBC
	 ycV1AL9Kv2VRNli26g0gRZJyInrdlO/1XQM+UYkS1lKA/lTuPIpf6jGB937ErXm79h
	 MbDJFkwf3qMuJqPP3Y9f45L+UT0hpBEyms3OLxscP0tpo1UdP+8nkcDjZfsuRutXU/
	 RJVpEOJJBifgA==
Message-ID: <sashiko-outbox-269913@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] hwmon: (pmbus/mpq8785) Add support for MPQ8746
Reply-To: sashiko-reviews@lists.linux.dev
To: wenswang@yeah.net
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215031254.1532369-3-wenswang@yeah.net>
References: <20261215031056.1532069-1-wenswang@yeah.net>
 <20261215031254.1532369-1-wenswang@yeah.net>
 <20261215031254.1532369-3-wenswang@yeah.net>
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
Date: Tue, 15 Dec 2026 03:22:44 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] hwmon: mpq8785: negative limits wrap to max in
  mpq8785_write_word_data()
- [Low] hwmon: mpq8785: DT binding and driver max mismatch for mpq8746
  scale loop
- [Low] hwmon: mpq8785: missing mpq8785.rst and Kconfig updates for
  MPQ8746
--

commit 22358aef5fddee9675e20a379d6bb5a4d05f76ab
Author: Wensheng Wang <wenswang@yeah.net>

hwmon: (pmbus/mpq8785) Add support for MPQ8746

This commit adds MPQ8746 support to the mpq8785 PMBus driver, sharing the
register handling and scale loop maximum of the MPQ8785.

> diff --git a/drivers/hwmon/pmbus/mpq8785.c b/drivers/hwmon/pmbus/mpq8785.c
> index fd7fe89d058ed..5b03b6fc9c1cf 100644
> --- a/drivers/hwmon/pmbus/mpq8785.c
> +++ b/drivers/hwmon/pmbus/mpq8785.c
> @@ -15,12 +15,13 @@
>  #define MPQ8785_VIN_OV_UNIT	8
>  #define MPQ8785_IOUT_OC_UNIT	16
> =20
> -enum chips { mpm3695, mpm3695_25, mpm82504, mpq8785 };
> +enum chips { mpm3695, mpm3695_25, mpm82504, mpq8746, mpq8785 };
> =20
>  static u16 voltage_scale_loop_max_val[] =3D {
>  	[mpm3695] =3D GENMASK(9, 0),
>  	[mpm3695_25] =3D GENMASK(11, 0),
>  	[mpm82504] =3D GENMASK(9, 0),
> +	[mpq8746] =3D GENMASK(10, 0),
>  	[mpq8785] =3D GENMASK(10, 0),
>  };

[Severity: Low]
Does voltage_scale_loop_max_val[mpq8746] disagree with the DT binding
schema?

Commit "dt-bindings: hwmon: Add MPS mpq8746" added mps,mpq8746 to
Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml under the
top-level mps,vout-fb-divider-ratio-permille maximum of 4095, without
adding it to the allOf rule that narrows mps,mpq8646 and mps,mpq8785 to
2047.  Because mpq8785_probe() rejects values above
voltage_scale_loop_max_val[chip_id] with -EINVAL, schema-valid values in
2048..4095 will fail to probe.  If MPQ8746 has an 11-bit
PMBUS_VOUT_SCALE_LOOP field like MPQ8785, mps,mpq8746 should also be
listed in that allOf rule (or this entry should match the hardware).

[ ... ]

> @@ -211,6 +212,7 @@ static const struct i2c_device_id mpq8785_id[] =3D {
>  	{ .name =3D "mpm3695", .driver_data =3D mpm3695 },
>  	{ .name =3D "mpm3695-25", .driver_data =3D mpm3695_25 },
>  	{ .name =3D "mpm82504", .driver_data =3D mpm82504 },
> +	{ .name =3D "mpq8746", .driver_data =3D mpq8746 },
>  	{ .name =3D "mpq8785", .driver_data =3D mpq8785 },
>  	{ }
>  };

[Severity: Low]
Should Documentation/hwmon/mpq8785.rst and drivers/hwmon/pmbus/Kconfig
also be updated to list the MPQ8746?  Per
Documentation/hwmon/submitting-patches.rst, both should be kept in sync
when adding support for a new chip.

[ ... ]

> @@ -252,6 +255,7 @@ static int mpq8785_probe(struct i2c_client *client)
>  		info->R[PSC_VOLTAGE_OUT] =3D 2;
>  		info->read_word_data =3D mpm82504_read_word_data;
>  		break;
> +	case mpq8746:
>  	case mpq8785:
>  		info->identify =3D mpq8785_identify;
>  		info->read_byte_data =3D mpq8785_read_byte_data;

[Severity: Medium]
Can writing a negative limit via sysfs program the maximum hardware
threshold on MPQ8746 through mpq8785_write_word_data()?

When userspace writes a negative value to in1_max, in1_crit, curr1_max,
or curr1_crit, pmbus_set_sensor() -> pmbus_data2reg_direct() encodes it
as a two's-complement s16 cast to u16 (0x8000..0xFFFF).
mpq8785_write_word_data() divides that unsigned u16 directly without
sign-extending it:

drivers/hwmon/pmbus/mpq8785.c:mpq8785_write_word_data() {
    ...
	case PMBUS_VIN_OV_FAULT_LIMIT:
	case PMBUS_VIN_OV_WARN_LIMIT:
		ret =3D pmbus_write_word_data(client, page, reg,
					    clamp_val(DIV_ROUND_CLOSEST(word,
									MPQ8785_VIN_OV_UNIT),
									0, 0x7F));
		break;
	case PMBUS_IOUT_OC_FAULT_LIMIT:
	case PMBUS_IOUT_OC_WARN_LIMIT:
		ret =3D pmbus_write_word_data(client, page, reg,
					    clamp_val(DIV_ROUND_CLOSEST(word,
									MPQ8785_IOUT_OC_UNIT),
									0, 0x3FF));
		break;
    ...
}

Because u16 promotes to a positive int in 32768..65535, clamp_val()
saturates negative inputs to 0x7F (25.4 V) or 0x3FF (1023 A) instead of
clamping to 0, raising hardware protection to its ceiling.  Converting
word to s16 (or clamping negative values to 0 before dividing) avoids
this wraparound.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215031056.1532=
069-1-wenswang@yeah.net?part=3D3
