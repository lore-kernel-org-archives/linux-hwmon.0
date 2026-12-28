Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798449756;
	b=XxZFTHrXnWv7GzrX7joy7oqqLHA3WQjpfpCujsfsz7rx3krm2fwi+cHK2zVZbsUGOaIt
	 CX04+KRGaGAs5ck6zazfahmYPHbjXxr2tfhWlpsTVzgmbavqt2rlw+VTbS7hftCDdQtn1
	 YyhVvGqy5x9m7hNvdXs1FjjMGwWVKXt5QGQuCl9AjmJsR4dhofePIa7zfdGcpjBA1DfS3
	 mUyYkL08rf0/Or6+qsJCcp3enIDNTWRAOwwnW84kyCUjFmjFTlLln7H7L9TrTSK2UYUj0
	 MCuP6FhUPh7pHoGaekV79lMfMc4hDJ3DYRBLSXqM54JMOSMHm+84EnEJSmxKjQQNZNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798449756;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bp45eq5xIHpf+zhz4yPqXI/fgudl7SOBYn0zxsDV9HY=;
	b=YWXqfKVhtQsMT4Fa8yALBuAlmPj+VboVsZbyG+qE+VomUwmrEgOlTGAMvVGvhHKZkX9q
	 FKKDeB4USPf/wKTQeID0XX6o09dQ1X3+kXSP/zdotbvJnH/ohdecjOxIqVnd9u6pXKHcN
	 mScccMzfSX95o8EFlhmSvWtbFvvIltnW7E2oUn+6fnukLX8GyyorrpbqVm08O2SEGFw+k
	 0DGAOkBAnB5XGuGAXzN7ZiEotGb//8InZ1nuF7rCTJdEMrRS1+j+7Rv5P7pyIXf2uUioS
	 VzJY6pi4NqspXM05jAumk3KjTd0KWwV4QU8PjAm78F6xVvznPigpaz5g+eK+DHvMKHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RVoktiVE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E258A606A31F
	for <linux-hwmon@vger.kernel.org>; Mon, 28 Dec 2026 09:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RVoktiVE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65CD21F000D9;
	Mon, 28 Dec 2026 09:22:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798449755;
	bh=bp45eq5xIHpf+zhz4yPqXI/fgudl7SOBYn0zxsDV9HY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RVoktiVEcr56jl5dzlPlSoGQJpPbNIe4XQqKKgIyFmaB7vwH0yRZxEVzg8AITcf+o
	 iMjS9x/z0cAkmQucoW+CLDQTF2qROpAzzMa7NvsKxbTpO61v+XiCbybB8XOu0665wi
	 FhIw7HHYGypZcvQZgUcxiS9rUItx7kJGhodPjL6jPvdvUkuoHSbi9d2qQMcH080H+e
	 ZBKhuGCoHotUV6d33fFx4x9dWXdElFCVb0iUqUYSfFh5KtyBETGJ6kdjgXNZjANRte
	 0E2tk4LRvpkbnMnbXAehdrr6JxlPebFtpYf/SuQZSUVWGqTAbecmF6UvbAxCaR1En6
	 d52cL3/nLXHag==
Message-ID: <sashiko-outbox-290183@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (pmbus/e50sn12051) Avoid spurious SMBALERT# on
 probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Carl Lee" <carl.lee@amd.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261228-e50sn12051-avoid-spurious-smbalert-v1-1-9b4abac9e1f8@amd.com>
References: <20261228-e50sn12051-avoid-spurious-smbalert-v1-1-9b4abac9e1f8@amd.com>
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
Date: Mon, 28 Dec 2026 09:22:34 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] hwmon: (pmbus/e50sn12051) missing read_block_data leaves MFR
  block reads unfiltered
- [Medium] hwmon: (pmbus/e50sn12051) missing write_word_data allows
  SMBALERT_MASK writes
- [Medium] hwmon: (pmbus/e50sn12051) missing write_byte_data allows W1C
  status writes
- [Medium] hwmon: (pmbus/e50sn12051) dangling module platform_data left
  on i2c_client
- [Low] hwmon: (pmbus/e50sn12051) missing Fixes trailer for bug-fix
  commit
--

commit e3b5788c0096f30a3baf1efaac6d8b127fc74eea
Author: Carl Lee <carl.lee@amd.com>

> hwmon: (pmbus/e50sn12051) Avoid spurious SMBALERT# on probe
>
> The E50SN12051 does not NACK PMBus commands it does not implement. It
> answers them with 0xff, sets the invalid command bit in STATUS_CML and
> asserts SMBALERT#. The module also powers up with WRITE_PROTECT set to
> 0x80, and in that state it rejects CLEAR_FAULTS, sets the invalid data
> bit in STATUS_CML and asserts SMBALERT# as well.
>
> When the driver is probed, the PMBus core reads CAPABILITY and a number
> of optional limit and status registers which the module does not
> implement, and sends CLEAR_FAULTS after each of them. As a result,
> SMBALERT# is asserted as soon as the driver is bound although the
> module reports no power fault: STATUS_WORD reads 0x0002 and STATUS_CML
> reads 0xc0. It stays asserted until the module is power cycled because
> the fault cannot be cleared.
>
> Only pass the commands listed in the datasheet on to the module, set
> PMBUS_NO_CAPABILITY because the core reads CAPABILITY without going
> through the driver callbacks, and do not send CLEAR_FAULTS. Describe
> this behavior in the driver documentation. Note that PEC is no longer
> enabled since it was only enabled by the 0xff returned for CAPABILITY.
>
> Signed-off-by: Carl Lee <carl.lee@amd.com>

