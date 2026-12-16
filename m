Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408805;
	b=n75b0/mdRgn95aVNT8/Fu7DBPNdnNM+sI6Q3zj3TJLpwoKWa3Q0OaU9LIiXNVbGCd0TF
	 aKGcGrUtxImzdksxe6RbqnHd8OleuL+Z5yN47Pitf54rdeqMVYt2RpCzxpeRCmX2pQRjy
	 kK8luPRzOJSdVRhadoiNuKpW6acHryY/ljHRLQbdnBNxE7CkXnTu5nambEHxxMk4G9Mao
	 GWKOLc0uMB4IXUFySJoqTVW131HuPsJURbelGsyJbLLqwjVpevUsy/MdSudS2+QkcYkpv
	 CYrIwThd41XEMVHSUCg39fSXIR2JZNjiof7n+lh2Sivqle15kVvdatfgyS+PDyEpJPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408805;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WtMdZOrgyqR67JfLcMBh1PbvIX3NhoaVyPkKAEx9b5s=;
	b=5maFyVQ66/eJg5orDnX5A42qWnIilrh36aCzc9gFuBYDbwABYOQKlcHaiOnN+TlVpzbH
	 DSq9v9e6L3nLECSsKb90iW7AL/2t+p+qx9GaXz4GLWgjqs4Ro8d9WNCvXcAtt32kocSri
	 ASMtv8zT8hRIsgrg63vF1xwxGjOdyNeU6+PfnQc0SCekaLWjBKgQP3ugvgWJpIIjkP18b
	 EGCNZLQOFj5EFZLSE6a4B7NEMvDiuAQqTqkQyunKLns8OyovXyVIq+radn0pj1W1mXPEF
	 e4Mb5N6+O6iBCb4eV6X3IIDnqC99QzqyJIj64VChA3My5+vAB/MgQ3K2FMkVZeI5cLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JcupoaBi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E7F606A31F;
	Wed, 16 Dec 2026 08:13:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JcupoaBi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC7D91F00936;
	Wed, 16 Dec 2026 08:13:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797408804;
	bh=WtMdZOrgyqR67JfLcMBh1PbvIX3NhoaVyPkKAEx9b5s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JcupoaBiMuyalg0dhYXnOeFqA0SHiDqZdZr3dIAo/NhnKrMxuY40oPKuI8chrCmof
	 KwDnccIdtLDszaTcFGiFnz/JlVMBlt88nUI6MbGPpkkQiFsb1mIoePueB6bRZwLU+L
	 2uw+zvmV1U53BGyWho/VEI8Zk6qJf6rQXXEroVrpIEhNmsk2TZo4uUjwOwJXI5rjMH
	 mRVFvnrCZSX0ZXu+hLED2WiqT1/O8neTb2Nq/wReoAuNRd71/X2sIoWbG765Fel0fI
	 rKnjUeHzo04hrtRzHL7ENiy6HKv420NCy1KMujh//CQmyMklF/2uGsF7Q/QEpnIJ9S
	 hdSGOzvkKeRPQ==
Message-ID: <sashiko-outbox-272462@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] hwmon: (ds1621) convert to hwmon info API and
 regmap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miao Tianzhong" <3514767322@qq.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-ds1621-v1-v2-2-1d1a96cfb392@qq.com>
References: <20261216-ds1621-v1-v2-0-1d1a96cfb392@qq.com>
 <20261216-ds1621-v1-v2-2-1d1a96cfb392@qq.com>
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
Date: Wed, 16 Dec 2026 08:13:24 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] hwmon: (ds1621) missing select REGMAP in Kconfig breaks
  !CONFIG_REGMAP builds
- [Medium] hwmon: (ds1621) ds1621_clear_alarms() can clear newly latched
  unreported alarm
- [Low] hwmon: (ds1621) commit message falsely claims baseline used a
  fixed delay
- [Low] hwmon: (ds1621) patch mixes API conversion with unrelated bug
  fixes
--

