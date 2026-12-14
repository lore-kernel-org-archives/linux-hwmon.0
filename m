Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260016;
	b=4Tw0Evxihy6OPOGp7sA8AVY79eVoJDQQ1CSGPcWphjF+bU5EbdY0enqM0iw9twX0hQt/
	 3QHeSRwtH62PlkRhb11FWniz0DXSPnVLSL8qktyywHWui6ise6nEWDBZbhk1uWVJ7cdV5
	 yPUkDQ+/Cqka0FmvoDhaWj2T/i78AtAN7cmRkbC7/I82ati7JitBhq8aO7Gwa1XLllgfp
	 4k1Gt2AhBci6L7olCTJB2i1rWPTrMM933gCbLEckOqC4J7dbhyvSfx5SnqFMHDC5CGLIf
	 5fsJti1VNbXMGqZIlnOpXXL8WEFmhvXk9dPqHO0Ykss5eJpTG/MX9wjyR3NZIjzdw9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260016;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iqmxEtjqDsSzi4oN/qXmTq5L/vxa35r75qRH5Aw/NeY=;
	b=NZ/BmNLRwIwh2CSXzhnboyRcllwDVgFSP3HmySmEgif/r5hM0KOzfylIRHKejolIa3ne
	 jRISj0eOh4MhsMAXLBKBg87zopFGXN1RkxeVcjj3caHMal4/F9jrDfiSw2tOTmQbYhQbA
	 552IsJB/8s/Ox+D4gmJqFCnu52puKAuk0B7rF+6Ev1rEbHZEulhiO99r6EGJUDKhNqO1S
	 bocrk2R61Wl/Z3o15oGYjmFx5v/exCkWIN+dgPwmx1czklB5AeJIaLYEtiXehnt1Gq831
	 C+JY+6ICp0fKZ+P3bd6VYwIdWRQYZG9yc2u4hfXPgRQy9kB7OilOxm6UvUbaiXQgD1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mDNP/nRv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F274E606A31D;
	Mon, 14 Dec 2026 14:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mDNP/nRv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D6D61F00936;
	Mon, 14 Dec 2026 14:53:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260015;
	bh=iqmxEtjqDsSzi4oN/qXmTq5L/vxa35r75qRH5Aw/NeY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mDNP/nRv2SN2fWCxnt2fcAXKwUiw47UQFcLNGHsZnmAkMxWN2iClFME5YEMVe0Jq+
	 7Cy5Tx0/uWU3wdvGeWBIoxoYNsaOCr1Ne0DqyG7NI+DcfbsBmstWtBau9EgTwtEZw4
	 XMXTgnNCdLYIzRzaxY495V3urtPCnf4NQU1yjQf5GNVZU+mfBWZ/PuFsAFEmttUpU/
	 rpuRbk9EIFvvYJhPBOrCTBiqDsQxUOoJ1obvdqjdDKQCaj4F+du0TNlfaI73zPMHDe
	 4gyk4Rm0U2l9nbsgePcYCLx1mCoGaNyRadEIE9v0VrB3ftTXYx8j1EdFTzAFj8jcow
	 2xmmKgP7s+ywA==
Message-ID: <sashiko-outbox-268780@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/10] hwmon: (pmbus/lm25066) Export LM5066Hx config and
 actions to debugfs
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SnVsaWVuIFBhbmlzIChUSSk=?= <jpanis@baylibre.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-lm5066h-support-v1-9-d8d49ec150d3@baylibre.com>
References: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
 <20261214-lm5066h-support-v1-9-d8d49ec150d3@baylibre.com>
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
Date: Mon, 14 Dec 2026 14:53:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] hwmon: pmbus: stale coefficients and limit cache after
  lm5066h debugfs writes
- [Medium] hwmon: pmbus: writable pmbus_addr debugfs file mutates slave
  address
--

commit 717936bddfc50ce3872c5a59959becf7b1ba0f92
Author: Julien Panis (TI) <jpanis@baylibre.com>

hwmon: (pmbus/lm25066) Export LM5066Hx config and actions to debugfs

This commit exports LM5066Hx manufacturer-specific configuration
registers, send-byte action commands, and black box block reads through
debugfs.

> diff --git a/drivers/hwmon/pmbus/lm25066.c b/drivers/hwmon/pmbus/lm25066.c
> index 1100d30fdcea0..59bcc9b4f2561 100644
> --- a/drivers/hwmon/pmbus/lm25066.c
> +++ b/drivers/hwmon/pmbus/lm25066.c

[ ... ]

> +static int lm5066h_debugfs_set_byte(void *data, u64 val)
> +{
> +	struct lm5066h_debugfs_entry *entry =3D data;
> +
> +	if (val > U8_MAX)
> +		return -EINVAL;
> +
> +	guard(pmbus_lock)(entry->client);
> +
> +	return pmbus_write_byte_data(entry->client, 0, entry->reg, val);
> +}

[ ... ]

> +/* Writing any value to an action attribute executes the command */
> +static int lm5066h_debugfs_exec(void *data, u64 val)
> +{
> +	struct lm5066h_debugfs_entry *entry =3D data;
> +
> +	guard(pmbus_lock)(entry->client);
> +
> +	return pmbus_write_byte(entry->client, 0, entry->reg);
> +}

[Severity: Medium]
Can writing device_setup1, device_setup2, or adc_config_2, or triggering
restore_factory_defaults or restore_user_all, leave the driver's scaling
coefficients and limit cache out of sync with the chip?

lm5066h_setup() computes the shunt-scaled direct-format current and power
coefficients in data->info once at probe time from those three registers.
Changing them via debugfs without refreshing data->info mis-scales hwmon
current and power reads by up to 10x and writes wrong limit thresholds.

In addition, restore_factory_defaults and restore_user_all do not call
pmbus_clear_cache(), so pmbus_core keeps returning stale cached limit
values until they are rewritten.

[ ... ]

> +	LM5066H_DEBUGFS_RW_BYTE("pmbus_addr", LM5066H_PMBUS_ADDR),

[Severity: Medium]
Should pmbus_addr be read-only (LM5066H_DEBUGFS_RO_BYTE) instead of
writable?

Writing to LM5066H_PMBUS_ADDR changes the chip's target address without
updating client->addr or coordinating with i2c-core, which breaks
subsequent driver transfers to the stale address and can collide with
another device on the bus.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-lm5066h-su=
pport-v1-0-d8d49ec150d3@baylibre.com?part=3D9