[Severity: Low]
This fixes a probe bug in the initial driver support.  Should this include:

  Fixes: 98be2444a645 ("hwmon: (pmbus) add support for Delta E50SN12051")

> diff --git a/drivers/hwmon/pmbus/e50sn12051.c b/drivers/hwmon/pmbus/e50sn=
12051.c
> index abad39bdbd37a..1aa2f642b6c00 100644
> --- a/drivers/hwmon/pmbus/e50sn12051.c
> +++ b/drivers/hwmon/pmbus/e50sn12051.c

[ ... ]

> @@ -17,6 +78,17 @@ static struct pmbus_driver_info e50sn12051_info =3D {
>  		   PMBUS_HAVE_VOUT | PMBUS_HAVE_STATUS_VOUT |
>  		   PMBUS_HAVE_IOUT | PMBUS_HAVE_STATUS_IOUT |
>  		   PMBUS_HAVE_TEMP | PMBUS_HAVE_STATUS_TEMP,
> +	.read_byte_data =3D e50sn12051_read_byte_data,
> +	.read_word_data =3D e50sn12051_read_word_data,
> +	.write_byte =3D e50sn12051_write_byte,
> +};

[Severity: Medium]
Should e50sn12051_info also set read_block_data?

When CONFIG_DEBUG_FS is enabled, pmbus_do_probe() -> pmbus_init_debugfs()
probes all six PMBUS_MFR_* block registers via _pmbus_read_block_data().
With read_block_data unset, those reads hit the chip; if any are
unimplemented, it latches STATUS_CML and asserts SMBALERT# until power cycl=
e.

On adapters falling back to i2c_smbus_read_i2c_block_data(), an 0xff length
byte is clamped to 31 while PMBUS_SKIP_STATUS_CHECK skips CML validation,
creating bogus debugfs entries.  Adding a read_block_data callback that
allowlists only supported block commands (or returns -EOPNOTSUPP) avoids th=
is.

[Severity: Medium]
Does leaving write_word_data unset allow unfiltered PMBUS_SMBALERT_MASK
writes during probe?

When client->irq is set, pmbus_do_probe() -> pmbus_irq_setup() sends eight
PMBUS_SMBALERT_MASK writes via _pmbus_write_word_data() before requesting
pmbus_fault_handler().  On the write-protected module this latches STATUS_C=
ML
and asserts SMBALERT#, which cannot be cleared and can cause an IRQ storm.

[Severity: Medium]
Can leaving write_byte_data unset send unfiltered writes to PMBUS_STATUS_*
registers when reading hwmon alarm attributes?

If the module reports PMBUS_REVISION >=3D PMBUS_REV_12, pmbus_get_boolean()
calls _pmbus_write_byte_data() to W1C the status register without checking
PMBUS_WRITE_PROTECTED.  A NACK breaks the alarm read by returning the error
instead of 1; an internal rejection latches STATUS_CML and asserts SMBALERT=
#.

Note that pmbus_get_boolean() fails the read if write_byte_data returns
non-zero, and setting info->write_byte_data also enables data->has_status_c=
ml
in pmbus_init_common().

> +/*
> + * CAPABILITY is one of the commands the module does not implement, and =
the
> + * PMBus core reads it without going through the driver callbacks.
> + */
> +static struct pmbus_platform_data e50sn12051_pdata =3D {
> +	.flags =3D PMBUS_NO_CAPABILITY,
>  };
> =20
>  static const struct i2c_device_id e50sn12051_id[] =3D { { "e50sn12051", =
0 }, {} };

[ ... ]

> @@ -30,6 +102,8 @@ MODULE_DEVICE_TABLE(of, e50sn12051_of_match);
> =20
>  static int e50sn12051_probe(struct i2c_client *client)
>  {
> +	client->dev.platform_data =3D &e50sn12051_pdata;
> +
>  	return pmbus_do_probe(client, &e50sn12051_info);
>  }

[Severity: Medium]
Does assigning &e50sn12051_pdata to client->dev.platform_data leave a
dangling pointer after module unload?

Neither e50sn12051_probe() nor i2c_device_remove() clears platform_data, and
e50sn12051_pdata lives in module memory.  After probe failure or unbind and
rmmod, another driver binding to the client and calling dev_get_platdata()
hits a use-after-free.  It also overwrites any pre-existing platform_data.

Since pmbus_do_probe() only reads dev_get_platdata() synchronously during
probe, saving and restoring client->dev.platform_data around pmbus_do_probe=
()
(preserving any existing flags) avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-e50sn12051=
-avoid-spurious-smbalert-v1-1-9b4abac9e1f8@amd.com?part=3D1
