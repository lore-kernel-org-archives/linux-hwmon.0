Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521398;
	b=2dnvBQvO1fWkJEZYFgStp06wtbtwdTNgjHlRuTQp1J6uk50+vDLuOEQNUYhIDA+JZ5JQ
	 Qz4GeoSvtkZ1S8UXofrfZzPvJsmcFEy+irBVp8wbKWqTP3HRSxeBfydzdMuzFxMvxp6UC
	 1T4dPfwwhY3iidzyCYa+Kuk8m8H0jGAc7W/zRaDgRTGSk4U7vMCoxcnsCA3DDKc+/QnPy
	 ksBtvHpMh7UnElpIJCKjgAKLQHD1Q2SpF9R2lBF8GFD+iLYlaLLHaNJ+x3hvAVcHXOzdE
	 e3T/XpB26qnjycX4IQFFnlaIQ2M5NQzSvywFQvFipTM2/mBihEmvQ62UamqkqDpcuTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521398;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i6VzjsFDLgBhFVUdzTmAU++v2DEIl/Y0Ebu6w5fknZM=;
	b=lwhJuAPtLcYVXcHSnu9QGa8qm3K4UBWODGKG/bbc1D+t8/lmNfobQW1i1NqIMuVS/mww
	 R5S4QtYllVlG0ANBpOzVvuGdAVqLCcg5faF2MMhfTp3xFz/S+wErf5s/dAv6JR78owg7a
	 ElQS+E23T3s4Q+iI+3sNoGtO307Uc4Bbn9vQ/T2FPsigAPI8AugyvMK9kF6Jqo9Qao7cw
	 XxCE2M4pvo6eQIqTdOlgv9gSshuj+xZ8JIJlOmixrQ2BCFDl2rbRzfKDV8zHh1s77U3lC
	 AlvTV/0WDv9H4qLC1zxZbYSLNtIXp9xIfJpsJ9NsKL2NHHA36J2/XH7OFunugIlRJuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iS8iUAI4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E39E3606A323;
	Thu, 17 Dec 2026 15:29:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iS8iUAI4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CC471F000D9;
	Thu, 17 Dec 2026 15:29:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797521397;
	bh=i6VzjsFDLgBhFVUdzTmAU++v2DEIl/Y0Ebu6w5fknZM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iS8iUAI4X+YS/l3o4ZhmJYHW2uMz++wmrk2Mbl62G9ykYTpKzXLeYKKpgWAW784vK
	 Xb3i9kxTM0jy29k/qcWXEYa2s7cOe7x7OjumQi5sD9vnYfcGO88p6RQAgsFqOY6VF/
	 Wahj6Wj0dmjuu3WZFUV0tc5dIYxaNeBBFRGzMVtiBEmZCtj8AaVVnVQlumynSsgtMd
	 G4F/WeymlUwlLU9Hz2gbmx3zVjUr0f+cwfE5eL7i1Ejtsof0ZWzWWBNcd3wX45zfwZ
	 APRzvyEtR5Lsv7Qnzu9g+HfouJE2GK+WMtHCqBcM+gtvUGaN+MyobAF0txnTHiXHZU
	 F5TV41TvP7pNg==
Message-ID: <sashiko-outbox-275574@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/6] hwmon: (ds1621) convert to hwmon info API and
 regmap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miao Tianzhong" <3514767322@qq.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-ds1621-v1-v3-5-f56f685d27f4@qq.com>
References: <20261217-ds1621-v1-v3-0-f56f685d27f4@qq.com>
 <20261217-ds1621-v1-v3-5-f56f685d27f4@qq.com>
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
Date: Thu, 17 Dec 2026 15:29:56 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] hwmon: ds1621: REGCACHE_MAPLE poisoned on failed
  ds1621_write_temp() writes
- [Low] hwmon: ds1621: ds1621_read_alarms() silently discards
  clear-alarm errors
- [Low] hwmon: ds1621_read_alarms() mixes chip and temp attribute enums
  in switch
--

