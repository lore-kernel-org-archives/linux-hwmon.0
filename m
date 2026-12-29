Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510419;
	b=DwvoVPvPxTCA8HbG/iHQfPMBb4rEVLNKkHaxnLfKCdLr+kojZgyYtGTYO052DlI3jnxI
	 l1tEa0heYeXMhwdJ8pvyvdpf/kv6uqnMWvJDBoglbHMaMKKnou2naWiqVJoRuNOpOza59
	 3TN+VPbNEn7ChzCk+MbXJQU8SReukCPnvFbAk5Wh0wu32LXPmj+DQj/7ETHMmBwbVQTE2
	 JWwiJYt/tzQFfTNuALbrin7EtD/dOMbhUlIOlHA4fbHjqFIg8pQoa/yDVVWWF76vCIpiI
	 kF+VOEDPC4LED3lvyVZ1m1sEPNdEaqos37K+CuyHxbqtxWWOFes20IvQ4kOb7B60qzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510419;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8XOsWrVa/ib1/US2O+z8ZFXEaewLTvsoIgFeOSw+jow=;
	b=T8pDx0/OKTIY85jQJlybSjEpAGWmVvyY3UL3wMm6BpK313+dju9HUgxovMO9CBz4FHR7
	 GXeZQdsdwJImq4h2wegUu+idqD2IcL23n5FhUNDT82N2/0NVQ770GJl9ASCbChhM1iJPW
	 2VAF3iZkqkDyVt/RkJWZFigSSwPJAd5UhtxAm4OXEcejaOWQQxIsd7oFqfCDqmj2ShhGI
	 vLiiTuX7X+07dJrQMyEqK+uIfNbB9LklgKVAONBhisRcnBuhDZv0516oazpuLN0nI9Ep7
	 YuQchL5HmGoJNKKjPVEpJAtvYmE5UKbHXSzKZsMvPRskolQHQuc/zDnWk/SI02r3Vig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ERlSmkwH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD85606A31F
	for <linux-hwmon@vger.kernel.org>; Tue, 29 Dec 2026 02:13:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ERlSmkwH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5026D1F000D9;
	Tue, 29 Dec 2026 02:13:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798510419;
	bh=8XOsWrVa/ib1/US2O+z8ZFXEaewLTvsoIgFeOSw+jow=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ERlSmkwH1WTElLiIWk4otSfckKxRGTRsithwZovx4Fw+2VQ5iKAuJOyIYa2nmUVsb
	 AT0WbAnqDSH9HY7Q3+YRPCEwwXn4RMczV8OKzZb/NVeaLNh3te39xi9kcnNhDJRED6
	 EaGAxQycyEZioOjY2VcjeECAVie/76+3keVI6touiJUKj85Pb9mok9VXczM4STjmCy
	 rrEKYy6u2d8QX0QxlY5os4OWHLyoh/0pqA29goE4fvoaCAGkyWqQz6LSLbG03jXdoa
	 ubqqzpjF682j2A/WbAPaQyBQ7/Y/pPU4fwKjddJFsXj3MDbJZ1hyRGKJt77kUQY6qG
	 h5+1lfcEyUasw==
Message-ID: <sashiko-outbox-291078@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] hwmon: (pmbus/e50sn12051) Avoid spurious SMBALERT#
 on probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Carl Lee" <carl.lee@amd.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261229-e50sn12051-avoid-spurious-smbalert-v2-1-8e6a13213ad5@amd.com>
References: <20261229-e50sn12051-avoid-spurious-smbalert-v2-1-8e6a13213ad5@amd.com>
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
Date: Tue, 29 Dec 2026 02:13:38 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] hwmon: blocking PMBUS_CLEAR_FAULTS causes SMBALERT# IRQ storm
  on client->irq
- [Medium] hwmon: missing read_block_data in e50sn12051_info leaves MFR
  reads unfiltered
- [Medium] hwmon: e50sn12051_probe() leaves dangling module
  platform_data on i2c_client
- [Medium] hwmon: (pmbus/e50sn12051) fault-clear block breaks unlocked
  WRITE_PROTECT
--

commit 88437e961a6d17cc743837fb20aa57082801dc3a
Author: Carl Lee <carl.lee@amd.com>

hwmon: (pmbus/e50sn12051) Avoid spurious SMBALERT# on probe

This patch filters PMBus commands in the e50sn12051 driver to only pass
implemented registers to the device, sets PMBUS_NO_CAPABILITY, and blocks
CLEAR_FAULTS, status register writes, and SMBALERT_MASK writes.

> diff --git a/drivers/hwmon/pmbus/e50sn12051.c b/drivers/hwmon/pmbus/e50sn=
12051.c
> index abad39bdbd37a..ad1b7d5f0830c 100644
> --- a/drivers/hwmon/pmbus/e50sn12051.c
> +++ b/drivers/hwmon/pmbus/e50sn12051.c

[ ... ]

> +static int e50sn12051_write_byte(struct i2c_client *client, int page, u8=
 value)