commit 79a5f1f7603e4fb4087fc29140ffa6bf78d09d70
Author: Miao Tianzhong <3514767322@qq.com>

hwmon: (ds1621) convert to hwmon info API and regmap

This commit converts the ds1621 driver to regmap and
devm_hwmon_device_register_with_info(), replacing its private cache, mutex,
and custom sysfs attributes.  It also propagates I2C errors, polls the NVB
bit after nonvolatile writes, and adjusts how alarm flags are cleared.

> The conversion also fixes a few things. Alarm flags are read from the
> chip before they are cleared, and only the reported flag is cleared once
> the temperature is back within range. I2C errors are returned to the

[Severity: Low]
Should the bug fixes and behavioral changes be split out from the regmap
and hwmon info API conversion?

Documentation/hwmon/submitting-patches.rst asks not to mix bug fixes,
cleanup, and functional changes in a single patch.  Separating the signed
alarm comparison fix, alarm-clearing changes, I2C error propagation, and
NVB polling from the API conversion makes review, bisection, and
backporting easier.

> caller, and writes to the nonvolatile registers poll the NVB bit instead
> of using a fixed delay; the DS1721 has no NVB bit and is skipped.

[Severity: Low]
Is "instead of using a fixed delay" accurate?  The baseline driver does not
wait or delay after writing nonvolatile registers, so NVB polling is newly
added rather than replacing a fixed delay.

> diff --git a/drivers/hwmon/ds1621.c b/drivers/hwmon/ds1621.c
> index 9c4590efee7a7..a13b3e0acff19 100644
> --- a/drivers/hwmon/ds1621.c
> +++ b/drivers/hwmon/ds1621.c

[ ... ]

> @@ -153,216 +226,311 @@ static void ds1621_init_client(struct ds1621_data=
 *data,

[ ... ]

> +static int ds1621_clear_alarms(struct ds1621_data *data, unsigned int co=
nf,
> +			       unsigned int mask)
>  {

[ ... ]

> +	new_conf =3D conf;
> +	if ((mask & DS1621_ALARM_TEMP_LOW) && (s16)in > (s16)min)
> +		new_conf &=3D ~DS1621_ALARM_TEMP_LOW;
> +	if ((mask & DS1621_ALARM_TEMP_HIGH) && (s16)in < (s16)max)
> +		new_conf &=3D ~DS1621_ALARM_TEMP_HIGH;
> +	if (new_conf =3D=3D conf)
> +		return 0;
> +
> +	err =3D regmap_update_bits(data->regmap, DS1621_REG_CONF, mask,
> +				 new_conf & mask);

[Severity: Medium]
Can this regmap_update_bits() call silently clear a newly latched alarm
before userspace ever sees it?

When userspace reads hwmon_chip_alarms, ds1621_read_alarms() passes both
DS1621_ALARM_TEMP_HIGH and DS1621_ALARM_TEMP_LOW in mask even if only one
bit was set in conf.  If only the high alarm was set and has returned
within range, new_conf & mask is 0.  Because DS1621_REG_CONF is volatile,
regmap_update_bits() re-reads the hardware register and clears both bits
in mask, wiping out a low alarm latched by the chip after the initial read.

Clearing only the bit(s) that changed, such as with
regmap_clear_bits(data->regmap, DS1621_REG_CONF, conf ^ new_conf), avoids
touching the other alarm flag.

[ ... ]

>  static int ds1621_probe(struct i2c_client *client)
>  {

[ ... ]

> +	data->regmap =3D devm_regmap_init(dev, &ds1621_regmap_bus, client,
> +					&ds1621_regmap_config);

[Severity: Medium]
Does SENSORS_DS1621 in drivers/hwmon/Kconfig need select REGMAP?

When CONFIG_REGMAP is disabled, struct regmap_bus, struct regmap_config,
REGCACHE_MAPLE, and devm_regmap_init() are not declared in
include/linux/regmap.h, so building ds1621.c fails.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-ds1621-v1-=
v2-0-1d1a96cfb392@qq.com?part=3D2