commit a9f62e9e76d1f8a38c2ef560d7c2d41089bc4b74
Author: Miao Tianzhong <3514767322@qq.com>

hwmon: (ds1621) convert to hwmon info API and regmap

This commit converts the ds1621 driver to regmap and
devm_hwmon_device_register_with_info(), removing the local register cache,
private mutex, and custom sysfs attributes.

> diff --git a/drivers/hwmon/ds1621.c b/drivers/hwmon/ds1621.c
> index a993ac7b6e438..cc706d5825ad1 100644
> --- a/drivers/hwmon/ds1621.c
> +++ b/drivers/hwmon/ds1621.c

[ ... ]

> +static int ds1621_read_alarms(struct ds1621_data *data, u32 attr, long *=
val)

[ ... ]

> +	switch (attr) {
> +	case hwmon_chip_alarms:
> +		*val =3D conf & (DS1621_ALARM_TEMP_HIGH | DS1621_ALARM_TEMP_LOW);
> +		mask =3D DS1621_ALARM_TEMP_HIGH | DS1621_ALARM_TEMP_LOW;
> +		break;
> +	case hwmon_temp_min_alarm:
> +		*val =3D !!(conf & DS1621_ALARM_TEMP_LOW);
> +		mask =3D DS1621_ALARM_TEMP_LOW;
> +		break;
> +	case hwmon_temp_max_alarm:
> +		*val =3D !!(conf & DS1621_ALARM_TEMP_HIGH);
> +		mask =3D DS1621_ALARM_TEMP_HIGH;
> +		break;
> +	default:
> +		return -EOPNOTSUPP;
>  	}

[Severity: Low]
Should this switch avoid mixing enum hwmon_chip_attributes and enum
hwmon_temp_attributes without checking type?

These are separate zero-based enums in include/linux/hwmon.h whose values
overlap, so these three cases only happen to have distinct values today.  If
an enumerator is inserted in the middle of either enum or another attribute
is routed here, this can fail to build with duplicate case values or
misdispatch.  Passing type or the alarm bitmask directly from ds1621_read()
would keep the namespaces separate.

[ ... ]

> +	err =3D ds1621_clear_alarms(data, conf, mask);
> +	if (err)
> +		dev_dbg(&data->client->dev, "failed to clear alarm flags: %d\n",
> +			err);
> +
> +	return 0;
>  }

[Severity: Low]
Should ds1621_read_alarms() propagate errors from ds1621_clear_alarms()
instead of returning 0?

Previously, ds1621_read_alarm_flags() returned I2C errors and NVB timeouts
from clearing alarms to userspace.  Silently dropping those errors behind
dev_dbg() changes that behavior without mention in the commit message.

[ ... ]

> +static int ds1621_write_temp(struct ds1621_data *data, u32 attr, long va=
l)

[ ... ]

> +	reg =3D DS1621_TEMP_TO_REG(val, zbits);
> +	err =3D regmap_write(data->regmap,
> +			   attr =3D=3D hwmon_temp_min ? DS1621_REG_TL : DS1621_REG_TH,
> +			   reg);
> +	if (err)
> +		return err;

[ ... ]

> +	return ds1621_wait_nvb(data);
>  }

[Severity: Medium]
Can a failed regmap_write() or ds1621_wait_nvb() leave a stale threshold
cached in REGCACHE_MAPLE?

Because ds1621_regmap_bus only provides reg_read and reg_write,
__regmap_init() clears defer_caching, so _regmap_write() updates the cache
before calling map->reg_write() and does not roll it back on error.
DS1621_REG_TL and DS1621_REG_TH are non-volatile, so the unwritten limit
remains cached, regressing commit "hwmon: (ds1621) check I2C access errors".

Later reads of temp1_min or temp1_max then return the unwritten threshold,
and ds1621_clear_alarms() compares the temperature against the stale cached
limit, which can wrongly clear an active alarm.  Calling
regcache_drop_region() for the register on error would force the next read
to reload it from hardware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-ds1621-v1-=
v3-0-f56f685d27f4@qq.com?part=3D5