> +{
> +	/*
> +	 * The module powers up with WRITE_PROTECT set to 0x80. It then rejects
> +	 * CLEAR_FAULTS, latches a CML fault and asserts SMBALERT#, so do not
> +	 * send it.
> +	 */
> +	return value =3D=3D PMBUS_CLEAR_FAULTS ? -EOPNOTSUPP : -ENODATA;
> +}
> +
> +static int e50sn12051_write_byte_data(struct i2c_client *client, int pag=
e,
> +				      int reg, u8 value)
> +{
> +	/*
> +	 * The PMBus core writes to a status register to clear the bits it has
> +	 * reported. The write protected module rejects that as well, so do not
> +	 * send it and leave the bits set.
> +	 */
> +	switch (reg) {
> +	case PMBUS_STATUS_VOUT:
> +	case PMBUS_STATUS_IOUT:
> +	case PMBUS_STATUS_INPUT:
> +	case PMBUS_STATUS_TEMPERATURE:
> +	case PMBUS_STATUS_CML:
> +		return 0;
> +	default:
> +		return -ENODATA;
> +	}
> +}

[Severity: Medium]
Should suppressing PMBUS_CLEAR_FAULTS and PMBUS_STATUS_* writes be gated on
whether the device is actually write protected?

PMBUS_WRITE_PROTECT writes still pass through here, so booting with
pmbus_core.wp=3D0 leaves PMBUS_WRITE_PROTECTED and PMBUS_SKIP_STATUS_CHECK
clear in pmbus_init_wp().

If a CML invalid-command fault is already latched, pmbus_clear_cml_fault()
cannot clear it, so pmbus_check_status_cml() fails with -EIO during probe.
That skips PMBUS_VOUT_MODE exponent detection and drops all limit and alarm
attributes, and runtime alarm clearing in pmbus_get_boolean() stays disable=
d.

> +static int e50sn12051_write_word_data(struct i2c_client *client, int pag=
e,
> +				      int reg, u16 word)
> +{
> +	/* The module does not implement SMBALERT_MASK. */
> +	return reg =3D=3D PMBUS_SMBALERT_MASK ? -EOPNOTSUPP : -ENODATA;
> +}

[Severity: High]
Can this trigger an infinite SMBALERT# interrupt storm when client->irq is
configured?

pmbus_irq_setup() ignores the PMBUS_SMBALERT_MASK error and still registers
pmbus_fault_handler() with IRQF_ONESHOT.  When SMBALERT# asserts, it calls
pmbus_check_and_notify_faults() -> pmbus_clear_faults(), which
e50sn12051_write_byte() rejects, yet unconditionally returns IRQ_HANDLED.

Because SMBALERT# stays asserted until power cycle, genirq immediately
unmasks and re-enters the level-triggered handler in a tight loop,
saturating the I2C bus, starving pmbus_lock, and flooding userspace with
sysfs_notify() and uevents.

[ ... ]

> @@ -17,6 +105,19 @@ static struct pmbus_driver_info e50sn12051_info =3D {
>  		   PMBUS_HAVE_VOUT | PMBUS_HAVE_STATUS_VOUT |
>  		   PMBUS_HAVE_IOUT | PMBUS_HAVE_STATUS_IOUT |
>  		   PMBUS_HAVE_TEMP | PMBUS_HAVE_STATUS_TEMP,
> +	.read_byte_data =3D e50sn12051_read_byte_data,
> +	.read_word_data =3D e50sn12051_read_word_data,
> +	.write_byte =3D e50sn12051_write_byte,
> +	.write_byte_data =3D e50sn12051_write_byte_data,
> +	.write_word_data =3D e50sn12051_write_word_data,
> +};

[Severity: Medium]
Does leaving .read_block_data unset allow unfiltered PMBUS_MFR_* block reads
during probe?

When CONFIG_DEBUG_FS is enabled, pmbus_do_probe() -> pmbus_init_debugfs()
probes all six PMBUS_MFR_* block registers via pmbus_check_block_register()
-> _pmbus_read_block_data().  If the module omits any of them, those reads
will still latch a CML fault and assert SMBALERT# on probe.

On adapters falling back to pmbus_read_smbus_i2c_block_data(), an 0xff reply
is also clamped to 31 bytes and accepted while PMBUS_SKIP_STATUS_CHECK is
set, exposing bogus mfr_* debugfs files.  Adding a read_block_data callback
that only permits implemented PMBUS_MFR_* commands would prevent this.

> +static struct pmbus_platform_data e50sn12051_pdata =3D {
> +	.flags =3D PMBUS_NO_CAPABILITY,
> +};

[ ... ]

> @@ -30,6 +131,8 @@ MODULE_DEVICE_TABLE(of, e50sn12051_of_match);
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

Neither the i2c_device_probe() error path nor i2c_device_remove() clears
client->dev.platform_data.  If e50sn12051 is built as a module, probe fails
or the device is unbound, and the module is unloaded, a later driver binding
to the same i2c_client and reading dev_get_platdata() hits a use-after-free.

This also clobbers any pre-existing board platform_data.  Because
pmbus_do_probe() only reads dev_get_platdata() synchronously, saving and
restoring client->dev.platform_data around the call (while preserving
existing flags) would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-e50sn12051=
-avoid-spurious-smbalert-v2-1-8e6a13213ad5@amd.com?part=3D1
